# Phase 06 Pattern Map

**Created:** 2026-05-12
**Phase:** 06 - Locations and Tags

## Purpose

Map Phase 6 files to existing app patterns so execution adds taxonomy management without reshaping the authenticated shell, breaking Phase 5 item query semantics, or using stale generated API code.

## Existing Analogs

| Planned File | Closest Existing Analog | Reuse Guidance |
|--------------|-------------------------|----------------|
| `lib/features/locations/models/location_models.dart` | `lib/features/items/models/item_models.dart`, `lib/features/dashboard/models/dashboard_models.dart` | Use `freezed`/`json_serializable`, generated parts, nullable dates where backend may send missing values, and parsing tests. |
| `lib/features/tags/models/tag_models.dart` | `lib/features/items/models/item_models.dart` | Model `id`, `name`, `description`, `color`, timestamps, and optional/default item counts for UI usage. |
| `lib/features/locations/data/locations_repository.dart` | `lib/features/items/data/items_repository.dart` | Inject shared Dio, call exact backend paths, use `ApiErrorMapper` guard, and add repository tests with recording adapter. |
| `lib/features/tags/data/tags_repository.dart` | `lib/features/dashboard/data/dashboard_repository.dart` | Same repository guard and typed parsing pattern. |
| `lib/features/locations/data/taxonomy_controller.dart` | `lib/features/items/data/items_controller.dart`, `lib/features/dashboard/data/dashboard_controller.dart` | `StateNotifierProvider`, immutable state, preserve data during refresh, operation-specific error fields, and explicit retry methods. |
| `lib/features/locations/ui/locations_screen.dart` | `lib/features/items/ui/items_list_screen.dart`, `lib/features/dashboard/ui/dashboard_screen.dart` | `ConsumerStatefulWidget`, `SafeArea`, responsive padding, constrained content, refresh indicator, and section-level error handling. |
| `lib/features/locations/ui/widgets/location_tree_section.dart` | `lib/features/dashboard/ui/widgets/recent_items_section.dart` | Section header, loaded/empty/error states, and local widgets composed from Hoomi primitives. |
| `lib/features/locations/ui/widgets/location_tree_row.dart` | `lib/features/items/ui/widgets/item_card.dart`, `lib/core/widgets/hoomi_card.dart` | Use neutral surfaces, stable action targets, no nested card stacks, localized tooltips. |
| `lib/features/tags/ui/widgets/tag_board_section.dart` | `lib/features/items/ui/widgets/active_filter_chips.dart` | Wrap/chip layout, stable chip sizing, selected/removable state patterns, localized labels. |
| `lib/features/locations/ui/widgets/taxonomy_picker.dart` | `lib/features/items/ui/widgets/items_filter_sheet.dart`, `tokenized_id_input.dart` | Replace raw UUID entry with searchable modal picker while preserving selected ID lists. |
| `lib/features/items/ui/widgets/items_filter_sheet.dart` | Current file | Replace `TokenizedIdInput` for locations/tags with picker summary rows and selected chips. |
| `lib/features/items/ui/widgets/bulk_action_sheet.dart` | Current file | Replace manual taxonomy values for `set_location`, `add_tags`, `remove_tags`; preserve `set_field` quantity behavior. |
| `lib/features/items/data/items_controller.dart` | Current file | Add stale taxonomy pruning while preserving query serialization and bulk edit lifecycle. |
| `lib/core/routing/app_router.dart` | Current router | Add protected locations route and widget import without changing primary tab order or auth redirects. |
| `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb` | Existing Phase 4/5 l10n additions | Add Phase 6 keys and run `flutter gen-l10n`. |
| `test/features/locations/*`, `test/features/tags/*` | `test/features/items/*`, `test/features/dashboard/*` | Use model parsing tests, recording Dio adapter tests, mocktail controller tests, and widget tests with provider overrides. |

## Concrete Current Patterns

### Repository Guard

Use the existing pattern from `ItemsRepository` and `DashboardRepository`: catch `DioException`, rethrow mapped `error` if already an `Exception`, otherwise throw `ApiErrorMapper.map(error)`.

### Query Contract

`ItemsQuery.toQueryParameters()` already emits:

- `locations` for `locationIds`
- `tags` for `tagIds`
- `q`, `includeArchived`, photo flags, `orderBy`, `page`, and `pageSize`

Do not rename these fields while integrating pickers.

### Bulk Edit Contract

`BulkEditRequest` already serializes:

- `set_location`
- `add_tags`
- `remove_tags`
- `set_field`

Keep `set_location` as one selected location ID and keep tag actions as comma-separated selected tag IDs.

### Router Pattern

`app_router.dart` protects explicit routes through `_protectedPaths`. Any new `AppRoutes.locations` path must be added to the route list and `_protectedPaths`; router tests must include provider overrides for taxonomy controllers.

## Planned File Ownership

| File | Role |
|------|------|
| `lib/features/locations/models/location_models.dart` | Location summary, raw tree node, normalized tree node, create/update inputs, recursive count helpers. |
| `lib/features/tags/models/tag_models.dart` | Tag summary, create/update inputs, color validation/default palette support. |
| `lib/features/locations/data/locations_repository.dart` | Calls `/api/v1/locations`, `/api/v1/locations/tree?withItems=true`, and `/api/v1/locations/{id}`. |
| `lib/features/tags/data/tags_repository.dart` | Calls `/api/v1/tags` and `/api/v1/tags/{id}`. |
| `lib/features/locations/data/taxonomy_controller.dart` | Loads locations/tags, preserves refresh state, manages expansion, CRUD, mutation notes, and stale ID pruning metadata. |
| `lib/features/locations/ui/locations_screen.dart` | Main taxonomy screen and responsive layout. |
| `lib/features/locations/ui/widgets/location_tree_section.dart` | Location section loading/error/empty/tree states. |
| `lib/features/locations/ui/widgets/location_tree_row.dart` | Tree row/card with expand, counts, edit, delete. |
| `lib/features/locations/ui/widgets/location_form_sheet.dart` | Location create/edit modal surface and parent picker entry. |
| `lib/features/locations/ui/widgets/location_delete_dialog.dart` | Count-aware delete confirmation. |
| `lib/features/tags/ui/widgets/tag_board_section.dart` | Tag management section, chips, inline editor. |
| `lib/features/tags/ui/widgets/tag_delete_dialog.dart` | Tag delete confirmation. |
| `lib/features/locations/ui/widgets/taxonomy_picker.dart` | Reusable location/tag single/multi-select picker widgets. |
| `lib/features/items/ui/widgets/items_filter_sheet.dart` | Consumes taxonomy pickers for filters. |
| `lib/features/items/ui/widgets/bulk_action_sheet.dart` | Consumes taxonomy pickers for supported bulk actions. |
| `lib/features/items/ui/widgets/active_filter_chips.dart` | Displays selected taxonomy names where available or localized ID fallback. |
| `lib/features/items/data/items_controller.dart` | Prunes stale taxonomy IDs from active filters. |
| `lib/core/routing/app_router.dart` | Adds locations route. |
| `lib/core/routing/navigation_destinations.dart` | Adds reachable Locations destination metadata. |
| `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb` | Phase 6 localized copy. |

## Constraints Extracted

- Use `/api/v1/tags`, not `/api/v1/labels`.
- Use `GET /api/v1/locations/tree` with `withItems=true` when recursive counts are needed.
- Do not expose raw UUID entry as the primary filter UX after Phase 6.
- Do not implement floor-plan, labelmaker, QR, scanner, item detail, item create/edit, item delete, photos, attachments, or backend changes.
- Preserve Arabic directionality and localized semantics.
- Preserve loaded taxonomy data during refresh and failed mutations.
- Delete confirmation is mandatory for both locations and tags.

## Pattern Mapping Complete

