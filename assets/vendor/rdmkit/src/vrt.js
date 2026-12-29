// A baseline grid over (or under) the page: one div whose background repeats a 1px line
// every line-height, from the top of the document, or from the top of the element named
// by `target` (a selector or an element), for a page that scrolls inside a box: the grid
// is inside the box, so it scrolls with the content, and uses the box's line height.
// While it shows it follows the page: size changes, re-renders, and web fonts loading.
//
// Keys (as keyCodes, comma-separated for a sequence):
//   ,,  (188,188) grid above the page
//   ..  (190,190) grid below the page
//   /   (191)     close it
//   Esc           close it too (unless { escape: false })
// ,, and .. also switch layers while a grid is showing. Typing in a field, shortcuts
// (Cmd/Ctrl/Alt + key) and held-down keys don't trigger them.
//
// Options: belowColor, aboveColor, aboveKey, belowKey, closeKey, escape, target, and
//   baseline  draw each row's baseline too (default true): a strong line where the
//             baselines should sit, from rdmkit's --rdm-baseline (caps centred in the
//             row), with the row boundaries drawn faintly. false draws rows only.
//
// Returns { aboveGrid, belowGrid, closeGrid, destroy }; destroy() closes the grid and
// stops listening for the keys.
export default function vrt(opts) {
  const defaults = {
    belowColor: "hsla(300deg,100%,50%, 1)",
    aboveColor: "hsla(200deg,100%,50%, 1)",
    aboveKey: "188,188",
    belowKey: "190,190",
    closeKey: "191",
    escape: true,
    baseline: true
  };
  const options = Object.assign({ target: null }, defaults, opts);

  // The element the grid goes in: the target, or the body (measured by the document).
  // Resolved each time the grid shows, so a target added after load is found.
  const findTarget = () =>
    typeof options.target === "string" ? document.querySelector(options.target) : options.target;
  let host = null;
  let hostStyles = null;

  const vrtBox = document.createElement("div");
  vrtBox.className = "vrt__box";
  vrtBox.setAttribute("aria-hidden", "true");

  // "188,188" -> [188, 188]
  const sequence = (keys) => String(keys).split(",").map(Number);
  const aboveKeys = sequence(options.aboveKey);
  const belowKeys = sequence(options.belowKey);
  const closeKeys = sequence(options.closeKey);

  // The last few keys pressed, enough to match the longest sequence
  const sequenceLength = Math.max(aboveKeys.length, belowKeys.length, closeKeys.length);
  let keys = [];
  let layer = null;
  let inHost = false;
  let resizeObserved = false;

  // Whether the keys pressed end with the whole sequence (so "88" doesn't match "188")
  const pressed = (sequence) =>
    keys.length >= sequence.length &&
    sequence.every((key, i) => keys[keys.length - sequence.length + i] === key);

  // While showing, follow the page's size and line height (e.g. content loading, or a
  // resize changing a responsive line height). Batched to one update per frame.
  let frame = null;
  const resizeObserver = new ResizeObserver(() => {
    if (frame) return;
    frame = requestAnimationFrame(() => {
      frame = null;
      fit();
    });
  });

  // Content added inside the target changes its scroll height without resizing the box
  // A framework that re-renders the target (LiveView) removes the box and resets the
  // styles set on the target, so put them back whenever that happens.
  const mutationObserver = new MutationObserver(() => {
    if (!host) return;
    // (a re-render can replace the target itself)
    if (!host.isConnected) {
      const found = findTarget();
      if (!found) return;
      host = found;
      resizeObserver.observe(host);
      observeHost();
    }
    if (inHost && host.dataset.vrt !== layer) prepareHost();
    if (frame) return;
    frame = requestAnimationFrame(() => {
      frame = null;
      fit();
    });
  });

  // The target is the box the grid is positioned against; its own stacking context
  // lets the grid sit behind the content (-1000) without going behind the target's
  // background.
  function prepareHost() {
    if (getComputedStyle(host).position === "static") host.style.position = "relative";
    host.style.isolation = "isolate";
    // the grid is the target's ::after (see the styles), not an element added to it: a
    // framework that patches the target (LiveView) would move or duplicate an added element
    host.dataset.vrt = layer;
  }

  function observeHost() {
    mutationObserver.observe(host, { childList: true, subtree: true });
    mutationObserver.observe(host.parentNode, { childList: true });
    mutationObserver.observe(host, { attributes: true, attributeFilter: ["data-vrt", "style"] });
  }

  // An element's height in its own px, fractions included. getBoundingClientRect() is in
  // screen px, so inside a zoomed or scaled target it would have the zoom in it already,
  // and the grid (drawn inside the target) would be zoomed twice.
  const ownHeight = (elem) => parseFloat(getComputedStyle(elem).height);

  // The root's line height in px. "normal" has no fixed value, so it's measured.
  function baselineUnit() {
    const lineHeight = parseFloat(getComputedStyle(host || document.documentElement).lineHeight);
    if (!Number.isNaN(lineHeight)) return lineHeight;

    const probe = document.createElement("div");
    probe.textContent = "x";
    probe.style.cssText = "position:absolute;visibility:hidden;";
    (host || document.documentElement).appendChild(probe);
    const height = ownHeight(probe);
    probe.remove();
    return height;
  }

  // Where the baseline sits in each row, in px: rdmkit's --rdm-baseline, or caps
  // centred in the row when that isn't set
  function baselineOffset() {
    const probe = document.createElement("div");
    probe.style.cssText =
      "position:absolute;visibility:hidden;height:var(--rdm-baseline, calc(0.5rlh + 0.5rcap));";
    (host || document.body).appendChild(probe);
    const height = ownHeight(probe);
    probe.remove();
    return height;
  }

  // Rows as a faint line at the bottom of each band, baselines as a strong line
  function gridImage(unit) {
    const color = layer === "above" ? options.aboveColor : options.belowColor;
    const rows = `linear-gradient(to bottom, transparent calc(100% - 1px), ${color} calc(100% - 1px))`;
    if (!options.baseline) return rows;
    const at = Math.round(baselineOffset() % unit);
    const faint = `color-mix(in srgb, ${color} 25%, transparent)`;
    const baseline = `linear-gradient(to bottom, transparent ${at}px, ${color} ${at}px, ${color} ${at + 1}px, transparent ${at + 1}px)`;
    return `${baseline}, linear-gradient(to bottom, transparent calc(100% - 1px), ${faint} calc(100% - 1px))`;
  }

  // The grid's height and line spacing, from the page as it is now. The box is taken out
  // of the page while measuring, so it doesn't count towards the page's height.
  function fit() {
    const unit = baselineUnit();
    vrtBox.style.backgroundImage = gridImage(unit);
    if (inHost) {
      host.style.setProperty("--vrt-height", "0px");
      host.style.setProperty("--vrt-height", `${host.scrollHeight}px`);
      host.style.setProperty("--vrt-unit", `${unit}px`);
      host.style.setProperty("--vrt-image", vrtBox.style.backgroundImage);
      host.style.setProperty("--vrt-z", vrtBox.style.zIndex);
      // our own changes aren't a reason to fit again
      mutationObserver.takeRecords();
      return;
    }
    vrtBox.style.height = "0";
    vrtBox.style.height = `${document.documentElement.scrollHeight}px`;
    vrtBox.style.backgroundSize = `100% ${unit}px`;
  }

  function show(newLayer) {
    vrtBox.style.zIndex = newLayer === "above" ? 1000 : -1000;
    vrtBox.dataset.layer = newLayer;

    layer = newLayer;
    if (!resizeObserved) {
      host = findTarget();
      inHost = Boolean(host);
      resizeObserved = true;
      if (host) {
        hostStyles = { position: host.style.position, isolation: host.style.isolation };
        prepareHost();
        resizeObserver.observe(host);
        // the content inside can grow (images, embeds) without the box resizing
        observeHost();
      } else {
        document.body.appendChild(vrtBox);
        resizeObserver.observe(document.documentElement);
        resizeObserver.observe(document.body);
      }
    }

    if (inHost) prepareHost();
    fit();
    keys = [];
  }

  function aboveGrid() {
    show("above");
  }

  function belowGrid() {
    show("below");
  }

  function closeGrid() {
    resizeObserver.disconnect();
    mutationObserver.disconnect();
    if (host && hostStyles) {
      host.style.position = hostStyles.position;
      host.style.isolation = hostStyles.isolation;
      for (const name of ["height", "unit", "image", "z"]) host.style.removeProperty(`--vrt-${name}`);
      delete host.dataset.vrt;
    }
    inHost = false;
    resizeObserved = false;
    host = null;
    hostStyles = null;
    if (frame) cancelAnimationFrame(frame);
    frame = null;
    vrtBox.remove();
    keys = [];
    layer = null;
  }

  function typing(target) {
    return target.closest?.("input, textarea, select, [contenteditable]") != null;
  }

  function onKeydown(e) {
    if (e.repeat || e.metaKey || e.ctrlKey || e.altKey || typing(e.target)) return;

    keys = [...keys, e.keyCode].slice(-sequenceLength);

    if (layer !== "above" && pressed(aboveKeys)) {
      aboveGrid();
    } else if (layer !== "below" && pressed(belowKeys)) {
      belowGrid();
    } else if (layer && (pressed(closeKeys) || (options.escape && e.key === "Escape"))) {
      closeGrid();
    }
  }

  document.addEventListener("keydown", onKeydown);

  // Web fonts finishing loading can move the baseline line (it's in cap heights) and,
  // with a "normal" line height, the rows, without the page changing size
  function onFontsLoaded() {
    if (!layer || frame) return;
    frame = requestAnimationFrame(() => {
      frame = null;
      if (layer) fit();
    });
  }
  document.fonts?.ready.then(onFontsLoaded);
  document.fonts?.addEventListener?.("loadingdone", onFontsLoaded);

  function destroy() {
    closeGrid();
    document.removeEventListener("keydown", onKeydown);
    document.fonts?.removeEventListener?.("loadingdone", onFontsLoaded);
  }

  // The styles are shared, so they're only added once, however many times vrt() is called
  if (!document.getElementById("vrt-styles")) {
    const style = document.createElement("style");
    style.id = "vrt-styles";
    style.textContent = `
      [data-vrt]::after {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: var(--vrt-height);
        z-index: var(--vrt-z);
        pointer-events: none;
        background-repeat: repeat-y;
        background-image: var(--vrt-image);
        background-size: 100% var(--vrt-unit);
      }
      .vrt__box {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        pointer-events: none;
        background-repeat: repeat-y;
      }
    `;
    document.head.appendChild(style);
  }

  return { aboveGrid, belowGrid, closeGrid, destroy };
}
