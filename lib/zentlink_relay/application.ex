defmodule ZentlinkRelay.Application do
  use Application

  @impl true
  def start(_type, _args) do
    config =
      ZentlinkRelay.Config.normalize(
        Application.get_env(:zentlink_relay, :runtime, ZentlinkRelay.Config.defaults())
      )

    children = [
      {DNSCluster, query: config.cluster_query || :ignore},
      {ZentlinkRelay.StaticCluster, nodes: config.cluster_nodes},
      {ZentlinkRelay.Drain, config.drain},
      ZentlinkRelay.Metrics,
      {ZentlinkRelay.RuntimeSupervisor, config}
    ]

    Supervisor.start_link(children, strategy: :one_for_one, name: ZentlinkRelay.Supervisor)
  end
end
