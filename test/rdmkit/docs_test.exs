defmodule Rdmkit.DocsTest do
  use RdmkitWeb.ConnCase

  test "loads its entries" do
    assert %{title: "The grid"} = Rdmkit.Docs.get("the-grid")
    assert Rdmkit.Docs.order() == :custom
  end

  test "its page renders", %{conn: conn} do
    document = conn |> get("/docs/the-grid") |> html_response(200) |> LazyHTML.from_document()
    assert LazyHTML.text(LazyHTML.query(document, "main.rdm h1")) =~ "The grid"
  end
end
