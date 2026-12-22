---
id: 01MAFYPZ2G5JYQ2JGKYDZQQ49T
title: The utilities CSV import names the wrong lines in its error list
status: backlog
ready: false
creator: Kinan
goal: Every reported row number matches the line in the file.
context: |-
  Import a file with more than 1000 rows, with blank lines, or with rows rejected locally. The error list names the wrong lines.
  Where: lib/features/utilities/data/utilities_csv_import_controller.dart:288-297 (server rows, no chunk offset), :178 (local numbering), :89 (blank lines removed before numbering).
  A line break inside a quoted note also breaks the parser, because lines are split before quotes are read (:87-88).
  Fix: keep the file line of each valid row and map the server's index through it.
  Look up first: does the server's `row` start at 0 or 1?
  Confirmed by reading.
definition-of-done: "With a blank line, one local reject and one server reject, both reported lines match the file."
tags:
  - bug
  - severity-low
  - utilities
blocked-by: []
related:
  - 01MAFYP00YHQ686G6J21QY7NKY
commits: []
created-at: 2026-12-22T22:42:19Z
updated-at: 2026-12-22T22:42:19.001Z
updated-by: Kinan
---

# The utilities CSV import names the wrong lines in its error list

## Definition of Done

- [ ] With a blank line, one local reject and one server reject, both reported lines match the file.
- [ ] A server reject in the second chunk reports a line above 1000.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

