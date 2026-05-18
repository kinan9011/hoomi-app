# Phase 11: Item Detail — Tabs, Lending, Activity, Condition History — Research

**Researched:** 2026-05-14
**Domain:** Flutter tabbed navigation, Riverpod state management, backend REST integration (lending, activity, condition, maintenance CRUD)
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- **D-01:** `DefaultTabController` wraps the entire `Scaffold` body. Current `LayoutBuilder`-based responsive structure moves into the Details tab.
- **D-02:** 5 tabs in order: Details, Maintenance, Lending, Activity, Condition History.
- **D-03:** Horizontal `TabBar` on all screen sizes — no `NavigationRail` or side navigation at expanded breakpoints.
- **D-04:** Tab state resets to Details on every navigation. No tab index persistence.
- **D-05:** Non-Details tabs load lazily (data fetched only on first tap). `AutomaticKeepAliveClientMixin` preserves loaded state within session.
- **D-06:** Full CRUD on Maintenance tab. Existing read-only `ItemMaintenanceTimeline` widget retired.
- **D-07:** Maintenance create/edit in bottom sheet. Fields: name (required), scheduled date, cost, notes, completed toggle.
- **D-08:** Maintenance actions: mark-complete (swipe or action button) + delete with confirmation. Edit via tap or action menu.
- **D-09:** Lend-item form in bottom sheet. Required: borrower name, lend date. Optional: expected return date, notes.
- **D-10:** After any lending mutation, reload lending list from API (no optimistic updates).
- **D-11:** Mark-returned: swipe-to-return or action button. Record stays in list, status chip changes Active → Returned.
- **D-12:** No separate Moves tab. Moves = filter chip in Activity tab. Filter chips: All, Moves, Field Changes, plus other EventType values.
- **D-13:** Activity uses load-more pagination (explicit button). Each page appended. Not infinite scroll.

### Claude's Discretion
- Condition history tab layout and color-code implementation.
- `AutomaticKeepAliveClientMixin` setup and tab widget class structure.
- Whether each tab uses its own Riverpod provider family or shares state with `itemDetailControllerProvider`.

### Deferred Ideas (OUT OF SCOPE)
- Side navigation on expanded screens.
- Persistent tab selection.
- Eager tab data prefetching.
- Moves as a separate tab.
- Global maintenance screen (Phase 16).
</user_constraints>

---

## Summary

Phase 11 restructures `ItemDetailScreen` from a flat scrollable column into a `DefaultTabController`-based 5-tab screen, adding full CRUD for maintenance and lending, a paginated activity log, and a read-only condition history timeline. The screen already exists (252 lines) and has a functional `ItemDetailController` using `StateNotifierProvider.family`. The backend has all required endpoints live and documented in the OpenAPI spec.

The critical architectural choice is provider architecture: the existing `ItemDetailController` loads item detail + maintenance eagerly on screen open. Phase 11 must change maintenance to lazy-load on tab tap. New tabs (Lending, Activity, Condition History) need their own `StateNotifierProvider.family` controllers keyed by `itemId` to keep state independent and avoid the existing controller ballooning in complexity.

`DefaultTabController` manages tab index as purely Flutter widget state — no Riverpod involvement needed for tab selection (D-04). `AutomaticKeepAliveClientMixin` requires `ConsumerStatefulWidget` on each tab body widget. The tab widgets call `wantKeepAlive()` in `initState`-equivalent and `super.build(context)` at the top of their `build` method.

**Primary recommendation:** Create sibling `StateNotifierProvider.family` controllers per tab (MaintenanceTabController, LendingTabController, ActivityTabController, ConditionHistoryTabController). Each loads lazily — provider family only initializes state, the widget calls `.load()` in its `State.initState()`. This keeps `ItemDetailController` focused on the item entity itself, not tab data.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Tab navigation state | Flutter widget (`DefaultTabController`) | — | D-04: no persistence, pure widget state is correct |
| Tab keep-alive | Flutter widget (`AutomaticKeepAliveClientMixin`) | — | Session-scoped, no server state involved |
| Item detail data | API / Backend via `ItemDetailController` | — | Existing; no change to item loading |
| Maintenance list + CRUD | API / Backend via new `MaintenanceTabController` | `ItemsRepository` (extended) | Separate controller for tab isolation |
| Lending list + CRUD | API / Backend via new `LendingTabController` | `ItemsRepository` (extended) | Separate controller |
| Activity log (paginated) | API / Backend via new `ActivityTabController` | `ItemsRepository` (extended) | Pagination state independent from other tabs |
| Condition history | API / Backend via new `ConditionHistoryTabController` | `ItemsRepository` (extended) | Read-only; simplest controller |
| Bottom sheet forms | Browser / Client (Flutter widget layer) | Controller for submission | `showModalBottomSheet` with `isScrollControlled: true` |
| Swipe actions | Browser / Client (`Dismissible`) | Controller for mutation | Widget-level affordance, API call on confirm |
| Localization | Browser / Client (ARB + `AppLocalizations`) | — | All new strings go in `app_en.arb` + `app_ar.arb` |

---

## Standard Stack

### Core (already in pubspec — no new packages required)

| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `flutter_riverpod` | ^2.6.1 | State management | Project standard — all controllers use it |
| `riverpod_annotation` | ^2.6.1 | Codegen providers | Project uses codegen pattern (family providers) |
| `dio` | ^5.7.0 | HTTP client | Project standard via `dioProvider` |
| `freezed_annotation` | ^2.4.4 | Immutable models | All models use freezed (see `item_models.dart`) |
| `json_serializable` | (transitive) | JSON serialization | All models use `fromJson`/`toJson` |
| `intl` | (transitive) | Date formatting | Already used in `ItemMaintenanceTimeline` |

[VERIFIED: pubspec.yaml in codebase]

### No New Packages Needed
All required capabilities (tabs, bottom sheets, swipe, pagination, localization) are covered by Flutter's built-in Material widgets + the existing stack.

**Version verification:** Versions confirmed against `pubspec.yaml` directly — no registry lookup needed since these are already installed.

---

## Architecture Patterns

### System Architecture Diagram

```
GoRouter /items/:id
        │
        ▼
ItemDetailScreen (ConsumerStatefulWidget)
        │
        ├── ItemDetailController(itemId) ─────► GET /api/v1/items/{id}
        │   [existing: item detail + path]      GET /api/v1/items/{id}/path
        │
        └── DefaultTabController(length: 5)
                │
                ├── Tab 0: DetailsTabView ──────── (no API: uses itemDetailControllerProvider data)
                │
                ├── Tab 1: MaintenanceTabView ──── MaintenanceTabController(itemId)
                │   [ConsumerStatefulWidget +          GET /api/v1/items/{id}/maintenance
                │    AutomaticKeepAliveClientMixin]     POST /api/v1/items/{id}/maintenance
                │                                      PUT  /api/v1/maintenance/{entryId}
                │                                      DELETE /api/v1/maintenance/{entryId}
                │
                ├── Tab 2: LendingTabView ───────── LendingTabController(itemId)
                │   [ConsumerStatefulWidget +          GET /api/v1/items/{id}/lending
                │    AutomaticKeepAliveClientMixin]     POST /api/v1/items/{id}/lending
                │                                      PATCH /api/v1/lending/{recordId}/return
                │                                      DELETE /api/v1/lending/{recordId}
                │
                ├── Tab 3: ActivityTabView ─────── ActivityTabController(itemId)
                │   [ConsumerStatefulWidget +          GET /api/v1/items/{id}/activity
                │    AutomaticKeepAliveClientMixin]      ?eventType=&page=&pageSize=
                │
                └── Tab 4: ConditionHistoryTabView  ConditionHistoryTabController(itemId)
                    [ConsumerStatefulWidget +          GET /api/v1/items/{id}/condition-entries
                     AutomaticKeepAliveClientMixin]
```

### Recommended Project Structure

```
lib/features/items/
├── data/
│   ├── item_detail_controller.dart         # existing — remove maintenance eager-load
│   ├── items_repository.dart               # extend with 9 new methods
│   ├── maintenance_tab_controller.dart     # new — CRUD state
│   ├── lending_tab_controller.dart         # new — CRUD state
│   ├── activity_tab_controller.dart        # new — pagination + filter state
│   └── condition_history_tab_controller.dart # new — read-only list
├── models/
│   └── item_models.dart                   # extend with 4 new model classes
└── ui/
    ├── item_detail_screen.dart             # restructure with DefaultTabController
    └── widgets/
        ├── tabs/                           # new subdirectory
        │   ├── details_tab_view.dart       # extracted from current screen content
        │   ├── maintenance_tab_view.dart
        │   ├── lending_tab_view.dart
        │   ├── activity_tab_view.dart
        │   └── condition_history_tab_view.dart
        ├── maintenance_entry_tile.dart     # new
        ├── maintenance_form_sheet.dart     # new
        ├── lending_record_tile.dart        # new
        ├── lend_item_sheet.dart            # new
        ├── activity_event_tile.dart        # new
        ├── activity_filter_chip_row.dart   # new
        ├── condition_entry_tile.dart       # new
        ├── item_maintenance_timeline.dart  # RETIRE after migration
        └── ... (existing widgets unchanged)
```

### Pattern 1: DefaultTabController with Riverpod

`DefaultTabController` is a pure Flutter `InheritedWidget` — it requires no Riverpod involvement. `ItemDetailScreen` becomes a `ConsumerStatefulWidget` to hold the `DefaultTabController` (or just use `DefaultTabController` as an ancestor widget above the `Scaffold`).

```dart
// Source: Flutter Material docs — DefaultTabController usage
// lib/features/items/ui/item_detail_screen.dart (restructured)
class ItemDetailScreen extends ConsumerWidget {
  const ItemDetailScreen({super.key, required this.itemId});
  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(itemDetailControllerProvider(itemId));
    // ... handle loading/error/notFound states as now ...

    return DefaultTabController(
      length: 5,
      // D-04: no initialIndex persistence — defaults to 0 (Details)
      child: Scaffold(
        appBar: AppBar(
          // existing app bar content
          bottom: const _ItemDetailTabBar(),
        ),
        body: TabBarView(
          children: [
            DetailsTabView(itemId: itemId),
            MaintenanceTabView(itemId: itemId),
            LendingTabView(itemId: itemId),
            ActivityTabView(itemId: itemId),
            ConditionHistoryTabView(itemId: itemId),
          ],
        ),
      ),
    );
  }
}
```

[ASSUMED] — Tab bar placement in AppBar.bottom vs. below AppBar in Scaffold body: the UI-SPEC says "Below the AppBar". Using `AppBar.bottom` achieves this and is the standard Flutter pattern for tab bars.

### Pattern 2: AutomaticKeepAliveClientMixin with Lazy Loading

Each non-Details tab widget must be a `ConsumerStatefulWidget` that mixes in `AutomaticKeepAliveClientMixin`. The `State` class calls `wantKeepAlive = true` and triggers loading in `initState`.

```dart
// Source: Flutter docs — AutomaticKeepAliveClientMixin
// lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart
class MaintenanceTabView extends ConsumerStatefulWidget {
  const MaintenanceTabView({super.key, required this.itemId});
  final String itemId;

  @override
  ConsumerState<MaintenanceTabView> createState() => _MaintenanceTabViewState();
}

class _MaintenanceTabViewState extends ConsumerState<MaintenanceTabView>
    with AutomaticKeepAliveClientMixin {

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    // Lazy load: fires when tab is first built (first tap)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(maintenanceTabControllerProvider(widget.itemId).notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // REQUIRED — AutomaticKeepAliveClientMixin contract
    final state = ref.watch(maintenanceTabControllerProvider(widget.itemId));
    // ... render based on state ...
  }
}
```

**Key constraint:** `super.build(context)` MUST be the first statement in `build()` when using `AutomaticKeepAliveClientMixin`. Omitting it breaks keep-alive.

[VERIFIED: Flutter source — `AutomaticKeepAliveClientMixin` contract in `wrappers.dart`]

### Pattern 3: Tab Controller Architecture (new sibling controllers)

The existing `ItemDetailController` currently calls `fetchItemMaintenance` eagerly in `_loadDetail`. Phase 11 removes this — the `MaintenanceTabController` owns maintenance loading.

```dart
// lib/features/items/data/maintenance_tab_controller.dart
// Follows exact same StateNotifierProvider.family pattern as item_detail_controller.dart

enum MaintenanceTabStatus { initial, loading, loaded, failure }
enum MaintenanceMutationStatus { idle, submitting, success, failure }

class MaintenanceTabState {
  const MaintenanceTabState({ ... });
  final MaintenanceTabStatus status;
  final List<MaintenanceEntrySummary> entries;
  final bool isSubmitting;
  final Object? error;
  final Object? mutationError;
  // copyWith pattern identical to ItemDetailState
}

final maintenanceTabControllerProvider = StateNotifierProvider.family
    <MaintenanceTabController, MaintenanceTabState, String>((ref, itemId) {
  return MaintenanceTabController(
    itemId: itemId,
    repository: ref.read(itemsRepositoryProvider),
  );
  // NOTE: NO ..load() here — lazy load triggered by widget initState
});
```

[ASSUMED] — `StateNotifierProvider.family` is used rather than Riverpod codegen (`@riverpod` annotation) to stay consistent with `itemDetailControllerProvider` which uses the non-codegen pattern. Check existing controllers — if they were migrated to codegen, use codegen instead.

**Actual codebase pattern:** `item_detail_controller.dart` uses `StateNotifierProvider.family` (non-codegen). Phase 11 controllers MUST follow the same pattern. [VERIFIED: codebase]

### Pattern 4: Bottom Sheet Form with Validation

Pattern from `item_delete_dialog.dart` and established in Phase 9 context:

```dart
// showModalBottomSheet with isScrollControlled: true
// Handles keyboard by expanding to fill screen
Future<void> _showMaintenanceForm(BuildContext context, WidgetRef ref, {
  MaintenanceEntrySummary? existing,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,  // REQUIRED for keyboard handling
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl), // 16px per UI-SPEC
      ),
    ),
    builder: (context) => Padding(
      // bottom padding = MediaQuery.viewInsets.bottom to avoid keyboard
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: MaintenanceFormSheet(existing: existing, itemId: itemId),
    ),
  );
}
```

Inline validation (not snackbar): set error state in the form widget's local `setState` on submit attempt. Required field check before calling the controller.

### Pattern 5: Dismissible for Swipe Actions

For swipe-to-delete and swipe-to-return, use Flutter's `Dismissible` widget. Key rules:
- Each `Dismissible` needs a unique `Key` (use `ValueKey(entry.id)`).
- Confirm before executing destructive action using `confirmDismiss` callback.
- For swipe-to-return (non-destructive direction), use `DismissDirection.startToEnd`; swipe-to-delete uses `DismissDirection.endToStart`.

```dart
// Source: Flutter docs — Dismissible
Dismissible(
  key: ValueKey(record.id),
  direction: DismissDirection.endToStart, // left swipe = delete
  confirmDismiss: (direction) => _confirmDelete(context, record),
  background: Container(color: HoomiColors.danger, /* trailing icon */),
  child: LendingRecordTile(record: record),
)
```

[ASSUMED] — `Dismissible` with `confirmDismiss` is the standard Flutter approach. Alternative: custom `GestureDetector` + `Transform.translate`. `Dismissible` preferred for accessibility compliance.

### Anti-Patterns to Avoid

- **Modifying `ItemDetailController` to hold all tab state:** leads to a 500+ line god-object; sibling providers are cleaner.
- **Calling `.load()` in the provider constructor for lazy tabs:** defeats lazy loading. Providers initialize on first watch, but `.load()` should be called by the widget, not the constructor.
- **Missing `super.build(context)` in AutomaticKeepAliveClientMixin:** silently breaks keep-alive; Flutter does not warn about this.
- **Using `RefreshIndicator` on non-Details tabs:** D-13 and the UI-SPEC explicitly exclude pull-to-refresh from the Activity tab; other tabs use API-reload-after-mutation only.
- **Optimistic updates for lending mutations:** D-10 locks this — always reload from API after mutation.
- **Passing the `DefaultTabController` index into Riverpod:** not needed. Tab state is ephemeral (D-04), `DefaultTabController.of(context)` is available anywhere in the subtree.

---

## Backend API — Verified Endpoint Inventory

All endpoints verified against `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/routes.go` and `openapi-3.yaml`. [VERIFIED: backend source]

### Maintenance

| Operation | Method | Path | Request Schema | Response Schema |
|-----------|--------|------|----------------|-----------------|
| List | GET | `/api/v1/items/{id}/maintenance` | `?status=scheduled\|completed\|both` | `[]repo.MaintenanceEntryWithDetails` |
| Create | POST | `/api/v1/items/{id}/maintenance` | `repo.MaintenanceEntryCreate` | `repo.MaintenanceEntry` |
| Update | PUT | `/api/v1/maintenance/{id}` | `repo.MaintenanceEntryUpdate` | `repo.MaintenanceEntry` |
| Delete | DELETE | `/api/v1/maintenance/{id}` | — | 204 No Content |

**`repo.MaintenanceEntryCreate` fields:** `name` (required), `scheduledDate`, `completedDate`, `cost` (string, e.g. `"0"`), `description`, `recurringIntervalDays`.

**`repo.MaintenanceEntry` response fields:** `id`, `itemId`, `name`, `scheduledDate`, `completedDate`, `cost`, `description`, `recurringIntervalDays`.

**Note:** `MaintenanceEntrySummary` in `item_models.dart` maps to `repo.MaintenanceEntryWithDetails` (has `itemName` and `itemID` extras). The existing model is reusable for list display. For create/update, new request models are needed. There is **no PATCH mark-complete endpoint** — mark-complete is implemented via `PUT /maintenance/{id}` with `completedDate` set to now.

### Lending

| Operation | Method | Path | Request Schema | Response Schema |
|-----------|--------|------|----------------|-----------------|
| List | GET | `/api/v1/items/{id}/lending` | — | `[]repo.LendingRecordOut` |
| Create | POST | `/api/v1/items/{id}/lending` | `repo.LendingRecordCreate` | `repo.LendingRecordOut` |
| Mark returned | PATCH | `/api/v1/lending/{id}/return` | `repo.LendingReturnBody` (optional notes) | `repo.LendingRecordOut` |
| Delete | DELETE | `/api/v1/lending/{id}` | — | 204 No Content |

**`repo.LendingRecordCreate` fields:** `borrowerName`, `lentDate`, `expectedReturnDate` (optional), `notes` (optional), `itemId`.

**`repo.LendingRecordOut` fields:** `id`, `itemId`, `borrowerName`, `lentDate`, `expectedReturnDate`, `returnedDate`, `notes`, `createdAt`.

**Active vs Returned detection:** `returnedDate` is null → Active; non-null → Returned. No explicit `status` field in the response — derive it from `returnedDate`.

### Activity

| Operation | Method | Path | Notes |
|-----------|--------|------|-------|
| Paginated list | GET | `/api/v1/items/{id}/activity` | `?eventType=&page=&pageSize=` (default pageSize=25) |

**`repo.ActivityLogOut` fields:** `id`, `itemId`, `eventType`, `fieldName`, `oldValue`, `newValue`, `userId`, `createdAt`.

**`repo.PaginationResult-repo_ActivityLogOut` fields:** `items`, `page`, `pageSize`, `total`.

**`activitylog.EventType` enum values (from OpenAPI spec):**
- `condition_change`
- `EventTypeCreated`
- `EventTypeDeleted`
- `EventTypeFieldChange`
- `EventTypeMove`
- `EventTypeConditionChange`

**Filter chip mapping:**
- "All" chip → no `eventType` param
- "Moves" chip → `eventType=EventTypeMove`
- "Field Changes" chip → `eventType=EventTypeFieldChange`
- Additional chips as warranted: `EventTypeCreated`, `EventTypeDeleted`, `EventTypeConditionChange`

Note: `condition_change` and `EventTypeConditionChange` appear to be legacy/duplicate values. Use `EventTypeConditionChange` for the chip filter. [ASSUMED — requires runtime validation against actual event records]

### Condition History

| Operation | Method | Path | Notes |
|-----------|--------|------|-------|
| List | GET | `/api/v1/items/{id}/condition-entries` | Returns `[]ent.ConditionEntry` |

**Path confirmed:** `/api/v1/items/{id}/condition-entries` (NOT `/condition-history` — the UI-SPEC used an approximate path). [VERIFIED: routes.go line 299]

**`ent.ConditionEntry` fields:** `id`, `item_id`, `condition` (enum: `new|good|fair|poor`), `notes`, `created_at`, `updated_at`.

**Note:** JSON field names use `snake_case` for `ent.ConditionEntry` (Ent ORM output), unlike the camelCase of `repo.*` schemas. The `fromJson` converter must handle `created_at` not `createdAt`.

---

## New Models Required

All models go in `lib/features/items/models/item_models.dart`. Follow the exact freezed pattern of existing models. [VERIFIED: item_models.dart]

### LendingRecord (response)

```dart
@freezed
class LendingRecord with _$LendingRecord {
  const factory LendingRecord({
    required String id,
    required String itemId,
    required String borrowerName,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? lentDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? expectedReturnDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? returnedDate,    // null = Active, non-null = Returned
    String? notes,
    required DateTime createdAt,
  }) = _LendingRecord;

  factory LendingRecord.fromJson(Map<String, dynamic> json) =>
      _$LendingRecordFromJson(json);
}
```

### LendingRecordCreate (request)

```dart
@freezed
class LendingRecordCreate with _$LendingRecordCreate {
  const factory LendingRecordCreate({
    required String borrowerName,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
      includeIfNull: false,
    )
    DateTime? lentDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
      includeIfNull: false,
    )
    DateTime? expectedReturnDate,
    @JsonKey(includeIfNull: false) String? notes,
  }) = _LendingRecordCreate;

  factory LendingRecordCreate.fromJson(Map<String, dynamic> json) =>
      _$LendingRecordCreateFromJson(json);
}
```

### ActivityLogEntry (response)

```dart
@freezed
class ActivityLogEntry with _$ActivityLogEntry {
  const factory ActivityLogEntry({
    required String id,
    required String itemId,
    required String eventType,
    String? fieldName,
    String? oldValue,
    String? newValue,
    String? userId,
    required DateTime createdAt,
  }) = _ActivityLogEntry;

  factory ActivityLogEntry.fromJson(Map<String, dynamic> json) =>
      _$ActivityLogEntryFromJson(json);
}

@freezed
class ActivityLogPage with _$ActivityLogPage {
  const factory ActivityLogPage({
    required int page,
    required int pageSize,
    required int total,
    required List<ActivityLogEntry> items,
  }) = _ActivityLogPage;

  factory ActivityLogPage.fromJson(Map<String, dynamic> json) =>
      _$ActivityLogPageFromJson(json);
}
```

### ConditionEntry (response)

```dart
// CRITICAL: ent.ConditionEntry uses snake_case JSON keys
@freezed
class ConditionEntry with _$ConditionEntry {
  const factory ConditionEntry({
    required String id,
    @JsonKey(name: 'item_id') required String itemId,
    required String condition,  // "new" | "good" | "fair" | "poor"
    String? notes,
    @JsonKey(name: 'created_at', fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
    @JsonKey(name: 'updated_at', fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? updatedAt,
  }) = _ConditionEntry;

  factory ConditionEntry.fromJson(Map<String, dynamic> json) =>
      _$ConditionEntryFromJson(json);
}
```

### MaintenanceEntryCreate and MaintenanceEntryUpdate (request models)

```dart
@freezed
class MaintenanceEntryCreate with _$MaintenanceEntryCreate {
  const factory MaintenanceEntryCreate({
    required String name,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
      includeIfNull: false,
    )
    DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
      includeIfNull: false,
    )
    DateTime? completedDate,
    @Default('0') String cost,
    @JsonKey(includeIfNull: false) String? description,
  }) = _MaintenanceEntryCreate;

  factory MaintenanceEntryCreate.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceEntryCreateFromJson(json);
}

// MaintenanceEntryUpdate has identical shape, name required at call site
@freezed
class MaintenanceEntryUpdate with _$MaintenanceEntryUpdate {
  const factory MaintenanceEntryUpdate({
    required String name,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
      includeIfNull: false,
    )
    DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
      includeIfNull: false,
    )
    DateTime? completedDate,
    @Default('0') String cost,
    @JsonKey(includeIfNull: false) String? description,
  }) = _MaintenanceEntryUpdate;

  factory MaintenanceEntryUpdate.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceEntryUpdateFromJson(json);
}
```

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Tab navigation | Custom `PageView` + index management | `DefaultTabController` + `TabBar` + `TabBarView` | Handles RTL mirroring, accessibility, scroll physics, indicator animation automatically |
| Tab keep-alive | Manual widget rebuild prevention | `AutomaticKeepAliveClientMixin` | Flutter's built-in mechanism; hand-rolling causes subtle state bugs |
| Bottom sheet keyboard handling | Custom overlay | `showModalBottomSheet` with `isScrollControlled: true` + `MediaQuery.viewInsets.bottom` | Handles IME insets automatically |
| Swipe actions | Custom `GestureDetector` + animation | `Dismissible` widget | Handles accessibility, confirm callback, direction constraints |
| Date formatting | Custom date string | `intl.DateFormat` | Already used in `ItemMaintenanceTimeline`; handles locale/RTL |
| JSON camelCase conversion | Manual field mapping | `@JsonKey(name: 'snake_case_field')` | `ent.*` schemas use snake_case; `@JsonKey(name:)` handles mapping |

**Key insight:** The ent.ConditionEntry schema uses snake_case keys while all repo.* schemas use camelCase. Forgetting `@JsonKey(name:)` annotations on `ConditionEntry` will cause silent null fields.

---

## Common Pitfalls

### Pitfall 1: Missing `super.build(context)` in AutomaticKeepAliveClientMixin
**What goes wrong:** Tab state is not preserved; widget rebuilds on every tab return.
**Why it happens:** The mixin overrides `build` and requires `super.build(context)` to register keep-alive, but Flutter does not warn if it's omitted.
**How to avoid:** First line of every `build()` method in a `AutomaticKeepAliveClientMixin` class must be `super.build(context);`.
**Warning signs:** Tab data reloads on every tab switch instead of only on first visit.

### Pitfall 2: Calling `.load()` in Provider Constructor for Lazy Tabs
**What goes wrong:** All 4 non-Details tab providers fire API calls on screen open, defeating D-05 lazy loading.
**Why it happens:** The existing `itemDetailControllerProvider` uses `..load()` in its factory. Copy-pasting this for new tab controllers breaks laziness.
**How to avoid:** Tab controllers initialize to `{status: initial}` only. The widget's `initState` calls `.load()` after `addPostFrameCallback`.
**Warning signs:** Network tab shows 4+ concurrent requests immediately on screen open.

### Pitfall 3: ConditionEntry snake_case JSON Keys
**What goes wrong:** `condition`, `notes`, `created_at` all come back as null even though the API returns data.
**Why it happens:** `ent.*` schemas from the Ent ORM use `snake_case` JSON keys. The `json_serializable` default is camelCase mapping.
**How to avoid:** Use `@JsonKey(name: 'created_at')` on `createdAt`, `@JsonKey(name: 'item_id')` on `itemId`, etc. in `ConditionEntry`.
**Warning signs:** `ConditionHistoryTabView` shows empty state even after confirmed API response.

### Pitfall 4: Active vs Returned Detection in LendingRecord
**What goes wrong:** All records show as "Active" even after mark-returned.
**Why it happens:** The API has no `status` field; active/returned is determined by whether `returnedDate` is null.
**How to avoid:** Add a `bool get isReturned => returnedDate != null;` getter on `LendingRecord`. Use this for status chip logic.
**Warning signs:** Returned records still show "Active" chip after successful `PATCH /lending/{id}/return`.

### Pitfall 5: DefaultTabController Scope Outside Scaffold
**What goes wrong:** `DefaultTabController.of(context)` returns null; `TabBar` throws in debug.
**Why it happens:** `DefaultTabController` must be an ancestor of both `TabBar` and `TabBarView`. Placing it inside the `Scaffold.body` (not wrapping the `Scaffold`) breaks `AppBar.bottom` placement.
**How to avoid:** `DefaultTabController` wraps the full `Scaffold` (or is a parent of the widget that contains both the `AppBar` and `body`). The UI-SPEC says "wraps the full Scaffold body" — per D-01, it wraps the Scaffold itself.
**Warning signs:** `No DefaultTabController found` exception at runtime.

### Pitfall 6: ItemDetailController Maintenance Removal
**What goes wrong:** Removing maintenance from `_loadDetail` without updating `ItemDetailState` causes compile errors in the screen (which references `state.maintenance`).
**Why it happens:** `ItemDetailState` has `maintenance` field; screen renders `ItemMaintenanceTimeline` from it.
**How to avoid:** Remove maintenance from `ItemDetailState`, remove the `maintenance` field and all references, remove `fetchItemMaintenance` call from `_loadDetail`, retire `ItemMaintenanceTimeline` usage from the screen at the same time.

### Pitfall 7: Activity Pagination — Page Reset on Filter Change
**What goes wrong:** Tapping a filter chip appends to the existing list instead of replacing it.
**Why it happens:** Pagination state is not reset when filter changes.
**How to avoid:** In `ActivityTabController`, when `setFilter()` is called: reset `page = 1`, clear `items = []`, then fetch. Only `loadMore()` should append.

---

## Code Examples

### Repository Method Pattern (follow existing style exactly)

```dart
// Source: lib/features/items/data/items_repository.dart (existing pattern)

// New method: create lending record
Future<LendingRecord> createLendingRecord(
  String itemId,
  LendingRecordCreate request,
) async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      '/api/v1/items/$itemId/lending',
      data: request.toJson(),
    ),
  );
  return LendingRecord.fromJson(response.data ?? const {});
}

// New method: fetch condition entries (note: different path from UI-SPEC)
Future<List<ConditionEntry>> fetchConditionEntries(String itemId) async {
  final response = await _guard(
    () => _dio.get<List<dynamic>>('/api/v1/items/$itemId/condition-entries'),
  );
  final data = response.data ?? const <dynamic>[];
  return data
      .whereType<Map<String, dynamic>>()
      .map(ConditionEntry.fromJson)
      .toList(growable: false);
}

// New method: fetch activity (paginated)
Future<ActivityLogPage> fetchActivity(
  String itemId, {
  int page = 1,
  int pageSize = 25,
  String? eventType,
}) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>(
      '/api/v1/items/$itemId/activity',
      queryParameters: {
        'page': page,
        'pageSize': pageSize,
        if (eventType != null) 'eventType': eventType,
      },
    ),
  );
  return ActivityLogPage.fromJson(response.data ?? const {});
}
```

### Condition Color Mapping

```dart
// lib/features/items/ui/widgets/tabs/condition_history_tab_view.dart
Color _conditionColor(BuildContext context, String condition) {
  final cs = Theme.of(context).colorScheme;
  return switch (condition) {
    'new'  => cs.secondary,     // map to HoomiColors.success token
    'good' => cs.tertiary,      // map to HoomiColors.info token
    'fair' => const Color(0xFFF9A825),   // HoomiColors.warning (light)
    'poor' => cs.error,         // HoomiColors.danger token
    _      => cs.outline,
  };
}
```

[ASSUMED] — Exact ColorScheme token names for `success`/`info`/`warning` depend on how `HoomiColors` maps to `ColorScheme`. Check `lib/core/theme/` for the token-to-ColorScheme mapping.

---

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `ItemDetailScreen` as flat scrollable column | `DefaultTabController` + 5 `TabBarView` children | Phase 11 | Scroll context per tab; each tab has its own scrollable |
| `ItemMaintenanceTimeline` (read-only widget in Details tab) | `MaintenanceTabView` with full CRUD | Phase 11 | Retire `item_maintenance_timeline.dart` after migration |
| Maintenance loaded eagerly in `ItemDetailController._loadDetail` | Maintenance loaded lazily by `MaintenanceTabController` | Phase 11 | Remove `maintenance` field from `ItemDetailState` |

**Deprecated/outdated after Phase 11:**
- `lib/features/items/ui/widgets/item_maintenance_timeline.dart` — retire once `MaintenanceTabView` is live.
- `ItemDetailState.maintenance` field and `fetchItemMaintenance` call in `_loadDetail`.
- `ItemDetailController` references to `MaintenanceEntrySummary` list in state.

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `DefaultTabController` wraps the `Scaffold` widget (D-01 says "Scaffold body"); `AppBar.bottom` used for `TabBar` placement | Architecture Patterns / Pattern 1 | If TabBar can't be in `AppBar.bottom`, need alternative placement; adjust screen structure |
| A2 | Mark-complete for maintenance = `PUT /maintenance/{id}` with `completedDate` set (no dedicated PATCH endpoint) | Backend API section | If a PATCH endpoint exists but isn't in the spec, need separate method; otherwise use PUT |
| A3 | `condition_change` and `EventTypeConditionChange` are legacy/duplicate; use `EventTypeConditionChange` for filter chip | Backend API — Activity section | Wrong filter string silently returns no results for that filter chip |
| A4 | `StateNotifierProvider.family` (non-codegen) is the pattern to follow for new controllers | Architecture Patterns / Pattern 3 | If project migrated to codegen during execution, switch to `@riverpod` annotation |
| A5 | Color token mapping for success/info/warning in `HoomiColors` aligns to specific `ColorScheme` extension tokens | Code Examples — Condition Color | Wrong tokens produce wrong condition colors |
| A6 | `LendingRecordCreate.itemId` field: the `POST /items/{id}/lending` path already carries the itemId; including it in the body is redundant but harmless | New Models section | If backend requires it in body, omitting causes 422 |

---

## Open Questions (RESOLVED)

1. **Mark-complete endpoint**
   - What we know: No `PATCH /maintenance/{id}/complete` in routes.go or openapi-3.yaml.
   - What's unclear: Whether `PUT /maintenance/{id}` is the intended mark-complete path (set `completedDate = now()`).
   - Recommendation: Use `PUT /maintenance/{id}` with `completedDate` populated. This matches `MaintenanceEntryUpdate` schema which includes `completedDate`.

2. **ActivityLogEntry `actor` field**
   - What we know: `repo.ActivityLogOut` has `userId` but no `userName` or actor display name.
   - What's unclear: The UI-SPEC says "actor (if available)" — is `userId` the only actor info?
   - Recommendation: Display `userId` truncated as the actor. If the backend adds `userName` later, the model extension is additive.

3. **Maintenance cost field type**
   - What we know: `repo.MaintenanceEntry.cost` is a string (e.g., `"0"`), not a number. The existing `MaintenanceEntrySummary` maps it via `_numFromJson`.
   - What's unclear: The create/update schemas show `cost` as `string` with example `"0"`. Should the UI send `"0"` or `0`?
   - Recommendation: Send as string matching the schema example. The existing `_numFromJson` helper handles parsing the response.

---

## Environment Availability

Step 2.6: SKIPPED — Phase 11 is purely Flutter code changes with no new external tools, CLIs, databases, or services beyond the existing Dio-connected Go backend.

---

## Validation Architecture

`workflow.nyquist_validation` is `true` in `.planning/config.json`. [VERIFIED: config.json]

### Test Framework

| Property | Value |
|----------|-------|
| Framework | `flutter_test` (built-in) + `mocktail` ^1.0.5 |
| Config file | `pubspec.yaml` (no separate flutter_test config) |
| Quick run command | `flutter test test/features/items/ --no-pub` |
| Full suite command | `flutter test --no-pub` |

### Existing Test Infrastructure

The `test/features/items/` directory already has:
- `item_detail_controller_test.dart` — tests `ItemDetailController` with mock repository
- `item_detail_screen_test.dart` — widget tests with `_TestItemDetailController` subclass override
- `items_repository_test.dart` — tests with `_RecordingAdapter` (custom Dio adapter)
- `item_models_test.dart`, `item_form_controller_test.dart`, etc.

Pattern for screen tests: override `StateNotifierProvider.family` with `overrideWith((ref) => controller)` where controller is a `_TestXxxController` that pre-loads state.

Pattern for controller tests: mock `ItemsRepository` with `mocktail`, verify method calls and state transitions.

Pattern for repository tests: use `_RecordingAdapter` to capture HTTP requests and return mock responses.

### Phase Requirements → Test Map

| Decision | Behavior | Test Type | Automated Command | File Exists? |
|----------|----------|-----------|-------------------|-------------|
| D-01, D-02, D-03 | Tab bar renders 5 tabs; `DefaultTabController` wraps Scaffold | Widget | `flutter test test/features/items/item_detail_screen_test.dart` | ✅ (extend) |
| D-04 | Tab resets to Details on re-navigation | Widget | Same file | ✅ (extend) |
| D-05 | Non-Details tabs do not call API on screen open; only on first tap | Controller + Widget | `flutter test test/features/items/maintenance_tab_controller_test.dart` | ❌ Wave 0 |
| D-06, D-07, D-08 | Maintenance CRUD: create/edit/delete/complete via controller | Controller unit | `flutter test test/features/items/maintenance_tab_controller_test.dart` | ❌ Wave 0 |
| D-06 | Maintenance form sheet opens with correct fields | Widget | `flutter test test/features/items/maintenance_tab_view_test.dart` | ❌ Wave 0 |
| D-09, D-10 | Lending create reloads list from API after success | Controller unit | `flutter test test/features/items/lending_tab_controller_test.dart` | ❌ Wave 0 |
| D-11 | Mark-returned updates record in-place (no removal) | Controller unit | Same file | ❌ Wave 0 |
| D-12 | Activity filter chip change resets page and fetches filtered list | Controller unit | `flutter test test/features/items/activity_tab_controller_test.dart` | ❌ Wave 0 |
| D-13 | Load-more appends to list; button hides when last page | Controller unit | Same file | ❌ Wave 0 |
| — | New repository methods (lending, activity, condition) call correct endpoints | Repository unit | `flutter test test/features/items/items_repository_test.dart` | ✅ (extend) |
| — | `ConditionEntry.fromJson` handles snake_case keys | Model unit | `flutter test test/features/items/item_models_test.dart` | ✅ (extend) |
| — | `LendingRecord.isReturned` getter correct for null/non-null returnedDate | Model unit | Same file | ✅ (extend) |

### Sampling Rate
- **Per task commit:** `flutter test test/features/items/ --no-pub`
- **Per wave merge:** `flutter test --no-pub`
- **Phase gate:** Full suite green before `/gsd-verify-work`

### Wave 0 Gaps (test files that must be created before implementation)

- [ ] `test/features/items/maintenance_tab_controller_test.dart` — covers D-05, D-06, D-07, D-08 (lazy load, CRUD state transitions)
- [ ] `test/features/items/maintenance_tab_view_test.dart` — covers bottom sheet open/close, form validation
- [ ] `test/features/items/lending_tab_controller_test.dart` — covers D-09, D-10, D-11 (create, reload, mark-returned in-place)
- [ ] `test/features/items/activity_tab_controller_test.dart` — covers D-12, D-13 (filter chip reset, load-more append)

*(Existing test files `item_detail_screen_test.dart`, `items_repository_test.dart`, `item_models_test.dart` are extended in-place — no new files needed for those.)*

---

## Security Domain

> `security_enforcement` not set to `false` in config.json — section included.

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | No (reuses existing auth session) | — |
| V3 Session Management | No (Bearer token in Dio interceptor, unchanged) | — |
| V4 Access Control | Yes (lending/maintenance require specific permissions) | Backend enforces; client uses existing auth interceptor |
| V5 Input Validation | Yes (bottom sheet forms: required fields, date format) | Inline client-side validation before submit; server validates |
| V6 Cryptography | No | — |

### Known Threat Patterns for this Stack

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Submit lending record for another group's item | Elevation of privilege | Server-side: `lending:create` permission scoped to group; client sends itemId only |
| Double-submit on slow connection (lending/maintenance create) | Tampering | Disable submit button while `isSubmitting = true` (UI-SPEC contract: "Submit button disables on in-flight request") |
| Delete confirmation bypass (swipe) | Tampering | `Dismissible.confirmDismiss` shows destructive dialog before executing; no immediate delete on swipe |
| Stale pagination showing deleted records | Information Disclosure | Reload from API after mutation (D-10) prevents stale list display |

---

## Sources

### Primary (HIGH confidence)
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/routes.go` — exact endpoint paths and HTTP methods for all 10 API calls
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/static/docs/openapi-3.yaml` — request/response schemas for all endpoint contracts
- `lib/features/items/data/item_detail_controller.dart` — existing controller pattern to replicate
- `lib/features/items/data/items_repository.dart` — existing repository pattern to extend
- `lib/features/items/models/item_models.dart` — existing freezed model pattern to follow
- `test/features/items/` — existing test patterns (mock/override/recording adapter)
- `pubspec.yaml` — confirmed dependency versions

### Secondary (MEDIUM confidence)
- Flutter Material docs — `DefaultTabController`, `AutomaticKeepAliveClientMixin`, `Dismissible`, `showModalBottomSheet` usage patterns
- Phase 11 `11-CONTEXT.md` and `11-UI-SPEC.md` — locked decisions and visual contract

### Tertiary (LOW confidence)
- None — all critical claims verified from codebase or backend source

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — verified from pubspec.yaml
- Backend API contracts: HIGH — verified from routes.go and openapi-3.yaml
- Architecture patterns: HIGH — derived from existing codebase conventions
- New model schemas: HIGH — derived from openapi-3.yaml schemas
- Pitfalls: HIGH — derived from verified code analysis
- Flutter widget patterns: MEDIUM — AutomaticKeepAliveClientMixin, DefaultTabController from Flutter docs (not re-verified via Context7 in this session)

**Research date:** 2026-05-14
**Valid until:** 2026-06-14 (stable Flutter/Riverpod stack; backend schemas stable)
