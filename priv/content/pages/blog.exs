%{
  title: "Blog",
  slug: "blog",
  metadata: %{
    date_created: ~N[2026-12-25 12:00:00],
    status: :online
  },
  seo: %{
    description: "Notes on type, grids and the web, from the makers of rdmkit."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "Blog",
        subtitle: "Notes on type, grids and the web.",
        size: :xxl
      }
    },
    %{
      data: %{
        __type__: :list_collection,
        collection: "blogs"
      }
    }
  ]
}
