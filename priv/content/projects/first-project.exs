%{
  title: "First project",
  metadata: %{
    date_created: ~N[2026-12-19 11:52:21],
    status: :offline
  },
  seo: %{
    description: "A sample project for Projects: edit it, or delete it, in the admin."
  },
  layers: [
    %{data: %{__type__: :text_page_title, heading: "First project"}},
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        First project is a sample entry for Projects. Edit it, or delete it, in the admin.
        """
      }
    }
  ]
}
