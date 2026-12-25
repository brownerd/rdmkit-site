defmodule Rdmkit.BlogsTest do
  use RdmkitWeb.ConnCase

  test "loads its entries" do
    assert %{title: "One pixel, ninety-three baselines"} =
             Rdmkit.Blogs.get("one-pixel-ninety-three-baselines")

    assert Rdmkit.Blogs.order() == :newest
  end

  test "its page renders", %{conn: conn} do
    document =
      conn
      |> get("/blog/one-pixel-ninety-three-baselines")
      |> html_response(200)
      |> LazyHTML.from_document()

    assert LazyHTML.text(LazyHTML.query(document, "main.rdm h1")) =~
             "One pixel, ninety-three baselines"
  end
end
