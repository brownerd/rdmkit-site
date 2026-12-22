defmodule Rdmkit.Layers do
  @moduledoc "The layers this app uses: Layercaker's built-ins plus your own (add them to `:layers`)."
  use Layercaker.Registry,
    layers: [Layercaker.Schema.Layers.UiSearch, Layercaker.Schema.Layers.PostAuthor]
end
