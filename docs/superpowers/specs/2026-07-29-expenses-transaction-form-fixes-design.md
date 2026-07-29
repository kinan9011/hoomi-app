# Expenses Transaction Form — Categories, Tags, Location Fixes

**Status:** approved 2026-07-29
**Scope:** `lib/features/expenses/ui/expenses_transaction_form_screen.dart` and its supporting models, controllers, picker widgets, dependencies, and platform config.

## Goal

Make three features on the Add Transaction form actually work end-to-end:

1. **Categories** — the dropdown reliably returns the categories that apply to the selected transaction type, using a forward-compatible `categoryType` field.
2. **Tags** — users can both *pick* from existing tags and *create* new ones without leaving the form; edit-mode preserves previously-assigned tags.
3. **Location** — three ways to set a transaction's location: enter a place name, pick a point on a map, or use the device's GPS.

## Non-Goals

- No new backend endpoints (no reverse-geocode proxy, no GPS lookup, no `categoryType` round-trip from server — backend does not currently expose it).
- No offline tagging or caching of GPS fixes.
- No drag-to-reorder of tag picker rows.
- No multi-account location history / "use last location".

## Files

**Modified**
- `lib/features/expenses/models/expenses_models.dart` — `CategoryOut`, `CategoryCreate`, `CategoryUpdate` gain `categoryType`.
- `lib/features/expenses/ui/expenses_transaction_form_screen.dart` — `_filteredCategories`, `_TagPickerSheet`, `_tagsSection`, `_prefill`, `_locationSection`.
- `lib/features/expenses/ui/expenses_category_form_screen.dart` — add `categoryType` dropdown.
- `lib/features/expenses/data/category_form_controller.dart` — pass `categoryType` through `saveCreate`/`saveEdit` (no behavior change).
- `lib/features/expenses/ui/expenses_transactions_map_view.dart` — accept optional `onTapPosition: (LatLng)` and `pickMarkerColor`.
- `lib/features/expenses/data/expenses_repository.dart` — reuse existing `getTransactionTags`; no new methods.
- `lib/core/routing/generated/manifest.dart`, `lib/core/routing/screen_factories.dart` — register `expensesTransactionMapPicker` route.
- `pubspec.yaml` — add `geolocator: ^13.0.2`, `permission_handler: ^11.3.1`.
- `android/app/src/main/AndroidManifest.xml` — add `ACCESS_FINE_LOCATION` + `ACCESS_COARSE_LOCATION`.
- `ios/Runner/Info.plist` — add `NSLocationWhenInUseUsageDescription`.
- `lib/l10n/app_en.arb`, `app_de.arb`, `app_ar.arb` + regenerated `app_localizations*.dart` — new keys (see L10n).

**New**
- `lib/features/expenses/ui/widgets/expenses_location_map_picker_screen.dart` — full-screen map tap-to-pick.
- `lib/features/expenses/data/location_service.dart` — thin wrapper around `geolocator` + `permission_handler`.
- `test/features/expenses/ui/expenses_transaction_form_fixes_test.dart` — widget tests for the three fixes (categories filter, tag inline create + edit prefill, location picker modes).

The three location modes are exposed as two `OutlinedButton`s in `_locationSection` ("Pick on map" + "Use my location") plus the existing text field for "Enter place name" — no separate picker sheet needed.

No new repository methods; `ExpensesRepository.getTransactionTags` (`expenses_repository.dart:384-398`) and `assignTransactionTags` are already used or extendable as-is.

## State

No new state on the form itself. Existing state fields stay:

- `_categoryId: String?` — unchanged.
- `_tagIds: List<String>` — unchanged; populated from `repo.getTransactionTags(tx.id)` in edit mode (replaces current `_tagIds = const []`).
- `_locationNameController`, `_geoLatController`, `_geoLngController` — unchanged.

`CategoryOut` (DTO change, additive):

```
String? categoryType   // 'income' | 'expense' | 'both' | null (= both)
```

`CategoryCreate` / `CategoryUpdate` (DTO change, additive, default `null`):

```
String? categoryType
```

`ExpensesApiPaths` — no change (backend round-trip not required for this fix).

`LocationService`:

```
class LocationService {
  Future<LocationPermissionStatus> ensurePermission();
  Future<({double lat, double lng})?> getCurrentPosition({Duration timeout});
}

enum LocationPermissionStatus { granted, denied, deniedForever, serviceOff }
```

## UI layout

### Categories (categories dropdown)

`_categoryDropdown` (`expenses_transaction_form_screen.dart:933-981`) is unchanged visually. `_filteredCategories` (`:126-136`) becomes:

```
final t = c.categoryType;
if (_type == TransactionType.income) {
  return t == null || t == 'income' || t == 'both';
}
if (_type == TransactionType.expense) {
  return t == null || t == 'expense' || t == 'both';
}
return false; // transfer / modifyBalance → no categories
```

Default-`null` and `'both'` both mean "show everywhere", so today's behavior is preserved until the backend populates `categoryType`. No model-side breakage if the JSON omits the key.

### Category create/edit form (exposes `categoryType`)

`ExpensesCategoryFormScreen` gains one row above the existing color swatch:

```
SegmentedButton<String?>
  segments: [Both, Income, Expense]
  selected: {_categoryType ?? 'both'}
  onSelectionChanged: (s) => setState(() => _categoryType = s.first)
```

Submits the chosen value through `CategoryCreate(categoryType: _categoryType)` / `CategoryUpdate(categoryType: _categoryType)`. If the backend ignores the field, nothing breaks — the form just keeps the chosen value client-side until a backend round-trip is wired later.

### Tags picker (inline create + edit-mode prefill)

`_TagPickerSheet` (`expenses_transaction_form_screen.dart:1532-1679`) becomes `ConsumerStatefulWidget`. Each group section (and the orphan section) gains a "+ Add tag…" trailing row at the bottom:

```
ListTile(
  leading: Icon(Icons.add),
  title: TextField(
    autofocus: true,
    decoration: InputDecoration(hintText: 'New tag name', border: OutlineInputBorder()),
    onSubmitted: (v) async => _createTag(context, groupId: g.id, name: v),
  ),
  trailing: TextButton(
    onPressed: ...,
    child: Text('Create'),
  ),
)
```

`_createTag` calls `ref.read(tagsListControllerProvider(groupId).notifier).create(name: name, color: _autoColorFor(tagCount))`. Auto-color rotates through `kCategoryColors` (`expenses_category_form_screen.dart:16-33`) so we don't reuse the picker. On success the new `TagOut` is appended to the visible list and auto-selected. On failure a SnackBar surfaces the error (the existing `TagsListController.create` already rethrows — `expenses_transaction_form_screen.dart` is not the right place to add new copy, use `l10n.expensesFormTagsCreateError`).

Edit-mode prefill: in `_prefill` (`:178-203`), after the existing prefill:

```
final tags = await ref
    .read(expensesRepositoryProvider)
    .getTransactionTags(widget.transactionId!);
if (!mounted) return;
setState(() {
  _tagIds = tags.map((t) => t.id).toList(growable: false);
});
```

While `tags` is loading, the tags section renders a `LinearProgressIndicator` (1 row, 2 px) above the existing chip wrap.

### Location (three modes via one entry)

`_locationSection` (`:1127-1207`) becomes a single HoomiOneUiFormSection with:

1. The existing `_locationNameController` text field (unchanged; "Enter place name" mode).
2. Below it, a row of two `OutlinedButton.icon`s: "Pick on map" + "Use my location". "Pick on map" pushes `expensesTransactionMapPicker` directly. "Use my location" runs the `LocationService` permission + GPS flow inline.
3. Below them, the existing preview row (lat/lng, clear button) — unchanged.

No `_LocationPickerSheet`: the text field is the "Enter place name" mode, and the two buttons cover the other two. A sheet on top of buttons would just be three taps to do what two buttons already do.

`expensesTransactionMapPicker` (new screen) wraps the existing `ExpensesTransactionsMapView` with:

- `onTapPosition: _onCanvasTap` (new) — convert local tap to LatLng via the inverse of the tile math at `:282-289` and store as `_pendingLatLng`.
- Show a pin at `_pendingLatLng` once tapped.
- Bottom bar with "Cancel" + "Confirm" (disabled until `_pendingLatLng != null`).
- Pops with `({double lat, double lng, String name: ''})`.

`LocationService`:

```
Future<LocationPermissionStatus> ensurePermission() async {
  final svc = await Geolocator.isLocationServiceEnabled();
  if (!svc) return LocationPermissionStatus.serviceOff;
  var p = await Geolocator.checkPermission();
  if (p == LocationPermission.denied) {
    p = await Geolocator.requestPermission();
  }
  return switch (p) {
    LocationPermission.always || LocationPermission.whileInUse => LocationPermissionStatus.granted,
    LocationPermission.deniedForever => LocationPermissionStatus.deniedForever,
    _ => LocationPermissionStatus.denied,
  };
}

Future<({double lat, double lng})?> getCurrentPosition({Duration timeout = const Duration(seconds: 8)}) async {
  final status = await ensurePermission();
  if (status != LocationPermissionStatus.granted) return null;
  final pos = await Geolocator.getCurrentPosition(
    locationSettings: LocationSettings(accuracy: LocationAccuracy.high, timeLimit: timeout),
  );
  return (lat: pos.latitude, lng: pos.longitude);
}
```

On `denied` / `deniedForever` / `serviceOff`, the sheet shows a SnackBar with `expensesFormLocationPermissionDenied` and an "Open settings" `SnackBarAction` that calls `openAppSettings()` from `permission_handler`. No reverse-geocode in v1 — user types the name.

### Submit pipeline

Unchanged. Lat/lng/name already flow through `_submit` (`:422-458`).

## L10n

New keys (en/de/ar):

| Key | EN |
|---|---|
| `expensesCategoryTypeBoth` | "Both" |
| `expensesCategoryTypeIncome` | "Income only" |
| `expensesCategoryTypeExpense` | "Expense only" |
| `expensesCategoryTypeLabel` | "Applies to" |
| `expensesFormTagsAddNew` | "Add new tag…" |
| `expensesFormTagsCreateError` | "Couldn't create tag" |
| `expensesFormLocationUseGps` | "Use my location" |
| `expensesFormLocationPickOnMap` | "Pick on map" |
| `expensesFormLocationPickOnMapTitle` | "Tap the map to set location" |
| `expensesFormLocationConfirmSelection` | "Use this location" |
| `expensesFormLocationPermissionDenied` | "Location permission denied" |
| `expensesFormLocationPermissionOpenSettings` | "Open settings" |
| `expensesFormLocationGpsError` | "Couldn't get your location" |
| `expensesFormLocationGpsServiceOff` | "Turn on location services" |

(Existing keys reused: `expensesFormLocationNameLabel`, `expensesFormLocationLatitudeLabel`, `expensesFormLocationLongitudeLabel`, `expensesFormLocationSet`, `expensesFormLocationClear`.)

## Data flow

### Categories
1. `CategoryOut.fromJson` reads `categoryType` (snake-case `category_type` via `@JsonKey`); defaults to `null`.
2. `_filteredCategories` in the form filters by `_type` against each category's `categoryType` (null = both).
3. Dropdown renders the same `DropdownButtonFormField<String>`; selection unchanged.

### Tags (create)
1. User opens `_TagPickerSheet` from the form.
2. User types name in the inline "Add new tag…" row → submits.
3. `TagsListController.create` (`tags_list_controller.dart:136-161`) calls `ExpensesRepository.createTag` (existing).
4. Returned `TagOut` appended to the sheet's local list; auto-selected.
5. Submit (existing path) calls `ExpensesRepository.assignTransactionTags`.

### Tags (edit prefill)
1. `_prefill` (`:178-203`) loads transaction detail (existing) + tags via `ExpensesRepository.getTransactionTags` (existing, not previously called).
2. `_tagIds` is set from the response; tags section renders chips while loading.

### Location (map pick)
1. Tap "Pick on map" → `Navigator.push(ExpensesLocationMapPickerScreen)`.
2. User taps canvas → screen computes `LatLng` → stores `_pendingLatLng` → renders pin.
3. Tap "Use this location" → `Navigator.pop` with `{lat, lng, name: ''}`.
4. Form's `_locationSection` sets `_geoLatController.text`, `_geoLngController.text`. Name stays empty (user types or leaves blank).

### Location (GPS)
1. Tap "Use my location" → `LocationService.ensurePermission()`.
2. If denied: SnackBar + "Open settings" action.
3. If granted: `LocationService.getCurrentPosition()`.
4. Same handling as map pick (lat/lng populate; name stays empty).

No separate picker sheet — the text field is "Enter place name"; the two buttons cover map pick and GPS.

## Error handling

- Categories: provider failure is unchanged; form already watches `categoryListControllerProvider`. If categories fail to load, dropdown shows only "None" sentinel — existing behavior.
- Tags create: `TagsListController.create` rethrows (existing). Sheet catches, shows SnackBar `expensesFormTagsCreateError`. Form state unchanged.
- Tags edit prefill: if `getTransactionTags` fails, log + fall back to empty `_tagIds` (existing prefill behavior, with SnackBar `expensesFormTagsLoadError`).
- Map pick: tile fetch errors render via existing `ExpensesTransactionsMapView` error state (`:218-247`); no new code.
- GPS: timeout (8 s) → SnackBar `expensesFormLocationGpsError`. Permission denied → SnackBar + open-settings. Service off → SnackBar `expensesFormLocationGpsServiceOff`.

## Testing

`test/features/expenses/ui/expenses_transaction_form_fixes_test.dart`:

- **Categories**: pump form with mocked `categoryListControllerProvider` returning categories with `categoryType: 'expense'`, toggle type to income → assert dropdown items list excludes those categories; with `null` → assert includes them.
- **Tags inline create**: pump `_TagPickerSheet` with `mocktail`-mocked `tagsListControllerProvider`, enter "Lunch", tap Create → assert `create(name: 'Lunch', color: any)` called once, sheet's `_selected` contains the new id.
- **Tags edit prefill**: pump form in edit mode with mocked repo returning `[{id: 't1', name: 'Travel'}]`; await `_prefill`; assert `_tagIds == ['t1']` and chip "Travel" renders.
- **Location — map pick**: pump `expensesTransactionMapPicker`, simulate tap at (100, 100) on canvas; assert pin marker renders, Confirm button enables, popping returns a non-null LatLng pair.
- **Location — GPS denied**: stub `LocationService.ensurePermission` to return `denied`; tap "Use my location"; assert SnackBar appears with `expensesFormLocationPermissionDenied` text.

Existing tests (`test/features/expenses/expenses_repository_test.dart`, `tag_groups_list_controller_test.dart`, `expenses_transactions_map_view_test.dart`) stay green; new tests are additive.

No widget integration test for the camera-permission flow (matches existing codebase convention — only controller-level mocks are used in `expenses_transaction_pictures_test.dart` and `expenses_tags_screen_test.dart`).

## Risks

- **Backend round-trip for `categoryType`**: if/when the backend ignores the field, newly-created categories will still appear in both income and expense dropdowns because the server won't echo it back. Mitigation: documented in `Non-Goals`; backend can ship later without client changes.
- **`geolocator` + `permission_handler` plugin migration**: Flutter 3.27+ AGP 8 requires Java 17; `permission_handler` 11 requires `compileSdk` 35. Verify the project's gradle settings (`android/app/build.gradle`) match before merging.
- **Map picker tap math**: `_centreOf` and tile math at `expenses_transactions_map_view.dart:107-113, 282-289` are pixel-centric; the inverse (pixel → LatLng) needs new code. Wrong math = wrong pin position. Mitigation: covered by widget test that asserts the returned `LatLng` matches the expected geo coordinate.
- **Auto-color rotation**: rotating through `kCategoryColors` could clash with existing user categories. Lazy choice: fine for v1; revisit if clashes are reported.

## Rollout

No migration, no schema change. Old builds keep working — `categoryType` is additive; missing key falls back to `null` (= both). `geolocator`/`permission_handler` are not invoked on the old code paths.