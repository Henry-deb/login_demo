defmodule LoginDemoWeb.Router do
  use LoginDemoWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, {LoginDemoWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  # If you want API routes later
  # pipeline :api do
  #   plug :accepts, ["json"]
  # end

  scope "/", LoginDemoWeb do
    pipe_through :browser

    # Homepage points to the login page
    get "/", PageController, :login
  end

  # Other scopes may use custom stacks.
  # scope "/api", LoginDemoWeb do
  #   pipe_through :api
  # end
end

