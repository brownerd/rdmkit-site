defmodule Rdmkit.HomepageLayers do
  @moduledoc "The layers a homepage can hold: the built-ins except Previous / Next."
  use Layercaker.Registry,
    builtin: [except: [:ui_prev_next]],
    layers: [
      Rdmkit.Layers.MarkHero,
      Rdmkit.Layers.SwissIndex,
      Rdmkit.Layers.GridLab,
      Rdmkit.Layers.TypePoster,
      Rdmkit.Layers.ColumnStripes,
      Rdmkit.Layers.Overprint,
      Rdmkit.Layers.TypeLesson,
      Rdmkit.Layers.PosterTitle,
      Rdmkit.Layers.ElementSheet
    ]
end
