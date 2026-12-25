%{
  title: "Welcome",
  slug: "welcome",
  metadata: %{status: :offline},
  seo: %{description: "The first page of a new Layercaker site: edit it in the admin."},
  layers: [
    %{data: %{__type__: :text_page_title, heading: "Welcome"}},
    %{data: %{__type__: :text_content, markdown: "Edit me in the admin."}},
    %{data: %{__type__: :text_quote, quote: "Content is just Elixir data.", author: "Layercaker"}}
  ]
}
