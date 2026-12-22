defmodule Rdmkit.Homepages.PageLayer do
  @moduledoc "One layer of a homepage: a key plus data of any type in `Rdmkit.HomepageLayers`."
  use Layercaker.PageLayer, registry: Rdmkit.HomepageLayers
end
