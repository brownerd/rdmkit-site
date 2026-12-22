defmodule Rdmkit.NavLayers do
  @moduledoc "The layers the admin's Nav section holds (Layercaker's own)."
  use Layercaker.Registry,
    builtin: false,
    layers: [Layercaker.Schema.Layers.Nav]
end
