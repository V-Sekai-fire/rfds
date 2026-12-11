# Copyright (c) 2026 K. S. Ernest (iFire) Lee
# SPDX-License-Identifier: MIT
#
# A build artifact of `mix rfd.rectgtn` (RFD 2292), composed with ../organization.ex:
# rfd/2503-stream-persona.exs
defmodule Rfd2503 do
  use Taskweft.DSL

  @name "rfd_2503"
  @source "weftspun_organization"

  @variables %{
    rfd_state: %{type: :int, init: %{"2503": 2}},
    step_state: %{type: :int, init: %{}},
    flight_level: %{type: :int, init: %{"2503": 0}}
  }

  @todo_list [
    ["prepare", "2503"],
    ["land", "2503"]
  ]
end
