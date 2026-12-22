defmodule Rdmkit.Settings.SettingsLayer do
  @moduledoc "One layer of the settings entry's `layers` list (from `Rdmkit.SettingsLayers`)."
  use Layercaker.PageLayer, registry: Rdmkit.SettingsLayers
end
