# Phase 21: Reports Screen - Pattern Map

**Mapped:** 2026-05-16
**Files analyzed:** 11 new/modified files
**Analogs found:** 10 / 11

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/features/reports/ui/reports_screen.dart` | component (screen) | request-response | `lib/features/analytics/ui/analytics_screen.dart` | exact |
| `lib/features/reports/ui/widgets/insurance_report_card.dart` | component (card widget) | request-response | `lib/features/analytics/ui/widgets/analytics_section_shell.dart` | role-match |
| `lib/features/reports/ui/widgets/bom_report_card.dart` | component (card widget) | request-response | `lib/features/analytics/ui/widgets/analytics_section_shell.dart` | role-match |
| `lib/features/reports/ui/widgets/label_sheet_card.dart` | component (card widget) | file-I/O | `lib/features/analytics/ui/widgets/analytics_section_shell.dart` | partial |
| `lib/features/reports/ui/controllers/insurance_report_controller.dart` | controller (StateNotifier) | request-response | `lib/features/analytics/data/analytics_controller.dart` | exact |
| `lib/features/reports/ui/controllers/bom_report_controller.dart` | controller (StateNotifier) | request-response | `lib/features/analytics/data/analytics_controller.dart` | exact |
| `lib/features/reports/ui/controllers/label_sheet_controller.dart` | controller (StateNotifier) | file-I/O | `lib/features/analytics/data/analytics_controller.dart` | role-match |
| `lib/features/reports/data/reports_repository.dart` | service/repository | request-response | `lib/features/analytics/data/analytics_repository.dart` | exact |
| `lib/features/reports/models/reports_models.dart` | model | — | `lib/features/analytics/models/analytics_models.dart` | role-match |
| `lib/core/routing/app_router.dart` (modify) | config/route | request-response | self (existing file) | exact |
| `lib/core/routing/navigation_destinations.dart` (modify) | config/nav | — | self (existing file) | exact |
| `test/features/reports/*.dart` | test | — | `test/features/analytics/analytics_controller_test.dart` | exact |

---

## Pattern Assignments

### `lib/features/reports/data/reports_repository.dart` (service, request-response)

**Analog:** `lib/features/analytics/data/analytics_repository.dart`

**Imports pattern** (lines 1-8):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
```

**Provider registration pattern** (lines 9-11):
```dart
final analyticsRepositoryProvider = Provider<AnalyticsRepository>((ref) {
  return AnalyticsRepository(ref.read(dioProvider));
});
```
Apply verbatim, substituting `reportsRepositoryProvider` / `ReportsRepository`.

**Core `_guard()` pattern** (lines 102-110) — copy this method wholesale into `ReportsRepository`:
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    final mapped = error.error;
    if (mapped is Exception) throw mapped;
    throw ApiErrorMapper.map(error);
  }
}
```

**Byte-response GET pattern** — differs from analytics (JSON) because reports return raw bytes. Use `_guard` with `ResponseType.bytes`:
```dart
Future<Uint8List> getInsurancePdf({
  List<String> locationIds = const [],
  List<String> tagIds = const [],
  bool insuredOnly = false,
}) =>
    _guard(() async {
      final resp = await _dio.get<List<int>>(
        '/v1/reporting/insurance',
        queryParameters: {
          if (locationIds.isNotEmpty) 'location_id': locationIds.join(','),
          if (tagIds.isNotEmpty) 'tag_id': tagIds.join(','),
          if (insuredOnly) 'insured_only': 'true',
        },
        options: Options(responseType: ResponseType.bytes),
      );
      return Uint8List.fromList(resp.data!);
    });

Future<Uint8List> getBomCsv() =>
    _guard(() async {
      final resp = await _dio.get<List<int>>(
        '/v1/reporting/bill-of-materials',
        options: Options(responseType: ResponseType.bytes),
      );
      return Uint8List.fromList(resp.data!);
    });
```

CRITICAL: `responseType: ResponseType.bytes` is mandatory — omitting it causes `DioException` on binary responses (Dio attempts JSON decode).

---

### `lib/features/reports/ui/controllers/insurance_report_controller.dart` (controller, request-response)
### `lib/features/reports/ui/controllers/bom_report_controller.dart` (controller, request-response)
### `lib/features/reports/ui/controllers/label_sheet_controller.dart` (controller, file-I/O)

**Analog:** `lib/features/analytics/data/analytics_controller.dart`

**Provider + class declaration pattern** (lines 119-129):
```dart
final analyticsControllerProvider =
    StateNotifierProvider<AnalyticsController, AnalyticsState>((ref) {
      return AnalyticsController(
        repository: ref.read(analyticsRepositoryProvider),
      )..load();
    });

class AnalyticsController extends StateNotifier<AnalyticsState> {
  AnalyticsController({required AnalyticsRepository repository})
    : _repository = repository,
      super(const AnalyticsState.initial());
```

For reports, each sub-controller (insurance, BOM, label) gets its own `StateNotifierProvider`. The state is simpler — no `DashboardSection`, just loading/error/idle:

```dart
// Per-controller state shape (not from analog — reports use simpler state):
class InsuranceReportState {
  const InsuranceReportState({
    this.isLoading = false,
    this.error,
    // form fields:
    this.selectedLocationIds = const [],
    this.selectedTagIds = const [],
    this.insuredOnly = false,
  });
  final bool isLoading;
  final Object? error;
  final List<String> selectedLocationIds;
  final List<String> selectedTagIds;
  final bool insuredOnly;
  InsuranceReportState copyWith({...}) => ...;
}
```

**try/catch action pattern** (lines 251-267 from analytics_controller.dart):
```dart
Future<void> _loadTagStats() async {
  try {
    final data = await _repository.fetchTagStats();
    state = state.copyWith(
      tagStats: DashboardSection<List<TagStat>>.loaded(data),
    );
  } catch (error) {
    state = state.copyWith(
      tagStats: DashboardSection<List<TagStat>>.failure(
        error,
        previousData: state.tagStats.data,
      ),
    );
  }
}
```
For reports controllers adapt as:
```dart
Future<void> generate() async {
  state = state.copyWith(isLoading: true, error: null);
  try {
    final bytes = await _repository.getInsurancePdf(
      locationIds: state.selectedLocationIds,
      tagIds: state.selectedTagIds,
      insuredOnly: state.insuredOnly,
    );
    await _shareBytes(bytes, 'insurance_report.pdf');
    state = state.copyWith(isLoading: false);
  } catch (error) {
    state = state.copyWith(isLoading: false, error: error);
  }
}
```

**Share helper** — no existing analog; use path_provider + share_plus:
```dart
Future<void> _shareBytes(Uint8List bytes, String filename) async {
  final dir = await getTemporaryDirectory();
  final file = File('${dir.path}/$filename');
  await file.writeAsBytes(bytes);  // await is mandatory — missing await = zero-byte share
  await Share.shareXFiles([XFile(file.path)]);
}
```

**Label sheet RepaintBoundary capture** — no existing analog:
```dart
final boundary = _repaintKey.currentContext!.findRenderObject()
    as RenderRepaintBoundary;
final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
final ByteData? byteData =
    await image.toByteData(format: ui.ImageByteFormat.png);
final Uint8List pngBytes = byteData!.buffer.asUint8List();
// RepaintBoundary MUST remain in the live widget tree (use Offstage, not
// conditional removal) or currentContext is null.
```

---

### `lib/features/reports/ui/reports_screen.dart` (component/screen, request-response)

**Analog:** `lib/features/analytics/ui/analytics_screen.dart`

**Imports pattern** (lines 1-16):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
// + import report card widgets from ./widgets/
```

**Screen skeleton + LayoutBuilder responsive padding** (lines 17-56):
```dart
class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.reportsTitle)),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final breakpoint = constraints.breakpoint;
            final hPad = switch (breakpoint) {
              LayoutBreakpoint.compact => HoomiSpacing.md,
              LayoutBreakpoint.medium => HoomiSpacing.lg,
              LayoutBreakpoint.expanded => HoomiSpacing.xl,
            };

            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                hPad,
                HoomiSpacing.lg,
                hPad,
                HoomiSpacing.xl,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: breakpoint == LayoutBreakpoint.expanded
                        ? 1120
                        : double.infinity,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const InsuranceReportCard(),
                      const SizedBox(height: HoomiSpacing.lg),
                      const LabelSheetCard(),
                      const SizedBox(height: HoomiSpacing.lg),
                      const BomReportCard(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
```

Note: No `RefreshIndicator` needed — reports are generated on demand, not auto-loaded.

---

### `lib/features/reports/ui/widgets/insurance_report_card.dart` (component, request-response)
### `lib/features/reports/ui/widgets/bom_report_card.dart` (component, request-response)
### `lib/features/reports/ui/widgets/label_sheet_card.dart` (component, file-I/O)

**Analog:** `lib/features/analytics/ui/widgets/analytics_section_shell.dart`

**Card container pattern** (lines 43-99 of analytics_section_shell.dart):
```dart
// Use HoomiCard as the outermost wrapper — consistent with all screen cards
HoomiCard(
  style: HoomiCardStyle.elevated,
  padding: EdgeInsets.zero,
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          HoomiSpacing.md,
          HoomiSpacing.md,
          HoomiSpacing.sm,
        ),
        child: Text(title, style: theme.textTheme.titleMedium),
      ),
      // card body here
    ],
  ),
)
```

**Inline error pattern** (from analytics_section_shell.dart lines 78-83) — use `DashboardInlineError` from dashboard widgets:
```dart
import '../../../dashboard/ui/widgets/dashboard_inline_error.dart';

// inside card body:
if (state.error != null)
  DashboardInlineError(
    message: l10n.reportsGenerateError,
    retryLabel: l10n.reportsRetry,
    onRetry: () => ref.read(insuranceReportControllerProvider.notifier).generate(),
  ),
```

**FilterChip multi-select pattern** (from analytics_screen.dart lines 186-199):
```dart
// Used in InsuranceReportCard for location and tag selection
Wrap(
  spacing: HoomiSpacing.sm,
  children: locations.map((loc) => FilterChip(
    label: Text(loc.name),
    selected: selectedIds.contains(loc.id),
    onSelected: (_) => notifier.toggleLocation(loc.id),
    selectedColor: theme.colorScheme.primaryContainer,
    checkmarkColor: theme.colorScheme.primary,
    side: BorderSide(
      color: selectedIds.contains(loc.id)
          ? theme.colorScheme.primary
          : theme.colorScheme.outlineVariant,
    ),
  )).toList(),
)
```

**Loading button pattern** — no direct analog, project convention:
```dart
// BOM card and insurance card generate button
ElevatedButton(
  onPressed: state.isLoading ? null : () => notifier.download(),
  child: state.isLoading
      ? const SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        )
      : Text(l10n.reportsBomDownload),
),
```

---

### `lib/features/reports/models/reports_models.dart` (model)

**Analog:** `lib/features/analytics/models/analytics_models.dart`

Reports models are minimal — no backend JSON responses (bytes only). This file may only be needed for form state value objects (e.g., `LabelSheetParams`). Do NOT use `@freezed` for simple value objects — prefer plain Dart classes unless JSON serialization is needed.

If JSON responses are needed later, copy the freezed pattern (lines 25-35):
```dart
// import 'package:freezed_annotation/freezed_annotation.dart';
// part 'reports_models.freezed.dart';
// part 'reports_models.g.dart';

@freezed
class SomeModel with _$SomeModel {
  const factory SomeModel({
    required String id,
    required String name,
  }) = _SomeModel;

  factory SomeModel.fromJson(Map<String, dynamic> json) =>
      _$SomeModelFromJson(json);
}
```

For MVP, a plain class suffices:
```dart
class LabelSheetParams {
  const LabelSheetParams({
    required this.fromId,
    required this.toId,
    required this.columns,
  });
  final int fromId;
  final int toId;
  final int columns;

  // Validate: toId - fromId must be <= 100 (OOM cap)
  bool get isValid =>
      fromId >= 0 && toId >= fromId && (toId - fromId) <= 100;
}
```

---

### `lib/core/routing/app_router.dart` (modify — add route + constant)

**Analog:** self (lines 213-215 and 295-315 for calendar as most recent addition)

**Route registration** — add inside the first `StatefulShellBranch` routes list, after calendar (line 215):
```dart
GoRoute(
  path: AppRoutes.reports,
  builder: (context, state) => const ReportsScreen(),
),
```

**Import to add** (after calendar import, line 17):
```dart
import '../../features/reports/ui/reports_screen.dart';
```

**AppRoutes constant** — add after `calendar` constant (line 315):
```dart
static const reports = '/reports';
```

**`_protectedPaths` set** — add `AppRoutes.reports` alongside other protected paths (lines 333-356).

---

### `lib/core/routing/navigation_destinations.dart` (modify — add drawer entry)

**Analog:** self — copy `calendar` entry (lines 107-112) as the closest recent addition.

Add after the `calendar` entry in `pinnedModuleDestinations` (line 112):
```dart
HoomiNavigationDestination(
  id: 'reports',
  route: '/reports',
  icon: Icons.summarize_outlined,
  section: HoomiDestinationSection.pinnedModules,
  labelBuilder: _reportsModuleLabel,
),
```

Add label builder function after `_calendarModuleLabel` (line 304):
```dart
String _reportsModuleLabel(AppLocalizations l10n) => l10n.reportsModule;
```

---

### `test/features/reports/*.dart` (tests)

**Analog:** `test/features/analytics/analytics_controller_test.dart`

**Test file structure** (lines 1-60):
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/features/reports/data/reports_repository.dart';
import 'package:mocktail/mocktail.dart';

class MockReportsRepository extends Mock implements ReportsRepository {}

void main() {
  late MockReportsRepository mockRepo;
  late ProviderContainer container;

  setUp(() {
    mockRepo = MockReportsRepository();
  });

  tearDown(() {
    container.dispose();
  });

  test('RPT-XX: description', () async {
    // stub:
    when(() => mockRepo.getBomCsv())
        .thenAnswer((_) async => Uint8List.fromList([1, 2, 3]));

    container = ProviderContainer(
      overrides: [
        bomReportControllerProvider.overrideWith(
          (ref) => BomReportController(repository: mockRepo),
        ),
      ],
    );

    final controller = container.read(bomReportControllerProvider.notifier);
    expect(container.read(bomReportControllerProvider).isLoading, false);
    // ...
  });
}
```

Run per-task: `flutter test test/features/reports/ --no-pub`

---

## Shared Patterns

### HoomiCard (all card widgets)
**Source:** `lib/core/widgets/hoomi_card.dart`
**Apply to:** `insurance_report_card.dart`, `bom_report_card.dart`, `label_sheet_card.dart`

Use `HoomiCardStyle.elevated` with `padding: EdgeInsets.zero` — match analytics section shell (line 44).

### LayoutBuilder responsive padding
**Source:** `lib/features/analytics/ui/analytics_screen.dart` lines 33-39
**Apply to:** `reports_screen.dart`

```dart
final breakpoint = constraints.breakpoint;
final hPad = switch (breakpoint) {
  LayoutBreakpoint.compact => HoomiSpacing.md,
  LayoutBreakpoint.medium => HoomiSpacing.lg,
  LayoutBreakpoint.expanded => HoomiSpacing.xl,
};
```

### `_guard()` error mapping
**Source:** `lib/features/analytics/data/analytics_repository.dart` lines 102-110
**Apply to:** `reports_repository.dart`

Copy verbatim — it is a private method on the repository class. `ApiErrorMapper.map(error)` converts `DioException` to typed app exceptions.

### Inline error display
**Source:** `lib/features/analytics/ui/widgets/analytics_section_shell.dart` lines 78-83
**Widget:** `lib/features/dashboard/ui/widgets/dashboard_inline_error.dart`
**Apply to:** All three report cards (show below generate/download button when `state.error != null`)

### FilterChip selection styling
**Source:** `lib/features/analytics/ui/analytics_screen.dart` lines 188-199
**Apply to:** `insurance_report_card.dart` location and tag pickers

---

## No Analog Found

| File | Role | Data Flow | Reason |
|------|------|-----------|--------|
| `lib/features/reports/ui/controllers/label_sheet_controller.dart` (RepaintBoundary capture) | controller | file-I/O | No existing PNG capture flow in codebase — use Flutter SDK `RenderRepaintBoundary.toImage()` pattern from RESEARCH.md |
| `_shareBytes()` helper | utility | file-I/O | No existing share_plus + path_provider usage in codebase — use pattern from RESEARCH.md Pattern 2 |

---

## Metadata

**Analog search scope:** `lib/features/analytics/`, `lib/core/routing/`, `test/features/analytics/`
**Files scanned:** 8 source files + 1 test file
**Pattern extraction date:** 2026-05-16
