defmodule Rdmkit.HomepageLayers do
  @moduledoc "The layers a homepage can hold: the built-ins except Previous / Next."
  use Layercaker.Registry,
    builtin: [except: [:ui_prev_next]],
    layers: []
end
