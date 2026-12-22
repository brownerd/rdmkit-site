defmodule Rdmkit.Homepages do
  @moduledoc "The homepages: `.exs` files in `priv/content/homepages`. The default is home; a campaign homepage serves `/` while it's live. See `Layercaker.Homepage`."
  use Layercaker.Collection,
    schema: Rdmkit.Homepages.Page,
    path: "priv/content/homepages",
    otp_app: :rdmkit,
    public_path: "/",
    homepage: "home",
    new_layers: [:homepage_headline, :text_content]

  @doc "The homepage serving `/` now: a live campaign, else the default."
  def home!, do: live!()
end
