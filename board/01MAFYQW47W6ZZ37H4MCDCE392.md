---
id: 01MAFYQW47W6ZZ37H4MCDCE392
title: Emptying the notes of a print job may not be saved
status: backlog
ready: false
creator: Kinan
goal: Notes can be cleared.
context: |-
  Empty the notes of a print job and save: no `notes` field is sent, and the form reports success.
  Where: lib/features/printing/ui/widgets/printing_job_form_sheet.dart:146.
  Unproven: that the server treats a missing `notes` as unchanged. The comment at printing_models.dart:555-557 says so for `printerId`.
  Fix: pass `notes: notes`, so an emptied field is sent as `""`. Creating a job already does. Weight, duration and printer need no change.
definition-of-done: "Emptying the notes sends `\"notes\": \"\"` (widget test)."
tags:
  - bug
  - severity-low
  - printing
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:49Z
updated-at: 2026-12-22T22:42:49.001Z
updated-by: Kinan
---

# Emptying the notes of a print job may not be saved

## Definition of Done

- [ ] Emptying the notes sends `"notes": ""` (widget test).
- [ ] Checked once against a real server: the notes are empty after a reload.
- [ ] Weight and printer are still sent only when changed.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

