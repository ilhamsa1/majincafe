defmodule Majincafe.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      MajincafeWeb.Telemetry,
      Majincafe.Repo,
      {DNSCluster, query: Application.get_env(:majincafe, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Majincafe.PubSub},
      # Start a worker by calling: Majincafe.Worker.start_link(arg)
      # {Majincafe.Worker, arg},
      # Start to serve requests, typically the last entry
      MajincafeWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Majincafe.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    MajincafeWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
