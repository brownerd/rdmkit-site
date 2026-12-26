// CPL (characters per line): select some text and a small box above the selection shows
// how many characters it is. Selection is highlighted in the box's colors.
//
// Options: { delay } - ms to wait after the selection stops changing (default 300).
// Returns { destroy }, which removes the box, its styles and its listeners.
export default function cpl(opts = {}) {
  const { delay = 300 } = opts;

  const box = document.createElement("div");
  box.className = "cpl__box";
  box.setAttribute("aria-hidden", "true");
  document.body.appendChild(box);

  // The styles are shared, so they're only added once, however many times cpl() is called
  let style = document.getElementById("cpl-styles");
  if (!style) {
    style = document.createElement("style");
    style.id = "cpl-styles";
    style.textContent = `
      .cpl__box {
        position: fixed;
        top: 0;
        left: 0;
        z-index: 1001;
        margin: 0;
        padding: 10px 20px;
        background-color: black;
        color: #0f0;
        font: bold 20px "Trebuchet MS", sans-serif;
        pointer-events: none;
        opacity: 0;
        transition: opacity 0.05s ease-in;
      }

      .cpl__box--visible {
        opacity: 1;
      }

      ::selection {
        background-color: #0f0;
        color: black;
      }
    `;
    document.head.appendChild(style);
  }

  // The selected text's length and where it is on screen, or null when nothing's selected.
  // Inputs and textareas keep their selection to themselves, so they're read directly.
  function measure() {
    const field = document.activeElement;

    if (field?.matches?.("input, textarea") && field.selectionStart !== field.selectionEnd) {
      const text = field.value.slice(field.selectionStart, field.selectionEnd);
      return { length: [...text].length, rect: field.getBoundingClientRect() };
    }

    const selection = window.getSelection();
    if (!selection || selection.rangeCount === 0 || selection.isCollapsed) return null;

    const text = selection.toString();
    if (text.length === 0) return null;

    // Counted by character, so an emoji or accented letter counts once
    return { length: [...text].length, rect: selection.getRangeAt(0).getBoundingClientRect() };
  }

  function update() {
    const measured = measure();

    if (!measured) {
      box.classList.remove("cpl__box--visible");
      return;
    }

    const { length, rect } = measured;
    box.textContent = `CPL: ${length}`;

    // Above the start of the selection, kept on screen
    const top = Math.max(0, rect.top - box.offsetHeight);
    const left = Math.min(Math.max(0, rect.left), window.innerWidth - box.offsetWidth);
    box.style.transform = `translate(${left}px, ${top}px)`;
    box.classList.add("cpl__box--visible");
  }

  // Once the selection stops changing
  let timeout = null;
  function onSelectionChange() {
    clearTimeout(timeout);
    timeout = setTimeout(update, delay);
  }

  // Scrolling (the page or any panel) moves the selection, so the box follows it while
  // shown, at most once a frame
  let frame = null;
  function onScroll() {
    if (frame || !box.classList.contains("cpl__box--visible")) return;
    frame = requestAnimationFrame(() => {
      frame = null;
      update();
    });
  }

  document.addEventListener("selectionchange", onSelectionChange);
  document.addEventListener("scroll", onScroll, { capture: true, passive: true });
  window.addEventListener("resize", onScroll, { passive: true });

  function destroy() {
    clearTimeout(timeout);
    if (frame) cancelAnimationFrame(frame);
    document.removeEventListener("selectionchange", onSelectionChange);
    document.removeEventListener("scroll", onScroll, { capture: true });
    window.removeEventListener("resize", onScroll);
    box.remove();
    style.remove();
  }

  return { destroy };
}
