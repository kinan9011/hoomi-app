---
phase: 4
plan: 04-01-add-dashboard-models
type: execute
wave: 1
depends_on: []
files_modified:
  - lib/features/dashboard/models/dashboard_models.dart
  - lib/features/dashboard/models/dashboard_models.freezed.dart
  - lib/features/dashboard/models/dashboard_models.g.dart
  - test/features/dashboard/dashboard_models_test.dart
autonomous: true
requirements:
  - DASH-01
---

<objective>
Add immutable dashboard models for group statistics, recent item summaries, maintenance due alerts, and paginated recent-item responses.
</objective>

<requirements_addressed>
DASH-01
</requirements_addressed>

<must_haves>
<truths>
- DASH-01: Dashboard models represent group statistics and recent items.
- D-01: Maintenance alerts mean maintenance due only, not warranty-expiring content.
- D-07: Recent items are display-only in Phase 4.
- Research: `GroupStatistics.totalItemPrice` is the backend field for dashboard total value.
- Research: recent items come from `PaginationResult[ItemSummary]` with `items`.
- Research: maintenance due alerts come from `MaintenanceEntryWithDetails`.
</truths>
</must_haves>

<threat_model>
<assets>
- backend dashboard JSON
- dashboard model boundary
- Phase 4 scope boundary
</assets>
<threats>
- MEDIUM: Wrong JSON key names make stats silently empty.
- MEDIUM: Modeling warranty-expiring fields invites out-of-scope alert behavior.
- LOW: Raw backend maps leak into repository/controller/UI.
</threats>
<mitigations>
- Add parsing tests with real backend key names.
- Exclude warranty-expiring models from Phase 4.
- Return typed `GroupStatistics`, `RecentDashboardItem`, `MaintenanceAlert`, and `RecentItemsPage` objects.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create dashboard model types</title>
<read_first>
- `lib/features/auth/models/auth_models.dart`
- `.planning/phases/04-dashboard/04-RESEARCH.md`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_group.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_items.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_maintenance.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_maintenance_entry.go`
</read_first>
<action>
Create `lib/features/dashboard/models/dashboard_models.dart` using `freezed` and `json_serializable`.

Include:
- `GroupStatistics` with required fields `totalUsers`, `totalItems`, `totalLocations`, `totalTags`, `totalItemPrice`, and `totalWithWarranty`.
- `DashboardLocationSummary` with required `id` and `name`.
- `RecentDashboardItem` with required `id`, `assetId`, `name`, `quantity`, `purchasePrice`, `insuranceValue`, `createdAt`, `updatedAt`, optional `description`, optional `location`, optional `thumbnailId`, and optional `imageId`.
- `RecentItemsPage` with required `page`, `pageSize`, `total`, and `List<RecentDashboardItem> items`.
- `MaintenanceAlert` with required `id`, `itemId`, `itemName`, `name`, `scheduledDate`, optional `completedDate`, optional `description`, `cost` defaulting to `0`, and `recurringIntervalDays` defaulting to `0`.

Use nullable `DateTime?` for maintenance date fields because backend date wrappers can be absent or zero-like. Do not add warranty-expiring models.
</action>
<acceptance_criteria>
- `test -f lib/features/dashboard/models/dashboard_models.dart` exits 0.
- `grep -q "class GroupStatistics" lib/features/dashboard/models/dashboard_models.dart` exits 0.
- `grep -q "totalItemPrice" lib/features/dashboard/models/dashboard_models.dart` exits 0.
- `grep -q "class RecentDashboardItem" lib/features/dashboard/models/dashboard_models.dart` exits 0.
- `grep -q "class RecentItemsPage" lib/features/dashboard/models/dashboard_models.dart` exits 0.
- `grep -q "class MaintenanceAlert" lib/features/dashboard/models/dashboard_models.dart` exits 0.
- `! grep -q "WarrantyExpiring" lib/features/dashboard/models/dashboard_models.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Add model parsing tests and generated files</title>
<read_first>
- `test/features/auth/auth_models_test.dart`
- `lib/features/dashboard/models/dashboard_models.dart`
- `.planning/phases/04-dashboard/04-RESEARCH.md`
</read_first>
<action>
Create `test/features/dashboard/dashboard_models_test.dart`.

Tests must verify:
- `GroupStatistics.fromJson` parses `totalItemPrice`.
- `RecentItemsPage.fromJson` parses `items[0].location.name`, `thumbnailId`, and `createdAt`.
- `MaintenanceAlert.fromJson` parses `itemName`, `scheduledDate`, `cost`, and `recurringIntervalDays`.

Run:

```bash
dart run build_runner build --delete-conflicting-outputs
flutter test test/features/dashboard/dashboard_models_test.dart
```
</action>
<acceptance_criteria>
- `test -f test/features/dashboard/dashboard_models_test.dart` exits 0.
- `test -f lib/features/dashboard/models/dashboard_models.freezed.dart` exits 0.
- `test -f lib/features/dashboard/models/dashboard_models.g.dart` exits 0.
- `grep -q "totalItemPrice" test/features/dashboard/dashboard_models_test.dart` exits 0.
- `grep -q "itemName" test/features/dashboard/dashboard_models_test.dart` exits 0.
- `flutter test test/features/dashboard/dashboard_models_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `dart run build_runner build --delete-conflicting-outputs`
- `flutter test test/features/dashboard/dashboard_models_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Dashboard JSON shapes are represented by typed immutable models.
- Model tests cover backend field names used by Phase 4.
- No warranty-expiring model is introduced in Phase 4.
</success_criteria>
