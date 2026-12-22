defmodule Rdmkit.Settings.FooterLayer do
  @moduledoc "One layer of the settings entry's `footer` list (from `Rdmkit.FooterLayers`)."
  use Layercaker.PageLayer, registry: Rdmkit.FooterLayers
end
