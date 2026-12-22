defmodule Rdmkit.Pages do
  @moduledoc "The pages: `.exs` files in `priv/content/pages`. See `Layercaker.Collection`."
  use Layercaker.Collection,
    schema: Rdmkit.Pages.Page,
    path: "priv/content/pages",
    otp_app: :rdmkit
end
