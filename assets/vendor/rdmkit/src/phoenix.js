// rdmkit for Phoenix LiveView.
//
// LiveView patches the page in place. rdm and ndg already notice new elements, but a patch
// can also change text without adding any, or take away the inline heights and offsets
// they set (the server's HTML doesn't have them). So after every patch they measure again,
// before the browser paints, so nothing jumps.
//
//   // assets/js/app.js
//   import { Socket } from "phoenix";
//   import { LiveSocket } from "phoenix_live_view";
//   import rdmkitLive from "@brownerd/rdmkit/phoenix";
//
//   const rdmkit = rdmkitLive({ dev: false });      // the same options as rdmkit()
//
//   const liveSocket = new LiveSocket("/live", Socket, {
//     params: { _csrf_token: csrfToken },
//     dom: rdmkit.dom(),                            // or rdmkit.dom({ ...your own callbacks })
//   });
//
// That covers every patch, including mounts and live navigation. If you can't change the
// LiveSocket's dom option, use the hook instead, on an element around the content:
//
//   hooks: { Rdmkit: rdmkit.Hook }
//   id="content" phx-hook="Rdmkit"                  (on your main element)
//
// The hook re-measures when that element mounts or is updated (which LiveView only
// reports for patches that change the element itself, so dom() is the surer route).
//
// Web fonts: rdmkit() already measures again when fonts finish loading. A patch can also
// start a font loading (text in a face the page hadn't used yet); then the grid is measured
// right after the patch and again once that font is in.
//
// Returns { tools, dom, Hook, refresh, destroy }. tools is what rdmkit() returns
// (rdm, ndg, and vrt, bln, cpl, mzr with dev on). The grid tools start once, for the whole
// page, and stay across live navigation: the body they watch isn't replaced.
import rdmkit from "./rdmkit.js";

export default function rdmkitLive(opts = {}) {
  const tools = rdmkit(opts);

  let destroyed = false;
  let waiting = false;

  // Measure again now, and once more when the fonts finish if the patch set any loading
  // (text in a face the page hadn't used yet, such as a bold or an italic)
  function refresh() {
    if (destroyed) return;
    tools.refresh();
    if (!waiting && document.fonts?.status === "loading") {
      waiting = true;
      document.fonts.ready.then(() => {
        waiting = false;
        if (!destroyed) tools.refresh();
      });
    }
  }

  function destroy() {
    destroyed = true;
    tools.destroy();
  }

  // LiveSocket dom callbacks, with yours (if any) run first
  function dom(callbacks = {}) {
    return {
      ...callbacks,
      onPatchEnd(container) {
        callbacks.onPatchEnd?.(container);
        refresh();
      }
    };
  }

  const Hook = {
    mounted() {
      refresh();
    },
    updated() {
      refresh();
    }
  };

  return { tools, dom, Hook, refresh, destroy };
}

export { rdmkitLive };
