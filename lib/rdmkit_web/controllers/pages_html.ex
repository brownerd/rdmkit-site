defmodule RdmkitWeb.PagesHTML do
  use RdmkitWeb, :html
  # layerify_page/3 renders any registered layer with its own component
  use Layercaker.LayerDataToComponent, registry: Rdmkit.Layers

  embed_templates "pages_html/*"
end
