defmodule RdmkitWeb.PageController do
  use RdmkitWeb, :controller

  # the homepage serving "/": a live campaign, else the default
  # (priv/content/homepages/home.exs), edited in the admin. See Layercaker.Homepage
  def home(conn, _params) do
    render(conn, :home, layout: false, page: Rdmkit.Homepages.home!())
  end
end
