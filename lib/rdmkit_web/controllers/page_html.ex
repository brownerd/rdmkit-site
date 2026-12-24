defmodule RdmkitWeb.PageHTML do
  @moduledoc """
  This module contains pages rendered by PageController.

  See the `page_html` directory for all templates available.
  """
  use RdmkitWeb, :html
  # layerify_layers/2 draws a page's layers, each with its own component
  use Layercaker.LayerDataToComponent, registry: Rdmkit.Layers

  embed_templates "page_html/*"
end
