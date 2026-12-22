defmodule Rdmkit.RedirectLayers do
  @moduledoc "The layers the admin's Redirects section holds (Layercaker's own)."
  use Layercaker.Registry,
    builtin: false,
    layers: [Layercaker.Schema.Layers.Redirects]
end
