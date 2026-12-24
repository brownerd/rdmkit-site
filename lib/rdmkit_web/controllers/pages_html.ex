defmodule RdmkitWeb.PagesHTML do
  use RdmkitWeb, :html
  # layerify_layers/2 draws a page's layers, each with its own component
  use Layercaker.LayerDataToComponent, registry: Rdmkit.Layers

  embed_templates "pages_html/*"
end
