# This file is responsible for configuring your application
# and its dependencies with the aid of the Config module.
#
# This configuration file is loaded before any dependency and
# is restricted to this project.

# General application configuration
import Config

config :mdex_native, syntax_highlighter: :lumis

config :layercaker,
  forms: [from: "My Site <no-reply@example.com>", delivery: Layercaker.Forms.Delivery.Log],
  markdown_rules: [:no_images, :no_headings, :no_tables, max_code_lines: 2],
  settings: Rdmkit.Settings,
  # the classes of <main> in Layouts.site, so the editor's previews look like the page:
  # rdmkit's prose, and this site's columns and sizes (assets/css/site.css)
  preview_class: "rdm sw-page"

# the site's look: colors, fonts, type (config/theme.exs)
config :layercaker, Config.Reader.read!(Path.expand("theme.exs", __DIR__))[:layercaker]

config :rdmkit,
  generators: [timestamp_type: :utc_datetime]

# Configure the endpoint
config :rdmkit, RdmkitWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Bandit.PhoenixAdapter,
  render_errors: [
    formats: [html: RdmkitWeb.ErrorHTML, json: RdmkitWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: Rdmkit.PubSub,
  live_view: [signing_salt: "5L2oRsjc"]

# Configure LiveView
config :phoenix_live_view,
  # the attribute set on all root tags. Used for Phoenix.LiveView.ColocatedCSS.
  root_tag_attribute: "phx-r"

# Configure the mailer
#
# By default it uses the "Local" adapter which stores the emails
# locally. You can see the emails in your browser, at "/dev/mailbox".
#
# For production it's recommended to configure a different adapter
# at the `config/runtime.exs`.
config :rdmkit, Rdmkit.Mailer, adapter: Swoosh.Adapters.Local

# Configure esbuild (the version is required)
config :esbuild,
  version: "0.25.4",
  rdmkit: [
    args:
      ~w(js/app.js --bundle --target=es2022 --outdir=../priv/static/assets/js --external:/fonts/* --external:/images/* --alias:@=.),
    cd: Path.expand("../assets", __DIR__),
    env: %{
      "NODE_PATH" => [
        Path.expand("../deps", __DIR__),
        Mix.Project.build_path(),
        Path.expand("../../../../Layercaker/dev/layercaker", __DIR__)
      ]
    }
  ]

# Configure tailwind (the version is required)
config :tailwind,
  version: "4.3.3",
  rdmkit: [
    args: ~w(
      --input=assets/css/app.css
      --output=priv/static/assets/css/app.css
    ),
    cd: Path.expand("..", __DIR__),
    env: %{"NODE_PATH" => [Path.expand("../deps", __DIR__), Mix.Project.build_path()]}
  ]

# Configure Elixir's Logger
config :logger, :default_formatter,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

# Use Jason for JSON parsing in Phoenix
config :phoenix, :json_library, Jason

# Import environment specific config. This must remain at the bottom
# of this file so it overrides the configuration defined above.
# The site's collections (Collection List layers, link checks)
config :layercaker, :collections,
  homepages: Rdmkit.Homepages,
  pages: Rdmkit.Pages,
  blogs: Rdmkit.Blogs,
  authors: Rdmkit.Authors,
  docs: Rdmkit.Docs,
  projects: Rdmkit.Projects

import_config "#{config_env()}.exs"
