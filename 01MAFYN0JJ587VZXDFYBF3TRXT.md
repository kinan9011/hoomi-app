---
id: 01MAFYN0JJ587VZXDFYBF3TRXT
title: A notification setting is lost when leaving the screen during the save
status: backlog
ready: false
creator: Kinan
goal: A changed notification setting is always delivered.
context: |-
  Change one notification switch, wait about 0.6 s and leave while the save is running. The save is cancelled and never repeated, without a message.
  Where: lib/features/notifications/controllers/notification_preferences_controller.dart:95-99, 211-212, 228-231.
  Fix: on leaving, flush when the timer is active, or when `isSubmitting` or `_savePending` is set. The payload is the full list, so sending it twice is harmless.
  Reproduced: PUT started, cancelled, no further PUT.
definition-of-done: Leaving during a running save still delivers the latest state (test).
tags:
  - bug
  - severity-medium
  - settings
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:15Z
updated-at: 2026-12-22T22:41:15.001Z
updated-by: Kinan
---

# A notification setting is lost when leaving the screen during the save

## Definition of Done

- [ ] Leaving during a running save still delivers the latest state (test).
- [ ] The same with a second change waiting (test).
- [ ] Leaving with nothing changed sends nothing.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

