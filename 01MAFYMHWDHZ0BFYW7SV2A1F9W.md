---
id: 01MAFYMHWDHZ0BFYW7SV2A1F9W
title: The app jumps back to the previous collection after a restart offline or a slow start
status: backlog
ready: false
creator: Kinan
goal: The collection the user chose last stays active until they change it.
context: |-
  Switch from collection A to B, close the app and start it offline: the app is back in A, and everything saved offline is queued for A.
  Both cases were reproduced with the real notifier:
  1. Offline restart. `setGroup` stores the new id but not the remembered `group` payload, so `init` brings A back.
  2. Late answer. A `fetchGroup()` still running when the user switches sets the app back to A. This can happen after every token refresh, because the provider watches the token (:40).
  Where: lib/features/settings/controllers/active_group_notifier.dart:61-96, settings_repository.dart:75-90, lib/core/offline/last_known_cache.dart:22-37.
  Fix: a fetched or remembered group may become active only if no id is stored or it matches the stored one. `setGroup` also updates the remembered payload and invalidates a running `init` (use a counter, not only the id).
  A stored collection the user can no longer access must still fall back to another one.
definition-of-done: "Switch, restart offline: the new collection stays active, in memory and stored (test)."
tags:
  - bug
  - severity-high
  - settings
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:00Z
updated-at: 2026-12-22T22:41:00.001Z
updated-by: Kinan
---

# The app jumps back to the previous collection after a restart offline or a slow start

## Definition of Done

- [ ] Switch, restart offline: the new collection stays active, in memory and stored (test).
- [ ] Switch during a running `init`: the choice stays (test).
- [ ] First sign-in without a stored id still picks the server's default (test).
- [ ] Without a switch, the startup answer still fills the group name.
- [ ] The same holds when a token refresh rebuilds the provider (test).

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

