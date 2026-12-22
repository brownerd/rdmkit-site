defmodule Rdmkit.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      RdmkitWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:rdmkit, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Rdmkit.PubSub},
      # Start a worker by calling: Rdmkit.Worker.start_link(arg)
      # {Rdmkit.Worker, arg},
      # Start to serve requests, typically the last entry
      RdmkitWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Rdmkit.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    RdmkitWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
