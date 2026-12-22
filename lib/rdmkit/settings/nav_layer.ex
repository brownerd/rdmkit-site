defmodule Rdmkit.Settings.NavLayer do
  @moduledoc "One layer of the settings entry's `nav` list (from `Rdmkit.NavLayers`)."
  use Layercaker.PageLayer, registry: Rdmkit.NavLayers
end
