---
id: 01MAFYMY7FQMDJ6606M7M68FSH
title: No live updates when the server URL contains a path
status: backlog
ready: false
creator: Kinan
goal: Live updates work for servers hosted under a path.
context: |-
  With a server URL such as `https://host/hoomi`, the websocket connects to `https://host/api/v1/ws/events` and keeps reconnecting. The rest of the app works.
  Cause: lib/core/websocket/websocket_service.dart:169-173 uses `replace(path:)`, which drops the base path. `validateServerUrl` accepts such URLs and Dio appends to them.
  Fix: append the socket path to the base path.
  Confirmed by reading.
definition-of-done: "Base `https://h/hoomi` connects to `wss://h/hoomi/api/v1/ws/events`; a base without a path is unchanged (test)."
tags:
  - bug
  - severity-low
  - network
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:13Z
updated-at: 2026-12-22T22:41:13.001Z
updated-by: Kinan
---

# No live updates when the server URL contains a path

## Definition of Done

- [ ] Base `https://h/hoomi` connects to `wss://h/hoomi/api/v1/ws/events`; a base without a path is unchanged (test).

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

