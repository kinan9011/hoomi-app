# Phase 17: Locations — Enhancements and Floor Plans — Research

**Researched:** 2026-05-15
**Domain:** Flutter — location tree UI, InteractiveViewer canvas, image upload, Riverpod StateNotifier, GoRouter
**Confidence:** HIGH

---

## Summary

Phase 17 enhances the existing locations feature with three distinct capability clusters: (1) tree controls (expand all / collapse all, show-items toggle with SharedPreferences persistence), (2) location description propagation through the data layer and into the UI, and (3) a new `FloorPlanScreen` with image upload, `InteractiveViewer` canvas, and marker placement/deletion backed by four new API endpoints.

The existing codebase is well-structured for these additions. `TaxonomyController` is a plain `StateNotifier` with `copyWith` (not Freezed) — the `showItems` bool and floor plan state live in separate providers, not in `TaxonomyState`. `LocationTreeNode` currently lacks `description` but `LocationSummary` already has it — propagation requires a Freezed model change (triggers `build_runner`). `LocationFormSheet` already has a `_descriptionController` and a description `TextField` with `maxLines: 3` — only needs `maxLines` changed to 4. `image_picker` is already in `pubspec`. `SharedPreferencesAsync` is the project pattern (used in `items_controller.dart`). All routes live in `app_router.dart` (no separate `app_routes.dart` file — `AppRoutes` class is defined inside `app_router.dart`).

The floor plan screen is the most complex deliverable: it requires a new Riverpod controller (`FloorPlanController`), four repository methods, coordinate normalization between `InteractiveViewer` logical space and image pixels, placement-mode state, and item search. The `InteractiveViewer` tap detection requires `GestureDetector` wrapping the child `Stack` — tap coordinates come from `TapUpDetails.localPosition`, which must be normalized against the rendered image size.

**Primary recommendation:** Build in 4 waves — (W1) model/data layer + tree controls, (W2) description UI + form, (W3) floor plan data layer + routing, (W4) floor plan UI canvas + markers.

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- Expand All / Collapse All placed in AppBar `PopupMenuButton` overflow menu — consistent with `ItemsScreen` pattern.
- "Show Items" toggle: shows items as actual tree nodes (children of each location). Toggle re-fetches tree with `withItems=true` and renders item rows with tap-to-navigate-to-item-detail.
- Show Items toggle placed in AppBar overflow menu (alongside Expand/Collapse entries).
- Show Items preference persisted via `SharedPreferences` — consistent with Phase 15 view preference pattern.
- Description displayed as subtitle text under name in `LocationTreeRow` — truncated to 1 line, shown only when non-empty.
- `LocationFormSheet` uses multi-line `TextFormField` for description (`maxLines: 4`, `minLines: 2`).
- `LocationTreeNode` model gets a `description: String?` field — propagated from the API node during normalization.
- Taxonomy picker shows name only — no description subtitle.
- Entry point: `Icons.map_outlined` icon button in `LocationTreeRow` → navigates to `FloorPlanScreen(locationId: String)`.
- Canvas: `InteractiveViewer` wrapping a `Stack` with `Image.network` + `Positioned` marker widgets.
- Marker placement: tap empty area → item search bottom sheet → confirm → place marker dot at tapped position.
- Full editor scope: upload + display + place/delete markers (no deferral).
- API endpoints: `POST /locations/{id}/floor-plan`, `GET /locations/{id}/floor-plan`, `PUT /locations/{id}/floor-plan/markers`, `DELETE /locations/{id}/floor-plan`.
- New models: `FloorPlan`, `FloorPlanMarker`.

### Claude's Discretion
- Exact marker visual (dot size, color, label display).
- How item search bottom sheet is implemented for marker placement (reuse `LocationSingleSelectPicker` pattern or new search sheet).
- ARB key naming for all new localization strings.
- Arabic translation values.
- Whether `FloorPlanScreen` is a full route (GoRouter entry) or pushed via `Navigator.push`.

### Deferred Ideas (OUT OF SCOPE)
None — discussion stayed within phase scope.
</user_constraints>

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Expand All / Collapse All | Frontend (Widget) | TaxonomyController | Pure UI state — `expandedLocationIds` Set already in controller |
| Show Items toggle + persistence | TaxonomyController | LocationsRepository | Preference lives in controller; fetch param lives in repository |
| Description propagation | Data Layer (normalization) | UI (LocationTreeRow) | Model change flows from `_normalizeLocationNode` through to widget |
| Floor plan CRUD | API / Backend | FloorPlanController | 4 endpoints; controller owns loading/mutation state |
| Floor plan canvas + markers | Browser / Client | FloorPlanController | InteractiveViewer + Stack, all client-rendered |
| Marker coordinate normalization | Frontend (Widget) | — | Tap localPosition → normalized (0–1) stored; denormalized for display |
| Item search for marker placement | Frontend (Widget) | ItemsRepository | Stateless search sheet backed by existing items API |

---

## Standard Stack

### Core (all already in pubspec — no new dependencies)

| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `flutter_riverpod` | existing | State management | Project-wide pattern; `StateNotifier` for controllers |
| `freezed` + `freezed_annotation` | existing | Immutable models | All location models use Freezed |
| `go_router` | existing | Navigation | All routes in `app_router.dart` |
| `shared_preferences` | existing | Persist show-items toggle | `SharedPreferencesAsync` pattern established in Phase 15 |
| `image_picker` | existing | Floor plan image upload | Already used in attachment flow (Phase 7/14) |
| `dio` | existing | HTTP API calls | All repository calls use `_guard()` + Dio |

[VERIFIED: codebase grep — all packages confirmed in existing files]

### No New Dependencies Required
All required capabilities are covered by existing pubspec. `InteractiveViewer` is part of `flutter/material.dart`. [VERIFIED: Flutter SDK]

---

## Architecture Patterns

### Recommended Project Structure

```
lib/features/locations/
├── data/
│   ├── taxonomy_controller.dart        # ADD: showItems bool, expandAll/collapseAll
│   ├── locations_repository.dart       # ADD: floor plan CRUD methods
│   └── floor_plan_controller.dart      # NEW: FloorPlanController + FloorPlanState
├── models/
│   └── location_models.dart            # MODIFY: LocationTreeNode.description + item node type
│                                       # ADD: FloorPlan, FloorPlanMarker models
└── ui/
    ├── locations_screen.dart           # no change
    ├── floor_plan_screen.dart          # NEW
    └── widgets/
        ├── location_tree_row.dart      # ADD: description subtitle + floor plan button
        ├── location_tree_section.dart  # ADD: PopupMenuButton overflow menu
        ├── location_form_sheet.dart    # MODIFY: maxLines 3→4
        ├── floor_plan_canvas.dart      # NEW (or inline in screen)
        └── item_search_sheet.dart      # NEW (marker placement item picker)
```

### Pattern 1: ShowItems Toggle + SharedPreferences

The Phase 15 `SharedPreferencesAsync` pattern:

```dart
// Source: lib/features/items/data/items_controller.dart (verified)
final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

// Load on init:
final stored = await _prefs.getString(Env.itemsViewModeKey);

// Save on change:
await _prefs.setString(Env.itemsViewModeKey, mode.name);
```

For show-items: add `showItems: bool` to `TaxonomyState`, load from `SharedPreferencesAsync` on controller init, persist on toggle, pass `withItems: showItems` to `fetchLocationTree()`.

Add key to `Env` class: `static const showItemsKey = 'locations_show_items';`

### Pattern 2: Expand All / Collapse All

`TaxonomyController` already has `_flattenLocationIds()` — reuse for expand all:

```dart
// Source: taxonomy_controller.dart line 376 (verified)
void expandAll() {
  final allIds = _flattenLocationIds(state.locationTree).toSet();
  state = state.copyWith(expandedLocationIds: allIds);
}

void collapseAll() {
  state = state.copyWith(expandedLocationIds: const <String>{});
}
```

### Pattern 3: LocationTreeNode description propagation

```dart
// Source: location_models.dart _normalizeLocationNode (verified)
// BEFORE: LocationTreeApiNode has no description field
// REQUIRED: Add description to LocationTreeApiNode AND LocationTreeNode

@freezed
class LocationTreeApiNode with _$LocationTreeApiNode {
  const factory LocationTreeApiNode({
    required String id,
    required String name,
    required String type,
    String? description,                          // ADD
    @Default(<LocationTreeApiNode>[]) List<LocationTreeApiNode> children,
  }) = _LocationTreeApiNode;
  ...
}

@freezed
class LocationTreeNode with _$LocationTreeNode {
  const factory LocationTreeNode({
    required String id,
    required String name,
    String? description,                          // ADD
    @Default(<LocationTreeNode>[]) List<LocationTreeNode> children,
    @Default(0) int directItemCount,
    @Default(0) int recursiveItemCount,
  }) = _LocationTreeNode;
  ...
}

// In _normalizeLocationNode:
return LocationTreeNode(
  id: node.id,
  name: node.name,
  description: node.description,    // ADD
  children: locationChildren,
  ...
);
```

After model change: run `flutter pub run build_runner build --delete-conflicting-outputs`.

### Pattern 4: Show Items as Tree Nodes

When `withItems: true`, `LocationTreeApiNode` children include nodes with `type == 'item'`. Currently `_normalizeLocationNode` filters them out. With show-items enabled, item children must be rendered differently (non-expandable leaf rows with tap-to-navigate).

Two approaches:
1. **Separate item list in LocationTreeNode** — add `List<ItemTreeNode> items` field alongside `children`.
2. **Union child type** — keep mixed children, discriminate by a flag.

**Recommended:** Option 1 — add `List<ItemTreeNode> items` to `LocationTreeNode` where `ItemTreeNode` holds `{id, name}`. Clean separation, avoids union type complexity.

```dart
@freezed
class ItemTreeNode with _$ItemTreeNode {
  const factory ItemTreeNode({
    required String id,
    required String name,
  }) = _ItemTreeNode;
  factory ItemTreeNode.fromJson(Map<String, dynamic> json) => ...;
}
```

Normalization extracts item children into this list when `showItems` is true (or always — display controlled by toggle).

### Pattern 5: InteractiveViewer tap coordinate normalization

`InteractiveViewer` does not expose its transform directly for coordinate mapping. The correct approach:

```dart
// Source: Flutter docs / [ASSUMED] — standard Flutter pattern
final TransformationController _transformController = TransformationController();

// In InteractiveViewer:
InteractiveViewer(
  transformationController: _transformController,
  constrained: false,
  minScale: 0.5,
  maxScale: 4.0,
  child: GestureDetector(
    onTapUp: (details) {
      if (!_placementMode) return;
      // Convert tap position from widget space to image space
      final matrix = _transformController.value;
      final inverse = Matrix4.inverted(matrix);
      final localPos = MatrixUtils.transformPoint(
        inverse,
        details.localPosition,
      );
      // Normalize to [0,1] relative to image size
      final imageSize = _imageSize; // obtained from ImageStreamListener
      final normalized = Offset(
        localPos.dx / imageSize.width,
        localPos.dy / imageSize.height,
      );
      _onCanvasTap(normalized);
    },
    child: Stack(children: [...]),
  ),
)
```

[ASSUMED] — `TransformationController` + `MatrixUtils.transformPoint` is the documented Flutter approach for coordinate conversion in `InteractiveViewer`. Widely used pattern.

For marker display: `Positioned` widgets use denormalized coordinates:
```dart
Positioned(
  left: marker.x * imageSize.width - 6,  // center 12dp dot
  top: marker.y * imageSize.height - 6,
  child: _MarkerWidget(marker: marker),
)
```

Image size obtained via `Image.network` with `frameBuilder` or via a `GlobalKey` on the `Image` widget after layout.

### Pattern 6: GoRouter route for FloorPlanScreen

`AppRoutes` class is defined in `app_router.dart` (no separate `app_routes.dart`). Add:

```dart
// In AppRoutes class:
static const _floorPlanBase = '/locations';
static String floorPlan(String locationId) => '/locations/$locationId/floor-plan';

// In goRouterProvider routes, nest under locations branch:
GoRoute(
  path: AppRoutes.locations,
  builder: (context, state) => const LocationsScreen(),
  routes: [
    GoRoute(
      path: ':locationId/floor-plan',
      builder: (context, state) => FloorPlanScreen(
        locationId: state.pathParameters['locationId']!,
      ),
    ),
  ],
),
```

[VERIFIED: app_router.dart structure — locations GoRoute has no sub-routes currently]

Also add `/locations` and `/locations/*/floor-plan` to `_protectedPaths` or extend `_isProtectedPath` to cover `locations/` sub-paths.

### Pattern 7: Floor plan image upload

```dart
// Source: attachment_source_sheet.dart pattern (verified — image_picker used)
final picker = ImagePicker();
final file = await picker.pickImage(source: ImageSource.gallery);
if (file == null) return;

// Upload as multipart form:
final formData = FormData.fromMap({
  'file': await MultipartFile.fromFile(file.path, filename: 'floor-plan.jpg'),
});
await _dio.post('/api/v1/locations/$locationId/floor-plan', data: formData);
```

### Anti-Patterns to Avoid

- **Don't add floor plan state to TaxonomyState** — floor plan is screen-scoped, not global taxonomy state. Use a separate `FloorPlanController` provider scoped to the screen.
- **Don't normalize coordinates in widget build()** — coordinate math should happen in event handlers, not on every rebuild.
- **Don't use `Navigator.push` for FloorPlanScreen** — CONTEXT.md decision says GoRouter push (`context.push()`). Keep consistent with rest of app.
- **Don't forget `build_runner` after Freezed model changes** — `LocationTreeNode`, `LocationTreeApiNode`, and new `FloorPlan`/`FloorPlanMarker`/`ItemTreeNode` models all need codegen.
- **Don't use `constrained: true` (default) in InteractiveViewer** — floor plan images need `constrained: false` to allow panning beyond screen bounds.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Image picking | Custom file picker | `image_picker` (already in pubspec) | Handles gallery/camera permissions, platform differences |
| State immutability | Manual copy constructors | Freezed `copyWith` | Already project standard |
| Coordinate transforms | Manual matrix math | `TransformationController` + `MatrixUtils.transformPoint` | Flutter built-in, handles scale/pan/rotate |
| SharedPreferences async | Synchronous prefs or custom storage | `SharedPreferencesAsync` | Project pattern, already used in items_controller |
| HTTP multipart upload | Manual request building | Dio `FormData.fromMap` + `MultipartFile` | Established pattern in attachments feature |

---

## Common Pitfalls

### Pitfall 1: Image size not available at tap time
**What goes wrong:** `InteractiveViewer` child `Stack` size is only known after layout. Tapping before image loads gives wrong coordinates.
**Why it happens:** `Image.network` loads asynchronously; size unknown until `frameBuilder` callback.
**How to avoid:** Use `ImageStreamListener` or `Image` `frameBuilder` to capture `ImageInfo.image.width/height`. Disable tap handling until `_imageSize != null`.
**Warning signs:** Markers appear at wrong positions on reload.

### Pitfall 2: Freezed codegen not re-run after model change
**What goes wrong:** Adding `description` to `LocationTreeNode` causes compile errors until `.freezed.dart` and `.g.dart` are regenerated.
**How to avoid:** Wave 1 task must end with `flutter pub run build_runner build --delete-conflicting-outputs`. All subsequent waves depend on this.

### Pitfall 3: PopupMenuButton requires StatefulWidget or ref access
**What goes wrong:** `CheckedPopupMenuItem` checked state must reflect live `showItems` value; `LocationTreeSection` is currently a `ConsumerWidget`. `PopupMenuButton` with `CheckedPopupMenuItem` needs the current toggle value at build time — already available via `state.showItems`.
**How to avoid:** Keep `LocationTreeSection` as `ConsumerWidget`, pass `showItems` from `TaxonomyState`. The `onSelected` callback calls `controller.toggleShowItems()`.

### Pitfall 4: showItems re-fetch collapses expanded nodes
**What goes wrong:** Toggling showItems calls `_reloadData()` which calls `_pruneExpandedIds` — if items are rendered as new node types not in the location ID set, pruning logic may incorrectly collapse everything.
**How to avoid:** `_pruneExpandedIds` only tracks location IDs (not item IDs). Ensure item tree nodes use their own ID namespace and are never added to `expandedLocationIds`.

### Pitfall 5: FloorPlanScreen back navigation after delete
**What goes wrong:** After `DELETE /locations/{id}/floor-plan` + `context.pop()`, the locations screen shows stale tree (no floor plan indicator).
**How to avoid:** Floor plan screen navigates back with a result; or `FloorPlanController` is family-scoped and locations screen does not cache floor plan state. Since floor plan status isn't shown in the tree row, this is low risk — no action needed.

### Pitfall 6: _isProtectedPath doesn't cover floor plan route
**What goes wrong:** `/locations/abc123/floor-plan` is not matched by `_protectedPaths` Set (exact match only) and not caught by `startsWith('/locations/')` (no such check currently).
**How to avoid:** Add `path.startsWith('${AppRoutes.locations}/')` to `_isProtectedPath` function. [VERIFIED: app_router.dart lines 359-363]

### Pitfall 7: maxLines in LocationFormSheet is 3, spec requires 4
**What goes wrong:** `location_form_sheet.dart` line 87 has `maxLines: 3` — UI-SPEC says 4.
**How to avoid:** Single-line change in Wave 1 or 2 form task.
[VERIFIED: location_form_sheet.dart line 87]

---

## Code Examples

### PopupMenuButton with CheckedPopupMenuItem

```dart
// Source: Material 3 pattern — [ASSUMED] standard Flutter
PopupMenuButton<_LocationMenuAction>(
  icon: const Icon(Icons.more_vert),
  tooltip: 'More options',
  onSelected: (action) {
    switch (action) {
      case _LocationMenuAction.expandAll:
        controller.expandAll();
      case _LocationMenuAction.collapseAll:
        controller.collapseAll();
      case _LocationMenuAction.toggleShowItems:
        controller.toggleShowItems();
    }
  },
  itemBuilder: (context) => [
    const PopupMenuItem(
      value: _LocationMenuAction.expandAll,
      child: ListTile(leading: Icon(Icons.unfold_more), title: Text('Expand All')),
    ),
    const PopupMenuItem(
      value: _LocationMenuAction.collapseAll,
      child: ListTile(leading: Icon(Icons.unfold_less), title: Text('Collapse All')),
    ),
    const PopupMenuDivider(),
    CheckedPopupMenuItem(
      value: _LocationMenuAction.toggleShowItems,
      checked: state.showItems,
      child: const Text('Show Items'),
    ),
  ],
)
```

### FloorPlanController skeleton

```dart
// New file: lib/features/locations/data/floor_plan_controller.dart
// [ASSUMED] — pattern matches existing TaxonomyController structure
enum FloorPlanLoadStatus { initial, loading, loaded, empty, failure }
enum FloorPlanMutationStatus { idle, uploading, saving, deleting, success, failure }

class FloorPlanState {
  const FloorPlanState({
    required this.loadStatus,
    required this.mutationStatus,
    this.floorPlan,
    this.error,
    this.mutationError,
  });
  const FloorPlanState.initial()
    : loadStatus = FloorPlanLoadStatus.initial,
      mutationStatus = FloorPlanMutationStatus.idle,
      floorPlan = null,
      error = null,
      mutationError = null;

  final FloorPlanLoadStatus loadStatus;
  final FloorPlanMutationStatus mutationStatus;
  final FloorPlan? floorPlan;
  final Object? error;
  final Object? mutationError;
}

final floorPlanControllerProvider = StateNotifierProvider.family
    .autoDispose<FloorPlanController, FloorPlanState, String>(
  (ref, locationId) => FloorPlanController(
    repository: ref.read(locationsRepositoryProvider),
    locationId: locationId,
  )..load(),
);
```

---

## Runtime State Inventory

Not applicable — greenfield screen addition and model field extension. No rename/refactor/migration involved.

---

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| `image_picker` | Floor plan upload | ✓ | existing in pubspec | — |
| `shared_preferences` | Show items toggle | ✓ | existing in pubspec | — |
| `flutter_riverpod` | All state | ✓ | existing | — |
| `freezed` / `build_runner` | Model codegen | ✓ | existing | — |
| `go_router` | FloorPlanScreen routing | ✓ | existing | — |

No missing dependencies. [VERIFIED: codebase grep]

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | Flutter test (built-in) |
| Config file | none detected |
| Quick run command | `flutter test` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| TREE-01 | expandAll sets all location IDs in expandedLocationIds | unit | `flutter test test/features/locations/taxonomy_controller_test.dart` | ❌ Wave 0 |
| TREE-02 | collapseAll clears expandedLocationIds | unit | same | ❌ Wave 0 |
| TREE-03 | showItems persisted to SharedPreferences | unit | same | ❌ Wave 0 |
| TREE-04 | toggleShowItems triggers fetchLocationTree with withItems param | unit | same | ❌ Wave 0 |
| DESC-01 | description propagated from LocationTreeApiNode to LocationTreeNode | unit | `flutter test test/features/locations/location_models_test.dart` | ❌ Wave 0 |
| FP-01 | FloorPlanController.load() sets loadStatus.loaded when API returns plan | unit | `flutter test test/features/locations/floor_plan_controller_test.dart` | ❌ Wave 0 |
| FP-02 | FloorPlanController.load() sets loadStatus.empty when API returns 404 | unit | same | ❌ Wave 0 |
| FP-03 | uploadFloorPlan sets mutationStatus.success on completion | unit | same | ❌ Wave 0 |
| FP-04 | addMarker calls PUT markers endpoint and updates state | unit | same | ❌ Wave 0 |
| FP-05 | deleteMarker removes marker from state | unit | same | ❌ Wave 0 |
| FP-06 | deleteFloorPlan clears floorPlan from state | unit | same | ❌ Wave 0 |

### Sampling Rate
- **Per task commit:** `flutter test`
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green before `/gsd-verify-work`

### Wave 0 Gaps
- [ ] `test/features/locations/taxonomy_controller_test.dart` — covers TREE-01 through TREE-04
- [ ] `test/features/locations/location_models_test.dart` — covers DESC-01
- [ ] `test/features/locations/floor_plan_controller_test.dart` — covers FP-01 through FP-06

---

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | GoRouter redirect guards auth — floor plan routes inherit protection |
| V3 Session Management | no | Session handled by existing auth layer |
| V4 Access Control | yes | Floor plan routes must be in `_isProtectedPath` — add `startsWith('/locations/')` check |
| V5 Input Validation | yes | Floor plan image: validate MIME type is image/* before upload; marker coordinates: clamp to [0,1] |
| V6 Cryptography | no | No new crypto |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Unprotected floor plan route | Elevation of Privilege | Add `path.startsWith('/locations/')` to `_isProtectedPath` in `app_router.dart` |
| Unclamped marker coordinates | Tampering | Clamp `x` and `y` to `[0.0, 1.0]` before sending to API |
| Arbitrary file upload | Tampering | `image_picker` restricts to gallery images; backend should validate MIME type |

---

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `SharedPreferences` sync | `SharedPreferencesAsync` | Flutter 3.19+ | Non-blocking reads; project already uses async variant |
| `CustomPainter` for image overlays | `InteractiveViewer` + `Stack` + `Positioned` | — | Simpler, no custom painting needed for dot markers |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `TransformationController` + `MatrixUtils.transformPoint` is correct approach for tap-to-image-coordinate conversion in `InteractiveViewer` | Pattern 5 | Marker placement coordinates wrong — need alternative coordinate mapping |
| A2 | Item search for marker placement uses `ItemsRepository.fetchItems()` with a search query param | Pattern 3 (item search sheet) | May need different endpoint or client-side filtering |
| A3 | `GET /locations/{id}/floor-plan` returns 404 when no floor plan exists (empty state detection) | FloorPlanController | May return 200 with null body — affects empty state logic |
| A4 | Floor plan markers are stored as normalized [0,1] coordinates in the API | Architecture | If API uses pixel coordinates, normalization logic inverts |
| A5 | `FloorPlanMarker` model has at minimum `{id, x, y, itemId, itemName}` fields | Standard Stack | If itemName not included, requires additional item fetch per marker |

---

## Open Questions

1. **FloorPlan API response shape**
   - What we know: endpoint is `GET /locations/{id}/floor-plan`
   - What's unclear: exact JSON shape of `FloorPlan` and `FloorPlanMarker` — especially whether marker coordinates are normalized [0,1] or pixel-based, and whether `itemName` is included in the marker response
   - Recommendation: Inspect backend API or test endpoint before building `FloorPlan.fromJson` — affects normalization logic

2. **Image size for coordinate mapping**
   - What we know: `InteractiveViewer` with `constrained: false` renders image at natural size
   - What's unclear: most reliable way to get rendered image dimensions — `ImageStreamListener` vs `GlobalKey` + `RenderBox`
   - Recommendation: Use `Image.network` with `frameBuilder` capturing `ImageInfo`; store as `Size _imageSize` in controller or screen state

3. **Item search sheet reuse**
   - What we know: project has `LocationSingleSelectPicker` and `LocationParentPicker` patterns
   - What's unclear: whether an item-search sheet already exists (e.g. from maintenance scheduling) or must be built fresh
   - Recommendation: Check `lib/features/items/ui/widgets/` and `lib/features/maintenance/ui/` for reusable item picker before building new one

---

## Sources

### Primary (HIGH confidence)
- Codebase direct read: `taxonomy_controller.dart`, `location_models.dart`, `locations_repository.dart`, `location_tree_row.dart`, `location_tree_section.dart`, `location_form_sheet.dart`, `app_router.dart`, `items_controller.dart` — all patterns verified
- `17-CONTEXT.md` — locked decisions
- `17-UI-SPEC.md` — component specs

### Secondary (MEDIUM confidence)
- Flutter `InteractiveViewer` documentation — `TransformationController` and coordinate transform approach

### Tertiary (LOW confidence — assumptions logged)
- API response shape for floor plan endpoints — not verified against backend source
- Marker coordinate storage format — assumed normalized

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all packages verified in codebase
- Architecture: HIGH — existing patterns fully read; new patterns follow established conventions
- Pitfalls: HIGH — identified from direct code reading (form maxLines bug, route protection gap)
- Floor plan coordinate math: MEDIUM — standard Flutter pattern but not verified against running app

**Research date:** 2026-05-15
**Valid until:** 2026-06-15 (stable Flutter patterns; API shape assumptions should be validated before Wave 3)
