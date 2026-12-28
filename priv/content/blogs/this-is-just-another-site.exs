%{
  title: "This is just another site",
  tags: [
    "rdmkit"
  ],
  metadata: %{
    date_created: ~N[2026-12-25 14:53:00],
    status: :online
  },
  seo: %{
    description:
      "The type on the first rdmkit site, why it was set that way, and why a baseline grid doesn't make a site better."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "This is just another site",
        subtitle: "It's not better because it follows a baseline grid.",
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
        Please don't think that a baseline grid needs to be followed to be a great site. It doesn't. I just find that using one makes it easy for me to figure out what the vertical spacing should be. And I just enjoy setting type. You are free to set type however you want. Much respect to each and every one of you. (ノ°ο°)ノ wootWOOT !!!

        *From the old rdmkit.com, with the typos fixed. "This site" is that one: black, white and gray, and all in one font.*
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "IBM Plex Mono"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        I chose IBM Plex Mono for this site because it's mostly devs who will be using these tools. And we devs spend the majority of our time reading monospaced fonts in our text editors, so this should feel natural to all of us. I don't use Plex in my own editor. I use [Monoid](https://larsenwork.com/monoid/). Regardless, I think it's super easy on the eyes, and it has many weights and styles to work with. Changing those is all I needed to show differences between parts of the content. Besides, since when do we get to see our monospaced lives with a little more typographic love?
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "75 characters"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        This site has a max measure on desktop of 75 characters per line. This is 10 more than the common preference of 65 in print. But given that the internet provides tons of space, and there is only one column here, maybe 75 is fine. You might think differently. That's fine. Unlike print, none of this is set in stone.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Generic"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        This site is a bit on the generic side. It's all about typesetting and nothing else. I didn't want to use colors. Black, white and gray was enough. I styled the buttons and nav, but I left the text links unstyled. Nothing jumps out like an unstyled text link.
        """
      }
    },
    %{
      data: %{
        __type__: :image,
        image_path: "/images/tower.jpg",
        alt: "Looking up at a stepped brick tower with pale stone edges, in black and white",
        width: :fullwidth,
        caption: "Setback after setback."
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "About me"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        I'm just a fellow nerd. I've been designing since print was king. I've been developing since IE6 and Flash ruled the internet. I've been taking photos since film was the only option. I've been skateboarding since "The Search for Animal Chin" came out.
        """
      }
    }
  ]
}
