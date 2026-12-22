defmodule Rdmkit.Settings do
  @moduledoc "The site's settings: `priv/content/settings/site.exs`, edited in the admin's Settings sections."
  use Layercaker.Collection,
    schema: Rdmkit.Settings.Entry,
    path: "priv/content/settings",
    otp_app: :rdmkit,
    new_layers: [:site],
    split: [:nav, :redirects, :footer]
end
