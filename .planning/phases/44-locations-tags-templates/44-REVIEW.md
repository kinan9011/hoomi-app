---
phase: 44-locations-tags-templates
reviewed: 2026-05-20T00:00:00Z
depth: standard
files_reviewed: 9
files_reviewed_list:
  - lib/features/templates/data/templates_repository.dart
  - lib/features/templates/data/template_detail_controller.dart
  - lib/features/tags/data/tag_detail_controller.dart
  - lib/features/tags/ui/tag_detail_screen.dart
  - lib/features/locations/data/location_detail_controller.dart
  - lib/features/locations/ui/location_detail_screen.dart
  - lib/core/routing/app_router.dart
  - lib/features/templates/ui/template_detail_screen.dart
  - lib/features/templates/ui/widgets/template_card.dart
findings:
  critical: 3
  warning: 5
  info: 3
  total: 11
status: issues_found
---

# Phase 44: Code Review Report

**Reviewed:** 2026-05-20
**Depth:** standard
**Files Reviewed:** 9
**Status:** issues_found

## Summary

Phase 44 adds location detail, tag detail, and template detail screens with associated controllers and repository. The overall structure follows established Riverpod StateNotifier patterns correctly. Three blockers were found: two missing `context.mounted` guards after async gaps in delete operations (use-after-disposal crash), and a pagination state inconsistency in the location controller where `page` initialises to 0 but `loadMore` increments it to 1 on the first call, causing a duplicate page-1 fetch. Five warnings cover silent error swallowing, a wrong-direction image placeholder conditional, stale pagination totals on loadMore failure, unguarded null dereference in template detail, and an unenforced redirect in the tags route. Three info items cover magic numbers, an ignored `page`/`pageSize` parameter, and a leftover placeholder comment.

---

## Critical Issues

### CR-01: Missing `context.mounted` guard in `TagDetailController.deleteTag`

**File:** `lib/features/tags/data/tag_detail_controller.dart:141`
**Issue:** `Navigator.of(context).maybePop()` is called after `await _tagsRepo.deleteTag(...)` with only a `mounted` (StateNotifier) check, not a `context.mounted` check. If the widget is disposed between the await and the Navigator call, this crashes with "Looking up a deactivated widget's ancestor". The analogous `TemplateDetailController.deleteTemplate` (line 97) correctly checks both `mounted && context.mounted`.
**Fix:**
```dart
Future<void> deleteTag(BuildContext context) async {
  try {
    await _tagsRepo.deleteTag(state.tagId);
    if (mounted && context.mounted) Navigator.of(context).maybePop();
  } catch (error) {
    if (mounted) state = state.copyWith(status: TagDetailStatus.failure, error: error);
  }
}
```

---

### CR-02: Missing `context.mounted` guard in `LocationDetailController.deleteLocation`

**File:** `lib/features/locations/data/location_detail_controller.dart:160`
**Issue:** Same defect as CR-01. `Navigator.of(context).maybePop()` is invoked after an await without checking `context.mounted`. The widget could be disposed during the network call.
**Fix:**
```dart
Future<void> deleteLocation(BuildContext context) async {
  try {
    await _repository.deleteLocation(state.locationId);
    if (mounted && context.mounted) Navigator.of(context).maybePop();
  } catch (error) {
    if (mounted) {
      state = state.copyWith(status: LocationDetailStatus.failure, error: error);
    }
  }
}
```

---

### CR-03: Location `page` initialises to 0 — `loadMore` fetches page 1 twice

**File:** `lib/features/locations/data/location_detail_controller.dart:35,140`
**Issue:** `LocationDetailState.initial` sets `page = 0`. `load()` hard-codes `page: 1` in the items query and then sets `page: 1` in state (line 121). `loadMore()` computes `nextPage = state.page + 1` (= 2 on first call) — this is fine _after_ a successful `load`. However, if `loadMore` is somehow called before `load` completes (e.g., during a `reload()` that resets state to initial), `nextPage` becomes 1, which re-fetches page 1 and appends duplicates to an empty list. The TagDetailController initialises `page = 1` (correct), making the inconsistency a deliberate deviation with no documented rationale. At minimum it is a latent bug; under any race between `reload()` and an in-flight `loadMore`, it is an active duplicate-data bug.
**Fix:** Change the initial value to match the tag controller:
```dart
// LocationDetailState.initial
page = 1,   // was 0
```
And confirm `loadMore` guard `if (state.isLoadingMore || !state.hasMore || state.status != LocationDetailStatus.loaded) return;` to prevent calls before first load completes.

---

## Warnings

### WR-01: Wrong-branch image placeholder logic in `TagDetailScreen`

**File:** `lib/features/tags/ui/tag_detail_screen.dart:215-230`
**Issue:** The conditional is inverted. When `thumbnailId != null || imageId != null` (i.e., an image _exists_), the code renders a generic `Icon(Icons.image_outlined)` placeholder instead of an actual image widget. When neither ID exists, it renders the `inventory_2_outlined` fallback. Users with images see a placeholder; users without see the fallback. The intent is clearly the opposite.
**Fix:**
```dart
leading: ClipRRect(
  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
  child: item.thumbnailId != null || item.imageId != null
      ? /* actual CachedNetworkImage / image widget */
      : Container(
          width: 60, height: 60,
          color: colors.surfaceAlt,
          child: Icon(Icons.inventory_2_outlined, size: 32, color: colors.inkSoft),
        ),
),
```
Until a real image widget is wired, the two branches should at least be swapped so the icon-placeholder renders when there is no image.

---

### WR-02: Silent swallow of all errors in `LocationDetailController.load` floor-plan fetch

**File:** `lib/features/locations/data/location_detail_controller.dart:104-110`
**Issue:** The inner `try/catch (_)` around `fetchFloorPlan` discards all exceptions including network errors that may indicate a misconfigured endpoint or auth failure. The comment claims `fetchFloorPlan` already returns null on 404, so the outer catch is only for "other errors" — but those other errors are silently dropped. If the floor-plan endpoint requires authentication and returns 401, the user sees no floor-plan with no feedback and no log entry.
**Fix:** At minimum log the error in debug builds:
```dart
} catch (e, st) {
  assert(() { debugPrint('fetchFloorPlan failed: $e\n$st'); return true; }());
  floorPlan = null;
}
```

---

### WR-03: `loadMore` failure leaves `isLoadingMore = false` but does not surface the error in `TagDetailController`

**File:** `lib/features/tags/data/tag_detail_controller.dart:131-134`
**Issue:** On `loadMore` failure, `isLoadingMore` is reset to false but `status` stays `loaded` and no snackbar/UI indicator is wired. The error is stored in `state.error` but the screen never reads `state.error` outside the initial-load failure path. Users see the "Load more" button silently re-appear with no indication the request failed. `LocationDetailController` has the same pattern (line 153).
**Fix:** Either propagate a transient error flag that the UI reads, or surface via a callback. At minimum, document the pattern so callers know to observe `state.error` after `isLoadingMore` transitions false→false.

---

### WR-04: Null-unsafe `state.template!` in `TemplateDetailScreen._buildSlivers` loaded branch

**File:** `lib/features/templates/ui/template_detail_screen.dart:160`
**Issue:** `final template = state.template!` inside the `TemplateDetailStatus.loaded` branch relies on the invariant that `template` is always non-null when status is `loaded`. The controller does maintain this invariant, but the `copyWith` implementation (template_detail_controller.dart line 43) uses `template ?? this.template`, meaning a future `copyWith(status: loaded)` call without passing `template:` would silently carry stale state. The force-unwrap will crash if that invariant is ever violated.
**Fix:** Assert or use a conditional:
```dart
final template = state.template;
if (template == null) return [/* fallback */];
```

---

### WR-05: Tags route root renders `SizedBox.shrink()` — no auth protection and no 404

**File:** `lib/core/routing/app_router.dart:416-418`
**Issue:** The `/tags` path is wired to `const SizedBox.shrink()` with a comment "tags list is out of scope for Phase 35". The path is included in `_isProtectedPath` (line 663) so auth-redirect works, but navigating directly to `/tags` renders a blank screen with no scaffold, no back button, and no app bar. Any deep-link or back-navigation to `/tags` produces an invisible dead end. The `AppRoutes.tags` constant is also missing from `_protectedPaths` set (line 605-643), meaning the set-based check misses it (though the `startsWith` fallback covers `/tags/…`).
**Fix:** Either replace with a real screen or a `FeaturePlaceholderView`, and add `AppRoutes.tags` to `_protectedPaths`.

---

## Info

### IN-01: `fetchTemplates` ignores `page` and `pageSize` parameters — pagination silently non-functional

**File:** `lib/features/templates/data/templates_repository.dart:17-32`
**Issue:** `fetchTemplates` accepts `page` and `pageSize` parameters but never passes them to the API call. The returned `TemplatesPage` hardcodes `page: 1, pageSize: items.length`. Callers that pass explicit page/pageSize values get incorrect results without any error.
**Fix:**
```dart
final response = await _guard(
  () => _dio.get<List<dynamic>>(
    '/api/v1/templates',
    queryParameters: {'page': page, 'pageSize': pageSize},
  ),
);
return TemplatesPage(items: items, total: items.length, page: page, pageSize: pageSize);
```

---

### IN-02: Magic numbers in `tag_detail_screen.dart` and `location_detail_screen.dart`

**File:** `lib/features/tags/ui/tag_detail_screen.dart:126-128`, `lib/features/locations/ui/location_detail_screen.dart:286-287`
**Issue:** Sizes `40`, `60`, `36`, `24` are inlined instead of using `HoomiSpacing` tokens or named constants. Inconsistent with the project's design-token convention.
**Fix:** Extract to named constants or use existing `HoomiSpacing` values.

---

### IN-03: Stale comment on tags route

**File:** `lib/core/routing/app_router.dart:418`
**Issue:** Comment reads "tags list is out of scope for Phase 35" — this is phase 44. The comment is misleading to future readers.
**Fix:** Update to reflect current status: `// TODO(phase-44): implement tags list screen`.

---

_Reviewed: 2026-05-20_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
