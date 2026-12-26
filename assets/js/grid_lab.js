// The Grid lab layer: counts how many blocks of text miss the grid in each of its two
// copies of the same article, with rdmkit's checker, as this browser laid them out.
import bln from "../vendor/rdmkit/src/bln.js"

export default function gridLab() {
  const labs = document.querySelectorAll("[data-grid-lab]")
  if (labs.length === 0) return

  const measure = () => labs.forEach(count)

  document.fonts.ready.then(measure)
  document.fonts.addEventListener("loadingdone", measure)

  let frame = null
  addEventListener("resize", () => {
    cancelAnimationFrame(frame)
    frame = requestAnimationFrame(measure)
  })
}

function count(lab) {
  for (const page of lab.querySelectorAll("[data-grid-lab-page]")) {
    const root = shadow(page) ?? page
    const {checked, off} = bln({root, origin: page, mark: false}).check()

    for (const element of root.querySelectorAll("[data-off]")) element.removeAttribute("data-off")
    for (const {element} of off) element.setAttribute("data-off", "")

    const score = lab.querySelector(`[data-grid-lab-score="${page.dataset.gridLabPage}"]`)
    score.textContent = `${off.length} of ${checked} off the grid`
    score.dataset.state = off.length === 0 ? "on" : "off"
  }
}

// the "before" copy's own document. The browser makes it from the HTML; where the page was
// put together by a script instead (the editor's preview), it's made here
function shadow(page) {
  const template = page.querySelector(":scope > template[shadowrootmode]")
  if (page.shadowRoot || !template) return page.shadowRoot
  const root = page.attachShadow({mode: "open"})
  root.append(template.content.cloneNode(true))
  return root
}
