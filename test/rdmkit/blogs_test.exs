defmodule Rdmkit.BlogsTest do
  use RdmkitWeb.ConnCase

  test "loads its entries" do
    assert %{title: "First blog"} = Rdmkit.Blogs.get("first-blog")
    assert Rdmkit.Blogs.order() == :newest
  end

  test "its page renders", %{conn: conn} do
    html = conn |> get("/blog/first-blog") |> html_response(200)
    assert html =~ "First blog"
  end
end
