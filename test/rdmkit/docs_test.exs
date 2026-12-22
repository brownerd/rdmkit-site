defmodule Rdmkit.DocsTest do
  use RdmkitWeb.ConnCase

  test "loads its entries" do
    assert %{title: "First doc"} = Rdmkit.Docs.get("first-doc")
    assert Rdmkit.Docs.order() == :custom
  end

  test "its page renders", %{conn: conn} do
    html = conn |> get("/docs/first-doc") |> html_response(200)
    assert html =~ "First doc"
  end
end
