%{
  title: "This isn't print",
  tags: [
    "typography"
  ],
  metadata: %{
    date_created: ~N[2026-12-25 14:58:00],
    status: :online
  },
  seo: %{
    description:
      "Indents, margins, tight lines and nested lists all come from paper. Which of them does the web need?"
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "This isn't print",
        subtitle: "Let it go!",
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
        The nature of print is different from the nature of the web. We should take a moment to reassess how the typography could, or should, be different between the two.

        *From the old rdmkit.com, with the typos fixed.*
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Indentation"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Indenting paragraphs does not need to be done online. In print, the ink and paper have a price, and you must do all you can to save on printing costs. Could you imagine how much more paper a book would need if you used full line breaks between paragraphs like we do on the web? A little indent is all we need in print to show the beginning of a paragraph and to save a crap ton of paper, money and weight. Online, we have infinite vertical scrolling space. We can afford full line breaks with no downsides.

        I'm not sure at what point we diverged from using indentation to style paragraphs, but that practice is dead online. I just think it looks weird when I see it. Its purpose is minimal on the web.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Margins"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        In print we need margins for protecting the text and writing notes. You don't want your fingers to rub the ink off the page. You don't want damaged edges to destroy the text. You don't want the text running all the way into the binding, where it would be hard to see.

        Online, we only need margins for making decent measures and keeping the text off the edges of the browser window. You don't have to use them. Bad typesetting is not going to keep us from finding what we need on Wikipedia, or any other site for that matter.
        """
      }
    },
    %{
      data: %{
        __type__: :image,
        image_path: "/images/sign.jpg",
        alt: "A painted sign on corrugated metal: an arrow marked 150 Ft., behind cables",
        width: :fullwidth,
        caption: "Print, holding on."
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Leading"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        I think a lot of "leading" wisdom from the print world has to do with finding the smallest line height that's good enough for reading AND saves the most in paper costs. I do agree that there can be way too much leading, but do lines of text on the web need to be as tight as lines in print? I don't think they do. I think it's fine to eyeball it and use what looks good to you. The conventional wisdom is to use more leading on long measures and less on short ones.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Quotation marks"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        I feel like no one knows that there is a difference between the types of quotation marks. It's as if the two kinds are just considered to be different fonts. Here's [more about quotation marks](https://web.archive.org/web/20181229084038/https://prowebtype.com/seeing-typographic-details/). Personally, I understand the difference, but I am neither offended nor confused when the wrong ones are used.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Lists"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Should lists be nested? We are so used to seeing nested lists that it's weird to see lists that are flush with the main content. I think nesting lists is totally fine online. I don't like to nest mine, but I'm not going to pitch a fit if my client wants it. It's not even worth the argument.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "The baseline"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        This isn't important either. I know I made some tools to make it easier. However, it is not necessary. In print, you need the text on opposing pages to line up. We don't have this constraint online. Following a strict baseline rhythm isn't going to save the world or make a page 10x more legible. Personally, I just wish that browsers made it super easy to follow a strict baseline grid. But they didn't, so I tried my hand at this.
        """
      }
    }
  ]
}
