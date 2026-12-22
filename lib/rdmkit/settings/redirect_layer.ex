defmodule Rdmkit.Settings.RedirectLayer do
  @moduledoc "One layer of the settings entry's `redirects` list (from `Rdmkit.RedirectLayers`)."
  use Layercaker.PageLayer, registry: Rdmkit.RedirectLayers
end
