import Config

if config_env() == :prod do
  {:ok, operations} = ZentlinkRelay.Config.load()

  config :zentlink_relay,
    runtime: operations
end
