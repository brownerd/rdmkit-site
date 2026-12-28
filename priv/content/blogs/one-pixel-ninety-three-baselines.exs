%{
  title: "One pixel, ninety-three baselines",
  tags: [
    "layercaker",
    "grid"
  ],
  metadata: %{
    date_created: ~N[2026-12-25 12:00:00],
    status: :online
  },
  seo: %{
    description:
      "A navigation bar was 65 pixels tall. It put 93 of 102 blocks of text off the grid."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "One pixel, ninety-three baselines",
        subtitle: "A navigation bar was 65 pixels tall.",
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
        This site runs on Layercaker, and its layers were built for rdmkit: every one of them a whole number of rows tall. So we put all of them on one page, ran the checker, and expected a small number.

        It said **93 of 102**.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "The bar"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        The rows were 24 pixels. The navigation bar was `4rem` tall with a one pixel border under it: 65 pixels, or two rows and seventeen pixels. Every layer below it was perfect, and every one of them started seven pixels away from where it should have.

        Nothing looked broken. That's the trouble with this kind of mistake. A page can be entirely consistent and entirely off.
        """
      }
    },
    %{
      data: %{
        __type__: :text_quote,
        quote: "A page can be entirely consistent and entirely off."
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "The fix"
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "css",
        code: """
        .lc-navbar {
          box-shadow: inset 0 -1px var(--lc-navbar-border);
        }

        .lc-navbar__inner {
          min-height: round(up, var(--lc-navbar-height), 1rlh);
        }
        """,
        filename: "layercaker.css"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        The border became a shadow, which takes no height. The height is still whatever you ask for, rounded up to a row. With the same treatment for the footer, the accordion and a few gaps, the count went from 93 to 11, and those eleven are the labels of buttons and tabs, words waiting their turn to rotate, and one placeholder: text centered in a box, not text on a line.
        """
      }
    },
    %{
      data: %{
        __type__: :image,
        image_path: "/images/fan.jpg",
        alt: "A large industrial fan behind a round wire grille, in black and white",
        width: :fullwidth,
        caption: "Everything turns around one point, or nothing does."
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Check the top first"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        If your grid is off everywhere by the same amount, don't look at the text. Look at whatever is above it.
        """
      }
    }
  ]
}
