# v7.5.1 — Onboarding & Module Personalization — Summary

**Shipped:** 2026-07-13
**Phases:** 6 (129-134)
**Commits:** 19
**Headline:** Users now get a 5-step onboarding wizard after install, can pick their modules, and re-edit them anytime under Settings → Modules with a 400ms debounce that coalesces rapid toggles.

---

## What shipped

### Onboarding wizard (5 steps)
1. **Welcome** — hero + "Get started"
2. **Language** — radio tiles for en/ar/de
3. **Currency** — 12-currency dropdown
4. **Modules** — responsive 3/5/6-col grid; core 4 locked
5. **Dashboard prompt** — "Use defaults" or "Skip" → PATCH + complete

### Module personalization
- 8 module taxonomy (`HoomiModule` enum): core (always-on: items, locations, tags, settings) + optional (expenses, utilities, subscription tracker, pantry).
- New backend endpoints: `GET /api/v1/users/self/preferences` + `PATCH` with partial-update semantics (omit field = preserve).
- Flutter wiring: freezed model, repository, Riverpod controller, `enabledModulesProvider` (core ∪ persisted).

### Gating surfaces (3 places)
- **Drawer**: filters module-backed entries via `module_drawer.dart`
- **Router**: `auth_redirect.dart` redirects disabled-module deep links to `/dashboard`
- **Dashboard**: section headers + inner widget loops drop when module disabled (9 registry widgets + 6 inline section headers)

### Settings re-edit
- New `/settings/modules` route accessible from Settings → Appearance → Modules
- `ModulesController` debounces 400ms; coalesces rapid toggles into one PATCH
- Lost-update regression test: second toggle during in-flight PATCH preserves both selections

### i18n
- 27 new keys added to en/ar/de ARBs (wizard + settings modules)
- `flutter gen-l10n` regenerated; localizations committed

---

## Numbers

| | |
|---|---|
| Commits | 19 |
| Files changed | 51 |
| Net lines | +2626 |
| New analyzer errors | 0 (baseline held at 127) |
| New tests added | 47 (Flutter) + 8 (Backend) |
| Backend endpoints | 2 |
| Migrations | 2 (sqlite3 + postgres) |
| i18n keys | 27 × 3 languages |

---

## Deferred / known gaps

- **Drag-drop dashboard edit** → v7.5.2
- **13 inline-rendered dashboard widgets** not gated (registry covers 9; inline sections are gated by header only)
- **Hardcoded 12-currency fallback** — no `/api/v1/currencies` Flutter client yet
- **Handler sub-package placement** forced by pre-existing dirty-work compile failures in `app/api/handlers/v1/`

---

## Recommendation

**Ship.** All success criteria met. Pre-existing test failures (14) and sibling analyzer warnings are unchanged from v7.5 baseline — none introduced by this work.

See `.planning/v7.5.1/VERIFICATION.md` for the full report.