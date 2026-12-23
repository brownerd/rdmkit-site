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

  test "every page has the site's nav and footer", %{conn: conn} do
    for path <- ["/", "/welcome", "/docs/first-doc", "/blog/first-blog", "/work/first-project"] do
      document = conn |> get(path) |> html_response(200) |> LazyHTML.from_document()

      assert Enum.count(LazyHTML.query(document, "header nav a")) == 4
      assert Enum.count(LazyHTML.query(document, "main.rdm + footer")) == 1
    end
  end

  test "Docs, Work and Blog list their entries", %{conn: conn} do
    for {path, entry} <- [
          {"/docs", "/docs/first-doc"},
          {"/work", "/work/first-project"},
          {"/blog", "/blog/first-blog"}
        ] do
      document = conn |> get(path) |> html_response(200) |> LazyHTML.from_document()
      assert Enum.count(LazyHTML.query(document, ~s(main a[href="#{entry}"]))) > 0
    end
  end
end
