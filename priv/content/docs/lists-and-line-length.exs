%{
  title: "Lists and line length",
  metadata: %{
    date_created: ~N[2026-12-25 11:57:00],
    status: :online,
    position: "g"
  },
  seo: %{
    description: "Set the measure in characters, and hang or indent list markers."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "Lists and line length",
        subtitle: "Bullets hang. Lines end.",
        size: :xxl
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "The measure"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        `--rdm-measure` is the longest a line of text can get: `66ch` unless you say otherwise. It applies to paragraphs, list items, quotes and captions, not to headings or tables.
        """
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "css",
        code: """
        :root    { --rdm-measure: 72ch; }
        .sidebar { --rdm-measure: 45ch; }
        """
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        `1ch` is the width of a zero, which is wider than most letters, so `66ch` comes to 73 to 80 characters in most text fonts. Select a line on this page and cpl counts it for you.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Hanging lists"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        The text of a list lines up with the text around it, and its markers hang in the margin, as they do in print.

        - This bullet is out in the margin on a wide screen
        - On a phone there's no margin to hang in, so it's indented
          - Lists inside lists are always indented
        """
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "html",
        code: """
        <article class="rdm" data-rdm-lists="indented">
        """,
        filename: "indent them all"
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "With a CMS"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        If your layout already sets a column's width, let one of them decide. To let the column decide, turn rdmkit's limit off with `--rdm-measure: none`.
        """
      }
    }
  ]
}
