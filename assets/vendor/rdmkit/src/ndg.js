// NDG (nudge): moves text that isn't trimmed onto the baseline grid.
//
// Trimmed text (text-box-trim) lands on the grid by itself. Some text can't be trimmed:
// table cells (Firefox ignores text-box-trim in them), and everything in a browser with
// no text-box support. Its boxes are still whole rows, so nothing after it moves, but
// its baselines sit wherever the font puts them in the line box, often a pixel or two
// off. ndg measures each such block's first baseline and shifts it onto the grid with
// position: relative, which moves the text without moving anything else.
//
//   ndg()                      // table cells in .rdm and daisyUI .table, anything with
//                              // .rdm-nudge (and the cells of a .rdm-nudge table);
//                              // every text block in .rdm if text-box isn't supported
//   ndg({ all: true })         // every text block in .rdm, whatever the browser
//
// Measured again when the window resizes, web fonts load, or content is added.
// Returns { refresh, destroy }; destroy() puts every block back where it was.
import { isLoose } from "./headings.js";
import { gridOf, gridTop, ownHeight } from "./zoom.js";

export default function ndg(opts = {}) {
  const {
    selector = ".rdm :is(th, td), .table :is(th, td), .rdm-nudge, .rdm-nudge :is(th, td)",
    all = !CSS.supports("text-box: trim-both cap alphabetic"),
    scope = ".rdm, .rdm-text"
  } = opts;

  const IGNORE = "script, style, template, noscript, button, select, option, textarea, input, svg, canvas, iframe, video, img, math, [data-bln-skip]";
  const nudged = new Map();

  function px(css) {
    const probe = document.createElement("div");
    probe.style.cssText = `position:absolute;visibility:hidden;height:${css};`;
    document.body.appendChild(probe);
    const height = ownHeight(probe);
    probe.remove();
    return height;
  }

  function isInline(node) {
    if (node.nodeType === Node.TEXT_NODE) return node.textContent.trim().length > 0;
    if (node.nodeType !== Node.ELEMENT_NODE || node.matches(IGNORE)) return false;
    const style = getComputedStyle(node);
    return style.display === "inline" && style.position !== "absolute" && style.position !== "fixed";
  }

  // A block box whose own lines start here
  function holdsText(elem) {
    if (elem.closest(IGNORE)) return false;
    const display = getComputedStyle(elem).display;
    if (display === "none" || display === "contents" || display.startsWith("inline")) return false;
    if (elem.getClientRects().length === 0) return false;
    return [...elem.childNodes].some(isInline);
  }

  function targets() {
    const found = new Set(document.querySelectorAll(selector));
    if (all) {
      for (const container of document.querySelectorAll(scope)) {
        found.add(container);
        for (const elem of container.querySelectorAll("*")) found.add(elem);
      }
    }
    return [...found].filter(holdsText);
  }

  function makeProbe() {
    const probe = document.createElement("span");
    probe.setAttribute("aria-hidden", "true");
    probe.style.cssText = "display:inline-block;width:0;height:0;margin:0;padding:0;border:0;vertical-align:baseline;";
    return probe;
  }

  function refresh() {
    // Back to where the browser put them, so they're measured from there
    for (const elem of nudged.keys()) elem.style.top = "";

    const unit = parseFloat(getComputedStyle(document.documentElement).lineHeight) || px("1lh");
    const baseline = px("var(--rdm-baseline, calc(0.5rlh + 0.5rcap))");
    const elements = targets();

    const probes = elements.map((elem) => {
      const inline = [...elem.childNodes].filter(isInline);
      const probe = makeProbe();
      // A loose heading is on the grid by its last line, everything else by its first
      if (isLoose(elem)) inline[inline.length - 1].after(probe);
      else elem.insertBefore(probe, inline[0]);
      return probe;
    });

    // The distance to the nearest grid baseline, rounded to 1/64px like layout is
    const shifts = new Map();
    const grids = new Map();
    elements.forEach((elem, i) => {
      const grid = gridOf(elem);
      grids.set(elem, grid);
      const y = (probes[i].getBoundingClientRect().bottom - gridTop(grid)) / grid.zoom - baseline;
      const off = ((y % unit) + unit) % unit;
      const shift = off > unit / 2 ? unit - off : -off;
      shifts.set(elem, Math.round(shift * 64) / 64);
    });
    for (const probe of probes) probe.remove();
    mutationObserver.takeRecords();

    // A nudged ancestor already moves its children, so take its shift off theirs (but not
    // from outside a zoomed box, or the box itself: those move the box's grid too)
    for (const elem of elements) {
      let shift = shifts.get(elem);
      const { box } = grids.get(elem);
      for (let up = elem; up !== box; ) {
        up = up.parentElement;
        if (up !== box && shifts.has(up)) shift -= shifts.get(up);
      }
      if (Math.abs(shift) < 0.01) shift = 0;
      if (!nudged.has(elem)) nudged.set(elem, { position: elem.style.position });
      if (shift !== 0 && getComputedStyle(elem).position === "static") elem.style.position = "relative";
      elem.style.top = shift === 0 ? "" : `${shift}px`;
    }
  }

  // Batched to one pass a frame
  let frame = null;
  let destroyed = false;
  function schedule() {
    // (fonts.ready can resolve after destroy(), which must not nudge anything again)
    if (frame || destroyed) return;
    frame = requestAnimationFrame(() => {
      frame = null;
      refresh();
    });
  }

  let width = document.documentElement.clientWidth;
  function onResize() {
    // Widths change line breaks and the grid (a media query); heights don't matter
    if (document.documentElement.clientWidth === width) return;
    width = document.documentElement.clientWidth;
    schedule();
  }

  const mutationObserver = new MutationObserver(schedule);
  mutationObserver.observe(document.body, { childList: true, subtree: true });
  window.addEventListener("resize", onResize, { passive: true });
  document.fonts?.ready.then(schedule);
  document.fonts?.addEventListener?.("loadingdone", schedule);
  window.addEventListener("load", schedule);

  refresh();

  function destroy() {
    destroyed = true;
    mutationObserver.disconnect();
    window.removeEventListener("resize", onResize);
    document.fonts?.removeEventListener?.("loadingdone", schedule);
    window.removeEventListener("load", schedule);
    if (frame) cancelAnimationFrame(frame);
    frame = null;
    for (const [elem, { position }] of nudged) {
      elem.style.top = "";
      elem.style.position = position;
    }
    nudged.clear();
  }

  return { refresh, destroy };
}
