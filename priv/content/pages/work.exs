%{
  title: "Work",
  slug: "work",
  metadata: %{
    date_created: ~N[2026-12-22 19:00:00],
    status: :offline
  },
  seo: %{
    description: "Everything in Work."
  },
  layers: [
    %{data: %{__type__: :text_page_title, heading: "Work"}},
    %{data: %{__type__: :list_collection, collection: "projects", order: :custom}}
  ]
}
