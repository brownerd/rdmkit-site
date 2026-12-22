%{
  title: "Alternate homepage",
  slug: "alternate-homepage",
  metadata: %{status: :offline},
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "Your alternate homepage",
        subtitle: "A second homepage, waiting on standby for the day you need one.",
        background_color: "night",
        text_color: "white"
      }
    },
    %{data: %{__type__: :text_simple_section_heading, heading: "Why it's here"}},
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Sooner or later a site needs a second homepage: a launch, a sale, an event, a new season. In most CMS platforms you tear your only homepage down, build the new one in its place, and rebuild the old one when it's over. That's a lot of thrash and unnecessary rebuilding.

        Here you keep both. This page waits on standby, and your main homepage stays exactly as it is. You may never need an alternate homepage, but when you do, it's already set up, and switching back and forth is one click.
        """
      }
    },
    %{data: %{__type__: :text_simple_section_heading, heading: "How it works"}},
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        - In the admin's dashboard, open **Homepages**. The homepage serving `/` is **live**; the others are on **standby**.
        - Click **Make live** on this one and it serves `/` right away. The main homepage goes on standby, untouched.
        - Click **Make live** on the main homepage to switch back. Nothing is lost either way.
        - For a campaign with dates, open a homepage's **Scheduling** tab and set when it publishes and unpublishes. When the window ends, the main homepage comes back by itself.
        - Need a third? Use a homepage's copy button to start a new one from its layers.
        """
      }
    },
    %{data: %{__type__: :text_simple_section_heading, heading: "Don't need it?"}},
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Delete this homepage. Nothing else depends on it, and Site health won't mention it. The main homepage, `home`, can't be deleted: it's what serves `/` whenever no other homepage is live.
        """
      }
    }
  ]
}
