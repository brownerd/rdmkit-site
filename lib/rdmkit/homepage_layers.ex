defmodule Rdmkit.HomepageLayers do
  @moduledoc "The layers a homepage can hold: the built-ins except the Page Title (its one h1 is the Homepage Headline) and Previous / Next."
  use Layercaker.Registry,
    builtin: [except: [:text_page_title, :ui_prev_next]],
    layers: []
end
