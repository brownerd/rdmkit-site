defmodule RdmkitWeb.Router do
  use RdmkitWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {RdmkitWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", RdmkitWeb do
    pipe_through :browser

    get "/work/:slug", ProjectController, :show

    get "/docs/:slug", DocController, :show

    get "/authors/:slug", AuthorController, :show

    get "/blog/:slug", BlogController, :show

    get "/", PageController, :home
  end

  # Other scopes may use custom stacks.
  # scope "/api", RdmkitWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:rdmkit, :dev_routes) do
    import Layercaker.Router

    scope "/" do
      pipe_through :browser

      layercaker_admin "/admin",
        collections: [
          homepages: Rdmkit.Homepages,
          pages: Rdmkit.Pages,
          blogs: Rdmkit.Blogs,
          authors: Rdmkit.Authors,
          docs: Rdmkit.Docs,
          projects: Rdmkit.Projects
        ],
        # edited in the dashboard's Settings sections (Site, Nav, Footer, ...)
        settings: Rdmkit.Settings,
        registry: Rdmkit.Layers
    end

    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: RdmkitWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end

  scope "/" do
    pipe_through :browser

    # what the Form layer posts to (Layercaker.Forms)
    require Layercaker.Router
    Layercaker.Router.layercaker_forms()
  end

  # the last route: a page of the pages collection, at /:slug (mix layercaker.gen.pages)
  scope "/", RdmkitWeb do
    pipe_through :browser

    get "/:slug", PagesController, :show
  end
end
