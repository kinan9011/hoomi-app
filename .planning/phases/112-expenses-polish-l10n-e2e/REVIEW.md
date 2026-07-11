---
status: findings
reviewed_at: 2026-07-11
reviewer: code-reviewer
files_reviewed: 12
findings:
  critical: 0
  warning: 7
  info: 6
---

# Phase 112 — Expenses Polish + Dashboard + L10n + E2E

## Summary

| Severity | Count |
|---|---:|
| 🔴 Critical | 0 |
| 🟡 Warning | 7 |
| 🔵 Info / Suggestion | 6 |

**Verdict:** Findings — no critical issues. All tests pass (71/71), `flutter analyze` clean on new files, `bash -n` OK. Style/pattern warnings reflect the deferred scope (phases 102-111) and ship-gate nature of phase 112.

---

## Critical findings

_none._

---

## Warnings

```
scripts/expenses_smoke.sh:28: 🟡 warning: $EMAIL and $PASSWORD interpolated unescaped into JSON. Fix: pass via --data-raw with jq -n --arg email "$EMAIL" --arg password "$PASSWORD" '{email:$email,password:$password}' to block JSON injection from mis-set env vars.
scripts/expenses_smoke.sh:65: 🟡 warning: $FIRST_ACCOUNT_ID concatenated into URL without validation. Pathological id (?, #, /, ..) breaks routing or risks traversal. Fix: regex-validate id = ^[A-Za-z0-9_-]+$ before assertion, or use printf %q.
lib/features/dashboard/ui/widgets/expenses_dashboard_section.dart:24: 🟡 warning: StateProvider<AsyncValue<...>> breaks codebase pattern. Every other dashboard controller uses StateNotifierProvider. Fix: when wiring data in phase 113+, migrate to StateNotifierProvider<ExpensesDashboardController, AsyncValue<ExpensesDashboardStats>> to match DashboardController/AnalyticsController pattern.
lib/features/dashboard/ui/widgets/recent_transactions_widget.dart:27: 🟡 warning: same StateProvider<AsyncValue> pattern. Fix: same migration as above.
lib/features/dashboard/ui/widgets/budget_progress_widget.dart:23: 🟡 warning: same StateProvider<AsyncValue> pattern. Fix: same migration as above.
lib/features/dashboard/ui/widgets/low_balance_alert_widget.dart:22: 🟡 warning: same StateProvider<AsyncValue> pattern + initial value hardcoded to empty list (will hide errors during early boot). Fix: same migration; default to AsyncValue.loading() to match siblings.
lib/features/dashboard/ui/widgets/recent_transactions_widget.dart:102: 🟡 warning: Colors.green.shade700 hardcoded outside theme. Breaks dark mode and a11y. Fix: use theme.colorScheme.tertiary or define a semantic MoneyColor.income token.
```

Plus accessibility gaps that cut across all 4 widgets:

```
lib/features/dashboard/ui/widgets/{expenses_dashboard_section,recent_transactions_widget,budget_progress_widget,low_balance_alert_widget}.dart: 🟡 warning: zero Semantics widgets; sibling widgets in same dir (analytics_*, recent_items_section, stat_card, dashboard_header) all use Semantics/MergeSemantics. Fix: wrap InkWell rows with Semantics(label: '${row.payeeLabel}, ${row.amountLabel}, ${row.relativeDateLabel}') and progress bar with Semantics(value: '${percent}%').
lib/features/dashboard/ui/widgets/recent_transactions_widget.dart:104,budget_progress_widget.dart:98: 🟡 warning: InkWell tap targets are padding-only vertical (HoomiSpacing.sm = 8px); horizontal extent is just text width — fails 48x48 a11y target. Fix: wrap in SizedBox(minHeight: 56) or add EdgeInsets.symmetric(horizontal: HoomiSpacing.sm).
```

Plus a l10n consistency issue:

```
lib/l10n/app_en.arb:5836: 🟡 warning: expensesDashboardEmpty added but never referenced in any widget (only defined in generated localizations). Dead key. Fix: drop from arb, OR wire to ExpensesDashboardSection when stats is null/empty (current code shows skeleton only).
```

Plus test-environment coupling:

```
test/core/api/expenses_api_paths_test.dart:19: 🟡 warning: _openApiPath is an absolute /home/kinan/... path — test fails on any other machine/CI container. Fix: take path from env var (OPENAPI_SPEC_PATH) with the current value as fallback default, or compute relative to packageConfig.
```

---

## Suggestions

```
scripts/expenses_smoke.sh:25-50: 🔵 info: no curl --max-time. A hung backend hangs the script forever. Fix: add --max-time 10 to all curl invocations.
lib/l10n/app_ar.arb + app_de.arb: 🔵 info: not updated with the 13 new keys. gen_l10n falls back to English for missing locale keys, so users on ar/de see English copy. Fix: when translations land, add to ar.arb (Arabic is RTL — also verify layout still works); de.arb is 95% empty — see if German is even a supported locale.
test/features/dashboard/widgets/*.dart: 🔵 info: zero tester.tap() calls — onSeeAll/onRetry/onManage/onTap callbacks never fire in any test. Fix: add at least one tap + pump per widget to prove the callbacks wire through.
test/features/dashboard/widgets/{expenses_dashboard_section,recent_transactions_widget,budget_progress_widget}_test.dart: 🔵 info: loading-skeleton tests only verify the header text, not that shimmer placeholders actually render. Fix: find.byType(Container) count > 0 or expect(find.byType(LinearProgressIndicator)) where applicable.
lib/features/dashboard/ui/widgets/budget_progress_widget.dart:111-128: 🔵 info: clamped progress is silent — negative or >1.0 inputs clamp but the row label still says 100% while the bar fills. Low severity, consider debugAssert when percentUsed is NaN.
test/features/dashboard/widgets/low_balance_alert_widget_test.dart:34-52: 🔵 info: only checks visible text. Missing coverage for: (1) tap on InkWell row fires onTap, (2) warning Icon is present and uses theme.colorScheme.error, (3) multiple alerts render in order.
```

---

## Clean (verified no issues)

- `pubspec.yaml` — `yaml: ^3.1.3` dev dep is properly scoped (test-only, not runtime).
- `lib/l10n/app_localizations*.dart` — generated files match the arb (13 keys added consistently across en/ar/de generated files).
- `test/core/api/expenses_api_paths_test.dart` — 58 tests pass, parser handles missing file via `fail()`, malformed YAML throws YamlException (test fails with clear stack), empty `paths:` caught by `isNotEmpty` assertion.
- `lib/features/dashboard/ui/widgets/dashboard_inline_error.dart` — pre-existing file, not modified by phase 112 (analyzer flags `withOpacity` deprecation but is in pre-existing code).
- All 13 widget tests pass (loading/empty/error/data × 4 widgets, low_balance has 2).
- Path stripping logic (`/api/v1` prefix) is correct — wildcard `{id}` matching handles parameterized routes.
- Shell script structure mirrors `printing_smoke.sh` (the established pattern), env-var driven defaults, curl/jq presence checks, login-failure exit.
- No `set -e` — by design (count failures rather than abort), matching sibling scripts.

---

## Verification commands run

```
flutter test test/core/api/expenses_api_paths_test.dart   → 58/58 passed
flutter test test/features/dashboard/widgets/             → 13/13 passed
flutter analyze <new files>                              → 0 issues (3 pre-existing in unrelated files)
bash -n scripts/expenses_smoke.sh                        → syntax OK
```

## Files reviewed (12 source + 4 docs)

- `test/core/api/expenses_api_paths_test.dart`
- `scripts/expenses_smoke.sh`
- `lib/features/dashboard/ui/widgets/expenses_dashboard_section.dart`
- `lib/features/dashboard/ui/widgets/recent_transactions_widget.dart`
- `lib/features/dashboard/ui/widgets/budget_progress_widget.dart`
- `lib/features/dashboard/ui/widgets/low_balance_alert_widget.dart`
- `test/features/dashboard/widgets/expenses_dashboard_section_test.dart`
- `test/features/dashboard/widgets/recent_transactions_widget_test.dart`
- `test/features/dashboard/widgets/budget_progress_widget_test.dart`
- `test/features/dashboard/widgets/low_balance_alert_widget_test.dart`
- `lib/l10n/app_en.arb` (delta: +13 keys)
- `pubspec.yaml` (delta: +yaml dev dep)

Docs (`112-CONTEXT.md`, `112-UI-SPEC.md`, `112-PLAN.md`, `112-SUMMARY.md`, `112-VERIFICATION.md`) reviewed for scope consistency; no code-impact findings.