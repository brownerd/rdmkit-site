%{
  title: "Home",
  slug: "home",
  metadata: %{status: :online},
  seo: %{description: "A new Layercaker site: edit this homepage in the admin."},
  layers: [
    %{
      data: %{
        __type__: :homepage_headline,
        headline: "Welcome to your new site",
        subheading:
          "Edit this homepage in the admin, at /admin. It's the default: a campaign homepage can take over / for a while, and this one comes back when it ends.",
        background_color: "#15131f",
        text_color: :light
      }
    },
    %{data: %{__type__: :text_section_heading, heading: "Build it out of layers"}},
    %{
      data: %{
        __type__: :text_content,
        markdown:
          "Each part of a page is a layer: a heading, text, an image, a form. Add, reorder and edit them in the admin."
      }
    }
  ]
}
