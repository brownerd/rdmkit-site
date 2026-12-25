defmodule RdmkitWeb.PageControllerTest do
  use RdmkitWeb.ConnCase

  test "GET /", %{conn: conn} do
    document = page(conn, ~p"/")

    assert Enum.count(LazyHTML.query(document, "main.rdm h1")) == 1
    assert Enum.count(LazyHTML.query(document, "main .mark-hero__layer")) == 1
    assert Enum.count(LazyHTML.query(document, "main .grid-lab__layer")) == 1
  end

  test "GET /:slug is a 404 for an offline page", %{conn: conn} do
    for slug <- ~w(newsletter welcome work) do
      assert_error_sent 404, fn -> get(conn, "/#{slug}") end
    end
  end

  test "every online page has one h1, the nav, the footer and the tools", %{conn: conn} do
    for path <-
          ["/", "/docs", "/blog", "/extra-reading", "/elements"] ++
            paths(Rdmkit.Docs, "/docs") ++ paths(Rdmkit.Blogs, "/blog") do
      document = page(conn, path)

      assert Enum.count(LazyHTML.query(document, "main.rdm h1")) == 1, path
      assert Enum.count(LazyHTML.query(document, "header nav a")) > 0, path
      assert Enum.count(LazyHTML.query(document, "main.rdm ~ footer")) == 1, path
      assert Enum.count(LazyHTML.query(document, "#rdm-tools button")) == 3, path
    end
  end

  test "Docs and Blog link every online entry", %{conn: conn} do
    for {index, collection} <- [{"/docs", Rdmkit.Docs}, {"/blog", Rdmkit.Blogs}] do
      document = page(conn, index)

      for path <- paths(collection, index) do
        assert Enum.count(LazyHTML.query(document, ~s(main a[href="#{path}"]))) > 0, path
      end
    end
  end

  test "the old site's addresses redirect to pages that exist", %{conn: conn} do
    for path <- ["/cpl.html", "/mzr.html", "/mor.html", "/fun.html"] do
      to = conn |> get(path) |> redirected_to(301)
      assert conn |> get(to) |> html_response(200)
    end
  end

  defp page(conn, path),
    do: conn |> get(path) |> html_response(200) |> LazyHTML.from_document()

  defp paths(collection, prefix) do
    for entry <- collection.list(), Layercaker.Collection.online?(entry) do
      "#{prefix}/#{entry.slug}"
    end
  end
end
