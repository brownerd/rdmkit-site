%{
  title: "The end of the metrics table",
  tags: [
    "css"
  ],
  metadata: %{
    date_created: ~N[2026-12-24 12:00:00],
    status: :online
  },
  seo: %{
    description:
      "Baseline grids on the web used to need a table of numbers for every font. text-box-trim and the cap unit replace it."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "The end of the metrics table",
        subtitle: "What text-box-trim changed.",
        size: :xxl
      }
    },
    %{
      data: %{
        __type__: :ui_publishing
      }
    },
    %{
      data: %{
        __type__: :post_author,
        author: "brownerd"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        For years, a baseline grid on the web came with a table. For each font: its ascent, its descent, its cap height, its units per em. You measured the font, typed in the numbers, and worked out how far to push the text. Then someone changed the font.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Ask the browser"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        The browser always knew those numbers. Now it will use them for you.
        """
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "css",
        code: """
        h2 {
          text-box: trim-both cap alphabetic;
        }
        """
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        The box now ends exactly where the letters do, at the top of the capitals and at the baseline. The `cap` unit gives you the height between them, in the font the visitor actually got, fallback or not.
        """
      }
    },
    %{
      data: %{
        __type__: :image,
        image_path: "/images/halftone.jpg",
        alt: "White dots of different sizes on black, forming two soft curves",
        width: :fullwidth,
        caption: "Up close, everything is a grid."
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Then put the space back"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Trimmed text is a height nobody can predict. rdmkit adds padding until each block is whole rows again, with its baseline at a fixed height in the last one. That's the entire trick, and it's [two lines of CSS](/docs/the-grid).
        """
      }
    }
  ]
}
