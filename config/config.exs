# This file is responsible for configuring your application
# and its dependencies with the aid of the Config module.
#
# This configuration file is loaded before any dependency and
# is restricted to this project.

# General application configuration
import Config

config :majincafe,
  ecto_repos: [Majincafe.Repo],
  generators: [timestamp_type: :utc_datetime]

# Configures the endpoint
config :majincafe, MajincafeWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Bandit.PhoenixAdapter,
  render_errors: [
    formats: [html: MajincafeWeb.ErrorHTML, json: MajincafeWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: Majincafe.PubSub,
  live_view: [signing_salt: "PpULCXD2"]

# Configures the mailer
#
# By default it uses the "Local" adapter which stores the emails
# locally. You can see the emails in your browser, at "/dev/mailbox".
#
# For production it's recommended to configure a different adapter
# at the `config/runtime.exs`.
config :majincafe, Majincafe.Mailer, adapter: Swoosh.Adapters.Local

# Configure esbuild (the version is required)
config :esbuild,
  version: "0.17.11",
  majincafe: [
    args:
      ~w(js/app.js --bundle --target=es2022 --outdir=../priv/static/assets/js --external:/fonts/* --external:/images/*),
    cd: Path.expand("../assets", __DIR__),
    env: %{"NODE_PATH" => Path.expand("../deps", __DIR__)}
  ]

# Configure tailwind (the version is required)
config :tailwind,
  version: "4.0.9",
  majincafe: [
    args: ~w(
      --input=assets/css/app.css
      --output=priv/static/assets/css/app.css
    ),
    cd: Path.expand("..", __DIR__)
  ]

# Configures Elixir's Logger
config :logger, :default_formatter,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

# Use Jason for JSON parsing in Phoenix
config :phoenix, :json_library, Jason

# Import environment specific config. This must remain at the bottom
# of this file so it overrides the configuration defined above.
import_config "#{config_env()}.exs"

config :uuid_v7,
  default_generator: UUIDv7.TimeOrderedGenerator

config :majincafe, Majincafe.Repo,
  start_apps_before_migration: [:uuid_v7],
  migration_primary_key: [type: :binary_id],
  migration_foreign_key: [type: :binary_id]

config :flop, repo: Majincafe.Repo
