defmodule RdmkitWeb.BlogController do
  use RdmkitWeb, :controller

  # online entries only: an offline or missing slug is a 404
  def show(conn, %{"slug" => slug}) do
    conn
    |> put_view(html: RdmkitWeb.BlogHTML)
    |> render(:show, layout: false, page: Rdmkit.Blogs.get_online!(slug))
  end
end
