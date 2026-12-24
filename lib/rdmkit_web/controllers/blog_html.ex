defmodule RdmkitWeb.BlogHTML do
  use RdmkitWeb, :html
  # layerify_layers/2 draws a page's layers, each with its own component
  # (or the registry's :components override)
  use Layercaker.LayerDataToComponent, registry: Rdmkit.Layers

  embed_templates "blog_html/*"
end
