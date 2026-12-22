defmodule Rdmkit.FooterLayers do
  @moduledoc "The layers the admin's Footer section holds (Layercaker's own)."
  use Layercaker.Registry,
    builtin: false,
    layers: [Layercaker.Schema.Layers.Footer]
end
