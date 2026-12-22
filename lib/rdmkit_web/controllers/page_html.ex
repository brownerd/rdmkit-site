defmodule RdmkitWeb.PageHTML do
  @moduledoc """
  This module contains pages rendered by PageController.

  See the `page_html` directory for all templates available.
  """
  use RdmkitWeb, :html
  # layerify_page/3 renders any registered layer with its own component
  use Layercaker.LayerDataToComponent, registry: Rdmkit.Layers

  embed_templates "page_html/*"
end
