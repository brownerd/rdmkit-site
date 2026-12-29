// BLN (baseline): checks that text sits on the baseline grid. Every block that holds
// text has its first and last baseline measured, and any that are off the grid are
// outlined, with how far off they are in a data-bln attribute (and its title).
//
//   const { check, clear, destroy } = bln();
//   check();   // { unit, baseline, checked, off: [{ element, first, last }] }
//
// A baseline is measured with an empty inline-block placed next to the text: an empty
// inline-block's bottom edge is its baseline, and it sits on the line's baseline.
//
// Options:
//   root       where to look (default document.body)
//   origin     the element the grid starts at (default: the top of the document)
//   tolerance  px a baseline may be off and still count as on the grid (default 0.5)
//   mark       outline elements that are off (default true)
//   skip       a selector for things to leave alone (default: [data-bln-skip], and
//              daisyUI's buttons, badges, kbds, tabs and dividers)
//
// Text in a box with CSS zoom is checked against rows that start at the top of that box
// (or at the origin, if that's in the box too), and is measured in the box's own px.
//
// Loose headings (data-rdm-headings="loose") are checked by their last baseline only:
// the lines above it are meant to be off the grid.
//
// Inside fields, buttons and media nothing is checked: their text is centred in a box
// that is on the grid, not on a baseline.
import { isLoose } from "./headings.js";
import { gridOf, gridTop, ownHeight } from "./zoom.js";

export default function bln(opts = {}) {
  const {
    root = document.body,
    origin = null,
    tolerance = 0.5,
    mark = true,
    skip = "[data-bln-skip], .btn, .badge, .kbd, .tab, .divider, [role=button]"
  } = opts;

  const IGNORE = "script, style, template, noscript, button, select, option, textarea, input, svg, canvas, iframe, video, img, math";
  const marked = new Set();

  function px(css) {
    const probe = document.createElement("div");
    probe.style.cssText = `position:absolute;visibility:hidden;height:${css};`;
    document.body.appendChild(probe);
    const height = ownHeight(probe);
    probe.remove();
    return height;
  }

  // An element whose own lines start here: a block box with inline-level content
  function holdsText(elem) {
    if (elem.closest(skip) || elem.closest(IGNORE)) return false;
    const style = getComputedStyle(elem);
    if (style.display === "none" || style.display.startsWith("inline") || style.display === "contents") return false;
    if (elem.getClientRects().length === 0) return false;
    return inlineChildren(elem).length > 0;
  }

  function isInline(node) {
    if (node.nodeType === Node.TEXT_NODE) return node.textContent.trim().length > 0;
    if (node.nodeType !== Node.ELEMENT_NODE) return false;
    if (node.matches(IGNORE)) return false;
    const style = getComputedStyle(node);
    return style.display === "inline" && style.position !== "absolute" && style.position !== "fixed";
  }

  function inlineChildren(elem) {
    return [...elem.childNodes].filter(isInline);
  }

  function makeProbe() {
    const probe = document.createElement("span");
    probe.setAttribute("aria-hidden", "true");
    probe.style.cssText =
      "display:inline-block;width:0;height:0;margin:0;padding:0;border:0;vertical-align:baseline;";
    return probe;
  }

  function check() {
    clear();
    const unit = parseFloat(getComputedStyle(document.documentElement).lineHeight) || px("1lh");
    const baseline = px("var(--rdm-baseline, calc(0.5rlh + 0.5rcap))");
    const topOf = (grid) =>
      origin && (!grid.zoomed || grid.box.contains(origin)) ? origin.getBoundingClientRect().top : gridTop(grid);

    const elements = [...root.querySelectorAll("*")].filter(holdsText);

    // Put every probe in first, then measure, so the page lays out once
    const probes = elements.map((element) => {
      const inline = inlineChildren(element);
      const first = makeProbe();
      const last = makeProbe();
      element.insertBefore(first, inline[0]);
      inline[inline.length - 1].after(last);
      return { element, first, last };
    });

    // How far a baseline is from the nearest grid baseline, signed
    const distance = (probe) => {
      const grid = gridOf(probe.parentElement);
      const y = (probe.getBoundingClientRect().bottom - topOf(grid)) / grid.zoom - baseline;
      const off = ((y % unit) + unit) % unit;
      return off > unit / 2 ? off - unit : off;
    };

    const results = probes.map(({ element, first, last }) => ({
      element,
      first: distance(first),
      last: distance(last)
    }));

    for (const { first, last } of probes) {
      first.remove();
      last.remove();
    }

    const off = results.filter(
      ({ element, first, last }) => Math.abs(last) > tolerance || (Math.abs(first) > tolerance && !isLoose(element))
    );

    if (mark) {
      for (const { element, first, last } of off) {
        const label = `${round(first)}px / ${round(last)}px`;
        element.dataset.bln = label;
        element.dataset.blnTitle = element.title;
        element.title = `bln: first baseline ${round(first)}px, last ${round(last)}px off the grid`;
        marked.add(element);
      }
      addStyles();
    }

    return { unit, baseline, checked: results.length, off, results };
  }

  const round = (n) => Math.round(n * 10) / 10;

  function addStyles() {
    if (document.getElementById("bln-styles")) return;
    const style = document.createElement("style");
    style.id = "bln-styles";
    style.textContent = `
      [data-bln] {
        outline: 2px dashed hsl(350deg 100% 50%);
        outline-offset: 2px;
      }
    `;
    document.head.appendChild(style);
  }

  function clear() {
    for (const element of marked) {
      delete element.dataset.bln;
      if (element.dataset.blnTitle) element.title = element.dataset.blnTitle;
      else element.removeAttribute("title");
      delete element.dataset.blnTitle;
    }
    marked.clear();
  }

  function destroy() {
    clear();
    document.getElementById("bln-styles")?.remove();
  }

  return { check, clear, destroy };
}
