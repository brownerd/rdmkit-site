// If you want to use Phoenix channels, run `mix help phx.gen.channel`
// to get started and then uncomment the line below.
// import "./user_socket.js"

// You can include dependencies in two ways.
//
// The simplest option is to put them in assets/vendor and
// import them using relative paths:
//
//     import "../vendor/some-package.js"
//
// Alternatively, you can `npm install some-package --prefix assets` and import
// them using a path starting with the package name:
//
//     import "some-package"
//
// If you have dependencies that try to import CSS, esbuild will generate a separate `app.css` file.
// To load it, simply add a second `<link>` to your `root.html.heex` file.

// Include phoenix_html to handle method=PUT/DELETE in forms and buttons.
import "phoenix_html"
// Establish Phoenix Socket and LiveView configuration.
import {Socket} from "phoenix"
import {LiveSocket} from "phoenix_live_view"
import {hooks as colocatedHooks} from "phoenix-colocated/rdmkit"
import "phoenix-colocated/layercaker/public.js"
import topbar from "../vendor/topbar"
import rdmkitLive from "../vendor/rdmkit/src/phoenix.js"
import {CONTROLS, pageTools} from "./page_tools"
import gridLab from "./grid_lab"
import typeLesson from "./type_lesson"
import elementSheet from "./element_sheet"

const csrfToken = document.querySelector("meta[name='csrf-token']").getAttribute("content")
// the Layercaker admin's hooks (drag-to-reorder layers, resizable editor): only
// in development, where layercaker_admin is a dependency
const hooks = {...colocatedHooks}
const adminReady =
  process.env.NODE_ENV !== "production"
    ? import("phoenix-colocated/layercaker_admin").then((m) => Object.assign(hooks, m.hooks))
    : Promise.resolve()

// rdmkit: the vertical grid, measured again after every LiveView patch. Its dev tools
// (",," shows the grid, "/" closes it) are on in production too: this is rdmkit's own site,
// and trying them on it is the point.
const rdmkit = rdmkitLive({
  dev: true,
  grid: {
    target: "#entry-preview .lc-site, #settings-preview .lc-site, body:not(:has(#settings-preview)) .lc-shell",
    aboveColor: "#b83547",
    belowColor: "#b83547",
  },
  check: {skip: CONTROLS},
})
pageTools(rdmkit.tools)
gridLab()
typeLesson(rdmkit.tools)
elementSheet()

const liveSocket = new LiveSocket("/live", Socket, {
  longPollFallbackMs: 2500,
  params: {_csrf_token: csrfToken},
  dom: rdmkit.dom(),
  hooks,
})

// Show progress bar on live navigation and form submits
topbar.config({barColors: {0: "#f3a002"}, shadowColor: "rgba(0, 0, 0, .3)"})
window.addEventListener("phx:page-loading-start", _info => topbar.show(300))
window.addEventListener("phx:page-loading-stop", _info => topbar.hide())

// the grid is drawn in one page's element, so it closes on the way to another page
window.addEventListener("phx:page-loading-start", ({detail}) => {
  if (detail?.kind === "redirect") rdmkit.tools.vrt.closeGrid()
})

// connect if there are any LiveViews on the page
adminReady.then(() => liveSocket.connect())

// expose liveSocket on window for web console debug logs and latency simulation:
// >> liveSocket.enableDebug()
// >> liveSocket.enableLatencySim(1000)  // enabled for duration of browser session
// >> liveSocket.disableLatencySim()
window.liveSocket = liveSocket

// The lines below enable quality of life phoenix_live_reload
// development features:
//
//     1. stream server logs to the browser console
//     2. click on elements to jump to their definitions in your code editor
//
if (process.env.NODE_ENV === "development") {
  window.addEventListener("phx:live_reload:attached", ({detail: reloader}) => {
    // Enable server log streaming to client.
    // Disable with reloader.disableServerLogs()
    reloader.enableServerLogs()

    // Open configured PLUG_EDITOR at file:line of the clicked element's HEEx component
    //
    //   * click with "c" key pressed to open at caller location
    //   * click with "d" key pressed to open at function component definition location
    let keyDown
    window.addEventListener("keydown", e => keyDown = e.key)
    window.addEventListener("keyup", _e => keyDown = null)
    window.addEventListener("click", e => {
      if(keyDown === "c"){
        e.preventDefault()
        e.stopImmediatePropagation()
        reloader.openEditorAtCaller(e.target)
      } else if(keyDown === "d"){
        e.preventDefault()
        e.stopImmediatePropagation()
        reloader.openEditorAtDef(e.target)
      }
    }, true)

    window.liveReloader = reloader
  })
}
