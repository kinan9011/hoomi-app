---
id: 01MAFYP75XTA06VF7DQ4KJFNW9
title: "Expense number fields block Arabic digits, and '15,700' as exchange rate becomes 15.7"
status: backlog
ready: false
creator: Kinan
goal: "Every expense number field accepts the digits and separators of the user's language."
context: "1. Arabic-Indic digits typed or pasted into these fields do not appear, although the amount parser accepts them. Under lib/features/expenses/ui/:\n   widgets/expenses_template_form_sheet.dart:348-352, expenses_account_form_screen.dart:421-424, expenses_envelopes_screen.dart:464 and 562, expenses_exchange_rate_set_dialog.dart:182.\n   Fix: one shared formatter with the pattern of the subscription form (subscription_tracker_create_screen.dart:748), plus a minus sign for wallets.\n2. An English user types `15,700` as the USD to IDR rate, and 15.7 is stored (`parseExchangeRateInput`, expenses_exchange_rate_set_dialog.dart:43).\n   Fix: where the comma is not the locale's decimal sign and exactly three digits follow, show an error or ask. Otherwise keep the current rule.\nTrap: do not swap in `parseExpensesAmount` for rates. It reads `1,085` in English as 1085.\nNot checked: which keyboards send Arabic-Indic digits on a numeric field. Confirmed by reading."
definition-of-done: "Entering `١٢٫٥` in each of the five fields stays visible and saves 12.5."
tags:
  - bug
  - severity-low
  - expenses
blocked-by: []
related: []
commits: []
created-at: 2026-12-22T22:41:55Z
updated-at: 2026-12-22T22:41:55.001Z
updated-by: Kinan
---

# Expense number fields block Arabic digits, and '15,700' as exchange rate becomes 15.7

## Definition of Done

- [ ] Entering `١٢٫٥` in each of the five fields stays visible and saves 12.5.
- [ ] Letters are still blocked, and a negative wallet balance still works.
- [ ] `15,700` in English is never stored as 15.7.
- [ ] `1,085` in German and `1.085` in both store 1.085.
- [ ] The existing `0,75` test passes.

## Options

- [ ] brainstorm
- [ ] planning

## Plan

<Steps, in order — filled in by the pre-process step, or by you.>

## Progress

