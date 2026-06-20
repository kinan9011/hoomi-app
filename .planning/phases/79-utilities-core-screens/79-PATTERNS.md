# Phase 79: Utilities Core Screens — Pattern Map

**Mapped:** 2026-06-20
**Files analyzed:** 17
**Analogs found:** 17 / 17

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `lib/features/utilities/models/utilities_models.dart` | model | CRUD | `lib/features/utilities/models/utilities_models.dart` (itself) | exact |
| `lib/core/api/utilities_api_paths.dart` | config | request-response | `lib/core/api/utilities_api_paths.dart` (itself) | exact |
| `lib/features/utilities/data/utilities_repository.dart` | service | CRUD | `lib/features/utilities/data/utilities_repository.dart` (itself) | exact |
| `lib/features/utilities/data/utilities_contract_list_controller.dart` | controller | CRUD | `lib/features/utilities/data/utilities_meters_controller.dart` | exact |
| `lib/features/utilities/data/utilities_contract_form_controller.dart` | controller | request-response | `lib/features/utilities/data/utilities_meter_form_controller.dart` | exact |
| `lib/features/utilities/data/utilities_reading_form_controller.dart` | controller | request-response | `lib/features/utilities/data/utilities_meter_form_controller.dart` | exact |
| `lib/features/utilities/data/utilities_reading_history_controller.dart` | controller | CRUD + pagination | `lib/features/items/data/activity_tab_controller.dart` | exact |
| `lib/features/utilities/data/utilities_device_list_controller.dart` | controller | CRUD | `lib/features/utilities/data/utilities_meters_controller.dart` | exact |
| `lib/features/utilities/ui/utilities_contract_list_screen.dart` | component | CRUD | `lib/features/utilities/ui/utilities_dashboard_screen.dart` | exact |
| `lib/features/utilities/ui/utilities_contract_form_screen.dart` | component | request-response | `lib/features/utilities/ui/utilities_meter_form_screen.dart` | exact |
| `lib/features/utilities/ui/utilities_reading_history_screen.dart` | component | CRUD + pagination | `lib/features/utilities/ui/utilities_dashboard_screen.dart` | role-match |
| `lib/features/utilities/ui/widgets/utilities_reading_form_sheet.dart` | component | request-response | `lib/features/utilities/ui/utilities_meter_detail_screen.dart` (`_showDeleteSheet`) | role-match |
| `lib/features/utilities/ui/utilities_device_list_screen.dart` | component | CRUD | `lib/features/utilities/ui/utilities_dashboard_screen.dart` | exact |
| `lib/features/utilities/ui/utilities_meter_detail_screen.dart` | component | request-response | `lib/features/utilities/ui/utilities_meter_detail_screen.dart` (itself) | exact |
| `lib/core/routing/app_router.dart` | config | request-response | `lib/core/routing/app_router.dart` lines 497–510 | exact |
| `lib/l10n/app_en.arb` | config | — | existing utilities keys lines 2429–2492 | exact |
| `lib/l10n/app_ar.arb` | config | — | existing utilities keys | exact |

---

## Pattern Assignments

### `lib/features/utilities/models/utilities_models.dart` (model, CRUD)

**Analog:** itself — add below existing `MeterOut` class, above the serialization helpers.

**Imports pattern** (lines 1–6 of file — no changes needed):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'utilities_models.freezed.dart';
part 'utilities_models.g.dart';
```

**Enum pattern** — copy `MeterType` enum (line 10), add two new enums in same style:
```dart
enum BillingCycle { monthly, quarterly, annual, custom }

enum ReadingMode { cumulative, delta }
```

**@freezed model pattern** (lines 14–65) — copy `MeterCreate`/`MeterUpdate`/`MeterOut` trio structure exactly:
```dart
@freezed
class MeterCreate with _$MeterCreate {
  const factory MeterCreate({
    required String name,
    required MeterType type,
    required String unit,
    @Default('bolt') String icon,
    @Default('') String notes,
  }) = _MeterCreate;

  factory MeterCreate.fromJson(Map<String, dynamic> json) =>
      _$MeterCreateFromJson(json);
}
```

**DateTime field pattern** (lines 46–55 of file) — use `@JsonKey` with the file-private helpers:
```dart
@JsonKey(
  fromJson: _nullableDateTimeFromJson,
  toJson: _nullableDateTimeToJson,
)
DateTime? createdAt,
```

**Serialization helpers** (lines 69–91) — DO NOT copy. These already exist; new models in the same file reuse them automatically.

**Critical:** `MeterDeviceCreate.fromJson` in RESEARCH.md has a typo (`MeterDevingCreate`) — use `MeterDeviceCreate` in the actual factory.

---

### `lib/core/api/utilities_api_paths.dart` (config, request-response)

**Analog:** itself (lines 1–10).

**Extension pattern** — add inside the existing `abstract final class UtilitiesApiPaths` block after `meter()`:
```dart
// ─── Contracts ───────────────────────────────────────────────────────────────
static String contracts(String meterId) =>
    '/api/v1/utilities/meters/$meterId/contracts';
static String contract(String meterId, String contractId) =>
    '/api/v1/utilities/meters/$meterId/contracts/$contractId';

// ─── Readings ─────────────────────────────────────────────────────────────────
static String readings(String meterId) =>
    '/api/v1/utilities/meters/$meterId/readings';
static String reading(String meterId, String readingId) =>
    '/api/v1/utilities/meters/$meterId/readings/$readingId';

// ─── Devices ──────────────────────────────────────────────────────────────────
static String devices(String meterId) =>
    '/api/v1/utilities/meters/$meterId/devices';
static String device(String meterId, String deviceId) =>
    '/api/v1/utilities/meters/$meterId/devices/$deviceId';
```

---

### `lib/features/utilities/data/utilities_repository.dart` (service, CRUD)

**Analog:** itself (lines 1–98).

**Imports pattern** (lines 1–8) — no changes needed.

**Guard pattern** (lines 85–97) — used by all new methods, do not duplicate:
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    if (error.type == DioExceptionType.cancel) rethrow;
    printError(error, error.stackTrace, '[UtilitiesRepository] request failed');
    throw ApiErrorMapper.map(error);
  }
}
```

**List fetch pattern** (lines 21–33):
```dart
Future<List<MeterOut>> fetchMeters({CancelToken? cancelToken}) async {
  final response = await _guard(
    () => _dio.get<List<dynamic>>(
      UtilitiesApiPaths.meters,
      cancelToken: cancelToken,
    ),
  );
  final data = response.data ?? const <dynamic>[];
  return data
      .whereType<Map<String, dynamic>>()
      .map(MeterOut.fromJson)
      .toList(growable: false);
}
```

**Single-item fetch pattern** (lines 35–43):
```dart
Future<MeterOut> fetchMeter(String id, {CancelToken? cancelToken}) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>(
      UtilitiesApiPaths.meter(id),
      cancelToken: cancelToken,
    ),
  );
  return MeterOut.fromJson(response.data ?? const {});
}
```

**Delete (void) pattern** (lines 74–81):
```dart
Future<void> deleteMeter(String id, {CancelToken? cancelToken}) async {
  await _guard(
    () => _dio.delete<void>(
      UtilitiesApiPaths.meter(id),
      cancelToken: cancelToken,
    ),
  );
}
```

**Paginated fetch** (new — no existing analog in repo for readings): add `ReadingsPage` as plain (non-@freezed) class in the same file or a separate file:
```dart
class ReadingsPage {
  const ReadingsPage({required this.readings, required this.total});
  final List<MeterReadingOut> readings;
  final int total;
}
```
Then paginated fetch passes `queryParameters: {'page': page, 'limit': limit}` to `_dio.get`.

---

### `lib/features/utilities/data/utilities_contract_list_controller.dart` (controller, CRUD)

**Analog:** `lib/features/utilities/data/utilities_meters_controller.dart` (lines 1–129).

**Imports pattern** (lines 1–6):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/utilities_models.dart';
import 'utilities_repository.dart';
```

**Status enum pattern** (line 10):
```dart
enum ContractListStatus { initial, loading, loaded, empty, failure }
```

**State class pattern** (lines 14–50) — copy `UtilitiesMetersState` structure, swap `List<MeterOut> meters` for `List<MeterContractOut> contracts`:
```dart
class ContractListState {
  const ContractListState({
    required this.status,
    required this.contracts,
    this.error,
    this.backgroundError = false,
  });

  const ContractListState.initial()
    : status = ContractListStatus.initial,
      contracts = const <MeterContractOut>[],
      error = null,
      backgroundError = false;

  final ContractListStatus status;
  final List<MeterContractOut> contracts;
  final Object? error;
  final bool backgroundError;

  ContractListState copyWith({...}) { ... }
}
```

**Provider pattern** — use `autoDispose.family` keyed on `meterId` (unlike `utilitiesMetersControllerProvider` which has no family key):
```dart
final contractListControllerProvider =
    StateNotifierProvider.autoDispose
        .family<ContractListController, ContractListState, String>(
  (ref, meterId) {
    final cancelToken = CancelToken();
    ref.onDispose(cancelToken.cancel);
    return ContractListController(
      repository: ref.read(utilitiesRepositoryProvider),
      meterId: meterId,
      cancelToken: cancelToken,
    )..load();
  },
);
```

**Load method pattern** (lines 79–122) — copy exactly from `UtilitiesMetersController.load()`, substituting `fetchContracts(meterId, ...)`.

**Optimistic delete pattern** — add to controller (no existing codebase analog — use list splice):
```dart
Future<void> delete(String contractId) async {
  final prev = state.contracts;
  state = state.copyWith(
    contracts: prev.where((c) => c.id != contractId).toList(),
  );
  try {
    await _repository.deleteContract(meterId, contractId, cancelToken: _cancelToken);
  } catch (error) {
    // rollback
    state = state.copyWith(contracts: prev, backgroundError: true, error: error);
  }
}
```

---

### `lib/features/utilities/data/utilities_contract_form_controller.dart` (controller, request-response)

**Analog:** `lib/features/utilities/data/utilities_meter_form_controller.dart` (lines 1–178).

**Status enum pattern** (line 10):
```dart
enum ContractFormStatus { idle, submitting, success, failure }
```

**State class pattern** (lines 14–34) — copy `UtilitiesMeterFormState` exactly, rename:
```dart
class ContractFormState {
  const ContractFormState({required this.status, this.error});

  const ContractFormState.initial()
    : status = ContractFormStatus.idle,
      error = null;

  final ContractFormStatus status;
  final Object? error;

  ContractFormState copyWith({
    ContractFormStatus? status,
    Object? error,
    bool clearError = false,
  }) { ... }
}
```

**Provider pattern** — `autoDispose`, no family (form is transient):
```dart
final contractFormControllerProvider =
    StateNotifierProvider.autoDispose<ContractFormController, ContractFormState>(
  (ref) => ContractFormController(
    repository: ref.read(utilitiesRepositoryProvider),
  ),
);
```

**Submit method pattern** (lines 58–95) — copy `createMeter` pattern, returns `MeterContractOut`:
```dart
Future<MeterContractOut> submit(String meterId, MeterContractCreate request) async {
  state = state.copyWith(status: ContractFormStatus.submitting, clearError: true);
  try {
    final contract = await _repository.createContract(meterId, request);
    if (mounted) state = state.copyWith(status: ContractFormStatus.success);
    return contract;
  } on DioException catch (error) {
    if (error.type == DioExceptionType.cancel) rethrow;
    if (!mounted) rethrow;
    printError(error, null, '[ContractFormController] submit failed');
    state = state.copyWith(status: ContractFormStatus.failure, error: error);
    rethrow;
  } catch (error) {
    if (!mounted) rethrow;
    printError(error, null, '[ContractFormController] submit failed');
    state = state.copyWith(status: ContractFormStatus.failure, error: error);
    rethrow;
  }
}
```

**clearFeedback pattern** (lines 172–177):
```dart
void clearFeedback() {
  state = state.copyWith(status: ContractFormStatus.idle, clearError: true);
}
```

---

### `lib/features/utilities/data/utilities_reading_form_controller.dart` (controller, request-response)

**Analog:** `lib/features/utilities/data/utilities_meter_form_controller.dart` (lines 1–178).

Same structure as `ContractFormController` above. Key difference: on success, invalidate the history provider:
```dart
Future<MeterReadingOut> submit(String meterId, MeterReadingCreate request) async {
  // ... same submitting/error pattern ...
  final reading = await _repository.createReading(meterId, request);
  if (mounted) {
    state = state.copyWith(status: ReadingFormStatus.success);
    // Invalidate history so the new reading appears immediately:
    ref.invalidate(readingHistoryControllerProvider(meterId));
  }
  return reading;
}
```
Provider needs access to `ref` — capture it in the provider factory and pass to controller constructor, or use `ref.invalidate` directly in the widget after success.

---

### `lib/features/utilities/data/utilities_reading_history_controller.dart` (controller, CRUD + pagination)

**Analog:** `lib/features/items/data/activity_tab_controller.dart` (lines 1–197). This is the exact pattern.

**State pattern** (lines 10–75) — copy `ActivityTabState`, swap `List<ActivityLogEntry> entries` for `List<MeterReadingOut> readings`, remove `selectedFilter`:
```dart
class ReadingHistoryState {
  const ReadingHistoryState({
    required this.meterId,
    required this.status,
    required this.readings,
    required this.currentPage,
    required this.totalCount,
    required this.pageSize,
    required this.isLoadingMore,
    required this.isLoadingMoreError,
    this.error,
  });

  const ReadingHistoryState.initial(String meterId)
      : meterId = meterId,
        status = ReadingHistoryStatus.initial,
        readings = const [],
        currentPage = 1,
        totalCount = 0,
        pageSize = 25,
        isLoadingMore = false,
        isLoadingMoreError = false,
        error = null;

  bool get hasMore => readings.length < totalCount;
  // ...copyWith...
}
```

**Provider pattern** (lines 79–91) — `autoDispose.family`, `String` key, NO `..load()` call (widget triggers via `addPostFrameCallback`):
```dart
final readingHistoryControllerProvider =
    StateNotifierProvider.autoDispose
        .family<ReadingHistoryController, ReadingHistoryState, String>(
  (ref, meterId) {
    final cancelToken = CancelToken();
    ref.onDispose(cancelToken.cancel);
    return ReadingHistoryController(
      meterId: meterId,
      repository: ref.read(utilitiesRepositoryProvider),
      cancelToken: cancelToken,
    );
    // NO ..load() — widget initState triggers load
  },
);
```

**load() pattern** (lines 106–139) — copy exactly, substituting `fetchReadings(meterId, page: 1, limit: pageSize)`.

**loadMore() pattern** (lines 160–196) — copy exactly:
```dart
Future<void> loadMore() async {
  if (!state.hasMore || state.isLoadingMore) return;
  state = state.copyWith(isLoadingMore: true);
  try {
    final nextPage = state.currentPage + 1;
    final page = await _repository.fetchReadings(
      state.meterId,
      page: nextPage,
      limit: state.pageSize,
      cancelToken: _cancelToken,
    );
    state = state.copyWith(
      readings: [...state.readings, ...page.readings],
      currentPage: nextPage,
      totalCount: page.total,
      isLoadingMore: false,
    );
  } on DioException catch (e) {
    if (e.type == DioExceptionType.cancel) return;
    state = state.copyWith(isLoadingMore: false, isLoadingMoreError: true, error: e);
  } catch (error) {
    state = state.copyWith(isLoadingMore: false, isLoadingMoreError: true, error: error);
  }
}
```

---

### `lib/features/utilities/data/utilities_device_list_controller.dart` (controller, CRUD)

**Analog:** `lib/features/utilities/data/utilities_meters_controller.dart` (lines 1–129).

Identical structure to `ContractListController` above but swap `List<MeterContractOut>` for `List<MeterDeviceOut>`. Include same optimistic splice pattern for `delete`, and add `rename(String did, MeterDeviceUpdate)` which calls `_repository.updateDevice(...)`.

---

### `lib/features/utilities/ui/utilities_contract_list_screen.dart` (component, CRUD)

**Analog:** `lib/features/utilities/ui/utilities_dashboard_screen.dart` (lines 1–195).

**Imports pattern** (lines 1–16):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_contract_list_controller.dart';
import '../models/utilities_models.dart';
```

**Widget class pattern** (lines 19–26):
```dart
class UtilitiesContractListScreen extends ConsumerWidget {
  const UtilitiesContractListScreen({super.key, required this.meterId});
  final String meterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) { ... }
}
```

**State guard pattern** (lines 30–60) — three guards in order: loading (empty list), failure (empty list), empty status:
```dart
final state = ref.watch(contractListControllerProvider(meterId));
final controller = ref.read(contractListControllerProvider(meterId).notifier);

if (state.status == ContractListStatus.loading && state.contracts.isEmpty) {
  return Scaffold(body: LoadingView(message: l10n.utilitiesContractsTitle));
}
if (state.status == ContractListStatus.failure && state.contracts.isEmpty) {
  return Scaffold(body: ErrorView(message: l10n.utilitiesContractLoadError, ...));
}
if (state.status == ContractListStatus.empty) {
  return Scaffold(
    appBar: AppBar(title: Text(l10n.utilitiesContractsTitle)),
    body: EmptyStateView(...),
    floatingActionButton: _buildFab(context, l10n, colors),
  );
}
```

**Background error SnackBar pattern** (lines 64–73):
```dart
if (state.backgroundError) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.utilitiesContractLoadError)),
      );
      controller.clearBackgroundError();
    }
  });
}
```

**FAB pattern** (lines 174–186):
```dart
FloatingActionButton(
  tooltip: l10n.utilitiesAddContractCta,
  backgroundColor: colors.accent,
  foregroundColor: colors.accentInk,
  onPressed: () => context.push(AppRoutes.utilitiesContractCreate(meterId)),
  child: const Icon(Icons.add),
)
```

**Swipe-to-delete** — use `Dismissible` wrapping each list item:
```dart
Dismissible(
  key: ValueKey(contract.id),
  direction: DismissDirection.endToStart,
  background: Container(color: colors.danger, ...),
  onDismissed: (_) => controller.delete(contract.id),
  child: _ContractTile(contract: contract, onTap: () => context.push(...)),
)
```

---

### `lib/features/utilities/ui/utilities_contract_form_screen.dart` (component, request-response)

**Analog:** `lib/features/utilities/ui/utilities_meter_form_screen.dart` (lines 1–508).

**Widget class pattern** (lines 29–37):
```dart
class UtilitiesContractFormScreen extends ConsumerStatefulWidget {
  const UtilitiesContractFormScreen({
    super.key,
    required this.meterId,
    this.contractId,
  });
  final String meterId;
  final String? contractId;

  @override
  ConsumerState<UtilitiesContractFormScreen> createState() =>
      _UtilitiesContractFormScreenState();
}
```

**Edit mode detection** (line 54):
```dart
bool get _isEdit => widget.contractId != null;
```

**initState load pattern** (lines 84–86):
```dart
if (_isEdit) {
  WidgetsBinding.instance.addPostFrameCallback((_) => _loadContract());
}
```

**_loadContract fetch** — call `ref.read(utilitiesRepositoryProvider).fetchContract(meterId, contractId)` directly (same pattern as `_loadMeter` lines 89–110).

**Submit pattern** (lines 150–197):
```dart
Future<void> _submit() async {
  _hasAttemptedSubmit = true;
  if (!_validateAll()) return;
  final l10n = AppLocalizations.of(context)!;
  final formController = ref.read(contractFormControllerProvider.notifier);
  try {
    if (_isEdit) {
      await formController.submitUpdate(widget.meterId, widget.contractId!, ...);
    } else {
      await formController.submit(widget.meterId, ...);
    }
    if (!mounted) return;
    context.pop();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(
      _isEdit ? l10n.utilitiesContractUpdatedSuccess : l10n.utilitiesContractSavedSuccess,
    )));
  } catch (_) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.utilitiesContractSaveError)),
    );
  }
}
```

**Submitting button pattern** (lines 366–392):
```dart
FilledButton(
  onPressed: submitting ? null : _submit,
  child: submitting
      ? SizedBox(
          width: 20, height: 20,
          child: CircularProgressIndicator(strokeWidth: 2, color: colors.accentInk),
        )
      : Text(_isEdit ? l10n.utilitiesContractSaveChanges : l10n.utilitiesContractSave),
)
```

**ContextPop extension** (lines 505–507) — copy into form screen file:
```dart
extension _ContextPop on BuildContext {
  void pop() => Navigator.of(this).pop();
}
```

---

### `lib/features/utilities/ui/utilities_reading_history_screen.dart` (component, CRUD + pagination)

**Analog:** `lib/features/utilities/ui/utilities_dashboard_screen.dart` for screen structure; `lib/features/items/data/activity_tab_controller.dart` for pagination consumption pattern.

Screen is a `ConsumerStatefulWidget` (needs `initState` for deferred load + scroll listener for `loadMore`):
```dart
class UtilitiesReadingHistoryScreen extends ConsumerStatefulWidget {
  const UtilitiesReadingHistoryScreen({super.key, required this.meterId});
  final String meterId;
}

class _State extends ConsumerState<UtilitiesReadingHistoryScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(readingHistoryControllerProvider(widget.meterId).notifier).load();
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(readingHistoryControllerProvider(widget.meterId).notifier).loadMore();
    }
  }
}
```

FAB opens modal sheet (not a route):
```dart
FloatingActionButton(
  tooltip: l10n.utilitiesAddReadingTooltip,
  onPressed: () async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => UtilitiesReadingFormSheet(meterId: widget.meterId),
    );
  },
  child: const Icon(Icons.add),
)
```

---

### `lib/features/utilities/ui/widgets/utilities_reading_form_sheet.dart` (component, request-response)

**Analog:** `_showDeleteSheet` inline in `lib/features/utilities/ui/utilities_meter_detail_screen.dart` (lines 109–176) and `lib/features/utilities/ui/utilities_meter_form_screen.dart` (lines 224–283).

This is a standalone widget (not inline builder) — `ConsumerStatefulWidget`:
```dart
class UtilitiesReadingFormSheet extends ConsumerStatefulWidget {
  const UtilitiesReadingFormSheet({super.key, required this.meterId});
  final String meterId;
}
```

**Modal shape pattern** (from `_showDeleteSheet`, lines 118–124):
```dart
// Applied to the widget's own build wrapper:
Padding(
  padding: EdgeInsets.only(
    bottom: MediaQuery.of(context).viewInsets.bottom,
    left: HoomiSpacing.lg,
    right: HoomiSpacing.lg,
    top: HoomiSpacing.lg,
  ),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [...],
  ),
)
```

**context.mounted guard before showModalBottomSheet** (RESEARCH.md landmine #5):
```dart
// In any async handler that calls showModalBottomSheet:
if (!context.mounted) return;
await showModalBottomSheet(...);
```

**Submit + pop pattern** — on controller success, pop the sheet:
```dart
final result = await formController.submit(widget.meterId, request);
if (!mounted) return;
Navigator.of(context).pop();
```

---

### `lib/features/utilities/ui/utilities_device_list_screen.dart` (component, CRUD)

**Analog:** `lib/features/utilities/ui/utilities_dashboard_screen.dart` (lines 1–195).

Identical structure to `UtilitiesContractListScreen`. Key difference: rename action uses an inline `AlertDialog` instead of push route:
```dart
Future<void> _showRenameDialog(MeterDeviceOut device) async {
  final controller = TextEditingController(text: device.name);
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.utilitiesDeviceRenameTitle),
      content: TextField(controller: controller, autofocus: true),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
        FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.utilitiesDeviceSave)),
      ],
    ),
  );
  if (confirmed == true && mounted) {
    ref.read(deviceListControllerProvider(meterId).notifier)
        .rename(device.id, MeterDeviceUpdate(name: controller.text.trim()));
  }
}
```

---

### `lib/features/utilities/ui/utilities_meter_detail_screen.dart` (component, request-response — MODIFY)

**Analog:** itself. Add three `_ActionRow` widgets to the `Column` in `_buildDetail` (lines 77–106), after existing `_DetailRow` entries:

Action row structure (new private widget to add to file):
```dart
class _ActionRow extends StatelessWidget {
  const _ActionRow({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: colors.ink,
                ),
              ),
            ),
            Icon(Icons.chevron_right, color: colors.inkMuted),
          ],
        ),
      ),
    );
  }
}
```

Add inside `_buildDetail` Column after existing rows:
```dart
Divider(color: colors.hairlineSoft),
_ActionRow(
  label: l10n.utilitiesContractsRowLabel,
  onTap: () => context.push(AppRoutes.utilitiesContracts(meterId)),
),
Divider(color: colors.hairlineSoft),
_ActionRow(
  label: l10n.utilitiesReadingsRowLabel,
  onTap: () => context.push(AppRoutes.utilitiesReadings(meterId)),
),
Divider(color: colors.hairlineSoft),
_ActionRow(
  label: l10n.utilitiesDevicesRowLabel,
  onTap: () => context.push(AppRoutes.utilitiesDevices(meterId)),
),
```

---

### `lib/core/routing/app_router.dart` (config, request-response — MODIFY)

**Analog:** lines 481–510 (existing utilities GoRoute block) and lines 990–1004 (allowlist).

**AppRoutes constants** — add after `utilitiesMeterEdit` (line 904):
```dart
static String utilitiesContracts(String id) => '/utilities/meters/$id/contracts';
static String utilitiesContractCreate(String id) => '/utilities/meters/$id/contracts/create';
static String utilitiesContractEdit(String id, String cid) =>
    '/utilities/meters/$id/contracts/$cid/edit';
static String utilitiesReadings(String id) => '/utilities/meters/$id/readings';
static String utilitiesDevices(String id) => '/utilities/meters/$id/devices';
```

**GoRoute additions** — expand the `routes` list inside `GoRoute(path: 'meters/:id', ...)` (lines 497–509). Replace the current single `edit` child with:
```dart
routes: [
  GoRoute(
    path: 'edit',
    builder: (c, s) => UtilitiesMeterFormScreen(meterId: s.pathParameters['id']!),
  ),
  // Phase 79 additions:
  GoRoute(
    path: 'contracts',
    builder: (c, s) => UtilitiesContractListScreen(meterId: s.pathParameters['id']!),
    routes: [
      GoRoute(
        path: 'create',
        builder: (c, s) => UtilitiesContractFormScreen(meterId: s.pathParameters['id']!),
      ),
      GoRoute(
        path: ':cid/edit',
        builder: (c, s) => UtilitiesContractFormScreen(
          meterId: s.pathParameters['id']!,
          contractId: s.pathParameters['cid']!,
        ),
      ),
    ],
  ),
  GoRoute(
    path: 'readings',
    builder: (c, s) => UtilitiesReadingHistoryScreen(meterId: s.pathParameters['id']!),
  ),
  GoRoute(
    path: 'devices',
    builder: (c, s) => UtilitiesDeviceListScreen(meterId: s.pathParameters['id']!),
  ),
],
```

**Allowlist additions** — add after `AppRoutes.utilitiesMeterCreate` (line 1003). Allowlist uses static string constants only, so add the static-method-less variants:
```dart
AppRoutes.utilitiesMeterCreate,
// Phase 79 — add below:
'/utilities/meters',  // or use string-returning statics with empty-string arg if format allows
```
Check exact allowlist format: existing entries use `AppRoutes.utilitiesMeterCreate` which is a `const String`. The new routes are `String Function(String)` — add the base path patterns as string literals matching the pattern, e.g. `'/utilities/meters'` prefix or confirm with grep at line 990–1020 before writing.

---

### `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb` (config — MODIFY)

**Analog:** existing utilities keys (lines 2429–2492 of `app_en.arb`). Follow same format: `"key": "value"` with no `@key` metadata entries (existing utilities keys use no descriptions).

All ~60 new keys are fully specified in RESEARCH.md under "L10n Keys" section (lines 418–511). Add them in the same order: Contracts group, Readings group, Devices group, Meter Detail Row Labels group.

---

## Shared Patterns

### State Guard Sequence
**Source:** `lib/features/utilities/ui/utilities_dashboard_screen.dart` lines 30–60
**Apply to:** All new list screens (`contract_list`, `reading_history`, `device_list`)

Three-phase guard order: (1) loading + empty list → `LoadingView` Scaffold, (2) failure + empty list → `ErrorView` Scaffold, (3) empty status → `EmptyStateView` Scaffold with FAB.

### Background Error SnackBar
**Source:** `lib/features/utilities/ui/utilities_dashboard_screen.dart` lines 64–73
**Apply to:** All new list screen controllers (`ContractListController`, `DeviceListController`)
```dart
if (state.backgroundError) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMsg)));
      controller.clearBackgroundError();
    }
  });
}
```

### DioException Cancel Guard
**Source:** `lib/features/utilities/data/utilities_meters_controller.dart` lines 98–99
**Apply to:** All new controllers' `load()` / `loadMore()` methods
```dart
on DioException catch (error) {
  if (error.type == DioExceptionType.cancel) return;
  ...
}
```

### Form Submit + Pop + SnackBar
**Source:** `lib/features/utilities/ui/utilities_meter_form_screen.dart` lines 180–196
**Apply to:** `UtilitiesContractFormScreen._submit()`, `UtilitiesReadingFormSheet._submit()`
```dart
if (!mounted) return;
context.pop();
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(successMsg)));
// on catch:
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMsg)));
```

### Modal Bottom Sheet Shape
**Source:** `lib/features/utilities/ui/utilities_meter_detail_screen.dart` lines 117–124
**Apply to:** `UtilitiesReadingFormSheet` parent `showModalBottomSheet` call, any delete confirm sheets
```dart
showModalBottomSheet<void>(
  context: context,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      top: Radius.circular(HoomiSpacing.radiusLg),
    ),
  ),
  builder: (ctx) => ...,
);
```

### Delete Confirm Sheet
**Source:** `lib/features/utilities/ui/utilities_meter_detail_screen.dart` lines 109–176
**Apply to:** Contract delete, device delete (reading delete can reuse same inline pattern)

Structure: icon (48px, `colors.danger`), title text (20px w600), body text (14px w400 `inkMuted`), full-width `FilledButton` with `backgroundColor: colors.danger`, `TextButton` cancel, padding `HoomiSpacing.lg`.

### FutureProvider.autoDispose.family for detail fetches
**Source:** `lib/features/utilities/ui/utilities_meter_detail_screen.dart` lines 18–21
**Apply to:** Contract detail fetch in form screen edit mode (if using a provider instead of direct `ref.read`)
```dart
final _contractDetailProvider = FutureProvider.autoDispose
    .family<MeterContractOut, (String, String)>(
      (ref, args) => ref
          .watch(utilitiesRepositoryProvider)
          .fetchContract(args.$1, args.$2),
    );
```

### _guard repository pattern
**Source:** `lib/features/utilities/data/utilities_repository.dart` lines 85–97
**Apply to:** All 11 new repository methods — every method calls `_guard(...)` and never catches DioException directly.

### Optimistic delete + rollback
**Source:** No existing analog in utilities — infer from list controller pattern.
**Apply to:** `ContractListController.delete()`, `DeviceListController.delete()`

Store previous list, remove item, attempt network delete, rollback on failure + set `backgroundError: true`.

---

## No Analog Found

All files have analogs. No items in this section.

---

## Metadata

**Analog search scope:** `lib/features/utilities/`, `lib/features/items/data/`, `lib/core/routing/`, `lib/core/api/`
**Files scanned:** 8 source files read directly
**Pattern extraction date:** 2026-06-20
