%{
  title: "Tailwind and daisyUI",
  metadata: %{
    date_created: ~N[2026-12-25 11:55:00],
    status: :online,
    position: "o"
  },
  seo: %{
    description:
      "Use rdmkit with Tailwind CSS v4 and daisyUI 5: layer order, row utilities and theme colors."
  },
  layers: [
    %{
      data: %{
        __type__: :text_page_title,
        heading: "Tailwind and daisyUI",
        subtitle: "Your utilities still win.",
        size: :xxl
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "The order matters"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Put this line first. It places rdmkit after Tailwind's reset and before components and utilities, so your classes always win over it.
        """
      }
    },
    %{
      data: %{
        __type__: :code,
        language: "css",
        code: """
        @layer theme, base, rdm, components, utilities;
        @import "tailwindcss";
        @plugin "daisyui";
        @import "@brownerd/rdmkit/tailwind";
        @import "@brownerd/rdmkit/tailwind/daisyui";
        """,
        filename: "app.css"
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "Utilities in rows"
      }
    },
    %{
      data: %{
        __type__: :text_table,
        markdown: """
        | Class | What it does |
        | --- | --- |
        | `mt-rlh-2` | Two rows of margin above |
        | `py-rlh-1` | A row of padding above and below |
        | `h-rlh-3` | Three rows tall |
        | `leading-rlh-2` | A line height of two rows |
        | `text-step-5` | The size of an h1 |
        | `rdm-text` | Trims one block onto the grid |
        """
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Tailwind's own `text-xs` to `text-9xl` get line heights in whole rows as well.
        """
      }
    },
    %{
      data: %{
        __type__: :text_simple_section_heading,
        heading: "daisyUI"
      }
    },
    %{
      data: %{
        __type__: :text_content,
        markdown: """
        Buttons and fields are one, two or three rows. Cards, alerts, tables, tabs and menus are whole rows, and table borders become shadows. rdmkit's colors come from the daisyUI theme, on the page and on any element with a `data-theme`.
        """
      }
    }
  ]
}
