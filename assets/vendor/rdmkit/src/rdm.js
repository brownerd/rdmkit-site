// RDM (rhythm): gives elements whose height isn't a multiple of the line height (images,
// embeds, canvases) a height that is, so everything after them stays on the baseline grid.
//
//   rdm()                      // every .rdm-snap and [data-rdm] element
//   rdm(".resize")             // or your own selector
//
// Each element is measured at its natural height, then given the nearest whole number of
// lines at or below it (never less than one line), so it's cropped a little rather than
// leaving a gap. Give it `overflow: hidden` (and `object-fit: cover` on an image inside)
// so the crop looks right; rdmkit.css does that for `.rdm-snap`. With `{ round: "up" }`
// it grows to the next line instead, for things that mustn't be cropped; one element
// can choose for itself with data-rdm="up" or data-rdm="down" (a code block with a
// scrollbar, say: <pre data-rdm="up">).
//
// The line is the root's line height (measured when it's "normal"), or `{ unit: 24 }`.
// The elements are measured again when:
//   - their width changes (not their height: that's this setting it)
//   - an image or video inside them loads
//   - web fonts finish loading
//   - the root's line height changes (e.g. a media query)
//   - matching elements are added (e.g. by LiveView)
//
// It also rounds loose headings (data-rdm-headings="loose") up to whole lines, whatever
// the selector, in browsers where the CSS can't (no calc-size()).
//
// Returns { refresh, destroy }: refresh() measures every element again; destroy() stops
// watching and gives the elements back their own heights.
import { isLoose, looseHeadings } from "./headings.js";
import { ownHeight } from "./zoom.js";

export default function rdm(selector = ".rdm-snap, [data-rdm]", opts = {}) {
  const { round = "down", unit: fixedUnit = null } = opts;
  const roundHeadings = !CSS.supports("height: calc-size(auto, round(up, size, 1px))");

  // The height each element was given, and the width it had then
  const sized = new Map();

  // The root's line height in px. "normal" has no fixed value, so it's measured.
  function rootLineHeight() {
    const lineHeight = parseFloat(getComputedStyle(document.documentElement).lineHeight);
    if (!Number.isNaN(lineHeight)) return lineHeight;

    const probe = document.createElement("div");
    probe.textContent = "x";
    probe.style.cssText = "position:absolute;visibility:hidden;";
    document.documentElement.appendChild(probe);
    const height = ownHeight(probe);
    probe.remove();
    return height;
  }

  let unit = fixedUnit || rootLineHeight();

  // A whole number of lines: down (crop) or up (grow). Within half a pixel of a line
  // counts as on it, as heights are often fractional.
  function snap(height, direction = round) {
    const lines = height / unit;
    const near = Math.round(lines);
    const whole =
      Math.abs(lines - near) * unit <= 0.5 ? near : direction === "up" ? Math.ceil(lines) : Math.floor(lines);
    return Math.max(1, whole) * unit;
  }

  // Measures every element first and sets the heights after, so the page lays out once
  // rather than once per element
  function resize(elements) {
    const visible = elements.filter((elem) => elem.isConnected && elem.getClientRects().length > 0);

    for (const elem of visible) elem.style.height = "";

    const heights = visible.map((elem) => {
      const { width } = elem.getBoundingClientRect();
      return { elem, width, height: ownHeight(elem) };
    });

    for (const { elem, width, height } of heights) {
      if (height === 0) continue;
      const own = elem.dataset.rdm === "up" || elem.dataset.rdm === "down" ? elem.dataset.rdm : null;
      const direction = own || (isLoose(elem) ? "up" : round);
      const snapped = snap(height, direction);
      elem.style.height = `${snapped}px`;
      sized.set(elem, { width, height: snapped });
    }
  }

  function matching() {
    const elements = new Set(document.querySelectorAll(selector));
    if (roundHeadings) for (const elem of looseHeadings()) elements.add(elem);
    return [...elements];
  }

  function refresh() {
    const elements = matching();
    // A heading that's no longer loose gets its own height back
    for (const elem of sized.keys()) {
      if (elements.includes(elem)) continue;
      elem.style.height = "";
      resizeObserver.unobserve(elem);
      sized.delete(elem);
    }
    watch(elements);
    resize(elements);
  }

  // Work arriving from several places is batched to one pass a frame
  let frame = null;
  const pending = new Set();
  function schedule(elements) {
    for (const elem of elements) pending.add(elem);
    if (frame) return;
    frame = requestAnimationFrame(() => {
      frame = null;
      const elements = [...pending];
      pending.clear();
      resize(elements);
    });
  }

  // Width changes only: a height change is (most likely) this setting it
  const resizeObserver = new ResizeObserver((entries) => {
    const changed = entries
      .filter(({ target }) => {
        const last = sized.get(target);
        return !last || Math.abs(target.getBoundingClientRect().width - last.width) > 0.5;
      })
      .map(({ target }) => target);

    if (changed.length > 0) schedule(changed);
  });

  function watch(elements) {
    for (const elem of elements) {
      if (!sized.has(elem)) {
        sized.set(elem, null);
        resizeObserver.observe(elem);
      }
    }
  }

  // An image or video inside finishing loading changes the natural height (load events
  // don't bubble, so this listens while they're captured)
  function onLoad(e) {
    const elem = e.target.closest?.(selector);
    if (elem) schedule([elem]);
  }
  document.addEventListener("load", onLoad, true);
  document.addEventListener("loadedmetadata", onLoad, true);

  // The root's line height can change with the window (a media query)
  function onWindowResize() {
    if (fixedUnit) return;
    const newUnit = rootLineHeight();
    if (Math.abs(newUnit - unit) > 0.01) {
      unit = newUnit;
      schedule(matching());
    } else if (roundHeadings) {
      // Fluid headings change size with the window even when their width doesn't
      schedule(looseHeadings());
    }
  }
  window.addEventListener("resize", onWindowResize, { passive: true });

  // Elements added later (LiveView, or anything else that renders)
  const mutationObserver = new MutationObserver(() => {
    const added = matching().filter((elem) => !sized.has(elem));
    if (added.length > 0) {
      watch(added);
      schedule(added);
    }
  });
  mutationObserver.observe(document.body, { childList: true, subtree: true });

  // Fonts change text heights (and can add or remove a scrollbar), so whenever any
  // finish loading, everything is measured again
  // (ready can resolve after destroy(), which must not size anything again)
  let destroyed = false;
  const onFontsLoaded = () => {
    if (!destroyed) schedule(matching());
  };
  document.fonts?.ready.then(onFontsLoaded);
  document.fonts?.addEventListener?.("loadingdone", onFontsLoaded);

  const elements = matching();
  watch(elements);
  resize(elements);

  function destroy() {
    destroyed = true;
    resizeObserver.disconnect();
    mutationObserver.disconnect();
    document.removeEventListener("load", onLoad, true);
    document.removeEventListener("loadedmetadata", onLoad, true);
    window.removeEventListener("resize", onWindowResize);
    document.fonts?.removeEventListener?.("loadingdone", onFontsLoaded);
    if (frame) cancelAnimationFrame(frame);
    frame = null;
    pending.clear();
    for (const elem of sized.keys()) elem.style.height = "";
    sized.clear();
  }

  return { refresh, destroy };
}
