%{
  title: "Elements",
  slug: "elements",
  metadata: %{
    date_created: ~N[2026-12-25 12:00:00],
    status: :online
  },
  seo: %{
    title: "Every HTML element, set on the grid",
    description:
      "A type specimen for HTML: headings, lists, tables, forms, media and the rest, all set by rdmkit on one baseline grid.",
    open_graph: %{
      og_image: "/images/trestle.jpg",
      og_image_alt: "A wooden trestle and its cables against the sky"
    }
  },
  layers: [
    %{
      data: %{
        __type__: :poster_title,
        heading: "type/set/ting",
        subtitle: "let's try to set ~~most~~ every HTML element",
        image_path: "/images/trestle.jpg"
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Let's rethink headings",
        tags: "h1 h2 h3 h4 h5 h6 hgroup",
        intro: """
        We have six heading tags. We understand an `h1` has a higher semantic *importance* than an `h2`. But this doesn't mean that an `h1` must be bolder or bigger than an `h3`. Use the tags semantically, and style them however you want. Here they are on rdmkit's scale. The `h1` is that big thing at the top.
        """,
        specimen: :headings
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Paragraphs are the backbone of our content",
        tags: "p br wbr",
        specimen: :paragraphs,
        side: :right,
        background: :bone
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "95%",
        tags: "blockquote cite figure figcaption",
        specimen: :quotes,
        background: :amber
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Lists",
        tags: "ul ol li dl dt dd menu",
        intro: """
        Lists are typically indented. I prefer them unindented, with the bullets hanging in the margin. Either way is fine. For unordered lists I like the lighter `circle` instead of the heavier `disc`. List items are core text, so they all sit on the grid.
        """,
        specimen: :lists,
        side: :right
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Horizontal rule",
        tags: "hr",
        intro: """
        I haven't used the `hr` in ages. Here it's a whole row with a line painted through the middle, so it can't throw off the rhythm.
        """,
        specimen: :rule,
        background: :bone
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Tables",
        tags: "table caption colgroup col thead tbody tfoot tr th td",
        intro: """
        I haven't used a `table` in ages either. But here's how to do it. The lines are shadows, which take up no height.
        """,
        specimen: :table,
        side: :right,
        background: :blue
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Code",
        tags: "pre code kbd samp",
        specimen: :code,
        background: :ink
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Inline element bonanza",
        tags: "a strong em b i u del ins s sup sub small abbr q cite dfn mark var time data span",
        intro:
          "This is where line heights usually go to die. One `sup` and the whole line gets taller. Not here.",
        specimen: :inline,
        side: :right
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Other people's alphabets",
        tags: "ruby rt rp bdi bdo",
        specimen: :ruby,
        background: :bone
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Image gallery",
        tags: "img figure picture source",
        intro: "Every photo is cropped to a whole number of rows, at every width.",
        specimen: :gallery,
        side: :right,
        background: :ink
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Press play",
        tags: "video audio track",
        specimen: :playback
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "A page in a page",
        tags: "iframe",
        intro: "It starts out badly set. You know what to do.",
        specimen: :iframe,
        side: :right,
        background: :amber
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Canvas, vectors and a bit of math",
        tags: "canvas svg math object embed",
        intro: "Haha! Nothing fancy here.",
        specimen: :drawing,
        background: :bone
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Now you see it",
        tags: "details summary dialog",
        specimen: :disclosure,
        side: :right
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "The ones you can't see",
        tags: "article section header footer nav aside address search",
        specimen: :sections,
        background: :bone
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Inputs, part one",
        tags: "form fieldset legend label select optgroup option datalist textarea",
        intro: "There are sooo many input types. Let's break this into three parts.",
        specimen: :choices,
        side: :right
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Inputs, part two",
        tags: "input",
        intro: "Two rows for each field, one for its label.",
        specimen: :fields,
        background: :blue
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Inputs, part three",
        tags: "date time color range file",
        intro:
          "More of the same `input`. The browser draws what's inside these, so they look a bit different everywhere. The boxes are still whole rows.",
        specimen: :html5_fields,
        side: :right
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Buttons",
        tags: "button",
        specimen: :buttons,
        background: :bone
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "Gauges",
        tags: "progress meter output",
        intro: "Drag it. Then scroll.",
        specimen: :gauges,
        side: :right,
        background: :amber
      }
    },
    %{
      data: %{
        __type__: :element_sheet,
        heading: "We have reached the end",
        tags: "fin",
        intro: """
        This is a roll call of the HTML standard, taken by your browser just now. The crossed out ones aren't here: they work behind the scenes, or nobody has asked for them.

        Props to [@cbracco and the html5-test-page](https://github.com/cbracco/html5-test-page), who gave me the idea.
        """,
        specimen: :index,
        background: :ink
      }
    }
  ]
}
