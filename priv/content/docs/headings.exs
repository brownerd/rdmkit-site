%{
  title: "Headings",
  metadata: %{
    date_created: ~N[2026-12-25 11:58:00],
    status: :online,
    position: "c"
  },
  seo: %{
    description:
      "The fluid type scale, its presets, and how wrapped headings stay on the baseline grid."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "Headings",
        subtitle: "Big type moves in whole rows too.",
        size: :xxl
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "The scale"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Every size is a step on a scale, from `--rdm-step-1` for an h5 to `--rdm-step-5` for an h1. Headings grow smoothly with the screen, from a small ratio on phones to a larger one on wide screens. Body text stays put, because it sets the row.
        """
      }
    },
    %{
      data: %{
        __type__: :text_table,
        markdown: """
        | Preset | Narrow | Wide | h1 |
        | --- | --- | --- | --- |
        | `perfect-fifth` | 1.25 | 1.5 | 3.05 to 7.59rem |
        | `perfect-fourth` | 1.2 | 1.3333 | 2.49 to 4.21rem |
        | `major-third` | 1.2 | 1.25 | 2.49 to 3.05rem |
        """
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "html",
        code: """
        <html data-rdm-scale="perfect-fourth">
        """
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        The perfect fifth is the default, and what this site uses. The attribute works on any element, so one section can be calmer than the rest.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Your own ratios"
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "css",
        code: """
        :root {
          --rdm-scale: 1.414;
          --rdm-scale-small: 1.2;
          --rdm-step-5: 4rem; /* or fix one step */
        }
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Loose and strict"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        A heading's line height is rounded to whole rows, so a wrapped one can look widely spaced. Loose headings space their lines to suit the type, and round the whole heading up to rows instead. Only the last line is on the grid then. All the text after it still is.
        """
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "html",
        code: """
        <article class="rdm" data-rdm-headings="loose">
        """
      }
    }
  ]
}
