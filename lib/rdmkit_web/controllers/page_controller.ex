defmodule RdmkitWeb.PageController do
  use RdmkitWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
