// The Grid, Measure and Check buttons at the corner of every page. They do what rdmkit's
// keys do, and follow the keys too, so a pressed button always means the tool is showing.

// What bln leaves alone: its own list, and Layercaker's buttons and tabs. Their text is
// centered in a box two rows tall, so the box is on the grid and the text isn't meant to be.
// Gauges have no text to see, and a ruby reading sits above its line on purpose.
export const CONTROLS = [
  "[data-bln-skip], .btn, .badge, .kbd, .tab, .divider, [role=button]",
  ".sw-button, .sw-tools, .lc-ui-button, .lc-banner__button, .lc-image-carousel__button",
  ".lc-text-tabs__label, .lc-navbar__brand, .lc-rotator__word, .lc-ctl",
  "meter, progress, rt, dialog",
].join(", ")

export function pageTools(tools) {
  const bar = document.getElementById("rdm-tools")
  if (!bar) return

  const button = name => bar.querySelector(`[data-rdm-tool="${name}"]`)
  const press = (name, on) => button(name).setAttribute("aria-pressed", String(on))
  const pressed = name => button(name).getAttribute("aria-pressed") === "true"
  const gridShows = () => document.querySelector(".vrt__box, [data-vrt]") !== null
  const label = button("check").querySelector("[data-rdm-tool-label]")

  const actions = {
    grid() {
      gridShows() ? tools.vrt.closeGrid() : tools.vrt.aboveGrid()
      press("grid", gridShows())
    },
    measure() {
      tools.mzr.toggle()
      press("measure", !pressed("measure"))
    },
    check() {
      if (pressed("check")) {
        tools.bln.clear()
        label.textContent = "Check"
        press("check", false)
        return
      }
      const {checked, off} = tools.bln.check()
      label.textContent = `${off.length} of ${checked} off`
      press("check", true)
    },
  }

  bar.addEventListener("click", ({target}) => {
    const name = target.closest("[data-rdm-tool]")?.dataset.rdmTool
    if (name) actions[name]()
  })

  // the keys: rdmkit's own listeners run first, then the buttons catch up
  let last = ""
  document.addEventListener("keydown", e => {
    if (e.repeat || e.metaKey || e.ctrlKey || e.altKey) return
    if (e.target.closest?.("input, textarea, select, [contenteditable]")) return
    press("grid", gridShows())
    if (e.key === "\\" && last === "\\") {
      press("measure", !pressed("measure"))
      last = ""
    } else last = e.key
  })
}
