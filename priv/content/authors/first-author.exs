%{
  title: "First author",
  metadata: %{
    date_created: ~N[2026-12-19 11:52:17],
    status: :offline
  },
  seo: %{
    description: "A sample author for Authors: edit it, or delete it, in the admin."
  },
  layers: [
    %{data: %{__type__: :text_page_title, heading: "First author"}},
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        First author is a sample entry for Authors. Edit it, or delete it, in the admin.
        """
      }
    },
    %{data: %{__type__: :list_works}}
  ]
}
