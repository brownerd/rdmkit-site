// The Element sheet layer: the few things on it that need a script. The drawing, the
// dialog, the gauges, and the roll call at the end, which looks for every element of the
// HTML standard in the page and crosses out the ones it doesn't find.
export default function elementSheet() {
  const page = document.getElementById("main-content")
  if (!page?.querySelector(".element-sheet__layer")) return

  page.querySelectorAll("[data-element-sheet-canvas]").forEach(draw)
  page.querySelectorAll("[data-element-sheet-gauges]").forEach(gauges)
  page.querySelectorAll("[data-element-sheet-index]").forEach(rollCall)

  page.addEventListener("click", ({target}) => {
    const id = target.closest("[data-element-sheet-dialog]")?.dataset.elementSheetDialog
    if (id) document.getElementById(id)?.showModal()
  })
}

// a triangle, as on the first rdmkit site, now with something to stand on
function draw(canvas) {
  const {width, height} = canvas
  const ink = canvas.getContext("2d")
  ink.fillStyle = "#151515"
  ink.fillRect(0, 0, width, height)
  ink.fillStyle = "#deddd9"
  for (let y = 40; y < height; y += 40) ink.fillRect(0, y - 1, width, 2)
  ink.fillStyle = "#f3a002"
  ink.beginPath()
  ink.moveTo(width / 2, 80)
  ink.lineTo(width / 2 + 277, height - 80)
  ink.lineTo(width / 2 - 277, height - 80)
  ink.fill()
}

function gauges(form) {
  const range = form.querySelector("input[type=range]")
  const output = form.querySelector("output")
  const meter = form.querySelector("meter")
  const progress = form.querySelector("progress")
  const verdict = form.querySelector("[data-element-sheet-verdict]")

  range.addEventListener("input", () => {
    const cpl = range.valueAsNumber
    output.value = cpl
    meter.value = cpl
    verdict.textContent = cpl < 45 ? "a bit short" : cpl > 75 ? "a bit long" : "just right"
  })

  const scrolled = () => {
    const {scrollHeight, clientHeight, scrollTop} = document.documentElement
    progress.value = (100 * scrollTop) / (scrollHeight - clientHeight)
  }
  addEventListener("scroll", scrolled, {passive: true})
  scrolled()
}

function rollCall(index) {
  const items = [...index.querySelectorAll("[data-element]")]
  const missing = items.filter(item => !document.querySelector(item.dataset.element))
  for (const item of missing) item.dataset.missing = ""

  const count = index.parentElement.querySelector("[data-element-sheet-count]")
  count.textContent = `${items.length - missing.length} of ${items.length} are on this page.`
}
