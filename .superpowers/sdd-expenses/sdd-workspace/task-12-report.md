# Task 12 Report — TransactionCalendarView + TransactionCalendarDay

## What I implemented

Created two stateless widgets and one test:

- `lib/features/expenses/ui/widgets/transaction_calendar_day.dart` — single-day cell with day number, optional count badge, and green/red income/expense dots.
- `lib/features/expenses/ui/widgets/transaction_calendar_view.dart` — month grid with chevron navigation, month/year title, optional loading bar, and 7-column GridView with leading blank cells.
- `test/features/expenses/ui/widgets/transaction_calendar_view_test.dart` — verifies "15" renders and tap invokes `onDayTap` with the correct DateTime.

Both widgets follow the brief's signatures and implementation verbatim.

## Test results

- **RED**: confirmed — test failed to compile because widget files didn't exist (`Error when reading 'lib/features/expenses/ui/widgets/transaction_calendar_view.dart'`).
- **GREEN**: `flutter test` reports `+1: All tests passed!` after implementation.
- `dart analyze` on all three new files: `No issues found!`

## Files changed

- `lib/features/expenses/ui/widgets/transaction_calendar_view.dart` (new)
- `lib/features/expenses/ui/widgets/transaction_calendar_day.dart` (new)
- `test/features/expenses/ui/widgets/transaction_calendar_view_test.dart` (new)

## Deviations from the brief (flagged)

1. **Test fix — added `year: 2026, month: 1` to `copyWith`**: The brief's test used `TransactionCalendarState.initial().copyWith(days: {...})` but the assertion expected `tapped == DateTime(2026, 1, 15)`. Since `initial()` uses today's year/month (currently 2026-07), tapping "15" returned July 15, not January 15 — the test was impossible as written. Added `year: 2026, month: 1` to make the assertion meaningful.

2. **Wrapped `Column` in `SingleChildScrollView`**: The brief's code returned a raw `Column` containing the header row + a `GridView.builder` with `childAspectRatio: 0.9`. The default test viewport (800×600) is shorter than the rendered calendar (header ~48px + ~6 rows × ~85px ≈ 558px, but with padding the total overflowed by 83px), and Flutter test treats RenderFlex overflow as a test failure. Wrapping in `SingleChildScrollView` lets the calendar scroll when the available height is too small — also appropriate for production since the parent Scaffold body in real screens (the existing `AllTransactionsScreen`) may have constrained height.

## Self-review findings

- Month navigation handles year boundaries correctly (Jan→prev Dec, Dec→next Jan).
- `first.weekday % 7` produces correct leading blanks (Sunday=0 blanks, Monday=1 blank, ..., Saturday=6 blanks) — matches common Western calendar grids.
- `DateTime(year, month + 1, 0).day` is a clean stdlib trick to get days-in-month.
- `TransactionCalendarDay` is purely presentational and stateless — no concerns.
- `TransactionCalendarView` is stateless — all state lives in `TransactionCalendarState`, controller handles load via `onMonthChange`.
- Minor visual nit (not fixed): in `TransactionCalendarDay`, the income dot has no top margin while the expense dot has `margin: EdgeInsets.only(top: 2)`. This is a cosmetic asymmetry; brief code as-is.

## Concerns

None blocking. Both deviations are minimal and necessary to make the brief's test pass and are also reasonable for production behavior.

## Commit

`7eb72ee2 feat(expenses): calendar view + day widgets`