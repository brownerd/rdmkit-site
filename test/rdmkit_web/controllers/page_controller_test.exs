defmodule RdmkitWeb.PageControllerTest do
  use RdmkitWeb.ConnCase

  test "GET /", %{conn: conn} do
    document = conn |> get(~p"/") |> html_response(200) |> LazyHTML.from_document()

    assert Enum.count(LazyHTML.query(document, "main.rdm h1")) == 1
    assert LazyHTML.text(LazyHTML.query(document, "h1")) =~ "Welcome to your new site"
  end

  test "GET /:slug shows an online page", %{conn: conn} do
    document = conn |> get(~p"/welcome") |> html_response(200) |> LazyHTML.from_document()

    assert LazyHTML.text(LazyHTML.query(document, "main.rdm h1")) =~ "Welcome"
  end

  test "GET /:slug is a 404 for an offline page", %{conn: conn} do
    assert_error_sent 404, fn -> get(conn, ~p"/newsletter") end
  end
end
