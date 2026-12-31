# Changelog

## 1.4.1

- `:max_restarts`, `:max_seconds`, `:max_children` and the other
  `DynamicSupervisor` init options now take effect, both from the
  `:dynamic_supervisor` application environment and from
  `Singleton.Supervisor.start_link/1` (#15). Check your configured values:
  until now they were silently ignored.
