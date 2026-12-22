defmodule Rdmkit.Pages.PageLayer do
  @moduledoc "One layer of a page: a key plus data of any type in `Rdmkit.Layers`."
  use Layercaker.PageLayer, registry: Rdmkit.Layers
end
