%{
  title: "Keep your math simple, or else",
  tags: [
    "css",
    "grid"
  ],
  metadata: %{
    date_created: ~N[2026-12-25 14:56:00],
    status: :online
  },
  seo: %{
    description:
      "Browsers round fractional heights, and every rounding moves the text below it. Whole numbers and quarters are safest."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "Keep your math simple, or else...",
        subtitle: "The browser will kill your baseline efforts!",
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
        I tested fractional numbers in Chrome, and you might be surprised to know that only quarters performed as expected. Heights of `100.25px`, `100.5px` and `100.75px` rendered just as I set them. Chrome did not like any of the others: 100.1, 100.2, 100.3, 100.4, 100.6, 100.7, 100.8 or 100.9. The height set in the CSS didn't match the height in the browser.

        I got the same results in Safari, so it's gotta be a WebKit thing. In Firefox, all of the heights matched.

        *From the old rdmkit.com, with the typos fixed. The tests are from back then too: browsers may round differently now.*
        """
      }
    },
    %{
      data: %{
        __type__: :image,
        image_path: "/images/glass.jpg",
        alt: "A sheet of shattered glass, its cracks spreading out from the middle",
        width: :fullwidth,
        caption: "One bad fraction."
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "So use even numbers"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        This is why I use even numbers for base font sizes, and 1.5 for the line height. This keeps all the math to whole numbers or perfect quarters, which seems to yield consistent results. Otherwise, rounding issues kill all of your efforts to maintain vertical rhythm.
        """
      }
    }
  ]
}
