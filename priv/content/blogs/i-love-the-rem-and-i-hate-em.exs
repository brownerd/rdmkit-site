%{
  title: "I love the rem and I hate em",
  tags: [
    "css"
  ],
  metadata: %{
    date_created: ~N[2026-12-25 14:55:00],
    status: :online
  },
  seo: %{
    description: "A rem has one source of truth. An em changes whenever a parent does."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "I love the rem and I hate em",
        subtitle: "One source of truth, please.",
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
        A rem is a "root em." It is relative to the font size you give the root element, and the root element is the `html` tag. In CSS you can select it with `html {}` or `:root {}`. Both select the same thing, but `:root` has a higher specificity, so it beats styles set on `html`, according to [MDN](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Selectors/:root). Geez. There's always so much to unwind in web development.

        *From the old rdmkit.com, with the typos fixed.*
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "The rem"
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "css",
        code: """
        :root {
          font-size: 20px;
        }

        p {
          font-size: 1rem;   /* 20px */
        }

        h2 {
          font-size: 1.5rem; /* 30px */
        }
        """
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        With one setting, I have a base font size that I can use throughout the rest of the page. It's a single source of truth for sizing anything I need to style.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "The em"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        An em is relative to the font size of its parent. This is confusing already. My point is that ems are easy to break.

        If I set the root to 20px and my paragraphs to `1em`, I have paragraphs at 20px. But let's say that a dev later sets `font-size: 16px` on the article tag holding them. Now they change from 20px to 16px. Any new font size can break the intended sizes of all the elements nested in it. I don't like this.
        """
      }
    },
    %{
      data: %{
        __type__: :image,
        image_path: "/images/branches.jpg",
        alt: "Thin branches with a few leaves, forking against a gray sky",
        width: :fullwidth,
        caption: "Everything depends on its parent."
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "1.1304569685em"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        I also hate finding stuff like that in a stylesheet. This is effing crazy. No one wants to touch it. We need to do all we can to simplify our CSS, and insane measurements aren't helping others to work with our styles confidently.
        """
      }
    }
  ]
}
