// rdmkit: the scripts. The CSS (rdmkit.css) does the typesetting on its own; these are
// the helpers around it.
//
//   rdm  keeps media whose height can't be known in CSS on the grid (.rdm-snap)
//   ndg  nudges text that can't be trimmed (table cells; everything in browsers
//        without text-box) onto the exact baselines
//   vrt  shows the grid:  ,,  above the page   ..  below it   /  or  Esc  close
//   bln  checks every text block's baselines against the grid
//   cpl  shows how many characters are selected (line length)
//   mzr  colours text at character counts (45/66/75): \\ to show or hide
//
//   import rdmkit from "./rdmkit.js";
//   rdmkit();                          // rdm on, plus the dev tools
//   rdmkit({ dev: false });            // only rdm and ndg, for production
//
// Web fonts change where every line falls, so when they finish loading (document.fonts.ready,
// and the fonts' loadingdone event for faces that load later, such as a bold first used
// further down the page), the grid is measured again: rdm, ndg and a showing vrt grid
// follow on their own, and bln's marks, if showing, are checked again after them.
//
// Returns the tools by name, plus refresh() (measure everything again now) and destroy().
// Each tool is also exported on its own.
import rdm from "./rdm.js";
import ndg from "./ndg.js";
import vrt from "./vrt.js";
import bln from "./bln.js";
import cpl from "./cpl.js";
import mzr from "./mzr.js";

export { rdm, ndg, vrt, bln, cpl, mzr };

export default function rdmkit(opts = {}) {
  const { dev = true, snap = ".rdm-snap, [data-rdm]", nudge = {}, grid = {}, check = {}, measure = {} } = opts;

  const tools = { rdm: rdm(snap), ndg: ndg(nudge) };

  if (dev) {
    tools.vrt = vrt(grid);
    tools.bln = bln(check);
    tools.cpl = cpl();
    tools.mzr = mzr(measure);
  }

  // Measure everything again: rdm's heights, ndg's offsets, and bln's marks if showing
  // (bln only checks when asked)
  function refresh() {
    tools.rdm.refresh();
    tools.ndg.refresh();
    if (tools.bln && document.querySelector("[data-bln]")) tools.bln.check();
  }

  // When fonts finish loading. rdm and ndg have their own listeners, added before this
  // one, so their frames run first and bln checks the page as they leave it.
  let frame = null;
  let destroyed = false;
  function onFontsLoaded() {
    if (destroyed || frame || !tools.bln) return;
    frame = requestAnimationFrame(() => {
      frame = null;
      if (!destroyed && document.querySelector("[data-bln]")) tools.bln.check();
    });
  }
  document.fonts?.ready.then(onFontsLoaded);
  document.fonts?.addEventListener?.("loadingdone", onFontsLoaded);

  const list = Object.values(tools);
  tools.refresh = refresh;
  tools.destroy = () => {
    destroyed = true;
    document.fonts?.removeEventListener?.("loadingdone", onFontsLoaded);
    if (frame) cancelAnimationFrame(frame);
    frame = null;
    for (const tool of list) tool.destroy?.();
  };

  return tools;
}
