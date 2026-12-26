// The Type lesson layer: each button fixes one thing (its name goes in the layer's
// data-done, and the CSS does the rest), and the bar counts, with rdmkit's checker, how
// many blocks of text are off the grid now.
import bln from "../vendor/rdmkit/src/bln.js"

// these two are rdmkit's own tools: press the page's button for them, so both agree
const TOOLS = {colors: "rdm-tool-measure", grid: "rdm-tool-grid"}

export default function typeLesson(tools) {
  for (const lesson of document.querySelectorAll("#main-content [data-type-lesson]")) start(lesson, tools)
}

function start(lesson, tools) {
  const body = lesson.querySelector("[data-type-lesson-body]")
  const score = lesson.querySelector("[data-type-lesson-score]")
  const all = lesson.querySelector("[data-type-lesson-all]")
  const buttons = [...lesson.querySelectorAll("[data-type-lesson-action]")]
  const faces = [...lesson.querySelectorAll("[data-type-lesson-face]")]
  const figures = [...lesson.querySelectorAll(".type-lesson__figure")]
  const pressed = button => button.getAttribute("aria-pressed") === "true"

  // the paragraph the Measure tool colors, at a phone's, a tablet's and a desktop's width
  const measured = lesson.querySelector('[data-type-lesson-text="colors"] p')
  if (measured) measured.dataset.mzr = "35/55/75"

  function count() {
    const {checked, off} = bln({root: body, mark: false}).check()
    score.textContent = off.length ? `${off.length} of ${checked} off the grid` : `All ${checked} on the grid`
    score.dataset.state = off.length ? "off" : "on"
  }

  function set(button, on) {
    const action = button.dataset.typeLessonAction
    button.setAttribute("aria-pressed", String(on))

    const tool = document.getElementById(TOOLS[action])
    if (tool && pressed(tool) !== on) tool.click()
    if (action === "snap") for (const figure of figures) figure.classList.toggle("rdm-snap", on)
  }

  function update() {
    const done = buttons.filter(pressed)
    lesson.dataset.done = done.map(button => button.dataset.typeLessonAction).join(" ")
    all.textContent = done.length === buttons.length ? "Break it again" : "Fix everything"
    tools.refresh()
    count()
  }

  // the page above changes height: keep what was pressed where it was on the screen
  function hold(element, change) {
    const before = element.getBoundingClientRect().top
    change()
    window.scrollBy({top: element.getBoundingClientRect().top - before, behavior: "instant"})
  }

  lesson.addEventListener("click", ({target}) => {
    const button = target.closest("button")
    if (!button) return

    if (button === all) {
      const on = !buttons.every(pressed)
      for (const each of buttons) set(each, on)
      update()
      window.scrollTo({top: 0, behavior: "instant"})
    } else if (button.dataset.typeLessonFace) {
      const change = () => hold(button, () => {
        lesson.dataset.face = button.dataset.typeLessonFace
        for (const face of faces) face.setAttribute("aria-pressed", String(face === button))
        update()
      })
      // load the face first: text that changed again when it arrived would move the page
      const family = getComputedStyle(button).fontFamily
      Promise.allSettled(["400", "700", "italic 400"].map(style => document.fonts.load(`${style} 1em ${family}`))).then(change)
    } else {
      hold(button, () => {
        set(button, !pressed(button))
        update()
      })
    }
  })

  let frame = null
  const recount = () => {
    cancelAnimationFrame(frame)
    frame = requestAnimationFrame(count)
  }
  document.fonts.ready.then(update)
  addEventListener("resize", recount)
  for (const image of lesson.querySelectorAll("img")) image.addEventListener("load", recount)
}
