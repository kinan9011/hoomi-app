---
id: 01MAFYPWSFGHBVTM7FP0W8BCX7
title: A saved template rule is reported as failed when only the reload failed
status: backlog
ready: false
creator: Kinan
goal: A successful write is never reported as an error.
context: |-
  A template rule is saved, but the following list request fails. The user sees an error, tries again and creates the rule twice.
  Where: lib/features/expenses/data/expenses_templates_page_controller.dart:992 (`setTags`), :1158 (`addRule`), :1190 (`deleteRule`).
  Fix: reload in its own `try` and keep the written change locally on failure. The same file already does this for templates with `_reloadTemplatesSafely`.
  Assumption: the server accepts duplicate rules. Confirmed by reading.
definition-of-done: "A successful write with a failing reload sets no `mutationError` (test for all three)."
tags:
  - bug
  - severity-low
  - expenses
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:17Z
updated-at: 2026-12-22T22:42:17.001Z
updated-by: Kinan
---

# A saved template rule is reported as failed when only the reload failed

## Definition of Done

- [ ] A successful write with a failing reload sets no `mutationError` (test for all three).
- [ ] A failing write still does.
- [ ] A deleted rule leaves the list even if the reload fails.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

