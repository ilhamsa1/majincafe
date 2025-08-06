defmodule MajincafeWeb.Router do
  # alias Hex.API.Auth
  use MajincafeWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {MajincafeWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
    plug :fetch_session
  end

  pipeline :api_protected do
    plug :accepts, ["json"]
    plug MajincafeWeb.Plugs.Authenticate
  end


  scope "/", MajincafeWeb do
    pipe_through :browser

    get "/", PageController, :home
  end

  # Other scopes may use custom stacks.
  # scope "/api", MajincafeWeb do
  #   pipe_through :api
  # end

  scope "/api", MajincafeWeb.Api do
    pipe_through :api

    post "/otp/request", Auth.OtpController, :request
    post "/otp/verify", Auth.OtpController, :verify

    # resources "/users", Auth.UserController, except: [:new, :edit]
    post "/refresh-token", Auth.AuthController, :refresh

    # get "/session", Auth.UserController, :session
    post "/register", Cafe.RegisterController, :register
    post "/login", Cafe.CafeController, :login
  end

    scope "/api", MajincafeWeb.Api do
      pipe_through [:api, :api_protected]

      # post "/otp/request", Auth.OtpController, :request
      # post "/otp/verify", Auth.OtpController, :verify

      # resources "/users", Auth.UserController, except: [:new, :edit]

      get "/session", Auth.UserController, :session
      get "/tables", Table.TableController, :index
      post "/tables", Table.TableController, :create
      put "/tables/:id", Table.TableController, :update
      delete "/tables/:id", Table.TableController, :delete
      # post "/register", Cafe.RegisterController, :register
      # post "/login", Cafe.CafeController, :login
    end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:majincafe, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: MajincafeWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
