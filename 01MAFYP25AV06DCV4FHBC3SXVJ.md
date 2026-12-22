---
id: 01MAFYP25AV06DCV4FHBC3SXVJ
title: Meter costs and payments stay stale after a change
status: backlog
ready: false
creator: Kinan
goal: "The meter page always shows figures that match its readings, payments and contract."
context: "1. Delete a wrong reading on a meter. It disappears, but cost, balance and projection keep the old figures until pull-to-refresh.\n   Cause: only adding a reading invalidates `meterStatsProvider` (lib/features/utilities/ui/utilities_meter_detail_screen.dart:144, 158). Editing or deleting readings, import, payments, prepayments and contracts do not.\n2. Pull-to-refresh on that page (:163) asks for payments with the meter id as contract id, twice. The payments on screen are not refreshed.\nFix: after every successful write, invalidate `meterStatsProvider`, the page's detail provider and the stats screen's own `_meterStatsProvider`. Refresh payments and prepayments by the contract id the sections use.\nFollows the ticket about failed saves shown as success, because success must be known first.\nAssumption: the server's cost figures depend on contracts, payments and prepayments.\nConfirmed by reading."
definition-of-done: "A second stats request follows reading edit, reading delete, import, contract save, payment and prepayment writes (test)."
tags:
  - bug
  - severity-medium
  - utilities
blocked-by:
  - 01MAFYP00YHQ686G6J21QY7NKY
related: []
commits: []
created-at: 2026-12-22T22:41:50Z
updated-at: 2026-12-22T22:41:50.001Z
updated-by: Kinan
---

# Meter costs and payments stay stale after a change

## Definition of Done

- [ ] A second stats request follows reading edit, reading delete, import, contract save, payment and prepayment writes (test).
- [ ] No refetch follows a failed write.
- [ ] Pull to refresh requests payments and prepayments for the contract id.
- [ ] No request carries the meter id as a contract id.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

