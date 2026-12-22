defmodule RdmkitWeb.ProjectHTML do
  use RdmkitWeb, :html
  # layerify_page/1 renders any registered layer with its own component
  # (or the registry's :components override)
  use Layercaker.LayerDataToComponent, registry: Rdmkit.Layers

  embed_templates "project_html/*"
end
