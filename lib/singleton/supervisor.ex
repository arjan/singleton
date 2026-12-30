defmodule Singleton.Supervisor do
  @moduledoc """
  Singleton supervisor.

  Options are taken from the `:dynamic_supervisor` application environment of
  `:singleton`, overridden by those given to `start_link/1`. The
  `DynamicSupervisor` init options (`:strategy`, `:max_restarts`,
  `:max_seconds`, `:max_children` and `:extra_arguments`) configure the
  supervisor; the others, such as `:name`, are passed on when starting it.
  """

  use DynamicSupervisor

  require Logger

  @init_options [
    :strategy,
    :max_restarts,
    :max_seconds,
    :max_children,
    :extra_arguments
  ]

  def start_link(override_opts \\ []) do
    {init_opts, start_opts} =
      :singleton
      |> Application.get_env(:dynamic_supervisor, [])
      |> Keyword.merge(override_opts)
      |> Keyword.split(@init_options)

    DynamicSupervisor.start_link(__MODULE__, init_opts, start_opts)
  end

  @impl true
  def init(init_opts) do
    [strategy: :one_for_one]
    |> Keyword.merge(init_opts)
    |> DynamicSupervisor.init()
  end
end
