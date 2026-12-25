defmodule RdmkitWeb.DocController do
  use RdmkitWeb, :controller

  # online entries only: an offline or missing slug is a 404
  def show(conn, %{"slug" => slug}) do
    conn
    |> put_view(html: RdmkitWeb.DocHTML)
    |> render(:show,
      layout: false,
      page: Rdmkit.Docs.get_online!(slug),
      docs: Enum.filter(Rdmkit.Docs.list(), &Layercaker.Collection.online?/1)
    )
  end
end
