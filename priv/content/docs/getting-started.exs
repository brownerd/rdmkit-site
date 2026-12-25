%{
  title: "Getting started",
  metadata: %{
    date_created: ~N[2026-12-25 12:00:00],
    status: :online,
    position: "4"
  },
  seo: %{
    description: "Install rdmkit and put a page on the vertical grid, in plain CSS or from npm."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "Getting started",
        subtitle: "One stylesheet, one class.",
        size: :xxl
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "In plain HTML"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Link the stylesheet and put `class="rdm"` on the body. That's the whole setup.
        """
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "html",
        code: """
        <link rel="stylesheet" href="rdmkit/src/rdmkit.css">

        <body class="rdm">
          …
        </body>
        """,
        filename: "index.html"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Every paragraph, list, table, code block, quote, heading and form label inside `.rdm` now sits on one baseline grid, whatever its font or size.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "From npm"
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "shell",
        code: """
        npm i --save-exact @brownerd/rdmkit
        """
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        rdmkit is 0.x, so any release may change how things are measured or named. Pin the exact version, and read the changelog before you move up.
        """
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "css",
        code: """
        @import "@brownerd/rdmkit/css";
        """,
        filename: "app.css"
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "javascript",
        code: """
        import rdmkit from "@brownerd/rdmkit"

        rdmkit()               // everything, with the tools
        rdmkit({ dev: false }) // production: only what keeps the grid
        """,
        filename: "app.js"
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Only part of a page"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        The class works on any element, so you can start with one article and leave the rest of the site alone. What's above it, a header or a nav, has to be a whole number of rows tall, or the grid starts in the wrong place.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "See it"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Press `,` twice. The grid on this page is the one you'll get.
        """
      }
    }
  ]
}
