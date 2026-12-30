defmodule Singleton.SupervisorTest do
  use ExUnit.Case

  # DynamicSupervisor keeps its limits in its state
  defp state(pid), do: :sys.get_state(pid)

  defp start(opts) do
    {:ok, pid} = Singleton.Supervisor.start_link(opts)
    pid
  end

  test "defaults" do
    pid = start(name: __MODULE__.Defaults)

    assert %{strategy: :one_for_one, max_restarts: 3, max_seconds: 5} =
             state(pid)
  end

  test "init options given to start_link reach the supervisor" do
    pid = start(name: __MODULE__.Options, max_restarts: 100, max_seconds: 7)
    assert %{max_restarts: 100, max_seconds: 7} = state(pid)
    assert Process.whereis(__MODULE__.Options) == pid
  end

  test "init options from the application environment are read at runtime" do
    Application.put_env(:singleton, :dynamic_supervisor,
      max_restarts: 50,
      max_seconds: 9
    )

    on_exit(fn -> Application.delete_env(:singleton, :dynamic_supervisor) end)

    pid = start(name: __MODULE__.Env)
    assert %{max_restarts: 50, max_seconds: 9} = state(pid)

    pid = start(name: __MODULE__.Override, max_restarts: 4)
    assert %{max_restarts: 4, max_seconds: 9} = state(pid)
  end
end
