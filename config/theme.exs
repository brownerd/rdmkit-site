import Config

# The site's look (Layercaker.SiteTheme), sampled from the photo of the camera in pieces:
# its warm gray paper, black plates, amber and blue film label, red lamp and green board.
# A change shows as you save (Layercaker.ThemeWatcher, in config/dev.exs).
config :layercaker, :theme,
  palette: [
    paper: "#deddd9",
    bone: "#eceae6",
    silver: "#c3c0b9",
    ink: "#151515",
    graphite: "#2a2927",
    amber: "#f3a002",
    label_blue: "#2f5d82",
    lamp: "#b83547",
    board: "#174409",
    white: "#ffffff"
  ],
  swatches: [:ink, :paper, :bone, :white, :amber, :label_blue, :lamp, :board],
  colors: [
    primary: :ink,
    secondary: :amber,
    accent: :amber,
    neutral: :graphite,
    warning: :amber,
    error: :lamp,
    success: :board,
    base_100: :paper,
    base_200: :silver,
    base_300: "#aeaba4",
    base_content: :ink
  ],
  fonts: [body: "IBM Plex Sans", headings: "IBM Plex Sans", code: "IBM Plex Mono"],
  corners: :square,
  shadow: :none,
  # 18px on 1.5 lines: a row is 27px, a whole number, so nothing is rounded twice
  type: [size: 18, leading: 1.5, scale: :perfect_fifth, measure: 68],
  selection: :amber,
  code: [
    background: :ink,
    text: "#e6e3dd",
    comments: "#9a968d",
    keywords: :amber,
    strings: "#9cc3e0",
    functions: "#f2e6cf",
    types: "#f0909c",
    constants: "#f0909c",
    punctuation: "#aeaba4"
  ]
