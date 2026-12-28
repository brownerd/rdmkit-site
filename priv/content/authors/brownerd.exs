%{
  title: "Brownerd",
  metadata: %{
    date_created: ~N[2026-12-28 12:00:00],
    status: :online
  },
  seo: %{
    description: "Brownerd makes rdmkit, a typography kit for the web, and writes this blog."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "Brownerd"
      }
    },
    %{
      data: %{
        __type__: :image_avatar,
        image_path: "/images/authors/brownerd.jpg",
        alt:
          "Brownerd outdoors in a black cycling helmet and clear sport glasses, with a dark beard and an orange jersey, trees in the background"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Brownerd makes rdmkit, a typography kit that sets the web on a vertical
        grid, and writes this blog about how it works and why.
        """
      }
    },
    %{
      data: %{
        __type__: :list_works,
        heading: "Posts by Brownerd",
        per_page: 10
      }
    }
  ]
}
