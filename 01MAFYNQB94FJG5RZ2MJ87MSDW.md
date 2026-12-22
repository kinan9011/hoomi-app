---
id: 01MAFYNQB94FJG5RZ2MJ87MSDW
title: "Undo of a deleted custom field can crash, and same-named new fields share text"
status: backlog
ready: false
creator: Kinan
goal: "Custom fields can be deleted, restored and edited independently."
context: |-
  1. Delete the last custom field, then another one, then tap Undo on the first message. The insert position is past the end, it throws, and the field is not restored.
  2. Two new fields with the same name share text controllers: opening the second shows the first one's text, and "Done" saves it there.
  Where: lib/features/items/ui/widgets/item_custom_fields_editor.dart:85 (insert) and :60 (key).
  Fix: clamp the index to the list length, and key the controllers by a local id per row. Do not put that id into `ItemCustomField.id`, because it would be sent to the server.
  Confirmed by reading.
definition-of-done: "Widget test: delete last, delete another, undo the first: the field is back."
tags:
  - bug
  - severity-low
  - inventory
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:39Z
updated-at: 2026-12-22T22:41:39.001Z
updated-by: Kinan
---

# Undo of a deleted custom field can crash, and same-named new fields share text

## Definition of Done

- [ ] Widget test: delete last, delete another, undo the first: the field is back.
- [ ] Widget test: two new fields with the same name keep separate values.
- [ ] The save payload contains no locally generated ids.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

