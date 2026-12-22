---
id: 01MAFYQNWKF1GXC2E5K43AF3FH
title: Mealie import gets free-text cooking times wrong
status: backlog
ready: false
creator: Kinan
goal: "Imported cooking times are right, or empty when unclear."
context: |-
  Import Mealie recipes whose times are free text, and cooking times are silently wrong.
  Reproduced: "1.5 hours" gives 300 minutes, "1 Stunde 30 Minuten" 30, "2 Std. 15 Min." 15, "P1DT2H" 120. "1,5 Stunden" gives none.
  Where: lib/features/migration/data/recipe_import.dart:169-179, used by mealie_source.dart:137-158 when the `...Seconds` field is missing or 0. Tandoor sends numbers and is not affected.
  Fix: read decimals, German units and days, and return null when part of the text was not understood. A missing time is better than a wrong one.
definition-of-done: "\"1.5 hours\" gives 90, \"1 Stunde 30 Minuten\" 90, \"2 Std. 15 Min.\" 135, \"P1DT2H\" 1560, and \"1,5 Stunden\" 90 or null (test)."
tags:
  - bug
  - severity-medium
  - import
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:42:43Z
updated-at: 2026-12-22T22:42:43.001Z
updated-by: Kinan
---

# Mealie import gets free-text cooking times wrong

## Definition of Done

- [ ] "1.5 hours" gives 90, "1 Stunde 30 Minuten" 90, "2 Std. 15 Min." 135, "P1DT2H" 1560, and "1,5 Stunden" 90 or null (test).
- [ ] Text that is understood only in part gives null (test, for example "1 foo 30 min").
- [ ] The existing cases in `recipe_sources_test.dart:65-73` stay green.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

