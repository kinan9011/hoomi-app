---
id: 01MAFYQ158GRWS1FQFHVYX7GJ8
title: Homebox import hangs when started again after Stop
status: backlog
ready: false
creator: Kinan
goal: An import can be stopped and started again.
context: |-
  Press Stop during a Homebox import and start another without leaving the screen: the screen shows "importing" for ever. Stop, or leaving the screen, gets out of it. No data is lost.
  Cause: lib/features/migration/data/homebox_import_controller.dart:42 creates one `CancelToken` for the controller's whole life. After Stop (:51-55) every later request is cancelled, and :258-260 ignores that error.
  Fix: a new `CancelToken` at the start of `importFile` and `importLive`, as in live_import_controller.dart:72 and 100.
  Reproduced with the real repository.
definition-of-done: "Import, Stop, import again finishes with phase `done`, for a file and for a live import (tests)."
tags:
  - bug
  - severity-medium
  - import
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:21Z
updated-at: 2026-12-22T22:42:22Z
updated-by: Kinan
---

# Homebox import hangs when started again after Stop

## Definition of Done

- [ ] Import, Stop, import again finishes with phase `done`, for a file and for a live import (tests).
- [ ] Stop during the second run still cancels it.
- [ ] Leaving the screen still cancels the request in flight.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

