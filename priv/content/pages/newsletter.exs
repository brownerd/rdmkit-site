%{
  title: "Newsletter",
  slug: "newsletter",
  metadata: %{status: :offline},
  layers: [
    %{data: %{__type__: :text_page_title, heading: "Newsletter"}},
    %{
      data: %{
        __type__: :text_content,
        markdown:
          "Sign up for news. Point the form's address at your newsletter service, then make this page live."
      }
    },
    %{
      data: %{
        __type__: :ui_newsletter,
        text: "A demo form: it posts to example.com, so nobody is subscribed.",
        action: "https://example.com/newsletter/subscribe"
      }
    }
  ]
}
