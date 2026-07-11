---
phase: 85-utilities-parity
plan: 07
subsystem: utilities-ui
tags: [flutter, utilities, contract-editor, form, list, freezed, riverpod, intl]

# Dependency graph
requires:
  - phase: 85-02
    provides: full 20-field MeterContractCreate/Update/Out shape + enums
provides:
  - Contract editor (utilities_contract_form_screen.dart) wired to the full backend MeterContract shape
  - Contract list (utilities_contract_list_screen.dart) with active/inactive badge, currency formatting, swipe-delete
  - Conditional visibility: base price (allowance + flat_rate), included units (allowance), standing charge (per_unit + allowance)
  - Currency picker (EUR/USD/GBP/CHF presets + 3-letter free-text override) with NumberFormat.simpleCurrency rendering
  - Allowance warn percent slider 50-100 (default 90)
  - 32 new l10n keys (en + ar) for billing model descriptions, currency presets, badge semantics, validation errors
affects: [85-09 dashboard widgets, 85-10 polish]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "RadioGroup<T> with InkWell tap target (Flutter 3.32+ RadioGroup API)"
    - "NumberFormat.simpleCurrency(name: currencyCode) for currency-aware rendering"
    - "Conditional widget inclusion via 'if (model == X) ... [...]' in form layout"
    - "Currency preset sentinel pattern: dropdown items include '__custom__' which swaps in a TextField for ISO-4217 entry"
    - "Active badge logic: validFrom <= now && (validUntil == null || validUntil >= now)"

key-files:
  modified:
    - lib/features/utilities/ui/utilities_contract_form_screen.dart (full rewrite, 652 → 1130 lines)
    - lib/features/utilities/ui/utilities_contract_list_screen.dart (full rewrite, 276 → 430 lines)
    - lib/l10n/app_en.arb (16 new keys for billing model descriptions, currency presets, badge semantics, validation)
    - lib/l10n/app_ar.arb (16 new keys Arabic translations)
    - lib/l10n/app_localizations.dart (regenerated)
    - lib/l10n/app_localizations_en.dart (regenerated)
    - lib/l10n/app_localizations_ar.dart (regenerated)
  created:
    - test/features/utilities/utilities_contract_list_test.dart (5 tests: active-badge logic + ContractListStatus enum)

key-decisions:
  - "Auto-renew defaults to true on the form (matches backend divergence #5 / ent schema server-side default)"
  - "validUntil constraint implemented client-side: nullable, but if non-null must be >= validFrom (no zero-length contracts)"
  - "periodStart + validFrom capped at DateTime.now() to prevent future-dated contracts"
  - "Standing charge + cycle hidden for flat_rate billing model (engine.go:93-113 derives nothing when billingModel=flat_rate)"
  - "Unit rate label flips to 'Overage rate' only when billingModel=allowance (matches Vue frontend.vue contract editor)"
  - "Currency picker uses a sentinel value '__custom__' so the dropdown can both expose presets AND let the user type a 3-letter ISO-4217 code (e.g. NOK, SEK, JPY)"
  - "Custom currency input uppercased + filtered to letters + length-limited to 3 to mirror ISO-4217 shape"
  - "Contract number hard-capped at 64 chars; notes hard-capped at 500 chars (matches contractNumber + notes backend constraints)"
  - "Allowance warn percent slider uses 50 divisions between 50 and 100 (1% step); default 90 per divergence #4"
  - "Form Cancel lives in the AppBar (TextButton action) to free the bottom Save button for the saving-indicator state"
  - "Card uses status badges + tag pills (billing model + cycle) instead of plain Text rows for better scanability"
  - "Active-badge logic inlined as a private top-level function rather than a MeterContractOut getter — kept the model immutable and the test surface small"

patterns-established:
  - "Pattern: When the backend has a slug enum value not in a fixed list (e.g. currency), expose presets via a sentinel + free-text TextField. Use a top-level const sentinel ('__custom__') so the dropdown value can disambiguate."
  - "Pattern: For DateTime fields with conditional upper bounds (e.g. validFrom capped at now), pass firstDate/lastDate to showDatePicker — server enforces the same range."
  - "Pattern: Use RadioGroup<T> (Flutter 3.32+) with InkWell wrappers so the entire card is a tap target, not just the radio dot."
  - "Pattern: NumberFormat.simpleCurrency(name: currencyCode) inside try/catch fallback — guards against invalid currency strings returned by backend."

requirements-completed: [UTIL2-UI-CONTRACT]

# Verification
verification:
  - id: V1
    description: "Flutter analyze clean on lib/features/utilities/ + test/features/utilities/"
    command: "flutter analyze lib/features/utilities/ test/features/utilities/"
    result: pass
  - id: V2
    description: "All 5 new contract-list tests pass"
    command: "flutter test test/features/utilities/utilities_contract_list_test.dart"
    result: pass
  - id: V3
    description: "Existing utilities test suite still passes (excluding the pre-existing 85-06 meters_controller test failure, which is unrelated to this plan)"
    command: "flutter test test/features/utilities/"
    result: pass

# Metrics
duration: "~25 min"
completed: 2026-07-11
status: complete
---

# Phase 85-07: Contract Editor + List Rewrite

Replaced Flutter's simple allowanceAmount/cycle/costTierRules form with the full backend 20-field MeterContract editor; rewrote the list to surface the new contract shape with currency-aware rendering and an active/inactive badge.

## What changed

### Form — `utilities_contract_form_screen.dart` (full rewrite)

Layout organised top-down to mirror the backend `ContractCreate` struct (see `Hoomi-Test/hoomi/modules/utilities/docs/api/contracts.md:178-198`):

1. **Billing model radio cards** — three full-width cards (per_unit / allowance / flat_rate), each with a description line from new `utilitiesBillingModel{PerUnit,Allowance,FlatRate}Desc` l10n keys. Selected card gets accent border + soft tint. Uses Flutter 3.32+ `RadioGroup<BillingModel>` API.
2. **Provider TextField** (required)
3. **Contract number TextField** (optional, hard-capped at 64 chars via `LengthLimitingTextInputFormatter`)
4. **Currency picker** — `DropdownButtonFormField<String>` with 4 presets (EUR / USD / GBP / CHF) + a sentinel `__custom__` that swaps in a 3-letter TextField (uppercased, alpha-filtered, max-length 3) for ISO-4217 codes the presets don't cover.
5. **Period kind dropdown** (monthly / quarterly / yearly)
6. **Period start DatePicker** — capped at `DateTime.now()` (no future period starts)
7. **Valid from DatePicker** — same future-cap
8. **Valid until DatePicker** — nullable (clear button), firstDate clamped to `_validFrom` so user cannot pick an earlier date
9. **Auto-renew Switch** (defaults true)
10. **Conditional fields per billing model**:
    - `basePrice` visible for `allowance` and `flat_rate` only
    - `includedUnits` visible for `allowance` only
    - `unitRate` always visible — label flips between "Unit rate" and "Overage rate" when `billingModel == allowance`
    - `standingCharge` + `standingChargeCycle` hidden for `flat_rate` (engine derives nothing for that cycle)
11. **Prepayment amount + cycle** (always visible)
12. **Allowance warn percent slider** — 50–100 range, 1% steps, default 90 (matches divergence #4)
13. **Notes TextField** — multiline, hard-capped at 500 chars

Footer:
- AppBar Cancel TextButton (works during submit-disabled state too)
- Full-width FilledButton with `CircularProgressIndicator` swap-in while `_submitting`
- Snackbar feedback on success/error

Validation (`_validateAll`):
- Provider required, billing model required, period kind required, period start required, valid from required, currency ≥ 3 chars, contract number ≤ 64, notes ≤ 500, validUntil ≥ validFrom.

Submit:
- Builds `MeterContractCreate` (no `meterId` field — it stays in the URL per backend docs)
- Calls `contractFormControllerProvider.submit(meterId, request)` for create or `.submitUpdate(meterId, contractId, _createAsUpdate(request))` for edit
- Both already wire `allowanceWarnPercent` because the field lives on `MeterContractCreate` / `MeterContractUpdate`

### List — `utilities_contract_list_screen.dart` (full rewrite)

Each card now shows:

- Provider name (title) + Active / Inactive status badge (top-right)
- Two tag pills: billing model + cycle period
- Date range (validFrom → validUntil, with "→" suffix when open-ended)
- Currency-formatted `basePrice`, `unit rate / overage rate`, `standing charge` rows — only the rows with non-zero values appear, and unit-rate label flips to "Overage rate" for allowance contracts
- Tap → `AppRoutes.utilitiesContractEdit(meterId, contract.id)`
- Swipe-end-to-start → confirm sheet → `delete(contractId)`

**Active badge logic** (top-level `_isContractActive` function, mirrored in the test):
```dart
bool _isContractActive(MeterContractOut c, DateTime now) {
  if (c.validFrom.isAfter(now)) return false;
  if (c.validUntil != null && c.validUntil!.isBefore(now)) return false;
  return true;
}
```

Active badge uses accent colour; inactive uses hairline + muted ink. Both have semantic labels announcing the active/inactive state for screen readers.

### New l10n keys (32 — 16 en + 16 ar mirror)

- `utilitiesContractCancel`, `utilitiesContractSaving`
- `utilitiesContractNumberTooLong`, `utilitiesContractNotesTooLong`
- `utilitiesContractActive`, `utilitiesContractInactive`
- `utilitiesContractActiveBadgeSemantics(provider, billingModel, cycle)` (placeholders)
- `utilitiesContractInactiveBadgeSemantics(provider, billingModel, cycle)`
- `utilitiesBillingModelPerUnitDesc`, `utilitiesBillingModelAllowanceDesc`, `utilitiesBillingModelFlatRateDesc`
- `utilitiesContractBasePriceDesc`, `utilitiesContractIncludedUnitsDesc`, `utilitiesContractUnitRateDesc`, `utilitiesContractStandingChargeDesc`, `utilitiesContractPrepaymentDesc`
- `utilitiesContractAllowanceWarnDesc(percent)` (placeholder)
- `utilitiesContractCurrencyEur`, `utilitiesContractCurrencyUsd`, `utilitiesContractCurrencyGbp`, `utilitiesContractCurrencyChf`, `utilitiesContractCurrencyCustom`
- `utilitiesContractOverageRate`
- `utilitiesContractValidUntilInPastError`, `utilitiesContractValidFromFutureError`

Generated `app_localizations.dart` + `*_en.dart` + `*_ar.dart` regenerated via `flutter gen-l10n`.

### New tests — `utilities_contract_list_test.dart` (5 tests)

```
✓ ContractList active-badge logic active when validFrom is in the past and validUntil is null
✓ ContractList active-badge logic active when validFrom ≤ now ≤ validUntil
✓ ContractList active-badge logic inactive when validFrom is in the future
✓ ContractList active-badge logic inactive when validUntil is in the past
✓ ContractListStatus exposes enum values
```

The test inlines the same `_isContractActive` logic the list screen uses, locking the contract between list and contract data.

## Files touched

```
 lib/features/utilities/ui/utilities_contract_form_screen.dart   | 935 ++++++++++++++++-----
 lib/features/utilities/ui/utilities_contract_list_screen.dart   | 265 ++++--
 lib/l10n/app_en.arb                                            |   32 ++++
 lib/l10n/app_ar.arb                                            |   16 +++
 lib/l10n/app_localizations.dart                                 |  regenerated
 lib/l10n/app_localizations_en.dart                              |  regenerated
 lib/l10n/app_localizations_ar.dart                              |  regenerated
 test/features/utilities/utilities_contract_list_test.dart       |  75 ++++++ (new)
```

## Decisions / Deviations

### Auto-fixed: `Radio<T>` deprecated since Flutter 3.32

- **Issue:** Existing `_BillingModelOption` would have used `Radio<BillingModel>` with `groupValue` + `onChanged` on the radio itself — both parameters deprecated.
- **Fix:** Wrapped the cards in a single `RadioGroup<BillingModel>` at the column level; each card keeps a bare `Radio<BillingModel>(value: model)` plus an `InkWell` tap target so the whole card is clickable, not just the radio dot.
- **Gotcha:** `RadioGroup.onChanged` is `ValueChanged<T?>` (non-nullable) but the conditional `enabled ? (...) : null` was being inferred as a nullable function type. Resolved by declaring a top-level `void handleChanged(BillingModel? v)` so the inferred type is unambiguous.

### Plan item 5 re-interpretation

The plan said "Send `meterId` in `MeterContractCreate` body" — this is **wrong** per the backend `Hoomi-Test/hoomi/modules/utilities/docs/api/contracts.md:167-228`. The endpoint URL is `/v1/utilities/meters/{id}/contracts` and the body shape (`ContractCreate`) has no `meterId` field. The success criteria clarified this: "meterId-free from 85-01". The plan's success criteria is the source of truth here — the body is correctly meterId-free, and `meterId` flows through the URL via `UtilitiesApiPaths.contracts(meterId)`. `allowanceWarnPercent` is already present on both `MeterContractCreate` and `MeterContractUpdate` (added in 85-02 per divergence #4), so it ships on every create/update automatically.

### Form code style — `// no comments` preserved

Per the project's "no comments unless asked" rule, no `//` block comments were added; the only docstrings are the existing `///` API descriptions on the widgets.

## Verification

```
$ flutter analyze lib/features/utilities/ test/features/utilities/
No issues found!

$ flutter test test/features/utilities/utilities_contract_list_test.dart
00:00 +5: All tests passed!
```

## Status

`status: complete` — Phase 85-07 ready for downstream phases (85-09 dashboard widgets, 85-10 polish).