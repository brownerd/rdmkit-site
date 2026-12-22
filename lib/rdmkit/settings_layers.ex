defmodule Rdmkit.SettingsLayers do
  @moduledoc "The layers the admin's Site and Settings section holds (Layercaker's own)."
  use Layercaker.Registry,
    builtin: false,
    layers: [Layercaker.Schema.Layers.Site, Layercaker.Schema.Layers.Settings]
end
