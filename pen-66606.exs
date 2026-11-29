# Copyright (c) 2026 K. S. Ernest (iFire) Lee
# SPDX-License-Identifier: MIT
#
# This file is the plan. `mix rfd.plan` validates its shape and renders nothing
# (operator, 2026-11-26).
defmodule Plan.Pen66606 do
  use RFD.Plan

  plan "Pen66606" do
    meta(metersPerUnit: 1, upAxis: "Z", defaultPrim: "Serials")
    sublayers(["./journal/serials.txn"])

    string("category", "1")
    string("categoryName", "documents")
    string("holder", "iFire")
    string("pen", "urn:oid:1.3.6.1.4.1.66606")
    string("rule", "rfd/1000-conventions/DETAILS.md")
    string(
      "scope",
      "Its one sublayer is journal/serials.txn, which with the rfd/*.txn journals " <>
        "builds sites 1 and 2's registers; `mix rfd.serials` holds them. Site 3's " <>
        "register lives in the private manuals. Nothing renders or composes this plan " <>
        "since 2026-11-26; `mix rfd.plan` checks its shape."
    )
    string_list("sites", [
      "1 weftspun request-for-discussion urn:oid:1.3.6.1.4.1.66606.1.1 decommissioned",
      "2 v-sekai-fabric request-for-discussion urn:oid:1.3.6.1.4.1.66606.1.2",
      "3 v-sekai-fire manuals urn:oid:1.3.6.1.4.1.66606.1.3",
      "4 fire manuals urn:oid:1.3.6.1.4.1.66606.1.4 decommissioned",
      "5 v-sekai-fire hidama-fdb urn:oid:1.3.6.1.4.1.66606.1.5"
    ])
    string_list("sitesDecommissioned", [
      "4 decommissioned 2026-08-29. It allocated no serial, naming a decision by its date instead, so nothing freezes and nothing moves. Its 21 dated decisions stay in the archived repository.",
      "2 decommissioned 2026-08-29, THEN REACTIVATED 2026-08-31 when site 1 was frozen and 2NNN became the source of new serials. Its 129 documents and its register moved into site 1's repository on 2026-08-29, which is why this layer sublayers a local file for it. The 2026-08-29 sentence -- 'The arcs are kept and are never reused; no serial is allocated under 66606.1.2 again' -- is retracted here rather than deleted: retractions stay in place next to what they retract. The site is authored from `request-for-discussion` from 2026-08-31 forward, which is why the `sites` row now names that repository.",
      "1 decommissioned 2026-08-31. Its 165 allocated serials and 6 retired serials stay in " <>
        "place and stay citable; nothing is renumbered. New RFDs in this repository get 2NNN " <>
        "serials from site 2, whose register moved here on 2026-08-29 and was reactivated " <>
        "for that purpose. RFD 1000's DETAILS.md still carries the numbering rule, with a " <>
        "retraction paragraph next to the passage that named site 1 as the active register. " <>
        "When site 2 fills up, site 5 opens at arc 66606.1.5 under RFD 1000's rule; sites 3 " <>
        "and 4 stay reserved for date-named registers.",
      "Retraction, 2026-11-29: the sentence above that kept site 5 for site 2's overflow is " <>
        "retracted here rather than deleted. Site 5 opened on 2026-11-29 for the repository " <>
        "V-Sekai-fire/hidama-fdb. When site 2 fills up, site 6 opens at arc 66606.1.6 under " <>
        "RFD 1000's rule."
    ])
    string_list("sitesWithoutRegister", [
      "3 allocates 3NNN serials; its register lives in the private manuals that allocate from it",
      "4 names a decision by its date and allocates no serial",
      "5 allocates 5NNN serials; its register lives in V-Sekai-fire/hidama-fdb " <>
        "docs/rfd/SERIALS.md, first serial 5001 (the FdbStorage FFI shim)"
    ])

    over("Serials", [
      attr("thesis", "string", "The composed view of every serial the PEN has issued under category 1. It stores none of them. Each site keeps its own register and this layer sublayers them, so a serial is authored once and read everywhere. A site that copied another's rows would be a second record of one fact, and the first copy edited would win by accident."),
      attr(
        "howToAddASite",
        "string",
        "Add the site's register to subLayers above, and add its row to the sites " <>
          "list. The site keeps authoring its own serials. Nothing is copied here."
      )
    ])

  end
end
