%{
  title: "Docs",
  slug: "docs",
  metadata: %{
    date_created: ~N[2026-12-25 12:00:00],
    status: :online
  },
  seo: %{
    description:
      "How to set a page on rdmkit's vertical grid, in plain CSS, Tailwind, daisyUI or Phoenix LiveView."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "Docs",
        subtitle: "Eight short pages. Start with the first.",
        size: :xxl
      }
    },
    %{
      data: %{
        __type__: :swiss_index,
        heading: "In order",
        items: [
          %{
            name: "Getting started",
            title: "One stylesheet, one class.",
            url: "/docs/getting-started"
          },
          %{
            name: "The grid",
            title: "A row is a line of text. Everything else is a number of rows.",
            url: "/docs/the-grid"
          },
          %{
            name: "Headings",
            title: "Big type moves in whole rows too.",
            url: "/docs/headings"
          },
          %{
            name: "Lists and line length",
            title: "Bullets hang. Lines end.",
            url: "/docs/lists-and-line-length"
          },
          %{
            name: "Images and media",
            title: "Pictures are rows, too.",
            url: "/docs/images-and-media"
          },
          %{
            name: "Tailwind and daisyUI",
            title: "Your utilities still win.",
            url: "/docs/tailwind-and-daisyui"
          },
          %{
            name: "Phoenix LiveView",
            title: "It measures again after every patch.",
            url: "/docs/phoenix-liveview"
          },
          %{
            name: "The tools",
            title: "They're running. Try them here.",
            url: "/docs/the-tools"
          }
        ]
      }
    }
  ]
}
