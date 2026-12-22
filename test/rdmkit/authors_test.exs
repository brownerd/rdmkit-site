defmodule Rdmkit.AuthorsTest do
  use RdmkitWeb.ConnCase

  test "loads its entries" do
    assert %{title: "First author"} = Rdmkit.Authors.get("first-author")
    assert Rdmkit.Authors.order() == :title
  end

  test "its page renders", %{conn: conn} do
    html = conn |> get("/authors/first-author") |> html_response(200)
    assert html =~ "First author"
  end
end
