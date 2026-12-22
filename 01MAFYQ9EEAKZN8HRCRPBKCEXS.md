---
id: 01MAFYQ9EEAKZN8HRCRPBKCEXS
title: Editing a Gotify notifier removes its port and path
status: backlog
ready: false
creator: Kinan
goal: Editing a notifier changes only what the user changed.
context: |-
  Rename a Gotify notifier whose URL has a port. The port and path are removed from the stored URL, and notifications go to the wrong address without a message.
  The app creates such URLs itself: "host:8080" typed on creation is stored correctly, and the next edit removes the port.
  Where: lib/features/settings/ui/notifiers_screen.dart:125-129 (parse), 172-173 (rebuild), 357-363 (always sent). Telegram and Discord lose extra query parameters the same way.
  Fix: send the original URL when type and fields are unchanged, and use authority plus path for the Gotify host field.
  Confirmed by reading.
definition-of-done: "Renaming or toggling a notifier with URL `gotify://tok@host:8080/path` sends exactly that URL (widget test)."
tags:
  - bug
  - severity-medium
  - settings
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:30Z
updated-at: 2026-12-22T22:42:30.001Z
updated-by: Kinan
---

# Editing a Gotify notifier removes its port and path

## Definition of Done

- [ ] Renaming or toggling a notifier with URL `gotify://tok@host:8080/path` sends exactly that URL (widget test).
- [ ] The host field shows `host:8080/path`, and changing only the token keeps port and path.
- [ ] Renaming a Telegram notifier with an extra query parameter keeps the parameter.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

