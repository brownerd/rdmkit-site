%{
  title: "Home",
  slug: "home",
  metadata: %{
    date_created: ~N[2026-12-25 12:00:00],
    status: :online
  },
  seo: %{
    title: "RDMKIT: web typography on a strict vertical grid",
    description:
      "A kit of parts for setting type on the web. Every line, in any font at any size, on one baseline grid. Plain CSS and JS, or with Tailwind v4 and daisyUI 5."
  },
  layers: [
    %{
      data: %{
        __type__: :mark_hero,
        heading: "Every line, on the line.",
        subtitle:
          "RDMKIT is a kit of parts for setting type on the web. Put one class on your page and every paragraph, heading, list, table and form sits on the same baseline grid, whatever its font or size.",
        specs: """
        rlh rows
        text-box-trim
        Tailwind v4
        daisyUI 5
        LiveView
        fluid scale
        no build step\
        """,
        command: "npm i @brownerd/rdmkit",
        button_label: "Set it up",
        button_url: "/docs/getting-started"
      }
    },
    %{
      data: %{
        __type__: :grid_lab,
        heading: "Same words, same grid.",
        intro:
          "First, the CSS most pages start with. Then the same words with rdmkit. Your browser has just laid out both and measured every block against the red lines. Resize the window: it measures again.",
        title: "Rhythm is a kindness",
        body: """
        Lines that fall in step are easier to follow, and a page of them looks calm before anyone has read a word.

        > The eye finds the next line where it expects it.

        - Rows are one root line height, `1rlh`
        - Every box is a whole number of rows
        - Every margin is, too

        Then a short paragraph, which has no idea what came before it and lands in the right place anyway.
        """
      }
    },
    %{
      data: %{
        __type__: :ui_button,
        label: "Fix a page yourself",
        url: "/blog/lets-set-some-type",
        align: :left
      }
    },
    %{
      data: %{
        __type__: :swiss_index,
        heading: "What's in the box.",
        intro:
          "One stylesheet does the setting. Six small scripts help: two keep things on the grid, four show you whether they are. They're all running on this page, so press the keys.",
        items: [
          %{
            name: "vrt",
            title: "The grid",
            keys: ",,",
            body:
              "Draws the rows and baselines over the page. `..` puts them under it, `/` puts them away.",
            url: "/docs/the-tools"
          },
          %{
            name: "bln",
            title: "The checker",
            body:
              "Measures the first and last baseline of every block, outlines the ones that are off and says by how much.",
            url: "/docs/the-tools"
          },
          %{
            name: "mzr",
            title: "The measure",
            keys: "\\\\",
            body:
              "Colors a paragraph at 45, 66 and 75 characters, so you can see where a comfortable line ends.",
            url: "/docs/the-tools"
          },
          %{
            name: "cpl",
            title: "The counter",
            body: "Select some text. It tells you how many characters you have.",
            url: "/docs/the-tools"
          },
          %{
            name: "rdm",
            title: "The snapper",
            body: "Rounds anything of unknown height, like an embed or a figure, to whole rows.",
            url: "/docs/images-and-media"
          },
          %{
            name: "ndg",
            title: "The nudger",
            body:
              "Moves text that can't be trimmed, like a table cell's, the last pixel onto its baseline.",
            url: "/docs/the-tools"
          }
        ]
      }
    },
    %{
      data: %{
        __type__: :type_poster,
        heading: "Three faces, one baseline.",
        glyphs: "Rg",
        columns: [
          %{
            title: "Sans",
            body:
              "Every typeface puts its letters somewhere else in the line. Swap one font for another and a page that was in line isn't."
          },
          %{
            title: "Serif",
            body:
              "`text-box-trim` cuts each block to its own capitals and baseline. rdmkit pads it back out to whole rows."
          },
          %{
            title: "Mono",
            body:
              "No table of font metrics and no magic numbers. The browser measures the font, so any font works."
          }
        ]
      }
    },
    %{
      data: %{
        __type__: :column_stripes,
        heading: "columns",
        items: [
          %{
            label: "Plex Serif, large",
            text:
              "Bigger, in another typeface, in another color. The line height is still one row, so each of these lines has a neighbor at exactly its own height in the columns beside it.",
            face: :serif,
            size: :large
          },
          %{
            label: "Plex Sans, body",
            text:
              "This is body text. It sets the row for everything else: 18 pixels on a line height of 1.5 makes a row of 27. Change those two numbers and the headings, the margins and the pictures all follow.",
            size: :base
          },
          %{
            label: "Plex Mono, small",
            text:
              "Small print usually gets a small line height, and drifts. Here it keeps the row. Lay a ruler across the page, or press the comma twice, and count along.",
            face: :mono
          }
        ]
      }
    },
    %{
      data: %{
        __type__: :overprint,
        heading: "On being a little off",
        lines: """
        rhy-
        thm\
        """,
        aside:
          "Being out of register can be lovely when it's on purpose. When it's a 1px border nobody noticed, it isn't. Here's what one of those did to a whole site.",
        link_label: "One pixel, ninety-three baselines",
        link_url: "/blog/one-pixel-ninety-three-baselines"
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "From the blog"
      }
    },
    %{
      data: %{
        __type__: :list_collection,
        collection: "blogs",
        limit: 3
      }
    }
  ]
}
