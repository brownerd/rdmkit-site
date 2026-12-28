%{
  title: "A baseline grid in three steps",
  tags: [
    "css",
    "grid"
  ],
  metadata: %{
    date_created: ~N[2026-12-25 14:54:00],
    status: :online
  },
  seo: %{
    description:
      "Following a baseline grid by hand: one line height, one reset, and rems for everything else."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "A baseline grid in three steps",
        subtitle: "Following one can be easy, or you can make it a nightmare.",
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
        Let's keep this simple. In our stylesheets, there are only three things we need to do.

        *From the old rdmkit.com, with the typos fixed. This is the way to do it by hand. The [new stylesheet](/docs/getting-started) does all of it for you, and puts the text on the line as well.*
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "One"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        We need to set a font size and line height on the root.
        """
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "css",
        code: """
        :root {
          font-size: 20px;
          line-height: 1.5;
        }
        """
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        That creates rows of 30px (20px × 1.5). This is all we need to set up a uniform baseline throughout the page.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Two"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        We need to kill all the browser styles that crap on our efforts to follow a baseline rhythm. This handles just about everything aside from media.
        """
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "css",
        code: """
        * {
          line-height: 1.5;
          margin: 0;
          padding: 0;
          font-size: 1rem;
          font-weight: normal;
          border: none;
        }

        table {
          border-spacing: 0;
        }

        td,
        th {
          outline: 2px solid #000;
          outline-offset: -1px;
          padding: 0 0.75rem;
        }

        sup,
        sub {
          display: inline-block;
          vertical-align: baseline;
        }

        sup {
          transform: translateY(-5px);
        }

        sub {
          transform: translateY(5px);
        }

        hr {
          outline: 1px solid #333;
        }
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Three"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        The last thing is to use rems for margins, padding and font sizes. This way, if we ever need to change the base font size, all the spacing will adjust proportionately.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "A pinch of JS"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Images, videos, iframes and textareas will likely need to be resized with JavaScript to maintain a strict rhythm. For that we can use [RDM](/docs/images-and-media) to resize them to the nearest multiple of the row.
        """
      }
    },
    %{
      data: %{
        __type__: :image,
        image_path: "/images/powerhouse.jpg",
        alt: "A power station with six tall chimneys in a row, against a dark sky",
        width: :fullwidth,
        caption: "Six of them, evenly spaced."
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "It's all about the paragraphs"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        We don't need ALL elements to fall perfectly on the grid. We just need to make sure that the margin and padding we add keep the core text of the page in rhythm: the paragraphs and list items.

        That's it. And all math aside, just by turning on the VRT grid, we can easily eyeball the spacing needed.
        """
      }
    }
  ]
}
