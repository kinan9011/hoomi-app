---
id: 01MAFYNVT1GDMHED1AVJQ18BE5
title: Utility contract prices are saved as 0 or rounded to 2 decimals
status: backlog
ready: false
creator: Kinan
goal: "Contract prices are stored exactly as typed, and an unchanged save changes nothing."
context: "Two ways a contract gets a wrong price, both reproduced on the real form:\n1. Type `0,35` as the unit rate and save. It is stored as 0 with a success message. Base price, included units, standing charge and prepayment behave the same.\n   Cause: `_parseDouble`, lib/features/utilities/ui/utilities_contract_form_screen.dart:223, used at 247-252.\n2. Open a contract with rate 0.3245 and save without a change. It becomes 0.32.\n   Cause: `_formatNumber` (:728), used for prefill at 131-138.\nFix both together: prefill with full precision and no grouping, and read it with a parser that treats a lone separator as decimal in every locale.\nTrap: do not reuse `parseExpensesAmount`, `parseLocalizedAmount` or `parsePantryNumber`. The first two read `0.345` as 345 in German; the third reads `0,35` as 35 in English. That would store prices 1000 times too large.\nThe same parser is needed in utilities_reading_form_sheet.dart:153, meter_detail_readings_section.dart:301, meter_detail_payments_section.dart:279 and 490, and meter_detail_prepayment_section.dart:236 and 438. Those refuse the input today instead of saving 0.\nSame rounding, smaller: `formatEditableAmount` in subscription_form_utils.dart:74 drops the third decimal, e.g. for KWD."
definition-of-done: "`0,35`, `0.35` and Arabic-Indic digits all send 0.35 in en, de and ar."
tags:
  - bug
  - severity-high
  - utilities
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:43Z
updated-at: 2026-12-22T22:41:43.001Z
updated-by: Kinan
---

# Utility contract prices are saved as 0 or rounded to 2 decimals

## Definition of Done

- [ ] `0,35`, `0.35` and Arabic-Indic digits all send 0.35 in en, de and ar.
- [ ] `0.345` and `0,345` send 0.345 in every locale (test).
- [ ] Unparseable text shows a field error and sends nothing; an empty optional field still means 0.
- [ ] The reading, payment and prepayment fields use the same parser.
- [ ] Opening and saving a contract unchanged sends the same five numbers (test with 0.3245 and 0.004).
- [ ] The prefilled text parses back to the same value in en, de and ar.
- [ ] A subscription amount of 1.255 survives an unchanged save.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

