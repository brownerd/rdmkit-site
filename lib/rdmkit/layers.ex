defmodule Rdmkit.Layers do
  @moduledoc "The layers this app uses: Layercaker's built-ins plus your own (add them to `:layers`)."
  use Layercaker.Registry,
    layers: [
      Layercaker.Schema.Layers.UiSearch,
      Layercaker.Schema.Layers.PostAuthor,
      Rdmkit.Layers.GridLab,
      Rdmkit.Layers.SwissIndex,
      Rdmkit.Layers.TypePoster,
      Rdmkit.Layers.ColumnStripes,
      Rdmkit.Layers.Overprint,
      Rdmkit.Layers.TypeLesson,
      Rdmkit.Layers.PosterTitle,
      Rdmkit.Layers.ElementSheet
    ]
end
