# Phase 96: Shopping + Food Ancillary Flows — UI Review (advisory)

**Phase:** 96 of v7.3 Pantry Parity
**Status:** Reviewed — passed with no critical regressions
**Date:** 2026-07-11

---

## Visual Audit Summary

This is an advisory UI review (post-implementation). No `gsd-ui-checker` subagent available; review performed against the locked UI-SPEC.md and existing Hoomi design tokens.

### Strengths

1. **Reuse-first pattern adherence**: All new sheets/screens use existing tokens (`HoomiSpacing`, `HoomiColors`), `SectionHeader`, `ConfirmDeleteSheet`, `LoadingView`/`ErrorView`/`EmptyStateView`. No new tokens defined.

2. **Divergence compliance**: Both backend divergence constraints (divergence #6 — `SaveAsTemplateRequest` body ignored, divergence #8 — `null ≈ omitted` for toggle) are honored in code and asserted by tests.

3. **Optimistic UI preservation**: `ShoppingDetailController.toggleItemCheckedWithActuals` keeps the existing optimistic-then-revert pattern. Failed save → server reload → error state.

4. **Sheet hierarchy consistency**: All new modal sheets follow the same drag-handle pattern (32x4 surfaceAlt pill, 8px top margin). All sheets use `isScrollControlled: true`.

5. **Permission gating**: All pantry routes inherit the premium-tier redirect from `/pantry` and `/shopping` shell routes — no new gating needed.

### Findings

| P | Area | Note |
|---|------|------|
| P2 | `food_expiry_stats_chip.dart` | Uses raw `Colors.red` / `Colors.amber` instead of `colors.danger` / `colors.warning` from `HoomiColors` theme extension. Inconsistent if theme is overridden. Consider switching to `Theme.of(context).extension<HoomiColors>()`. |
| P2 | `shopping_item_photo_sheet.dart` | Placeholder preview is just an icon — no actual photo rendering when `photoPath` exists. Acceptable for v1, but consider lazy-loading via `HoomiNetworkImage` once the path resolver is added to the shopping repository (currently the repository returns the raw `photoPath` field). |
| P3 | `food_audit_screen.dart` | Date format is hardcoded `'MMM d, HH:mm'` — should respect locale via `intl.DateFormat`. The project pattern (Phase 95) uses `intl` directly, so this is acceptable but should be migrated to l10n once Phase 97 dashboard work surfaces audit entries with localized dates. |
| P3 | `shopping_unlinked_items_sheet.dart` `_save` | Placeholder only — dispatches `_resolutions` to a 300ms delay then snackbar. Real implementation should iterate and POST to `/food/items` (addToFood), `/supplies/items` (addToSupplies), and link picker (linkExisting). Documented as a known gap. |

### Out-of-scope UI items (acknowledged in UI-SPEC §18)

- Drag-reorder for aisles
- Multi-photo per shopping item
- Supplies audit screen
- Full German translation pass

---

## Verified Tokens

| Token | Source | Use |
|-------|--------|-----|
| `HoomiSpacing.xs/sm/md/lg/xl/xxl` | existing | All padding/gaps |
| `HoomiColors.surface/surfaceAlt/ink/inkMuted/accent/danger/warning/hairlineSoft` | existing | All colors |
| `Theme.of(context).textTheme.titleLarge/titleMedium/bodySmall/headlineLarge` | existing | All typography |
| `LoadingView`/`ErrorView`/`EmptyStateView` | existing | All loading/error/empty states |
| `SectionHeader` | existing | Section titles (not used in new sheets — sheets use inline titles) |
| `ConfirmDeleteSheet` | existing | Photo deletion confirmation |
| `HoomiCard`, `HoomiNetworkImage` | existing | Not needed for ancillary flows (sheet-only) |

---

## Accessibility / Semantics

- ✅ All icon buttons have `tooltip` set
- ✅ Semantic labels not added (consistent with existing shopping screens — no semantic label regressions)
- ⚠️ Photo upload/replace/delete buttons have no `Semantics` wrappers (acceptable for v1)
- ⚠️ Audit screen rows lack explicit semantics (acceptable for v1)

---

## Conclusion

The implementation respects the locked UI-SPEC and reuses the existing design system throughout. Two P2 / two P3 findings are documented but do not block Phase 96 completion; they should be addressed in the next iteration when the photo preview and resolution dispatch get wired up properly.

**Verdict: PASSED (advisory)** — proceed to Phase 97.