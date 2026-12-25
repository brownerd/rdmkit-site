%{
  title: "Images and media",
  metadata: %{
    date_created: ~N[2026-12-25 11:56:00],
    status: :online,
    position: "k"
  },
  seo: %{
    description:
      "Keep images, video and embeds on the vertical grid with CSS alone, or with a small script."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "Images and media",
        subtitle: "Pictures are rows, too.",
        size: :xxl
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "When you know the shape"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        `.rdm-media` is only CSS. The picture is as wide as its box, its height is rounded down to whole rows, and the sliver left over is cropped. The shape comes from the picture's own `width` and `height`, or from `--rdm-ratio`.
        """
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "html",
        code: """
        <div class="rdm-media">
          <img src="a.jpg" width="1500" height="1000" alt="">
        </div>

        <div class="rdm-media" style="--rdm-ratio: 16/9">
          <iframe src="…"></iframe>
        </div>
        """
      }
    },
    %{
      data: %{
        __type__: :image,
        image_path: "/images/ribs.jpg",
        alt: "Curved white ribs of a roof seen from below, in even bands",
        width: :fullwidth,
        caption: "This picture is a whole number of rows tall, whatever the width of your window."
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "When you don't"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        `.rdm-snap` is for everything else. rdm.js measures the element and rounds it to whole rows, and does it again when it changes size or a font finishes loading.
        """
      }
    }
  ]
}
