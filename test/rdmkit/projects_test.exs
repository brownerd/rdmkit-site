defmodule Rdmkit.ProjectsTest do
  use RdmkitWeb.ConnCase

  test "loads its entries" do
    assert %{title: "First project"} = Rdmkit.Projects.get("first-project")
    assert Rdmkit.Projects.order() == :custom
  end

  test "the starter entry is offline", %{conn: conn} do
    assert_error_sent 404, fn -> get(conn, "/work/first-project") end
  end
end
