%{
  title: "First doc",
  metadata: %{
    date_created: ~N[2026-12-19 11:52:19],
    status: :offline
  },
  seo: %{
    description: "A sample doc for Docs: edit it, or delete it, in the admin."
  },
  layers: [
    %{data: %{__type__: :text_page_title, heading: "First doc"}},
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        First doc is a sample entry for Docs. Edit it, or delete it, in the admin.
        """
      }
    }
  ]
}
