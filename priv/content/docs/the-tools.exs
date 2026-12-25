%{
  title: "The tools",
  metadata: %{
    date_created: ~N[2026-12-25 11:53:00],
    status: :online,
    position: "w"
  },
  seo: %{
    description:
      "vrt, bln, mzr and cpl show you the grid; rdm and ndg keep it. What each one does, and its keys."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "The tools",
        subtitle: "They're running. Try them here.",
        size: :xxl
      }
    },
    %{
      data: %{
        __type__: :swiss_index,
        heading: "Six of them",
        items: [
          %{
            name: "vrt",
            title: "Grid overlay",
            keys: ",,",
            body:
              "`,,` draws the grid over the page and `..` under it. `/` or Esc closes it. The strong line is the baseline, the faint one is the edge of the row."
          },
          %{
            name: "bln",
            title: "Baseline checker",
            body:
              "`bln().check()` measures every block of text, outlines what's off the grid and says by how many pixels. The Check button in the corner runs it."
          },
          %{
            name: "mzr",
            title: "Measure",
            keys: "\\\\",
            body:
              "Colors text at 45, 66 and 75 characters. Give an element `data-mzr=\"35/55/75\"` for break points of its own."
          },
          %{
            name: "cpl",
            title: "Characters per line",
            body: "Select text to count it."
          },
          %{
            name: "rdm",
            title: "Snap to rows",
            body: "Rounds elements with `.rdm-snap` to whole rows. Runs in production."
          },
          %{
            name: "ndg",
            title: "Nudge",
            body:
              "Moves text that can't be trimmed onto its baseline, without moving anything else. Runs in production."
          }
        ]
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Options"
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "javascript",
        code: """
        const tools = rdmkit({
          measure: { target: "#intro", breaks: "45/66/75" },
          grid: { baseline: false },
        })

        tools.refresh() // measure everything again
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Browsers"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        The trimming needs `text-box`, `rcap` and `mod()`: Chrome and Edge 133, Safari 18.2, Firefox 162. In older browsers, text isn't trimmed, boxes are still whole rows, and ndg moves the text onto the baselines.
        """
      }
    }
  ]
}
