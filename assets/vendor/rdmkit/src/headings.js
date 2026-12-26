// Loose headings (data-rdm-headings="loose", see rdmkit.css): headings whose wrapped
// lines leave the grid, in a box rounded up to whole rows. rdm, ndg and bln each treat
// them a little differently, so this is how they tell.
const HEADINGS = "h1, h2, h3, h4, h5, h6";

// The nearest data-rdm-headings decides, as in the CSS
export function isLoose(elem) {
  return elem.matches(HEADINGS) && elem.closest("[data-rdm-headings]")?.dataset.rdmHeadings === "loose";
}

export function looseHeadings() {
  return [...document.querySelectorAll(`[data-rdm-headings="loose"] :is(${HEADINGS}), :is(${HEADINGS})[data-rdm-headings="loose"]`)].filter(isLoose);
}
