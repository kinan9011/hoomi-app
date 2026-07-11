# Phase 82: Expenses Core Transactions - Research

**Researched:** 2026-06-20
**Domain:** Flutter expenses transactions — @freezed models, Riverpod StateNotifier, Dio multipart upload, in-app calculator modal, GoRouter nested routes
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

**Transaction Data Layer**
- Model naming: `TransactionOut / TransactionCreate / TransactionUpdate` — mirrors wallet/category naming convention
- FX transfer uses a separate `FxTransferCreate` model (different field shape: sourceWalletId, destWalletId, sourceAmount, destAmount, fxRate — not nullable optionals)
- API paths: flat endpoints `/api/v1/expenses/transactions` (list/create), `/api/v1/expenses/transactions/{id}` (detail/update/delete), nested `/api/v1/expenses/wallets/{walletId}/transactions` (per-wallet list), `/api/v1/expenses/transactions/{id}/attachment` (receipt upload/delete), `/api/v1/expenses/transactions/fx-transfer` (FX transfer creation)
- Receipt attachment: multipart POST to `/api/v1/expenses/transactions/{id}/attachment` using Dio `FormData`; 2-step (create transaction, then attach receipt)
- `image_picker` for camera/gallery, `file_picker` for document attachments (both already in pubspec)

**Transaction State Management**
- `TransactionListController.family(walletId)` — per-wallet transaction list, simple full-load (no pagination)
- `TransactionDetailController.family(txId)` — single transaction detail
- `TransactionFormController.family(String? txId)` — null = create, non-null = edit
- Separate `FxTransferFormController.family(String? txId)` — FX has different validation (dual amounts, fxRate)
- All follow `_guard` pattern from expenses_repository.dart

**Transaction UI**
- S1: `ExpensesTransactionListScreen` at route `/expenses/wallets/:walletId/transactions`
- S2: `ExpensesTransactionDetailScreen` at route `/expenses/transactions/:id`
- S3: `ExpensesTransactionFormScreen` at route `/expenses/transactions/create?walletId=:id` and `/expenses/transactions/:id/edit`
- S4: `ExpensesTransactionFxFormScreen` at route `/expenses/transactions/fx-transfer?walletId=:id`
- Calculator: `_CalculatorModal` via `showModalBottomSheet`, isolated `StatefulWidget`, result via callback — no Riverpod needed

**Receipt Attachments**
- `FilePicker` for documents, `ImagePicker` for camera/gallery
- Two-step: create transaction first, then upload attachment
- On transaction form: attachment picker shown at bottom; after save, attachment uploaded if selected
- On detail screen: attachment shown as tappable card (image preview or file icon)

**Localization**
- 40+ new l10n keys with `expensesTransaction*` prefix
- Append to ARBs; use build_runner (handles both gen-l10n and code gen)

### Claude's Discretion
- Exact transaction list card layout (amount color: green for income, red for expense, blue for transfer)
- Date formatting in list (relative: "Today", "Yesterday", then date)
- Calculator operations: +, −, ×, ÷, decimal, clear, backspace, confirm

### Deferred Ideas (OUT OF SCOPE)
- Transaction search/filter within wallet list (Phase 84)
- Pagination / infinite scroll
- Split transactions across categories (EXP-F01)
- Payee autocomplete (EXP-F02)
- Batch import from CSV (Phase 84)
</user_constraints>

---

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| EXP-03 | User can add income, expense, and same-currency transfer transactions (amount, category, date, payee, notes, wallet) | TransactionFormController + ExpensesTransactionFormScreen with SegmentedButton type selector |
| EXP-04 | User can make cross-currency transfers between wallets with an explicit FX rate entry | FxTransferFormController + ExpensesTransactionFxFormScreen with dual amount fields and computed rate display |
| EXP-10 | User can attach photos or files (receipts, invoices) to transactions | image_picker + file_picker; 2-step create-then-upload via Dio FormData multipart |
| EXP-12 | User can open an in-app amount calculator when entering transaction values | `_CalculatorModal` StatefulWidget shown via showModalBottomSheet, result passed back via callback |
</phase_requirements>

---

## Summary

Phase 82 extends the expenses feature (built in Phase 81) with the core transaction layer: models, repository methods, controllers, four UI screens, a reusable calculator modal, and receipt attachment upload. All infrastructure patterns are already established and verified in the codebase — the work is additive.

The codebase has a clear template: `@freezed` models in `expenses_models.dart`, `_guard`-wrapped repository methods in `expenses_repository.dart`, `StateNotifier` + `AsyncValue` controllers in `lib/features/expenses/data/`, and `ConsumerStatefulWidget` form screens in `lib/features/expenses/ui/`. The transaction layer follows these exactly.

The two non-trivial implementation areas are (1) the `_CalculatorModal` — a pure `StatefulWidget` with a numpad grid, expression buffer, and `double` result callback — and (2) attachment upload via Dio `FormData`, which requires `MultipartFile.fromFileSync` for images and arbitrary files. Both are standard Flutter patterns with no additional packages needed beyond those already in pubspec.

**Primary recommendation:** Extend existing expenses infrastructure directly. No new packages. Build in waves: models + API paths → repository + controllers → screens → l10n + routes.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Transaction CRUD | API / Backend | — | REST operations; client sends typed model, backend updates wallet balance |
| FX transfer creation | API / Backend | — | Dual-wallet atomic balance update; client sends FxTransferCreate |
| Receipt file upload | API / Backend | Frontend (picker + FormData) | Multipart POST; client picks file, Dio wraps as FormData |
| Transaction list (per-wallet) | Frontend (state) | API | TransactionListController.family(walletId) holds the list |
| Form validation | Frontend | — | Local field validation before API call |
| Calculator modal | Frontend (UI only) | — | Pure StatefulWidget; no server interaction |
| Attachment preview | Frontend (UI only) | — | Image.network / icon card on detail screen |
| GoRouter routes | Frontend Server (routing) | — | New relative routes nested under expenses shell branch |

---

## Standard Stack

### Core (all already in pubspec — [VERIFIED: codebase grep])

| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `freezed_annotation` | ^2.4.4 | @freezed model annotation | Project standard for all models |
| `freezed` | ^2.5.7 | Code gen for frozen classes | Required by freezed_annotation |
| `flutter_riverpod` | ^2.6.1 | StateNotifier providers | Project-wide state management |
| `riverpod_annotation` | ^2.6.1 | @riverpod code gen | Project standard |
| `riverpod_generator` | ^2.6.3 | Generates provider factories | Required by riverpod_annotation |
| `dio` | ^5.7.0 | HTTP client + FormData | All API calls use Dio; FormData for multipart upload |
| `go_router` | ^14.8.1 | Declarative routing | Project-wide routing; shell branch pattern in use |
| `image_picker` | ^1.1.2 | Camera + gallery file pick | Already in pubspec, used for receipt images |
| `file_picker` | ^8.0.3 | Document file pick | Already in pubspec, used for PDF/doc receipts |
| `url_launcher` | ^6.3.1 | Open attachment URLs | Already in pubspec, use for viewing non-image attachments |
| `intl` | ^0.20.2 | Date formatting | Used for "Today/Yesterday/date" relative labels |

**No new packages required.** All dependencies are already declared.

### Supporting

| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| `dart:io` | SDK | `File` type for local file reference | Passed to `MultipartFile.fromFileSync` |
| `path` | SDK transitive | File extension check | Determine if attachment is image vs. document |

### Alternatives Considered

| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| Hand-rolled calculator | `math_expressions` pub.dev package | Package adds dependency; pure StatefulWidget is ~80 lines and sufficient for +−×÷ |
| `url_launcher` for attachment preview | `open_file` / `open_filex` | Neither is in pubspec; `url_launcher` covers remote URL attachments already |

**Installation:** None required. All packages already in pubspec.yaml.

---

## Package Legitimacy Audit

No new packages are being added in this phase. All packages used (`image_picker`, `file_picker`, `url_launcher`, `dio`, etc.) are established project dependencies already present in pubspec.yaml.

**Packages removed due to slopcheck [SLOP] verdict:** none
**Packages flagged as suspicious [SUS]:** none

---

## Architecture Patterns

### System Architecture Diagram

```
User Input (form fields)
        │
        ▼
_CalculatorModal (StatefulWidget, showModalBottomSheet)
    ── callback ──► amount TextEditingController.text
        │
        ▼
ExpensesTransactionFormScreen / ExpensesTransactionFxFormScreen
  (ConsumerStatefulWidget)
        │ validate locally
        ▼
TransactionFormController / FxTransferFormController
  (StateNotifier<AsyncValue<void>>, .family(String? txId))
        │ saveCreate / saveEdit
        ▼
ExpensesRepository
  (createTransaction / updateTransaction / createFxTransfer)
        │ _guard wraps DioException
        ▼
Dio HTTP Client
  ├─► POST /api/v1/expenses/transactions          (create)
  ├─► PATCH /api/v1/expenses/transactions/{id}   (update)
  ├─► POST /api/v1/expenses/transactions/fx-transfer (FX)
  └─► POST /api/v1/expenses/transactions/{id}/attachment (multipart)
        │
        ▼
Backend updates wallet balance, returns TransactionOut / updated WalletOut
        │
        ▼
TransactionListController.family(walletId)
  (StateNotifier<TransactionListState>)
        │ reload / optimistic insert
        ▼
ExpensesTransactionListScreen (ConsumerWidget, ListView)
ExpensesTransactionDetailScreen (ConsumerWidget, detail card + attachment)
```

### Recommended Project Structure

```
lib/features/expenses/
├── models/
│   └── expenses_models.dart          # ADD: TransactionOut, TransactionCreate,
│                                     #      TransactionUpdate, FxTransferCreate,
│                                     #      TransactionType enum
├── data/
│   ├── expenses_repository.dart      # ADD: 8 new methods (transactions + attachment)
│   ├── transaction_list_controller.dart   # NEW
│   ├── transaction_detail_controller.dart # NEW
│   ├── transaction_form_controller.dart   # NEW
│   └── fx_transfer_form_controller.dart   # NEW
└── ui/
    ├── expenses_transaction_list_screen.dart   # NEW — S1
    ├── expenses_transaction_detail_screen.dart # NEW — S2
    ├── expenses_transaction_form_screen.dart   # NEW — S3 (income/expense/transfer)
    └── expenses_transaction_fx_form_screen.dart # NEW — S4 (FX transfer)
```

### Pattern 1: @freezed TransactionOut model shape

```dart
// Source: verified against existing expenses_models.dart pattern [VERIFIED: codebase]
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
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? date,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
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

### Pattern 2: TransactionListController (StateNotifier.family)

```dart
// Source: mirrors wallet_list_controller.dart [VERIFIED: codebase]
final transactionListControllerProvider = StateNotifierProvider.family<
  TransactionListController,
  TransactionListState,
  String  // walletId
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

### Pattern 3: Repository methods for transactions

```dart
// Source: mirrors existing _guard pattern [VERIFIED: codebase]
Future<List<TransactionOut>> fetchTransactions(
  String walletId, {
  CancelToken? cancelToken,
}) async {
  final response = await _guard(
    () => _dio.get<List<dynamic>>(
      ExpensesApiPaths.walletTransactions(walletId),
      cancelToken: cancelToken,
    ),
  );
  final data = response.data ?? const <dynamic>[];
  return data
      .whereType<Map<String, dynamic>>()
      .map(TransactionOut.fromJson)
      .toList(growable: false);
}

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
```

### Pattern 4: Calculator modal

```dart
// Source: Flutter showModalBottomSheet pattern [ASSUMED - standard Flutter API]
// Invoke from any TextEditingController-backed amount field:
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

// _CalculatorModal is a pure StatefulWidget with:
// - String _expression buffer
// - GridView of numpad buttons (0-9, ., +, -, ×, ÷, C, ⌫, =, confirm)
// - Display shows current expression and running result
// - onConfirm callback passes final double
```

### Pattern 5: GoRouter routes for transactions

```dart
// Source: verified against app_router.dart structure [VERIFIED: codebase]
// IMPORTANT: expenses routes are RELATIVE paths inside StatefulShellBranch
// Existing route: path: 'expenses/wallets' (no leading slash — relative within branch)

// Add under 'expenses/wallets' :id routes:
GoRoute(
  path: 'transactions',
  builder: (c, s) => ExpensesTransactionListScreen(
    walletId: s.pathParameters['id']!,
  ),
),

// Add as sibling at same level as 'expenses/wallets':
GoRoute(
  path: 'expenses/transactions/create',
  builder: (c, s) => ExpensesTransactionFormScreen(
    walletId: s.uri.queryParameters['walletId'],
  ),
),
GoRoute(
  path: 'expenses/transactions/fx-transfer',
  builder: (c, s) => ExpensesTransactionFxFormScreen(
    walletId: s.uri.queryParameters['walletId'],
  ),
),
GoRoute(
  path: 'expenses/transactions/:id',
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
```

**CRITICAL routing rule** [VERIFIED: codebase, CR-01 lesson]: Routes registered inside `StatefulShellBranch` use relative paths (no leading `/`). The existing `expenses/wallets` route confirms this — do NOT add a leading slash to new `expenses/transactions/*` routes.

### Anti-Patterns to Avoid

- **Leading slash in shell branch routes:** `path: '/expenses/transactions'` — WRONG. Must be `path: 'expenses/transactions'`. CR-01 established this.
- **Synchronous file read for upload:** Use `MultipartFile.fromFile` (async) not `fromFileSync` to avoid blocking the UI thread.
- **Riverpod for calculator state:** `_CalculatorModal` is a pure `StatefulWidget`. No provider needed — result flows via callback only.
- **Single-step form with attachment:** Attachment upload is a separate API call after `createTransaction` returns the id. Never try to bundle both in one request.
- **Reinitializing family provider for the same key:** `TransactionFormController.family(null)` for create — dispose the provider when the form screen leaves the tree; do not call `.family(null)` multiple times from different paths without invalidating.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| File + image picking | Custom camera/file UI | `image_picker` + `file_picker` (already in pubspec) | Platform permissions, camera access, sandboxing differ per platform |
| Multipart HTTP upload | Manual boundary encoding | `Dio.FormData` + `MultipartFile.fromFile` | Dio handles content-type header and streaming automatically |
| JSON serialization | Manual `toJson/fromJson` | `@freezed` + build_runner | copyWith, equality, null safety — generated correctly |
| Immutable model state | Mutable state classes | `@freezed` | Prevents accidental mutation bugs in async flows |
| Date formatting (relative) | Manual DateTime diff | `intl` `DateFormat` + manual "Today/Yesterday" offset | DST edge cases, locale handling |

**Key insight:** The calculator is the one piece to build from scratch — it is simple enough (~80 lines) that no package is warranted and none is in pubspec.

---

## Common Pitfalls

### Pitfall 1: Route path collision — `create` before `:id`

**What goes wrong:** GoRouter matches `:id` before `create` if `create` is declared after `:id` in the routes list.
**Why it happens:** GoRouter uses first-match ordering within a `routes:` list.
**How to avoid:** Always declare literal-segment routes (`create`, `fx-transfer`) BEFORE parameterized routes (`:id`) in the same `routes:` list.
**Warning signs:** Navigating to `/expenses/transactions/create` lands on the detail screen with txId = "create".

### Pitfall 2: `mounted` check missing after async gap in controller

**What goes wrong:** `setState` / `state = ...` called after widget tree disposes — throws `StateError: Bad state: Cannot call setState on a disposed widget`.
**Why it happens:** `await` yields; by the time it resumes, `mounted` is false.
**How to avoid:** Check `if (!mounted) return;` immediately after every `await` in controllers and `ConsumerStatefulWidget` methods. Existing wallet/category controllers demonstrate the correct pattern.
**Warning signs:** Flutter debug log: `setState() or markNeedsBuild() called after dispose()`.

### Pitfall 3: FxTransferCreate — never use nullable fields for required business logic

**What goes wrong:** Using `double?` for `fxRate` / `destAmount` in the model allows the form to submit without entering them, silently sending `null` to the backend.
**Why it happens:** Developer reuses `TransactionCreate` shape and makes FX fields nullable.
**How to avoid:** `FxTransferCreate` is a separate model with `required double fxRate`, `required double destAmount` — locked in CONTEXT.md.
**Warning signs:** Backend 422 validation error on FX transfer submit.

### Pitfall 4: Two-step attachment — form navigation before upload completes

**What goes wrong:** After `createTransaction` returns, the form pops the route; upload is triggered but the provider is disposed, cancelling the upload.
**Why it happens:** `ref.onDispose(cancelToken.cancel)` cancels in-flight requests.
**How to avoid:** Upload attachment before `context.pop()`. Sequence: (1) save transaction → get id, (2) upload attachment if pending, (3) invalidate list provider, (4) pop.
**Warning signs:** Transaction created with no attachment despite user selecting one.

### Pitfall 5: `image_picker` XFile path on iOS — temporary path expires

**What goes wrong:** `XFile.path` on iOS points to a temporary location that becomes invalid if the app backgrounds before upload.
**Why it happens:** iOS sandbox evicts temp files under memory pressure.
**How to avoid:** Copy the file to the app's documents directory immediately after picking (using `path_provider`), or upload immediately in the same flow. For Phase 82 (synchronous 2-step), upload immediately after create without backgrounding.
**Warning signs:** Dio throws `FileSystemException: Cannot open file` on upload.

### Pitfall 6: `DefaultTabController` for type-tabbed list — wrong length

**What goes wrong:** `DefaultTabController(length: N)` throws if `TabBar` tab count differs from N.
**Why it happens:** Tabs added/removed without updating length.
**How to avoid:** Use a single `const` for tab count, reference it in both `DefaultTabController` and the `TabBar` children list.
**Warning signs:** Flutter assertion error at runtime on the transaction list screen.

---

## Code Examples

### ExpensesApiPaths additions

```dart
// Source: mirrors existing expenses_api_paths.dart [VERIFIED: codebase]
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

### TransactionListState shape

```dart
// Source: mirrors WalletListState pattern [VERIFIED: codebase]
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

  TransactionListState copyWith({...}) { ... }
}
```

### Attachment picker integration in form

```dart
// Source: image_picker and file_picker pub.dev docs [ASSUMED]
XFile? _pickedImage;
PlatformFile? _pickedFile;

Future<void> _pickImage(ImageSource source) async {
  final picker = ImagePicker();
  final xFile = await picker.pickImage(source: source, imageQuality: 85);
  if (xFile != null && mounted) setState(() => _pickedImage = xFile);
}

Future<void> _pickFile() async {
  final result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png', 'doc', 'docx'],
  );
  if (result != null && mounted) {
    setState(() => _pickedFile = result.files.single);
  }
}
```

### Relative date formatting

```dart
// Source: intl package, standard Dart DateTime API [ASSUMED]
String _formatDate(DateTime? date, AppLocalizations l10n) {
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

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `Provider` + `ChangeNotifier` | Riverpod `StateNotifier` | Phase 68+ (ARCH-01) | No `ChangeNotifier` anywhere new |
| `json_serializable` only | `@freezed` with JSON | Phase 81 (established) | copyWith + equality included |
| Global flat routes | Nested `StatefulShellBranch` relative routes | CR-01 (Phase 81) | No leading `/` inside branches |

**Deprecated/outdated:**
- Manual `json_serializable` without freezed: do not use — project standard is `@freezed`
- `riverpod_annotation` `@riverpod` generator: project uses manual `StateNotifierProvider` / `Provider` — do NOT mix in auto-generated providers for this feature (consistency with Phase 81)

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `_CalculatorModal` expression buffer approach (string-based arithmetic via `double.tryParse` on segments) | Code Examples — calculator | If expression evaluation is needed for chained ops, a stack-based parser may be required; manual string parse works for single-operation entry |
| A2 | `image_picker` XFile path valid for immediate upload (same synchronous flow) | Pitfall 5 | iOS temp path expiry is only a risk if app backgrounds mid-flow; acceptable for sync 2-step pattern |
| A3 | Backend attachment endpoint returns updated `TransactionOut` with `attachment_url` populated | Pattern 3 | If backend returns 204 No Content, the repository method must return `void` and detail controller must reload |
| A4 | `FilePicker` `PlatformFile.path` is non-null on mobile (vs. web) | Code Examples — attachment picker | On Flutter Web `path` is null; since this is a mobile app the assumption holds |
| A5 | `url_launcher` sufficient for opening non-image attachments (no `open_file` needed) | Standard Stack | If backend returns a URL that requires auth headers to access, `url_launcher` will fail with 401; may need to download then open |

---

## Open Questions

1. **Backend attachment endpoint response shape**
   - What we know: CONTEXT.md says `POST /api/v1/expenses/transactions/{id}/attachment`
   - What's unclear: Does it return updated `TransactionOut` or `{"attachment_url": "..."}` or 204?
   - Recommendation: Code `uploadAttachment` to return `TransactionOut`; if backend returns 204, adjust to `void` return and reload via `TransactionDetailController`

2. **Calculator — chained operations**
   - What we know: CONTEXT.md says +, −, ×, ÷, decimal, clear, backspace, confirm
   - What's unclear: Does "chained" mean `5 + 3 × 2 = 16` (left-to-right) or standard precedence?
   - Recommendation: Left-to-right evaluation (calculator semantics, not math); simpler to implement and matches UX expectation on a physical calculator

3. **`TransactionUpdate` field set**
   - What we know: Mirrors `WalletUpdate` pattern (all nullable)
   - What's unclear: Which fields are patchable? Can `type` be changed after creation? Can `wallet_id` change?
   - Recommendation: Make all non-id fields nullable in `TransactionUpdate`; backend will reject invalid combinations — don't pre-validate on client

---

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| `image_picker` | EXP-10 receipt camera | ✓ | ^1.1.2 | — |
| `file_picker` | EXP-10 receipt document | ✓ | ^8.0.3 | — |
| `url_launcher` | Attachment URL open | ✓ | ^6.3.1 | — |
| `intl` | Date formatting | ✓ | ^0.20.2 | — |
| `build_runner` | Code generation | ✓ | ^2.4.13 | — |
| Flutter SDK | All | ✓ | v3.41.5 | — |

**Missing dependencies with no fallback:** none

---

## Validation Architecture

### Test Framework

| Property | Value |
|----------|-------|
| Framework | Flutter test (SDK built-in) |
| Config file | none — default Flutter test runner |
| Quick run command | `flutter test test/features/expenses/` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| EXP-03 | TransactionFormController creates income/expense/transfer | unit | `flutter test test/features/expenses/transaction_form_controller_test.dart` | ❌ Wave 0 |
| EXP-04 | FxTransferFormController validates dual amounts + fxRate | unit | `flutter test test/features/expenses/fx_transfer_form_controller_test.dart` | ❌ Wave 0 |
| EXP-10 | uploadAttachment calls correct multipart endpoint | unit (mock Dio) | `flutter test test/features/expenses/expenses_repository_test.dart` | ❌ Wave 0 (extend existing test) |
| EXP-12 | Calculator modal result callback passes correct double | widget | `flutter test test/features/expenses/calculator_modal_test.dart` | ❌ Wave 0 |

### Sampling Rate

- **Per task commit:** `flutter test test/features/expenses/`
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green before `/gsd:verify-work`

### Wave 0 Gaps

- [ ] `test/features/expenses/transaction_form_controller_test.dart` — EXP-03
- [ ] `test/features/expenses/fx_transfer_form_controller_test.dart` — EXP-04
- [ ] `test/features/expenses/calculator_modal_test.dart` — EXP-12
- [ ] Extend `test/features/expenses/expenses_repository_test.dart` for attachment upload — EXP-10

---

## Security Domain

> `security_enforcement` not explicitly disabled — included.

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | Auth handled by existing Dio interceptors |
| V3 Session Management | no | Tokens managed by auth_controller |
| V4 Access Control | no | Backend enforces wallet ownership |
| V5 Input Validation | yes | Validate amount > 0, type not null, walletId not empty before API call |
| V6 Cryptography | no | No crypto in this phase |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Negative/zero amount submission | Tampering | Client-side: validate `amount > 0`; backend validates too |
| Path traversal in file upload filename | Tampering | Use `XFile.name` / `PlatformFile.name` (sanitized by platform picker); do not allow user to type a filename |
| Attachment URL open — open redirect | Information Disclosure | Only open `attachmentUrl` from backend response, never from user-typed input |
| FX rate = 0 submission | Tampering | Validate `fxRate > 0` in FxTransferFormController before submit |

---

## Sources

### Primary (HIGH confidence)

- Codebase — `expenses_repository.dart`, `wallet_list_controller.dart`, `wallet_form_controller.dart`, `expenses_models.dart`, `app_router.dart` — verified all patterns directly [VERIFIED: codebase]
- `pubspec.yaml` — package versions verified [VERIFIED: codebase]

### Secondary (MEDIUM confidence)

- Dio `FormData` + `MultipartFile` API — standard Dio 5.x pattern; same package already used for other uploads in the codebase [VERIFIED: codebase usage pattern]
- GoRouter nested shell branch route pattern — verified from existing `expenses/wallets` routes in `app_router.dart` [VERIFIED: codebase]

### Tertiary (LOW confidence — tagged [ASSUMED] above)

- `image_picker` `XFile.path` behavior on iOS temp storage (A2)
- Calculator chained-operation semantics (A1)
- Backend attachment endpoint response shape (A3)

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all packages verified in pubspec.yaml
- Architecture: HIGH — direct pattern reuse from Phase 81 codebase
- Pitfalls: HIGH — verified from existing controller + router code
- Calculator implementation: MEDIUM — pure Flutter StatefulWidget, standard pattern, no external verification needed

**Research date:** 2026-06-20
**Valid until:** 2026-07-20 (stable stack, low churn)
