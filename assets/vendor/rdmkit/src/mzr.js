// MZR (measure): colors the text of an element in segments at the given character counts,
// to see where a line length falls, e.g. 45/66/75 colors characters 0-45, 45-66, 66-75
// and the rest in different hues.
//
// Hidden until you press \\ (backslash twice); \\ again hides it.
//
// The colors are CSS highlights (the Custom Highlight API: Chrome 105+, Safari 17.2+,
// Firefox 140+), painted over the text without changing the page, so the paragraph
// keeps its exact line breaks: the measure you see is the real one. Characters are
// counted as a reader sees them: a run of spaces and line breaks in the HTML is one.
//
// What gets colored:
//   - every element with data-mzr="45/66/75" (its own break points), and
//   - `target`: a selector or an element, or by default the first paragraph with more
//     characters than the last break point, so every segment shows.
//
// Options:
//   breaks   break points for `target` (default "45/66/75")
//   target   a selector or element (default: the first paragraph long enough)
//   key      keyCodes to toggle, comma-separated for a sequence (default "220,220": \\)
//   visible  start shown (default false)
//
// Typing in a field, shortcuts (Cmd/Ctrl/Alt + key) and held-down keys don't toggle it.
// Elements LiveView adds or re-renders are colored while it's shown.
// Returns { show, hide, toggle, destroy }; destroy() hides it and stops listening.
export default function mzr(opts = {}) {
  const { breaks = "45/66/75", target = null, key = "220,220", visible = false } = opts;

  let shown = false;

  // "45/66/75" -> [45, 66, 75]: whole numbers only, in order, without repeats
  function breakPoints(value) {
    const numbers = String(value)
      .split("/")
      .map((n) => Number.parseInt(n, 10))
      .filter((n) => Number.isInteger(n) && n > 0);

    return [...new Set(numbers)].sort((a, b) => a - b);
  }

  // The characters a reader sees, in order, each with the text node and offset it's
  // at. Runs of spaces, tabs and newlines in the HTML show as one space (and none at
  // the start), so they count once: counting textContent would count the source's
  // line breaks and indentation too. Counted by character, so an emoji counts once.
  function visibleChars(elem) {
    const chars = [];
    const walker = document.createTreeWalker(elem, NodeFilter.SHOW_TEXT, {
      acceptNode: (node) =>
        node.parentElement.closest("script, style, template") ? NodeFilter.FILTER_REJECT : NodeFilter.FILTER_ACCEPT
    });
    let space = true;
    for (let node = walker.nextNode(); node; node = walker.nextNode()) {
      let offset = 0;
      for (const char of node.data) {
        const isSpace = /\s/.test(char);
        if (!(isSpace && space)) chars.push({ node, offset });
        space = isSpace;
        offset += char.length;
      }
    }
    // A trailing space isn't shown either
    while (chars.length && /\s/.test(chars.at(-1).node.data[chars.at(-1).offset])) chars.pop();
    return chars;
  }

  const length = (elem) => visibleChars(elem).length;

  // The target: the one asked for, or the first paragraph longer than the last break
  function findTarget() {
    if (target) return typeof target === "string" ? document.querySelector(target) : target;
    const last = breakPoints(breaks).at(-1) ?? 0;
    const paragraphs = [...document.querySelectorAll(".rdm p, p")];
    return paragraphs.find((p) => p.getClientRects().length > 0 && length(p) > last) ?? null;
  }

  function elements() {
    const found = new Map();
    const main = findTarget();
    if (main) found.set(main, main.dataset.mzr || breaks);
    for (const elem of document.querySelectorAll("[data-mzr]")) found.set(elem, elem.dataset.mzr);
    return found;
  }

  // The segments as ranges over the text where it is: nothing in the page is changed
  function segments(elem, value) {
    const chars = visibleChars(elem);
    const bounds = [0, ...breakPoints(value).filter((n) => n < chars.length), chars.length];
    return bounds.slice(1).map((end, i) => {
      const range = new Range();
      const first = chars[bounds[i]];
      const last = chars[end - 1];
      range.setStart(first.node, first.offset);
      range.setEnd(last.node, last.offset + last.node.data.slice(last.offset).match(/^./su)[0].length);
      return range;
    });
  }

  const hue = (index, count) => `hsl(${((index + 1) / count) * 360 + 240}, 100%, 50%)`;

  // Colored with the CSS Custom Highlight API: highlights paint over the text without
  // touching the DOM, so nothing moves or reflows. One highlight per segment position.
  const supported = typeof Highlight === "function" && "highlights" in CSS;
  const style = document.createElement("style");
  style.id = "mzr-styles";
  let names = [];

  function colorAll() {
    if (!supported) return;
    const groups = [];
    for (const [elem, value] of elements()) {
      segments(elem, value).forEach((range, i, all) => {
        groups[i] ??= { ranges: [], count: all.length };
        groups[i].ranges.push(range);
      });
    }
    clear();
    names = groups.map((group, i) => {
      const name = `mzr-${i}`;
      CSS.highlights.set(name, new Highlight(...group.ranges));
      return name;
    });
    style.textContent = groups
      .map((group, i) => `::highlight(mzr-${i}) { background-color: ${hue(i, group.count)}; color: black; }`)
      .join("\n");
    if (!style.isConnected) document.head.appendChild(style);
  }

  function clear() {
    for (const name of names) CSS.highlights.delete(name);
    names = [];
  }

  // While shown, follow the text as it changes (LiveView), batched to once a frame
  let frame = null;
  const observer = new MutationObserver(() => {
    if (!shown || frame) return;
    frame = requestAnimationFrame(() => {
      frame = null;
      colorAll();
    });
  });

  function show() {
    shown = true;
    colorAll();
    observer.observe(document.body, {
      subtree: true,
      childList: true,
      characterData: true,
      attributes: true,
      attributeFilter: ["data-mzr"]
    });
  }

  function hide() {
    shown = false;
    observer.disconnect();
    if (frame) cancelAnimationFrame(frame);
    frame = null;
    if (supported) clear();
    style.remove();
  }

  function toggle() {
    if (shown) hide();
    else show();
  }

  // Key sequence, the same way vrt does it
  const keys = String(key).split(",").map(Number);
  let pressed = [];

  function typing(elem) {
    return elem.closest?.("input, textarea, select, [contenteditable]") != null;
  }

  function onKeydown(e) {
    if (e.repeat || e.metaKey || e.ctrlKey || e.altKey || typing(e.target)) return;
    pressed = [...pressed, e.keyCode].slice(-keys.length);
    if (pressed.length === keys.length && keys.every((k, i) => pressed[i] === k)) {
      pressed = [];
      toggle();
    }
  }

  document.addEventListener("keydown", onKeydown);

  if (visible) show();

  function destroy() {
    hide();
    document.removeEventListener("keydown", onKeydown);
  }

  return { show, hide, toggle, destroy };
}
