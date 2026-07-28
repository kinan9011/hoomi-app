---
type: "query"
date: "2026-07-27T16:37:18.191128+00:00"
question: "Check that settings are not duplicated under profile or admin UI"
contributor: "graphify"
outcome: "useful"
source_nodes: ["Settings & Account Requirements (SET-01 to SET-03, ACCT-01 to ACCT-03)", "Admin & Notifications Requirements (ADMIN-01 to ADMIN-02, NOTIF-01 to NOTIF-02)"]
---

# Q: Check that settings are not duplicated under profile or admin UI

## Answer

Expanded from original query via graph vocabulary: settings profile admin screen route provider controllers shared notifications. The only same-named screen is Modules. Settings Modules controls per-user local module visibility through enabledModulesControllerProvider; Admin Modules loads and toggles server modules through AdminRepository, so they are separate product scopes and should both remain. No profile screen duplicates a settings destination.

## Outcome

- Signal: useful

## Source Nodes

- Settings & Account Requirements (SET-01 to SET-03, ACCT-01 to ACCT-03)
- Admin & Notifications Requirements (ADMIN-01 to ADMIN-02, NOTIF-01 to NOTIF-02)