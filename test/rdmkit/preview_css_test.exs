defmodule Rdmkit.PreviewCssTest do
  use ExUnit.Case, async: true

  # The editor's preview is a pane of the admin, so the site's layers take their sizes from
  # --sw-page (the page's width), not from the window. See the top of assets/css/site.css.

  @site File.read!("assets/css/site.css")
  @theme File.read!("assets/css/theme.css")

  test "the type sizes in site.css are the theme's" do
    for step <- 1..5 do
      [_, min, base, vw, max] =
        Regex.run(~r/--rdm-step-#{step}: clamp\((\S+), (\S+) \+ ([\d.]+)vw, (\S+)\);/, @theme)

      [_, site_min, site_base, share, site_max] =
        Regex.run(
          ~r/--rdm-step-#{step}: clamp\((\S+), (\S+) \+ ([\d.]+) \* var\(--sw-page\), (\S+)\);/,
          @site
        )

      assert {site_min, site_base, site_max} == {min, base, max}, "--rdm-step-#{step}"
      assert_in_delta String.to_float(share) * 100, String.to_float(vw), 0.00001
    end
  end

  test "the layers don't use the window's width" do
    [_, layers] = String.split(@site, "/* -- Mark hero", parts: 2)
    refute layers =~ ~r/\d(vw|vi)\b/
    refute layers =~ ~r/@media[^{]*width/
  end
end
