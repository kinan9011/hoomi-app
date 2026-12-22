---
id: 01MAFYMM9TQ9TQ5AAJNF5DHWEH
title: A save retried after a token refresh can land in the wrong collection
status: backlog
ready: false
creator: Kinan
goal: A retried request keeps the collection it was first sent for.
context: |-
  A save gets a 401, the user switches collection before the token refresh returns, and the retry goes to the new collection. A create then lands in the wrong place.
  Cause: the retry in lib/core/api/interceptors/auth_interceptor.dart:109-119 runs through the same Dio, and group_header_interceptor.dart:23-34 always overwrites `X-Tenant`.
  Fix: on a retry leave the header exactly as it was, including when it was absent.
  Rare: it needs a collection switch within one request plus refresh.
definition-of-done: "A 401 retry carries the original `X-Tenant` after a switch (test with both real interceptors)."
tags:
  - bug
  - severity-medium
  - network
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:03Z
updated-at: 2026-12-22T22:41:03.001Z
updated-by: Kinan
---

# A save retried after a token refresh can land in the wrong collection

## Definition of Done

- [ ] A 401 retry carries the original `X-Tenant` after a switch (test with both real interceptors).
- [ ] A request first sent without the header is retried without it (test).

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

