%{
  title: "First blog",
  metadata: %{
    date_created: ~N[2026-12-19 11:52:15],
    status: :offline
  },
  seo: %{
    description: "A sample blog for Blogs: edit it, or delete it, in the admin."
  },
  layers: [
    %{data: %{__type__: :text_page_title, heading: "First blog"}},
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        First blog is a sample entry for Blogs. Edit it, or delete it, in the admin.
        """
      }
    },
    %{data: %{__type__: :post_author, author: "first-author"}}
  ]
}
