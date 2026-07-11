# Phase 82: Expenses Core Transactions - Pattern Map

**Mapped:** 2026-06-20
**Files analyzed:** 12
**Analogs found:** 12 / 12

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/features/expenses/models/expenses_models.dart` | model | CRUD | `lib/features/expenses/models/expenses_models.dart` (existing) | exact — extend in place |
| `lib/core/api/expenses_api_paths.dart` | config | request-response | `lib/core/api/expenses_api_paths.dart` (existing) | exact — extend in place |
| `lib/features/expenses/data/expenses_repository.dart` | service | CRUD | `lib/features/expenses/data/expenses_repository.dart` (existing) | exact — extend in place |
| `lib/features/expenses/data/transaction_list_controller.dart` | controller | CRUD | `lib/features/expenses/data/wallet_list_controller.dart` | exact (role + data flow) |
| `lib/features/expenses/data/transaction_detail_controller.dart` | controller | request-response | `lib/features/expenses/data/wallet_detail_controller.dart` | exact (role + data flow) |
| `lib/features/expenses/data/transaction_form_controller.dart` | controller | CRUD | `lib/features/expenses/data/wallet_form_controller.dart` | exact (role + data flow) |
| `lib/features/expenses/data/fx_transfer_form_controller.dart` | controller | CRUD | `lib/features/expenses/data/wallet_form_controller.dart` | role-match (same form pattern, different fields) |
| `lib/features/expenses/ui/expenses_transaction_list_screen.dart` | component | CRUD | `lib/features/expenses/ui/expenses_wallet_list_screen.dart` | exact (list + FAB + status switch) |
| `lib/features/expenses/ui/expenses_transaction_detail_screen.dart` | component | request-response | `lib/features/expenses/ui/expenses_wallet_detail_screen.dart` | exact (asyncValue.when + detail body + modal sheets) |
| `lib/features/expenses/ui/expenses_transaction_form_screen.dart` | component | CRUD | `lib/features/expenses/ui/expenses_wallet_form_screen.dart` | exact (ConsumerStatefulWidget form) |
| `lib/features/expenses/ui/expenses_transaction_fx_form_screen.dart` | component | CRUD | `lib/features/expenses/ui/expenses_wallet_form_screen.dart` | role-match (same form shell, dual-amount fields added) |
| `lib/core/routing/app_router.dart` | route | request-response | `lib/core/routing/app_router.dart` lines 697–735 | exact — extend in place |

---

## Pattern Assignments

---

### `lib/features/expenses/models/expenses_models.dart` (MODIFY)

**Analog:** Same file — extend below existing `CategoryOut` block, before the `_nullableDateTimeFromJson` helper.

**Existing file header/imports pattern** (lines 1–6):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'expenses_models.freezed.dart';
part 'expenses_models.g.dart';
```

**Existing @freezed model shape pattern** (lines 11–57 — WalletOut as canonical example):
```dart
@freezed
class WalletOut with _$WalletOut {
  const factory WalletOut({
    required String id,
    required String name,
    required String currency,
    @Default(0.0) double balance,
    @JsonKey(name: 'is_archived') @Default(false) bool isArchived,
    @Default('') String notes,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  }) = _WalletOut;

  factory WalletOut.fromJson(Map<String, dynamic> json) =>
      _$WalletOutFromJson(json);
}
```

**Key conventions to copy:**
- `@JsonKey(name: 'snake_case')` for any field whose Dart name differs from JSON key
- `@Default(value)` replaces nullable + null default (avoids `?` when a sensible default exists)
- `_nullableDateTimeFromJson` / `_nullableDateTimeToJson` (already defined at line 114) for all DateTime fields
- Factory named `ClassName.fromJson` returning `_$ClassNameFromJson(json)`

**New section to insert** (TransactionType enum + 4 new models):
```dart
// ─── Transaction Models ───────────────────────────────────────────────────────

enum TransactionType {
  @JsonValue('income') income,
  @JsonValue('expense') expense,
  @JsonValue('transfer') transfer,
  @JsonValue('fx_transfer') fxTransfer,
}

@freezed
class TransactionOut with _$TransactionOut {
  const factory TransactionOut({
    required String id,
    @JsonKey(name: 'wallet_id') required String walletId,
    required double amount,
    required TransactionType type,
    @JsonKey(name: 'category_id') String? categoryId,
    @Default('') String payee,
    @Default('') String notes,
    @JsonKey(name: 'attachment_url') String? attachmentUrl,
    @JsonKey(name: 'dest_wallet_id') String? destWalletId,
    @JsonKey(name: 'dest_amount') double? destAmount,
    @JsonKey(name: 'fx_rate') double? fxRate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? date,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
  }) = _TransactionOut;

  factory TransactionOut.fromJson(Map<String, dynamic> json) =>
      _$TransactionOutFromJson(json);
}

@freezed
class TransactionCreate with _$TransactionCreate {
  const factory TransactionCreate({
    @JsonKey(name: 'wallet_id') required String walletId,
    required double amount,
    required TransactionType type,
    @JsonKey(name: 'category_id') String? categoryId,
    @Default('') String payee,
    @Default('') String notes,
    DateTime? date,
  }) = _TransactionCreate;

  factory TransactionCreate.fromJson(Map<String, dynamic> json) =>
      _$TransactionCreateFromJson(json);
}

@freezed
class TransactionUpdate with _$TransactionUpdate {
  const factory TransactionUpdate({
    double? amount,
    TransactionType? type,
    @JsonKey(name: 'category_id') String? categoryId,
    String? payee,
    String? notes,
    DateTime? date,
  }) = _TransactionUpdate;

  factory TransactionUpdate.fromJson(Map<String, dynamic> json) =>
      _$TransactionUpdateFromJson(json);
}

@freezed
class FxTransferCreate with _$FxTransferCreate {
  const factory FxTransferCreate({
    @JsonKey(name: 'source_wallet_id') required String sourceWalletId,
    @JsonKey(name: 'dest_wallet_id') required String destWalletId,
    @JsonKey(name: 'source_amount') required double sourceAmount,
    @JsonKey(name: 'dest_amount') required double destAmount,
    @JsonKey(name: 'fx_rate') required double fxRate,
    @Default('') String notes,
    DateTime? date,
  }) = _FxTransferCreate;

  factory FxTransferCreate.fromJson(Map<String, dynamic> json) =>
      _$FxTransferCreateFromJson(json);
}
```

---

### `lib/core/api/expenses_api_paths.dart` (MODIFY)

**Analog:** Same file — append new statics inside the existing `abstract final class ExpensesApiPaths` body.

**Existing file pattern** (lines 1–30 — full file):
```dart
// Expenses module REST API path constants.
// ignore_for_file: prefer_single_quotes

abstract final class ExpensesApiPaths {
  static const String wallets = '/api/v1/expenses/wallets';
  static String wallet(String id) => '/api/v1/expenses/wallets/$id';
  static String walletArchive(String id) => '/api/v1/expenses/wallets/$id/archive';
  static String walletUnarchive(String id) => '/api/v1/expenses/wallets/$id/unarchive';
  static const String categories = '/api/v1/expenses/categories';
  static String category(String id) => '/api/v1/expenses/categories/$id';
}
```

**New constants to append inside the class:**
```dart
  // ─── Transactions ─────────────────────────────────────────────────────────────

  /// List / create transactions (global).
  static const String transactions = '/api/v1/expenses/transactions';

  /// GET / PATCH / DELETE a single transaction.
  static String transaction(String id) => '/api/v1/expenses/transactions/$id';

  /// Per-wallet transaction list.
  static String walletTransactions(String walletId) =>
      '/api/v1/expenses/wallets/$walletId/transactions';

  /// Attachment upload / delete.
  static String transactionAttachment(String id) =>
      '/api/v1/expenses/transactions/$id/attachment';

  /// FX transfer creation endpoint.
  static const String transactionsFxTransfer =
      '/api/v1/expenses/transactions/fx-transfer';
```

---

### `lib/features/expenses/data/expenses_repository.dart` (MODIFY)

**Analog:** Same file — insert new `// ─── Transactions ───` section between `// ─── Categories ───` and `// ─── Guard ───`.

**Existing imports pattern** (lines 1–8):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/expenses_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
```
Add `import 'dart:io';` for `File` type used in attachment upload.

**List fetch pattern** (lines 21–33 — `fetchWallets`):
```dart
Future<List<WalletOut>> fetchWallets({CancelToken? cancelToken}) async {
  final response = await _guard(
    () => _dio.get<List<dynamic>>(
      ExpensesApiPaths.wallets,
      cancelToken: cancelToken,
    ),
  );
  final data = response.data ?? const <dynamic>[];
  return data
      .whereType<Map<String, dynamic>>()
      .map(WalletOut.fromJson)
      .toList(growable: false);
}
```

**Single-item fetch pattern** (lines 35–43 — `fetchWallet`):
```dart
Future<WalletOut> fetchWallet(String id, {CancelToken? cancelToken}) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>(
      ExpensesApiPaths.wallet(id),
      cancelToken: cancelToken,
    ),
  );
  return WalletOut.fromJson(response.data ?? const {});
}
```

**Create pattern** (lines 45–57 — `createWallet`):
```dart
Future<WalletOut> createWallet(WalletCreate request, {CancelToken? cancelToken}) async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      ExpensesApiPaths.wallets,
      data: request.toJson(),
      cancelToken: cancelToken,
    ),
  );
  return WalletOut.fromJson(response.data ?? const {});
}
```

**Patch pattern** (lines 59–71 — `updateWallet`):
```dart
Future<WalletOut> updateWallet(String id, WalletUpdate request, {CancelToken? cancelToken}) async {
  final response = await _guard(
    () => _dio.patch<Map<String, dynamic>>(
      ExpensesApiPaths.wallet(id),
      data: request.toJson(),
      cancelToken: cancelToken,
    ),
  );
  return WalletOut.fromJson(response.data ?? const {});
}
```

**Delete (void) pattern** (lines 92–99 — `deleteWallet`):
```dart
Future<void> deleteWallet(String id, {CancelToken? cancelToken}) async {
  await _guard(
    () => _dio.delete<void>(
      ExpensesApiPaths.wallet(id),
      cancelToken: cancelToken,
    ),
  );
}
```

**_guard pattern** (lines 170–182 — copy verbatim, do not modify):
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    if (error.type == DioExceptionType.cancel) rethrow;
    printError(
      error,
      error.stackTrace,
      '[ExpensesRepository] request failed',
    );
    throw ApiErrorMapper.map(error);
  }
}
```

**New attachment upload method** (no existing analog — new pattern):
```dart
Future<TransactionOut> uploadAttachment(
  String txId,
  String filePath,
  String fileName, {
  CancelToken? cancelToken,
}) async {
  final formData = FormData.fromMap({
    'file': await MultipartFile.fromFile(filePath, filename: fileName),
  });
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      ExpensesApiPaths.transactionAttachment(txId),
      data: formData,
      cancelToken: cancelToken,
    ),
  );
  return TransactionOut.fromJson(response.data ?? const {});
}

Future<void> deleteAttachment(String txId, {CancelToken? cancelToken}) async {
  await _guard(
    () => _dio.delete<void>(
      ExpensesApiPaths.transactionAttachment(txId),
      cancelToken: cancelToken,
    ),
  );
}
```

---

### `lib/features/expenses/data/transaction_list_controller.dart` (CREATE)

**Analog:** `lib/features/expenses/data/wallet_list_controller.dart` (exact match)

**Imports pattern** (lines 1–7 of analog):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';
```

**Enum + State class pattern** (lines 10–48 of analog — adapt for transactions):
```dart
enum TransactionListStatus { initial, loading, loaded, error }

class TransactionListState {
  const TransactionListState({
    required this.status,
    required this.transactions,
    this.error,
  });

  const TransactionListState.initial()
    : status = TransactionListStatus.initial,
      transactions = const <TransactionOut>[],
      error = null;

  final TransactionListStatus status;
  final List<TransactionOut> transactions;
  final Object? error;

  TransactionListState copyWith({
    TransactionListStatus? status,
    List<TransactionOut>? transactions,
    Object? error,
    bool clearError = false,
  }) {
    return TransactionListState(
      status: status ?? this.status,
      transactions: transactions ?? this.transactions,
      error: clearError ? null : (error ?? this.error),
    );
  }
}
```

**Provider pattern** (lines 52–60 of analog — adapt to `.family` with walletId String):
```dart
// Key difference from wallet_list_controller: uses StateNotifierProvider.family
// with walletId String parameter (non-nullable — list is always wallet-scoped).
final transactionListControllerProvider = StateNotifierProvider.family<
  TransactionListController,
  TransactionListState,
  String
>((ref, walletId) {
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  return TransactionListController(
    repository: ref.read(expensesRepositoryProvider),
    walletId: walletId,
    cancelToken: cancelToken,
  )..load();
});
```

**Controller class pattern** (lines 64–98 of analog — adapt constructor + load):
```dart
class TransactionListController extends StateNotifier<TransactionListState> {
  TransactionListController({
    required ExpensesRepository repository,
    required String walletId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _walletId = walletId,
       _cancelToken = cancelToken,
       super(const TransactionListState.initial());

  final ExpensesRepository _repository;
  final String _walletId;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(status: TransactionListStatus.loading, clearError: true);
    try {
      final transactions = await _repository.fetchTransactions(
        _walletId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: TransactionListStatus.loaded,
        transactions: transactions,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[TransactionListController] load failed');
      state = state.copyWith(status: TransactionListStatus.error, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TransactionListController] load failed');
      state = state.copyWith(status: TransactionListStatus.error, error: error);
    }
  }

  // optimistic remove after delete:
  void removeTransaction(String id) {
    final updated = state.transactions.where((t) => t.id != id).toList(growable: false);
    state = state.copyWith(transactions: updated);
  }
}
```

---

### `lib/features/expenses/data/transaction_detail_controller.dart` (CREATE)

**Analog:** `lib/features/expenses/data/wallet_detail_controller.dart` (exact match)

**Full file pattern** (lines 1–62 of analog):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

final transactionDetailControllerProvider = StateNotifierProvider.family<
  TransactionDetailController,
  AsyncValue<TransactionOut>,
  String
>((ref, txId) {
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  return TransactionDetailController(
    repository: ref.read(expensesRepositoryProvider),
    txId: txId,
    cancelToken: cancelToken,
  )..load();
});

class TransactionDetailController extends StateNotifier<AsyncValue<TransactionOut>> {
  TransactionDetailController({
    required ExpensesRepository repository,
    required String txId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _txId = txId,
       _cancelToken = cancelToken,
       super(const AsyncValue.loading());

  final ExpensesRepository _repository;
  final String _txId;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = const AsyncValue.loading();
    try {
      final tx = await _repository.fetchTransaction(_txId, cancelToken: _cancelToken);
      if (!mounted) return;
      state = AsyncValue.data(tx);
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, st, '[TransactionDetailController] load failed');
      state = AsyncValue.error(error, st);
    } catch (error, st) {
      if (!mounted) return;
      printError(error, st, '[TransactionDetailController] load failed');
      state = AsyncValue.error(error, st);
    }
  }

  Future<void> refresh() => load();

  // Call after successful attachment upload to update in-memory state:
  void updateAttachmentUrl(String url) {
    state.whenData((tx) {
      state = AsyncValue.data(tx.copyWith(attachmentUrl: url));
    });
  }
}
```

---

### `lib/features/expenses/data/transaction_form_controller.dart` (CREATE)

**Analog:** `lib/features/expenses/data/wallet_form_controller.dart` (exact match)

**Full file pattern** (lines 1–90 of analog — adapt for transactions):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// Key is nullable String: null = create mode, non-null = edit mode (txId).
final transactionFormControllerProvider = StateNotifierProvider.family<
  TransactionFormController,
  AsyncValue<void>,
  String?
>((ref, txId) {
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  return TransactionFormController(
    repository: ref.read(expensesRepositoryProvider),
    txId: txId,
    cancelToken: cancelToken,
  );
});

class TransactionFormController extends StateNotifier<AsyncValue<void>> {
  TransactionFormController({
    required ExpensesRepository repository,
    required String? txId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _txId = txId,
       _cancelToken = cancelToken,
       super(const AsyncValue.data(null));

  final ExpensesRepository _repository;
  final String? _txId;
  final CancelToken _cancelToken;

  String? get txId => _txId;

  Future<TransactionOut> saveCreate(TransactionCreate request) async {
    state = const AsyncValue.loading();
    try {
      final tx = await _repository.createTransaction(request, cancelToken: _cancelToken);
      if (mounted) state = const AsyncValue.data(null);
      return tx;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[TransactionFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[TransactionFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  Future<TransactionOut> saveEdit(String id, TransactionUpdate request) async {
    state = const AsyncValue.loading();
    try {
      final tx = await _repository.updateTransaction(id, request, cancelToken: _cancelToken);
      if (mounted) state = const AsyncValue.data(null);
      return tx;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[TransactionFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[TransactionFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }
}
```

---

### `lib/features/expenses/data/fx_transfer_form_controller.dart` (CREATE)

**Analog:** `lib/features/expenses/data/wallet_form_controller.dart` (role-match — same shell, different request type)

Same provider/controller structure as `transaction_form_controller.dart` above. Key differences:
- Provider key is `String?` (null = create FX transfer, non-null = edit — though FX edit may be disabled in UI)
- `saveCreate` takes `FxTransferCreate` (not `TransactionCreate`)
- No `saveEdit` needed if FX transfers are create-only (per CONTEXT.md focus on creation)
- Log tag: `[FxTransferFormController]`

```dart
final fxTransferFormControllerProvider = StateNotifierProvider.family<
  FxTransferFormController,
  AsyncValue<void>,
  String?
>((ref, txId) {
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  return FxTransferFormController(
    repository: ref.read(expensesRepositoryProvider),
    txId: txId,
    cancelToken: cancelToken,
  );
});

class FxTransferFormController extends StateNotifier<AsyncValue<void>> {
  // ... same constructor pattern as WalletFormController ...

  Future<TransactionOut> saveCreate(FxTransferCreate request) async {
    state = const AsyncValue.loading();
    try {
      final tx = await _repository.createFxTransfer(request, cancelToken: _cancelToken);
      if (mounted) state = const AsyncValue.data(null);
      return tx;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[FxTransferFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }
}
```

---

### `lib/features/expenses/ui/expenses_transaction_list_screen.dart` (CREATE)

**Analog:** `lib/features/expenses/ui/expenses_wallet_list_screen.dart` (exact match)

**Imports pattern** (lines 1–13 of analog):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/transaction_list_controller.dart';
import '../models/expenses_models.dart';
```

**Screen class — ConsumerWidget, single-list (no tabs needed initially):**
```dart
class ExpensesTransactionListScreen extends ConsumerWidget {
  const ExpensesTransactionListScreen({super.key, required this.walletId});

  final String walletId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(transactionListControllerProvider(walletId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.expensesTransactionsTitle)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.expensesAddTransactionTooltip,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => context.push(
          AppRoutes.expensesTransactionCreate(walletId),
        ),
        child: const Icon(Icons.add),
      ),
      body: switch (state.status) {
        TransactionListStatus.initial ||
        TransactionListStatus.loading => const LoadingView(),
        TransactionListStatus.error => ErrorView(
            message: l10n.expensesTransactionsLoadError,
            onRetry: () => ref
                .read(transactionListControllerProvider(walletId).notifier)
                .load(),
          ),
        TransactionListStatus.loaded => state.transactions.isEmpty
            ? _TransactionEmptyState(walletId: walletId)
            : ListView.separated(...),
      },
    );
  }
}
```

**List card pattern** — copy `_WalletCard` structure (lines 136–218 of analog):
- `InkWell` with `onTap: () => context.push(AppRoutes.expensesTransactionDetail(tx.id))`
- `Padding` with `HoomiSpacing.md` horizontal, `HoomiSpacing.sm` vertical
- `Row` with icon, expanded column (title + subtitle), trailing amount column
- Amount color: `colors.success` for income, `colors.danger` for expense, `colors.accent` for transfer/fxTransfer

**Relative date helper** (Claude's discretion — add as private top-level function):
```dart
String _formatRelativeDate(DateTime? date, AppLocalizations l10n) {
  if (date == null) return '';
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final d = DateTime(date.year, date.month, date.day);
  if (d == today) return l10n.expensesTransactionToday;
  if (d == today.subtract(const Duration(days: 1))) {
    return l10n.expensesTransactionYesterday;
  }
  return DateFormat.yMMMd().format(date);
}
```

---

### `lib/features/expenses/ui/expenses_transaction_detail_screen.dart` (CREATE)

**Analog:** `lib/features/expenses/ui/expenses_wallet_detail_screen.dart` (exact match)

**Imports pattern** (lines 1–13 of analog):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/transaction_detail_controller.dart';
import '../data/transaction_list_controller.dart';
import '../models/expenses_models.dart';
```

**Screen outer shell pattern** (lines 16–76 of analog):
```dart
class ExpensesTransactionDetailScreen extends ConsumerWidget {
  const ExpensesTransactionDetailScreen({super.key, required this.transactionId});

  final String transactionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final asyncTx = ref.watch(transactionDetailControllerProvider(transactionId));

    return Scaffold(
      appBar: AppBar(
        title: asyncTx.maybeWhen(
          data: (tx) => Text(l10n.expensesTransactionDetailTitle),
          orElse: () => const SizedBox.shrink(),
        ),
        actions: asyncTx.maybeWhen(
          data: (tx) => [
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => context.push(AppRoutes.expensesTransactionEdit(transactionId)),
            ),
            IconButton(
              icon: Icon(Icons.delete_outline, color: colors.danger),
              onPressed: () => _showDeleteSheet(context, ref, l10n, colors, tx),
            ),
          ],
          orElse: () => null,
        ),
      ),
      body: SafeArea(
        child: asyncTx.when(
          loading: () => const LoadingView(),
          error: (e, _) => ErrorView(
            message: l10n.expensesTransactionLoadError,
            onRetry: () => ref
                .read(transactionDetailControllerProvider(transactionId).notifier)
                .load(),
          ),
          data: (tx) => _TransactionDetailBody(tx: tx),
        ),
      ),
    );
  }
}
```

**Modal bottom sheet pattern** (lines 78–154 of analog — `_showArchiveSheet` → `_showDeleteSheet`):
```dart
void _showDeleteSheet(BuildContext context, WidgetRef ref,
    AppLocalizations l10n, HoomiColors colors, TransactionOut tx) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: false,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusLg),
      ),
    ),
    builder: (_) => Padding(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.delete_outline, size: 48, color: colors.danger),
          // ... title, body text ...
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: colors.danger),
              onPressed: () async {
                Navigator.pop(context);
                try {
                  await ref
                      .read(expensesRepositoryProvider)
                      .deleteTransaction(tx.id);
                  // invalidate list provider for this wallet
                  ref.invalidate(transactionListControllerProvider(tx.walletId));
                  if (!context.mounted) return;
                  context.pop();
                } catch (_) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.expensesTransactionDeleteError)),
                  );
                }
              },
              child: Text(l10n.expensesTransactionDeleteConfirm),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.expensesTransactionDeleteCancel),
          ),
          const SizedBox(height: HoomiSpacing.lg),
        ],
      ),
    ),
  );
}
```

**Detail body pattern** (lines 306–452 of analog — `_WalletDetailBody` → `_TransactionDetailBody`):
- Use `_DetailRow` widget pattern verbatim (lines 398–452 of analog — reuse the same private widget in the new file)
- Add attachment card below detail rows (image preview if `attachmentUrl` ends in image extension, else file icon card)

---

### `lib/features/expenses/ui/expenses_transaction_form_screen.dart` (CREATE)

**Analog:** `lib/features/expenses/ui/expenses_wallet_form_screen.dart` (exact match)

**Imports pattern** (lines 1–10 of analog):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/transaction_detail_controller.dart';
import '../data/transaction_form_controller.dart';
import '../models/expenses_models.dart';
```
Add `image_picker` and `file_picker` imports for attachment.

**ConsumerStatefulWidget shell** (lines 13–21 of analog):
```dart
class ExpensesTransactionFormScreen extends ConsumerStatefulWidget {
  const ExpensesTransactionFormScreen({
    super.key,
    this.transactionId,
    this.walletId,
  });

  final String? transactionId;
  final String? walletId;   // required when creating (create route passes walletId query param)

  @override
  ConsumerState<ExpensesTransactionFormScreen> createState() =>
      _ExpensesTransactionFormScreenState();
}
```

**Controllers + state fields pattern** (lines 25–33 of analog):
```dart
class _ExpensesTransactionFormScreenState
    extends ConsumerState<ExpensesTransactionFormScreen> {
  final _amountController = TextEditingController();
  final _payeeController = TextEditingController();
  final _notesController = TextEditingController();

  bool _submitting = false;
  String? _amountError;
  TransactionType _type = TransactionType.expense;
  String? _selectedWalletId;
  String? _selectedCategoryId;
  DateTime? _selectedDate;
  XFile? _pickedImage;           // from image_picker
  PlatformFile? _pickedFile;    // from file_picker
```

**dispose pattern** (lines 57–62 of analog):
```dart
  @override
  void dispose() {
    _amountController.dispose();
    _payeeController.dispose();
    _notesController.dispose();
    super.dispose();
  }
```

**_validate pattern** (lines 64–82 of analog):
```dart
  bool _validate() {
    final l10n = AppLocalizations.of(context)!;
    String? amountErr;
    final amount = double.tryParse(_amountController.text.trim());
    if (amount == null || amount <= 0) {
      amountErr = l10n.expensesTransactionAmountInvalid;
    }
    setState(() => _amountError = amountErr);
    return amountErr == null;
  }
```

**_submit pattern** (lines 84–127 of analog — adapt for 2-step: create then upload):
```dart
  Future<void> _submit() async {
    if (!_validate()) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() { _submitting = true; _amountError = null; });
    try {
      final controller = ref.read(
        transactionFormControllerProvider(widget.transactionId).notifier,
      );
      TransactionOut tx;
      if (_isEdit) {
        tx = await controller.saveEdit(widget.transactionId!, TransactionUpdate(...));
      } else {
        tx = await controller.saveCreate(TransactionCreate(
          walletId: _selectedWalletId!,
          amount: double.parse(_amountController.text.trim()),
          type: _type,
          categoryId: _selectedCategoryId,
          payee: _payeeController.text.trim(),
          notes: _notesController.text.trim(),
          date: _selectedDate,
        ));
      }
      // Step 2: upload attachment BEFORE popping (Pitfall 4)
      if (_pickedImage != null) {
        await ref.read(expensesRepositoryProvider).uploadAttachment(
          tx.id, _pickedImage!.path, _pickedImage!.name,
        );
      } else if (_pickedFile != null && _pickedFile!.path != null) {
        await ref.read(expensesRepositoryProvider).uploadAttachment(
          tx.id, _pickedFile!.path!, _pickedFile!.name,
        );
      }
      // Invalidate list so wallet screen refreshes
      ref.invalidate(transactionListControllerProvider(tx.walletId));
      if (!mounted) return;
      setState(() => _submitting = false);
      context.pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expensesTransactionSaveError)),
      );
    }
  }
```

**build body pattern** (lines 130–213 of analog — adapt fields):
```dart
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? l10n.expensesEditTransactionTitle
                            : l10n.expensesAddTransactionTitle),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md)
                .copyWith(top: HoomiSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // SegmentedButton for type (Income / Expense / Transfer)
                SegmentedButton<TransactionType>(
                  segments: [...],
                  selected: {_type},
                  onSelectionChanged: (s) => setState(() => _type = s.first),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Amount field with calculator icon suffix
                TextFormField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.expensesTransactionAmountLabel,
                    errorText: _amountError,
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.calculate_outlined),
                      onPressed: () => _openCalculator(context, _amountController),
                    ),
                  ),
                ),
                // ... payee, notes, date, category, attachment picker fields ...
                const SizedBox(height: HoomiSpacing.xl),
                FilledButton(
                  onPressed: _submitting ? null : _submit,
                  child: _submitting
                      ? SizedBox(width: 20, height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2, color: colors.accentInk))
                      : Text(_isEdit ? l10n.expensesTransactionSaveChanges
                                     : l10n.expensesTransactionSave),
                ),
                const SizedBox(height: HoomiSpacing.xl2),
              ],
            ),
          ),
        ),
      ),
    );
  }
```

**Calculator modal invocation** (new private method):
```dart
  void _openCalculator(BuildContext context, TextEditingController controller) {
    showModalBottomSheet<double>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => _CalculatorModal(
        initialValue: double.tryParse(controller.text) ?? 0,
        onConfirm: (result) {
          controller.text = result.toStringAsFixed(2);
          Navigator.pop(context);
        },
      ),
    );
  }
```

**`_CalculatorModal` private StatefulWidget** (no analog — new, defined at bottom of the form screen file or in a shared widget file):
- Pure `StatefulWidget` (no Riverpod)
- `String _expression = ''` buffer
- `GridView` of buttons: `7 8 9 ÷ / 4 5 6 × / 1 2 3 − / . 0 ⌫ + / C = confirm`
- Display: `Text(_expression)` + computed result label
- `onConfirm` callback: `widget.onConfirm(double.parse(result))`
- `isScrollControlled: true` + `DraggableScrollableSheet` or fixed height via `MediaQuery`

---

### `lib/features/expenses/ui/expenses_transaction_fx_form_screen.dart` (CREATE)

**Analog:** `lib/features/expenses/ui/expenses_wallet_form_screen.dart` (role-match)

Same ConsumerStatefulWidget shell as `expenses_transaction_form_screen.dart`. Key differences:
- Constructor: `String? walletId` (pre-selects source wallet)
- Fields: sourceWallet dropdown, destWallet dropdown, sourceAmount + destAmount TextFields + calculated fxRate display
- Controller: `fxTransferFormControllerProvider(null)` (always create mode)
- Validation: `sourceAmount > 0`, `destAmount > 0`, `fxRate > 0` (computed as `destAmount / sourceAmount`)
- On submit: `saveCreate(FxTransferCreate(...))` then optional attachment upload, then `context.pop(true)`
- FX rate display row: `Text('1 ${srcCurrency} = ${fxRate.toStringAsFixed(4)} ${destCurrency}')`

---

### `lib/core/routing/app_router.dart` (MODIFY)

**Analog:** Same file lines 697–735 (existing expenses routes — exact pattern to follow)

**Existing routes pattern to copy** (lines 697–735):
```dart
GoRoute(
  path: 'expenses/wallets',
  builder: (c, s) => const ExpensesWalletListScreen(),
  routes: [
    GoRoute(
      path: 'create',
      builder: (c, s) => const ExpensesWalletFormScreen(),
    ),
    GoRoute(
      path: ':id',
      builder: (c, s) => ExpensesWalletDetailScreen(
        walletId: s.pathParameters['id']!,
      ),
      routes: [
        GoRoute(
          path: 'edit',
          builder: (c, s) => ExpensesWalletFormScreen(
            walletId: s.pathParameters['id']!,
          ),
        ),
      ],
    ),
  ],
),
```

**New routes to add** (sibling after `expenses/categories` route, lines 736+):
```dart
GoRoute(
  path: 'expenses/transactions',
  redirect: (_, __) => null,   // virtual parent — no screen at this path
  routes: [
    // CRITICAL: literal segments BEFORE :id (Pitfall 1)
    GoRoute(
      path: 'create',
      builder: (c, s) => ExpensesTransactionFormScreen(
        walletId: s.uri.queryParameters['walletId'],
      ),
    ),
    GoRoute(
      path: 'fx-transfer',
      builder: (c, s) => ExpensesTransactionFxFormScreen(
        walletId: s.uri.queryParameters['walletId'],
      ),
    ),
    GoRoute(
      path: ':id',
      builder: (c, s) => ExpensesTransactionDetailScreen(
        transactionId: s.pathParameters['id']!,
      ),
      routes: [
        GoRoute(
          path: 'edit',
          builder: (c, s) => ExpensesTransactionFormScreen(
            transactionId: s.pathParameters['id']!,
          ),
        ),
      ],
    ),
  ],
),
```

**Wallet-scoped transaction list** — add as nested route inside `expenses/wallets/:id`:
```dart
GoRoute(
  path: ':id',
  builder: (c, s) => ExpensesWalletDetailScreen(walletId: s.pathParameters['id']!),
  routes: [
    GoRoute(
      path: 'edit',
      builder: (c, s) => ExpensesWalletFormScreen(walletId: s.pathParameters['id']!),
    ),
    GoRoute(                            // NEW
      path: 'transactions',
      builder: (c, s) => ExpensesTransactionListScreen(
        walletId: s.pathParameters['id']!,
      ),
    ),
  ],
),
```

**AppRoutes constants to add** (after line 1145 in analog):
```dart
// Expenses — Transactions
static String expensesWalletTransactions(String walletId) =>
    '/expenses/wallets/$walletId/transactions';
static String expensesTransactionCreate(String walletId) =>
    '/expenses/transactions/create?walletId=$walletId';
static String expensesTransactionFxTransfer(String walletId) =>
    '/expenses/transactions/fx-transfer?walletId=$walletId';
static String expensesTransactionDetail(String id) =>
    '/expenses/transactions/$id';
static String expensesTransactionEdit(String id) =>
    '/expenses/transactions/$id/edit';
```

**CRITICAL routing rule:** No leading `/` on `path:` values inside `StatefulShellBranch` (verified from existing `expenses/wallets` at line 698). Never write `path: '/expenses/transactions'`.

---

## Shared Patterns

### Error Handling — _guard
**Source:** `lib/features/expenses/data/expenses_repository.dart` lines 170–182
**Apply to:** All new repository methods
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    if (error.type == DioExceptionType.cancel) rethrow;
    printError(error, error.stackTrace, '[ExpensesRepository] request failed');
    throw ApiErrorMapper.map(error);
  }
}
```

### mounted Check After Async Gap
**Source:** `lib/features/expenses/data/wallet_list_controller.dart` lines 83, 89, 93
**Apply to:** All new controllers, every `await` in `ConsumerStatefulWidget` methods
```dart
if (!mounted) return;  // immediately after every await
```

### CancelToken Lifecycle
**Source:** `lib/features/expenses/data/wallet_list_controller.dart` lines 54–56
**Apply to:** All new providers
```dart
final cancelToken = CancelToken();
ref.onDispose(cancelToken.cancel);
```

### SnackBar Error Feedback
**Source:** `lib/features/expenses/ui/expenses_wallet_form_screen.dart` lines 121–124
**Apply to:** All form screens on catch
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text(l10n.expensesTransactionSaveError)),
);
```

### context.mounted Check (UI async callbacks)
**Source:** `lib/features/expenses/ui/expenses_wallet_detail_screen.dart` lines 129, 135
**Apply to:** All `onPressed` async lambdas in modal sheets
```dart
if (!context.mounted) return;
```

### Modal Bottom Sheet Shape
**Source:** `lib/features/expenses/ui/expenses_wallet_detail_screen.dart` lines 84–90
**Apply to:** All `showModalBottomSheet` calls including calculator modal
```dart
showModalBottomSheet<void>(
  context: context,
  isScrollControlled: false,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      top: Radius.circular(HoomiSpacing.radiusLg),
    ),
  ),
  ...
```

### Theme Access
**Source:** All existing expenses screens (e.g., wallet_list_screen.dart line 20)
**Apply to:** All new screens
```dart
final l10n = AppLocalizations.of(context)!;
final colors = Theme.of(context).extension<HoomiColors>()!;
```

---

## No Analog Found

All files have strong analogs from the existing expenses feature. No files require patterns from RESEARCH.md only.

---

## Metadata

**Analog search scope:** `lib/features/expenses/` (all files), `lib/core/routing/app_router.dart`, `lib/core/api/expenses_api_paths.dart`
**Files scanned:** 11 source files
**Pattern extraction date:** 2026-06-20
