%{
  title: "A kit of parts",
  tags: [
    "rdmkit"
  ],
  metadata: %{
    date_created: ~N[2026-12-23 12:00:00],
    status: :online
  },
  seo: %{
    description:
      "Why rdmkit is a handful of small tools, and why you can see all of them working on this site."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "A kit of parts",
        subtitle: "Why rdmkit is six small tools.",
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
        __type__: :text_simple_section_heading,
        heading: "Small jobs"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        rdmkit began as four separate packages: one counted characters, one colored the measure, one drew a grid and one snapped boxes to it. They still do those jobs. Two more have joined them, a checker and a nudger, and a stylesheet that does most of the work before any of them wake up.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Fitting together"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        What they share is the row. The grid draws it, the checker measures against it, and the stylesheet pads to it. They're all running on this page. Turn the grid on and look.
        """
      }
    },
    %{
      data: %{
        __type__: :image,
        image_path: "/images/bridge.jpg",
        alt: "A steel arch bridge of riveted beams against a pale sky, in black and white",
        width: :fullwidth,
        caption: "Whole rows, more or less."
      }
    }
  ]
}
