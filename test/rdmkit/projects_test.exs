defmodule Rdmkit.ProjectsTest do
  use RdmkitWeb.ConnCase

  test "loads its entries" do
    assert %{title: "First project"} = Rdmkit.Projects.get("first-project")
    assert Rdmkit.Projects.order() == :custom
  end

  test "its page renders", %{conn: conn} do
    html = conn |> get("/work/first-project") |> html_response(200)
    assert html =~ "First project"
  end
end
