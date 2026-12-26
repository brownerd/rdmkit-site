defmodule Rdmkit.PreviewCssTest do
  use ExUnit.Case, async: true

  # The editor's preview is a pane of the admin, so the site's layers take their sizes from
  # --sw-page (the page's width), not from the window. See the top of assets/css/site.css.

  @site File.read!("assets/css/site.css")

  test "the layers don't use the window's width" do
    [_, layers] = String.split(@site, "/* -- Mark hero", parts: 2)
    refute layers =~ ~r/\d(vw|vi)\b/
    refute layers =~ ~r/@media[^{]*width/
  end
end
