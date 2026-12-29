// Measuring inside CSS zoom. getBoundingClientRect() gives screen px, with every zoom
// around the element in it, but styles, line heights and the grid are in the element's
// own px, so the two can't be mixed. (Browsers without currentCSSZoom are older than
// that rule and measure in own px already, so there everything counts as not zoomed.)

const zoomOf = (elem) => elem.currentCSSZoom ?? 1;

// An element's height in its own px, padding and border included, with fractions
// (offsetHeight rounds them)
export function ownHeight(elem) {
  return elem.getBoundingClientRect().height / zoomOf(elem);
}

// The grid an element is on: how much it's zoomed, and the box its rows start at the top
// of. That's the zoomed box it's in, whose rows are a different size from those outside,
// or the document (<html>) when there isn't one.
export function gridOf(elem) {
  const zoom = zoomOf(elem);
  let box = elem;
  while (box.parentElement && zoomOf(box.parentElement) === zoom) box = box.parentElement;
  return { zoom, box, zoomed: box !== document.documentElement };
}

// Where a grid starts, in screen px from the top of the window
export function gridTop({ zoom, box, zoomed }) {
  if (!zoomed) return -scrollY;
  return box.getBoundingClientRect().top + (box.clientTop - box.scrollTop) * zoom;
}
