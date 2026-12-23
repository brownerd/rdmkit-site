%{
  title: "Blog",
  slug: "blog",
  metadata: %{
    date_created: ~N[2026-12-22 19:00:00],
    status: :online
  },
  seo: %{
    description: "Everything in Blog, newest first."
  },
  layers: [
    %{data: %{__type__: :text_page_title, heading: "Blog"}},
    %{data: %{__type__: :list_collection, collection: "blogs", order: :newest}}
  ]
}
