%{
  title: "Let's set some type",
  tags: [
    "typography",
    "rdmkit"
  ],
  metadata: %{
    date_created: ~N[2026-12-25 14:59:00],
    status: :online
  },
  seo: %{
    description:
      "A page that starts out badly set. Fix it a button at a time, until every line is on the grid.",
    open_graph: %{
      og_image: "/images/pylons.jpg",
      og_image_alt:
        "Electricity pylons and their long lines against a gray sky, in black and white"
    }
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "Let's set some EFF'n type!",
        subtitle: "This page starts out wrong. You're going to fix it.",
        size: :xxl
      }
    },
    %{
      data: %{
        __type__: :type_lesson,
        steps: [
          %{
            before: """
            I promise, this will not be about typographical commandments and shaming. Rather, I'll introduce some tools I made to help us all with the challenge of setting pleasing type online.

            First and foremost, you can do whatever in the hell you want with your type. Web typography best practices don't really exist, and we all know that insane deadlines challenge our best efforts to make everything *perfect*. All I ask is for a few moments of your time to introduce some tools and practices to empower you to be a badass web typesetter.
            """
          },
          %{
            heading: "If you haven't noticed",
            subheading: "the typography sucks right now",
            before: "Let's start with some *visual separation* between the paragraphs.",
            action: :spacing,
            button: "Add some space",
            after:
              "A simple principle of typography is to increase legibility by separating blocks of text. Believe it or not, there was a time when we didn't do this. Adding spaces to stone, papyrus or simple books meant that stones, scrolls and books had to be BIGGER. This wasn't always feasible for our ancient typographers. Thankfully, the internet provides us with infinite space. Let's take advantage of that."
          },
          %{
            heading: "Things are a tad better",
            subheading: "but the headings aren't clear",
            before: "Now some *visual hierarchy* between our headings and paragraph text.",
            action: :hierarchy,
            button: "Make the headings stand out",
            after: """
            We've been conditioned to think that bolder or bigger means more important. However, simply making our headings *different* from our paragraph text further increases legibility by hinting that *some* text is more *important* than other text.

            I also added more spacing to the tops of these headings than the bottoms. This helps to show that the heading is separated from the text above and related to the text below. Styling headings to stand out also helps online readers to *scan* the text for what they want to read. This is fine for now. Let's set some more type!
            """
          },
          %{
            heading: "Alright, these flippin' measures",
            subheading: "are killing me!",
            before: """
            A "measure" is the number of characters you have in a line of text. Some call it line length or characters per line. The measures in this page are as long as the page is wide. Back when screens were 800 by 600 pixels, it was hard to get super long measures. Now line lengths can get insanely long. I once found a line on Wikipedia that was 278 characters long! Yikes.

            So, let's introduce the first tool. I call it **CPL**. It's for counting characters per line. Click and drag to select one line of this paragraph. How many characters does it say? The print world holds a measure of 45 to 85 as optimal, but the internet has conditioned us to digest stoopid long lines. So instead of telling you what your line lengths should be, let's start by being able to count them.
            """
          },
          %{
            heading: "Cool, we learned how to count",
            subheading: "but these measures are still crazy",
            before: """
            So how long should a line be? Let's say we want to see a measure of 35 characters (for a phone), 55 (for a tablet) and 75 (for a desktop), all at once. I made another tool called **MZR** (measure) to visualize this. This paragraph has `data-mzr="35/55/75"` on it.
            """,
            action: :colors,
            button: "Color the measures",
            after:
              "Each color ends where that measure would. Now we know how wide this column should be."
          },
          %{
            before:
              "The lines also touch each side of the browser window. In print we need margins for protecting the text and for making notes. Online, we just need them for separating things and making text look good.",
            action: :measure,
            button: "Set the measure and the margins"
          },
          %{
            heading: "Sweet, everything is lined up now, right?",
            subheading: "Wrong wrong wrong!",
            before:
              "Things look good, but unbeknownst to us, our spacing is all jacked up. We have completely ignored setting our type to a baseline grid. Time for another tool, called **VRT** (vert, super short for vertical grid).",
            action: :grid,
            button: "Show the grid"
          },
          %{
            heading: "Oh snap!",
            subheading: "Nothing lines up to the grid!",
            before: """
            A baseline grid, also known as a vertical grid, is a technique for normalizing the vertical distribution of elements on the page. Following a strict one creates a reliable "vertical rhythm." You don't need to do this, but it can help you to easily figure out how to space and size EVERYTHING on your web page. And it will help your page to look and feel friggity fresh.

            Many of us just space elements on the page as we see fit. That's totally fine. I've done the same hundreds of times. But we aren't going to do that today. We are going to wrestle this type into a strict baseline grid and get our rhythm on.
            """,
            action: :rhythm,
            button: "Get our rhythm on",
            after:
              "Look at the count at the top of the page. Every line above this one now sits on the grid, whatever its size. But keep scrolling. After the picture, the text falls out of rhythm again."
          },
          %{
            heading: "We are so close to being done",
            subheading: "last typesetting tool coming up...",
            before:
              "Responsive images and media are the killers of vertical rhythm. Depending on the device, or on somebody resizing the browser, an image can end up at any given height. This is where all of our efforts get derailed.",
            image_path: "/images/pylons.jpg",
            alt: "Electricity pylons and their long lines against a gray sky, in black and white",
            action: :snap,
            button: "Snap the picture to the grid",
            after:
              "That was **RDM** (rhythm). It sets the height of any element to a whole number of rows, and this train is back on the tracks."
          },
          %{
            heading: "One more, for fun",
            subheading: "swap the font",
            before:
              "Changing the typeface used to mean starting the math over. Try it now, and watch the count.",
            action: :face
          },
          %{
            heading: "EFFING DONE",
            subheading: "and done",
            before: """
            That's all, folks! You clicked this page into perfect vertical rhythm! Much respect!

            There is more to typography than what we covered on this page, but this is a strong position to start with. RDMKIT is simply a set of tools for helping with the challenge of setting type online. [Set it up](/docs/getting-started), [meet the tools](/docs/the-tools), or [read more than you care to know](/blog). Stay awesome, my friend!
            """
          }
        ]
      }
    },
    %{
      data: %{
        __type__: :post_author,
        author: "brownerd"
      }
    }
  ]
}
