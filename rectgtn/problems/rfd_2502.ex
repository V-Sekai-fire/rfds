# Copyright (c) 2026 K. S. Ernest (iFire) Lee
# SPDX-License-Identifier: MIT
#
# A build artifact of `mix rfd.rectgtn` (RFD 2292), composed with ../organization.ex:
# rfd/2502-the-h3-vr-reaches-vrchat-with-one-gain-stage-each.exs
defmodule Rfd2502 do
  use Taskweft.DSL

  @name "rfd_2502"
  @source "weftspun_organization"

  @variables %{
    rfd_state: %{type: :int, init: %{"2502": 2}},
    step_state: %{type: :int, init: %{}},
    flight_level: %{type: :int, init: %{"2502": 1}}
  }

  @todo_list [
    ["prepare", "2502"],
    ["land", "2502"]
  ]
end
