defmodule Rdmkit.AuthorsTest do
  use RdmkitWeb.ConnCase

  test "loads its entries" do
    assert %{title: "First author"} = Rdmkit.Authors.get("first-author")
    assert Rdmkit.Authors.order() == :title
  end

  test "the starter entry is offline", %{conn: conn} do
    assert_error_sent 404, fn -> get(conn, "/authors/first-author") end
  end
end
