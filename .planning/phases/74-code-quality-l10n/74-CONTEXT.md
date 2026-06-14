# Phase 74: Code Quality & L10n - Context

**Gathered:** 2026-06-14
**Status:** Ready for planning
**Mode:** Auto-generated (--auto, smart discuss)

<domain>
## Phase Boundary

All hardcoded UI strings are localized, magic style values are replaced with theme tokens, unused dependencies are removed, and `env.dart` is a typed class — the codebase is clean and maintainable.

Requirements: CQ-01, CQ-02, CQ-03, CQ-04, CQ-05, CQ-06

</domain>

<decisions>
## Implementation Decisions

### Env Typed Class (CQ-04)
- Replace `final Map<String, dynamic> environment = {...}` with `abstract final class Env` having static members
- String.fromEnvironment entries become `static const` fields; runtime values become `static final` or `static` getters
- Naming: camelCase, e.g., `Env.defaultBaseUrl`, `Env.requestTimeoutSeconds`, `Env.keyAuthToken`
- Update all 54 callers from `environment['KEY'] as Type` to `Env.keyName` — no backward-compat shim
- Keep `assertHttpsInRelease()` as top-level function, update it to use `Env.defaultBaseUrl`
- The Map approach had unsafe `as Type` casts everywhere — typed class eliminates all casts

### Hardcoded String Localization (CQ-01)
- Success criterion: `grep -r '"[A-Z]' lib/features/` finds no user-visible Title-case strings
- 4 confirmed cases: template detail "Couldn't load template.", label sheet "Replace only 'Hoomi'", calendar "Couldn't load calendar events", location detail "Couldn't load location."
- Add to `app_en.arb` and `app_ar.arb`; use `flutter gen-l10n` to regenerate
- Error message strings get keys like `couldNotLoadTemplate`, `couldNotLoadCalendarEvents`, etc.

### Font Literal Sweep (CQ-02)
- 395 occurrences total; **exclude `pw.*` (printing/PDF package) usages** — those are not Flutter TextStyle
- Remaining Flutter TextStyle literals: replace with `Theme.of(context).textTheme.*` named styles
- Where no TextTheme style matches exactly, extract to `HoomiColors` extension or use closest semantic style
- Strategy: file-by-file sweep starting with highest-occurrence files (item_detail_sections, item_detail_header, etc.)
- `item_qr_card.dart` lines with `pw.FontWeight` / `pw.TextStyle` are exempt

### Unused Dependencies (CQ-03)
- Remove `drift: ^2.22.1`, `sqlite3_flutter_libs: ^0.5.28`, `shimmer: ^3.0.0` from `pubspec.yaml`
- Also remove `drift_dev: ^2.22.1` from dev_dependencies
- `crypto: ^3.0.3` (added Phase 73) stays — used for cert pinning
- Run `flutter pub get` after removal to verify no compile errors

### Tags List Screen (CQ-05)
- Create `lib/features/tags/ui/tags_list_screen.dart` — minimal screen listing all tags
- Use existing `tagsRepositoryProvider` (from `tags_repository.dart`) via Riverpod
- Wire into `app_router.dart` at line 671-673 (replace `const SizedBox.shrink()` builder)
- Screen shows tag name + item count; tapping navigates to `TagDetailScreen`
- No new model needed — `TagModel` and repository already exist

### Empty Catch Blocks (CQ-06)
- Add `printLog('error: $e')` to all empty `catch (_) {}` blocks in `lib/features/`
- Confirmed 4 locations: printing_spools_widget.dart:103, printing_filament_card.dart:38, printing_spool_card.dart:41, printing_spool_detail_screen.dart:315
- Change `catch (_) {}` to `catch (e) { printLog('[ClassName] description: $e'); }`
- Import `lib/core/logging/logs.dart` where missing

### Claude's Discretion
- CQ-02 is large scope (395 occurrences); planner should prioritize highest-impact files; a partial sweep that reduces literals by 80%+ is acceptable if remaining ones are in edge-case or print-specific contexts
- CQ-04 may need updating callers in `lib/core/` as well (not just `lib/features/`) — 54 callers spans both

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/core/logging/logs.dart` — `printLog()` and `printError()` utilities used throughout
- `lib/features/tags/data/tags_repository.dart` — existing tags repository with fetch/CRUD
- `lib/features/tags/ui/tag_detail_screen.dart` — existing detail screen (pattern for new list screen)
- `lib/features/tags/ui/widgets/tag_chip.dart` — reusable tag chip widget
- `lib/l10n/app_en.arb` + `lib/l10n/app_ar.arb` — existing localization files

### Established Patterns
- `abstract final class` for config classes (match Dart patterns)
- `Theme.of(context).textTheme.bodyMedium` etc. for text styles
- `ConsumerWidget` + `ref.watch(provider)` for screen pattern
- `flutter gen-l10n` (not build_runner) for l10n regeneration

### Integration Points
- `lib/core/env.dart` → 54 callers across `lib/core/` and `lib/features/` and `lib/main.dart`
- `lib/core/routing/app_router.dart` line 671-673 → tags route `SizedBox.shrink()` stub
- `pubspec.yaml` → dependency removal
- ARB files → new localization keys

</code_context>

<specifics>
## Specific Ideas

No specific UI design requirements — tags list screen follows existing `TagDetailScreen` patterns.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
