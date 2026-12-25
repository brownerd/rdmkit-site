%{
  title: "Phoenix LiveView",
  metadata: %{
    date_created: ~N[2026-12-25 11:54:00],
    status: :online,
    position: "s"
  },
  seo: %{
    description: "Keep the baseline grid through LiveView patches and live navigation."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "Phoenix LiveView",
        subtitle: "It measures again after every patch.",
        size: :xxl
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        LiveView patches the page in place, and a patch can take away the heights and offsets rdmkit's scripts set. This version starts rdmkit once and measures again after each patch, before the browser paints.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Install it"
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "shell",
        code: """
        npm i --save-exact @brownerd/rdmkit --prefix assets
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Connect it"
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "javascript",
        code: """
        import rdmkitLive from "@brownerd/rdmkit/phoenix"

        const rdmkit = rdmkitLive({ dev: false })

        const liveSocket = new LiveSocket("/live", Socket, {
          params: { _csrf_token: csrfToken },
          dom: rdmkit.dom(),
        })
        """,
        filename: "assets/js/app.js"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Set `dev: true` while you're building, and the grid is two commas away. For the CSS, Phoenix 1.8 already has Tailwind v4 and daisyUI: follow [Tailwind and daisyUI](/docs/tailwind-and-daisyui).
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "With Layercaker"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        This site is made with Layercaker, a file-based CMS for Phoenix. Its layers are whole rows tall, so a page put together in its editor starts on the grid and stays there.
        """
      }
    }
  ]
}
