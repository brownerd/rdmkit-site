%{
  title: "The grid",
  metadata: %{
    date_created: ~N[2026-12-25 11:59:00],
    status: :online,
    position: "8"
  },
  seo: %{
    description:
      "How rdmkit builds a baseline grid from the root line height with rlh and text-box-trim."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "The grid",
        subtitle: "A row is a line of text. Everything else is a number of rows.",
        size: :xxl
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "One row"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        A row is `1rlh`: the line height of the page's root. With 16px text and a line height of 1.5 it's 24px. This site is set in 18px, so its rows are 27px. Two rules keep everything on the grid:

        - Every box is a whole number of rows tall.
        - Every margin is a whole number of rows.

        Margins can collapse however they like. The larger of two whole numbers is still a whole number.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Change the row"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Set these two and the whole page follows, because everything is measured in rows.
        """
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "css",
        code: """
        :root {
          --rdm-font-size: 112.5%; /* 18px, or larger if the visitor asked for it */
          --rdm-leading: 1.5;
        }
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Trim, then pad"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        A line of text has empty space above and below its letters, and every font has a different amount. `text-box: trim-both cap alphabetic` cuts a block down to the top of its capitals and its last baseline. rdmkit then pads it back out to whole rows, so each baseline lands at the same height in its row.
        """
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "css",
        code: """
        padding-block-start: mod(var(--rdm-baseline) - 1cap, 1rlh);
        padding-block-end: calc(1rlh - var(--rdm-baseline));
        """,
        filename: "what rdmkit does"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        The `cap` unit measures each element's own font. That's why any font at any size lands on the same baselines, with no table of metrics to keep up to date.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Lines take no room"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        A border adds a pixel to its box, and everything below it moves down by one. Draw lines with a `box-shadow` or an `outline` instead, or take the pixel back from the padding.
        """
      }
    }
  ]
}
