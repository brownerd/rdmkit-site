defmodule Rdmkit.Pages do
  @moduledoc "The pages: `.exs` files in `priv/content/pages`. See `Layercaker.Collection`."
  use Layercaker.Collection,
    schema: Rdmkit.Pages.Page,
    path: "priv/content/pages",
    otp_app: :rdmkit,
    # a new entry starts with these: its title is the page's h1
    new_layers: [:text_page_title, :text_content]
end
