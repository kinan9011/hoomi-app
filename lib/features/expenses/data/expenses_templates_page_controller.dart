// Templates page controller — Vue-parity state, mutations, filters, validation.
//
// Owns one immutable page-state object that the [TemplatesScreen] watches via
// Riverpod. The controller drives:
//  * load/refresh of templates plus the related lookup data (accounts,
//    categories, tags, tag groups, import rules),
//  * mutations (create / update / delete / duplicate / setTags) exposed as
//    `bool` returns so the form sheet can dismiss only on success,
//  * JSON import/export and import-rule / tag-preset mutations,
//  * pure computed accessors used by the screen (`filtered`, `stats`, …).
//
// Failed mutations deliberately keep the last-submitted [TemplateForm] in
// [TemplatesPageState.activeForm] and surface the error via
// [TemplatesPageState.mutationError] so the existing `ref.listenManual`
// snackbar pattern can show it without losing the user's input.

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../expenses/data/expenses_repository.dart';
import '../../expenses/models/expenses_models.dart';
import '../models/expenses_money.dart';

// Wire values used by the backend's `templateType` field. Kept as named
// constants so the import parser and the form serializer stay in lock-step.
const String _templateTypeScheduled = 'scheduled';
const String _templateTypeNormal = 'normal';

// JSON wire value for each ScheduleType variant. The `@JsonValue` annotation
// on [ScheduleType] exposes the same mapping, but adding a `wireValue`
// extension to `expenses_models.dart` is out of scope for this task — so a
// private switch keeps the import parser honest (notably `every-n-days`).
String _scheduleTypeWire(ScheduleType s) {
  switch (s) {
    case ScheduleType.daily:
      return 'daily';
    case ScheduleType.weekly:
      return 'weekly';
    case ScheduleType.monthly:
      return 'monthly';
    case ScheduleType.yearly:
      return 'yearly';
    case ScheduleType.everyNdays:
      return 'every-n-days';
  }
}

// ─── Money units ──────────────────────────────────────────────────────────────
//
// The backend stores template `amount` / `relatedAccountAmount` as int64
// minor units (cents) serialised as strings (`json:"amount,string"`), exactly
// like transactions. The form edits major units ("12.50"); convert at the
// wire boundary. Sending "12.50" verbatim is rejected by the backend and
// sending "12" stores 0.12.

/// "12.5" → "1250". Blank / unparseable input → "0".
String templateAmountToMinor(String major) {
  final parsed = parseExpensesAmount(major);
  return parsed == null ? '0' : expensesMajorToMinor(parsed);
}

/// "1250" → "12.5"; "1200" → "12"; "0" / blank → "".
String templateAmountFromMinor(String minor) {
  final cents = int.tryParse(minor.trim());
  if (cents == null || cents == 0) return '';
  final major = cents / 100;
  return major == major.truncateToDouble()
      ? major.toInt().toString()
      : major.toStringAsFixed(2);
}

/// Display value (major units) of a template's wire amount.
double templateAmountMajor(String minor) => (int.tryParse(minor) ?? 0) / 100;

int? _intOrNull(Object? v) =>
    v is num ? v.toInt() : (v is String ? int.tryParse(v.trim()) : null);

String? _stringOrNull(Object? v) =>
    v == null ? null : (v is String ? v : v.toString());

// ─── Enums ────────────────────────────────────────────────────────────────────

enum TemplatesPageTab { normal, scheduled }

enum TemplatesFilter {
  none,
  modifyBalance,
  income,
  expense,
  transferOut,
  transferIn,
}

enum TemplatesSort { name, amount, transactionType, nextRun }

enum TemplatesSortDir { asc, desc }

/// Result of a JSON import attempt.
class TemplatesImportResult {
  const TemplatesImportResult({
    required this.imported,
    required this.failed,
    this.error,
  });

  final int imported;
  final int failed;
  final String? error;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'imported': imported,
    'failed': failed,
    if (error != null) 'error': error,
  };
}

/// Aggregated counts for the page header.
class TemplatesPageStats {
  const TemplatesPageStats({
    required this.total,
    required this.normalCount,
    required this.scheduledCount,
    required this.pausedCount,
    required this.autoExecuteCount,
  });

  final int total;
  final int normalCount;
  final int scheduledCount;
  final int pausedCount;
  final int autoExecuteCount;
}

// ─── Form model ───────────────────────────────────────────────────────────────

/// Immutable form payload used by the create/update sheet. Survives a failed
/// server mutation so the form can be re-hydrated from `state.activeForm`.
class TemplateForm {
  const TemplateForm({
    required this.name,
    required this.transactionType,
    required this.amount,
    this.accountId,
    this.categoryId,
    this.relatedAccountId,
    this.relatedAccountAmount = '0',
    this.comment = '',
    required this.scheduleType,
    required this.scheduleInterval,
    required this.scheduleNextTime,
    this.autoExecute = false,
    this.isActive = true,
    this.tagIds = const <String>[],
    this.scheduleDaysOfWeek = '',
    this.scheduleDayOfMonth,
    this.scheduleMonthAnchor,
    this.scheduleDayAnchor,
    this.scheduleTimezone = '',
    this.scheduleStartDate = 0,
    this.scheduleEndDate = 0,
    this.scheduleOccurrenceCount,
    this.templateType = _templateTypeScheduled,
  });

  final String name;
  final TransactionType transactionType;
  final String amount;
  final String? accountId;
  final String? categoryId;
  final String? relatedAccountId;
  final String relatedAccountAmount;
  final String comment;
  final ScheduleType scheduleType;
  final int scheduleInterval;
  final String scheduleNextTime;
  final bool autoExecute;
  final bool isActive;
  final List<String> tagIds;
  final String scheduleDaysOfWeek;
  final int? scheduleDayOfMonth;
  final int? scheduleMonthAnchor;
  final int? scheduleDayAnchor;
  final String scheduleTimezone;
  final int scheduleStartDate;
  final int scheduleEndDate;
  final int? scheduleOccurrenceCount;
  final String templateType;

  TemplateForm copyWith({
    String? name,
    TransactionType? transactionType,
    String? amount,
    String? accountId,
    bool clearAccountId = false,
    String? categoryId,
    bool clearCategoryId = false,
    String? relatedAccountId,
    bool clearRelatedAccountId = false,
    String? relatedAccountAmount,
    String? comment,
    ScheduleType? scheduleType,
    int? scheduleInterval,
    String? scheduleNextTime,
    bool? autoExecute,
    bool? isActive,
    List<String>? tagIds,
    String? scheduleDaysOfWeek,
    int? scheduleDayOfMonth,
    bool clearScheduleDayOfMonth = false,
    int? scheduleMonthAnchor,
    bool clearScheduleMonthAnchor = false,
    int? scheduleDayAnchor,
    bool clearScheduleDayAnchor = false,
    String? scheduleTimezone,
    int? scheduleStartDate,
    int? scheduleEndDate,
    int? scheduleOccurrenceCount,
    bool clearScheduleOccurrenceCount = false,
    String? templateType,
  }) {
    return TemplateForm(
      name: name ?? this.name,
      transactionType: transactionType ?? this.transactionType,
      amount: amount ?? this.amount,
      accountId: clearAccountId ? null : (accountId ?? this.accountId),
      categoryId: clearCategoryId ? null : (categoryId ?? this.categoryId),
      relatedAccountId: clearRelatedAccountId
          ? null
          : (relatedAccountId ?? this.relatedAccountId),
      relatedAccountAmount: relatedAccountAmount ?? this.relatedAccountAmount,
      comment: comment ?? this.comment,
      scheduleType: scheduleType ?? this.scheduleType,
      scheduleInterval: scheduleInterval ?? this.scheduleInterval,
      scheduleNextTime: scheduleNextTime ?? this.scheduleNextTime,
      autoExecute: autoExecute ?? this.autoExecute,
      isActive: isActive ?? this.isActive,
      tagIds: tagIds ?? this.tagIds,
      scheduleDaysOfWeek: scheduleDaysOfWeek ?? this.scheduleDaysOfWeek,
      scheduleDayOfMonth: clearScheduleDayOfMonth
          ? null
          : (scheduleDayOfMonth ?? this.scheduleDayOfMonth),
      scheduleMonthAnchor: clearScheduleMonthAnchor
          ? null
          : (scheduleMonthAnchor ?? this.scheduleMonthAnchor),
      scheduleDayAnchor: clearScheduleDayAnchor
          ? null
          : (scheduleDayAnchor ?? this.scheduleDayAnchor),
      scheduleTimezone: scheduleTimezone ?? this.scheduleTimezone,
      scheduleStartDate: scheduleStartDate ?? this.scheduleStartDate,
      scheduleEndDate: scheduleEndDate ?? this.scheduleEndDate,
      scheduleOccurrenceCount: clearScheduleOccurrenceCount
          ? null
          : (scheduleOccurrenceCount ?? this.scheduleOccurrenceCount),
      templateType: templateType ?? this.templateType,
    );
  }

  /// Build the [TemplateCreate] body. When [isScheduled] is false the schedule
  /// fields are flattened to safe zero values so the backend stores the row as
  /// a one-off template. [amount] / [relatedAccountAmount] are major units in
  /// the form and minor units (cents) on the wire.
  TemplateCreate toCreateBody({required bool isScheduled}) {
    final type = isScheduled ? _templateTypeScheduled : _templateTypeNormal;
    return TemplateCreate(
      name: name.trim(),
      templateType: type,
      transactionType: transactionType,
      accountId: accountId,
      categoryId: categoryId,
      amount: templateAmountToMinor(amount),
      relatedAccountId: relatedAccountId,
      relatedAccountAmount: templateAmountToMinor(relatedAccountAmount),
      comment: comment.trim(),
      scheduleType: isScheduled ? scheduleType : ScheduleType.daily,
      scheduleInterval: isScheduled ? scheduleInterval : 0,
      scheduleNextTime: isScheduled ? scheduleNextTime : '0',
      autoExecute: autoExecute,
      isActive: isActive,
      scheduleDaysOfWeek: scheduleDaysOfWeek,
      scheduleDayOfMonth: scheduleDayOfMonth,
      scheduleMonthAnchor: scheduleMonthAnchor,
      scheduleDayAnchor: scheduleDayAnchor,
      scheduleTimezone: scheduleTimezone,
      scheduleStartDate: scheduleStartDate,
      scheduleEndDate: scheduleEndDate,
      scheduleOccurrenceCount: scheduleOccurrenceCount,
    );
  }

  /// Build the [TemplateUpdate] body. Same flattening rules as [toCreateBody].
  TemplateUpdate toUpdateBody({required bool isScheduled}) {
    return TemplateUpdate(
      name: name.trim(),
      transactionType: transactionType,
      accountId: accountId,
      categoryId: categoryId,
      amount: templateAmountToMinor(amount),
      relatedAccountId: relatedAccountId,
      relatedAccountAmount: templateAmountToMinor(relatedAccountAmount),
      comment: comment.trim(),
      scheduleType: isScheduled ? scheduleType : ScheduleType.daily,
      scheduleInterval: isScheduled ? scheduleInterval : 0,
      scheduleNextTime: isScheduled ? scheduleNextTime : '0',
      autoExecute: autoExecute,
      isActive: isActive,
      scheduleDaysOfWeek: scheduleDaysOfWeek,
      scheduleDayOfMonth: scheduleDayOfMonth,
      scheduleMonthAnchor: scheduleMonthAnchor,
      scheduleDayAnchor: scheduleDayAnchor,
      scheduleTimezone: scheduleTimezone,
      scheduleStartDate: scheduleStartDate,
      scheduleEndDate: scheduleEndDate,
      scheduleOccurrenceCount: scheduleOccurrenceCount,
    );
  }
}

/// Validate the form. Returns a set of error codes, or `null` when valid.
/// Recognised codes:
///   `name`, `amountMissing`, `amountNumeric`, `amountNegative`,
///   `transferDest`, `transferSameAccount`,
///   `scheduleInterval`, `scheduleNext`, `scheduleAccount`,
///   `scheduleDayOfMonth`, `scheduleEndBeforeStart`, `scheduleOccurrences`.
Set<String>? validateTemplateForm(
  TemplateForm form, {
  bool isScheduled = true,
}) {
  final errors = <String>{};

  if (form.name.trim().isEmpty) {
    errors.add('name');
  }

  final amount = form.amount.trim();
  if (amount.isEmpty) {
    errors.add('amountMissing');
  } else {
    final parsed = parseExpensesAmount(amount);
    if (parsed == null) {
      errors.add('amountNumeric');
    } else if (parsed < 0) {
      errors.add('amountNegative');
    }
  }

  if (form.transactionType == TransactionType.transfer) {
    if (form.relatedAccountId == null || form.relatedAccountId!.isEmpty) {
      errors.add('transferDest');
    } else if (form.accountId != null &&
        form.accountId == form.relatedAccountId) {
      errors.add('transferSameAccount');
    }
  }

  if (isScheduled) {
    // interval 0 makes the backend's no-backfill advance loop spin forever.
    if (form.scheduleInterval <= 0) {
      errors.add('scheduleInterval');
    }
    if (form.scheduleNextTime.trim().isEmpty || form.scheduleNextTime == '0') {
      errors.add('scheduleNext');
    }
    // The scheduler cannot post a template without an account
    // (`PostTemplate`: "has no account_id").
    if (form.accountId == null || form.accountId!.isEmpty) {
      errors.add('scheduleAccount');
    }
    final dom = form.scheduleDayOfMonth;
    if (dom != null && (dom < 1 || dom > 31)) {
      errors.add('scheduleDayOfMonth');
    }
    if (form.scheduleStartDate > 0 &&
        form.scheduleEndDate > 0 &&
        form.scheduleEndDate < form.scheduleStartDate) {
      errors.add('scheduleEndBeforeStart');
    }
    final occ = form.scheduleOccurrenceCount;
    if (occ != null && occ < 1) {
      errors.add('scheduleOccurrences');
    }
  }

  return errors.isEmpty ? null : errors;
}

// ─── State ────────────────────────────────────────────────────────────────────

class TemplatesPageState {
  const TemplatesPageState({
    required this.tab,
    required this.query,
    required this.filter,
    required this.sort,
    required this.sortDir,
    required this.primaryAccountId,
    required this.templates,
    required this.accounts,
    required this.categories,
    required this.tags,
    required this.tagGroups,
    required this.importRules,
    required this.loading,
    required this.mutationInFlight,
    required this.presetInFlight,
    this.activeForm,
    this.error,
    this.mutationError,
    this.importResult,
  });

  const TemplatesPageState.initial()
    : tab = TemplatesPageTab.normal,
      query = '',
      filter = TemplatesFilter.none,
      sort = TemplatesSort.name,
      sortDir = TemplatesSortDir.asc,
      primaryAccountId = null,
      templates = const <TemplateOut>[],
      accounts = const <AccountOut>[],
      categories = const <CategoryOut>[],
      tags = const <TagOut>[],
      tagGroups = const <TagGroupOut>[],
      importRules = const <ImportRuleOut>[],
      loading = false,
      mutationInFlight = false,
      presetInFlight = false,
      activeForm = null,
      error = null,
      mutationError = null,
      importResult = null;

  final TemplatesPageTab tab;
  final String query;
  final TemplatesFilter filter;
  final TemplatesSort sort;
  final TemplatesSortDir sortDir;
  final String? primaryAccountId;
  final List<TemplateOut> templates;
  final List<AccountOut> accounts;
  final List<CategoryOut> categories;
  final List<TagOut> tags;
  final List<TagGroupOut> tagGroups;
  final List<ImportRuleOut> importRules;
  final bool loading;
  final bool mutationInFlight;
  final bool presetInFlight;
  final TemplateForm? activeForm;

  /// Initial-load failure — surfaced in the screen ErrorView.
  final Object? error;

  /// Mutation failure — surfaced via the snackbar pattern.
  final Object? mutationError;

  /// Most recent JSON import summary (null when none attempted).
  final TemplatesImportResult? importResult;

  TemplatesPageState copyWith({
    TemplatesPageTab? tab,
    String? query,
    TemplatesFilter? filter,
    TemplatesSort? sort,
    TemplatesSortDir? sortDir,
    String? primaryAccountId,
    bool clearPrimaryAccountId = false,
    List<TemplateOut>? templates,
    List<AccountOut>? accounts,
    List<CategoryOut>? categories,
    List<TagOut>? tags,
    List<TagGroupOut>? tagGroups,
    List<ImportRuleOut>? importRules,
    bool? loading,
    bool? mutationInFlight,
    bool? presetInFlight,
    TemplateForm? activeForm,
    bool clearActiveForm = false,
    Object? error,
    bool clearError = false,
    Object? mutationError,
    bool clearMutationError = false,
    TemplatesImportResult? importResult,
    bool clearImportResult = false,
  }) {
    return TemplatesPageState(
      tab: tab ?? this.tab,
      query: query ?? this.query,
      filter: filter ?? this.filter,
      sort: sort ?? this.sort,
      sortDir: sortDir ?? this.sortDir,
      primaryAccountId: clearPrimaryAccountId
          ? null
          : (primaryAccountId ?? this.primaryAccountId),
      templates: templates ?? this.templates,
      accounts: accounts ?? this.accounts,
      categories: categories ?? this.categories,
      tags: tags ?? this.tags,
      tagGroups: tagGroups ?? this.tagGroups,
      importRules: importRules ?? this.importRules,
      loading: loading ?? this.loading,
      mutationInFlight: mutationInFlight ?? this.mutationInFlight,
      presetInFlight: presetInFlight ?? this.presetInFlight,
      activeForm: clearActiveForm ? null : (activeForm ?? this.activeForm),
      error: clearError ? null : (error ?? this.error),
      mutationError: clearMutationError
          ? null
          : (mutationError ?? this.mutationError),
      importResult: clearImportResult
          ? null
          : (importResult ?? this.importResult),
    );
  }

  // ─── Derived selectors ─────────────────────────────────────────────────────

  /// Map a template to the tab it belongs to.
  TemplatesPageTab classify(TemplateOut t) {
    return t.templateType == _templateTypeNormal
        ? TemplatesPageTab.normal
        : TemplatesPageTab.scheduled;
  }

  List<TemplateOut> templatesByTab(
    List<TemplateOut> input,
    TemplatesPageTab target,
  ) {
    return input.where((t) => classify(t) == target).toList(growable: false);
  }

  /// Filter + sort the supplied [input] by current query/filter/sort state.
  /// [accounts] and [categories] are passed in by the caller (state holds them,
  /// but the pure helper is easier to test without going through the controller).
  List<TemplateOut> filtered(
    List<TemplateOut> input, {
    String? query,
    TemplatesFilter? filter,
    TemplatesSort? sort,
    TemplatesSortDir? sortDir,
    String? primaryAccountId,
    List<AccountOut> accounts = const <AccountOut>[],
    List<CategoryOut> categories = const <CategoryOut>[],
  }) {
    final q = (query ?? this.query).trim().toLowerCase();
    final f = filter ?? this.filter;
    final s = sort ?? this.sort;
    final d = sortDir ?? this.sortDir;
    final primary = primaryAccountId ?? this.primaryAccountId;

    Iterable<TemplateOut> view = input;

    if (q.isNotEmpty) {
      final accountNames = {
        for (final a in accounts) a.id: a.name.toLowerCase(),
      };
      final categoryNames = {
        for (final c in categories) c.id: c.name.toLowerCase(),
      };
      view = view.where((t) {
        if (t.name.toLowerCase().contains(q)) return true;
        if (t.comment.toLowerCase().contains(q)) return true;
        if (t.transactionType.wireValue.toLowerCase().contains(q)) return true;
        if (t.accountId != null &&
            (accountNames[t.accountId!] ?? '').contains(q)) {
          return true;
        }
        if (t.relatedAccountId != null &&
            (accountNames[t.relatedAccountId!] ?? '').contains(q)) {
          return true;
        }
        if (t.categoryId != null &&
            (categoryNames[t.categoryId!] ?? '').contains(q)) {
          return true;
        }
        return false;
      });
    }

    switch (f) {
      case TemplatesFilter.none:
        break;
      case TemplatesFilter.modifyBalance:
        view = view.where(
          (t) => t.transactionType == TransactionType.modifyBalance,
        );
      case TemplatesFilter.income:
        view = view.where((t) => t.transactionType == TransactionType.income);
      case TemplatesFilter.expense:
        view = view.where((t) => t.transactionType == TransactionType.expense);
      case TemplatesFilter.transferOut:
        view = view.where(
          (t) =>
              t.transactionType == TransactionType.transfer &&
              primary != null &&
              t.accountId == primary &&
              t.relatedAccountId != null &&
              t.relatedAccountId != primary,
        );
      case TemplatesFilter.transferIn:
        view = view.where(
          (t) =>
              t.transactionType == TransactionType.transfer &&
              primary != null &&
              t.relatedAccountId == primary &&
              t.accountId != null &&
              t.accountId != primary,
        );
    }

    final list = view.toList(growable: false);
    // Dart's List.sort is not stable; tag entries with their original index so
    // equal keys keep insertion order.
    final indexed = list.asMap().entries.toList();
    indexed.sort((a, b) {
      final cmp = _compare(a.value, b.value, s, d);
      return cmp != 0 ? cmp : a.key.compareTo(b.key);
    });
    return indexed.map((e) => e.value).toList(growable: false);
  }

  TemplatesPageStats stats(List<TemplateOut> input) {
    var normal = 0;
    var scheduled = 0;
    var paused = 0;
    var auto = 0;
    for (final t in input) {
      if (classify(t) == TemplatesPageTab.normal) {
        normal++;
      } else {
        scheduled++;
      }
      if (!t.isActive) paused++;
      if (t.autoExecute) auto++;
    }
    return TemplatesPageStats(
      total: input.length,
      normalCount: normal,
      scheduledCount: scheduled,
      pausedCount: paused,
      autoExecuteCount: auto,
    );
  }

  static int _compare(
    TemplateOut a,
    TemplateOut b,
    TemplatesSort sort,
    TemplatesSortDir dir,
  ) {
    final cmp = switch (sort) {
      TemplatesSort.name => a.name.toLowerCase().compareTo(
        b.name.toLowerCase(),
      ),
      TemplatesSort.amount => (num.tryParse(a.amount) ?? 0).compareTo(
        num.tryParse(b.amount) ?? 0,
      ),
      TemplatesSort.transactionType => a.transactionType.wireValue.compareTo(
        b.transactionType.wireValue,
      ),
      TemplatesSort.nextRun =>
        (int.tryParse(a.scheduleNextTime) ?? 0).compareTo(
          int.tryParse(b.scheduleNextTime) ?? 0,
        ),
    };
    return dir == TemplatesSortDir.asc ? cmp : -cmp;
  }
}

// ─── Controller ───────────────────────────────────────────────────────────────

// autoDispose: templates, accounts and categories are group-scoped and must not
// leak across a collection switch. The templates screen (and the routed form
// screen) keep it alive while open and call `load()`.
final templatesPageControllerProvider =
    StateNotifierProvider.autoDispose<
      TemplatesPageController,
      TemplatesPageState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return TemplatesPageController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      );
    });

class TemplatesPageController extends StateNotifier<TemplatesPageState> {
  TemplatesPageController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const TemplatesPageState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  // ─── Filters / sort / tab ───────────────────────────────────────────────────

  void setQuery(String value) {
    state = state.copyWith(query: value);
  }

  void setFilter(TemplatesFilter filter, {String? primaryAccountId}) {
    state = state.copyWith(
      filter: filter,
      primaryAccountId: filter == TemplatesFilter.none
          ? null
          : (primaryAccountId ?? state.primaryAccountId),
      clearPrimaryAccountId: filter == TemplatesFilter.none,
    );
  }

  void setSort(TemplatesSort sort, {TemplatesSortDir? dir}) {
    state = state.copyWith(sort: sort, sortDir: dir ?? state.sortDir);
  }

  void setTab(TemplatesPageTab tab) {
    state = state.copyWith(tab: tab);
  }

  void clearFilters() {
    state = state.copyWith(
      query: '',
      filter: TemplatesFilter.none,
      sort: TemplatesSort.name,
      sortDir: TemplatesSortDir.asc,
      clearPrimaryAccountId: true,
    );
  }

  // ─── Loading ──────────────────────────────────────────────────────────────

  Future<void> load() async {
    if (state.loading) return;
    state = state.copyWith(loading: true, clearError: true);
    try {
      final results = await Future.wait([
        _repository.fetchTemplates(cancelToken: _cancelToken),
        _repository.fetchAccounts(cancelToken: _cancelToken),
        _repository.fetchCategories(cancelToken: _cancelToken),
        _repository.fetchTagGroups(cancelToken: _cancelToken),
        _repository.fetchTags(cancelToken: _cancelToken),
        _repository.fetchImportRules(cancelToken: _cancelToken),
      ]);
      if (!mounted) return;
      state = state.copyWith(
        loading: false,
        templates: results[0].cast<TemplateOut>(),
        accounts: results[1].cast<AccountOut>(),
        categories: results[2].cast<CategoryOut>(),
        tagGroups: results[3].cast<TagGroupOut>(),
        tags: results[4].cast<TagOut>(),
        importRules: results[5].cast<ImportRuleOut>(),
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[TemplatesPageController] load failed');
      state = state.copyWith(loading: false, error: e);
    } catch (e) {
      if (!mounted) return;
      printError(e, null, '[TemplatesPageController] load failed');
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<void> refresh() => load();

  // ─── Mutations ─────────────────────────────────────────────────────────────

  /// Returns `true` on success so the form sheet can dismiss.
  Future<bool> create(TemplateForm form, {bool isScheduled = true}) async {
    state = state.copyWith(
      mutationInFlight: true,
      activeForm: form,
      clearMutationError: true,
    );
    try {
      await _repository.createTemplate(
        form.toCreateBody(isScheduled: isScheduled),
        cancelToken: _cancelToken,
      );
      // The mutation succeeded; a failed refresh must not report failure
      // (the user would retry and create a duplicate).
      await _reloadTemplatesSafely();
      if (!mounted) return false;
      // Show the tab the new template landed in.
      state = state.copyWith(
        mutationInFlight: false,
        clearActiveForm: true,
        tab: isScheduled ? TemplatesPageTab.scheduled : TemplatesPageTab.normal,
      );
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      if (!mounted) return false;
      printError(e, null, '[TemplatesPageController] create failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
      return false;
    } catch (e) {
      if (!mounted) return false;
      printError(e, null, '[TemplatesPageController] create failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
      return false;
    }
  }

  Future<bool> update(
    String id,
    TemplateForm form, {
    bool isScheduled = true,
  }) async {
    state = state.copyWith(
      mutationInFlight: true,
      activeForm: form,
      clearMutationError: true,
    );
    try {
      await _repository.updateTemplate(
        id,
        form.toUpdateBody(isScheduled: isScheduled),
        cancelToken: _cancelToken,
      );
      // The mutation succeeded; a failed refresh must not report failure
      // (the user would retry and create a duplicate).
      await _reloadTemplatesSafely();
      if (!mounted) return false;
      state = state.copyWith(mutationInFlight: false, clearActiveForm: true);
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      if (!mounted) return false;
      printError(e, null, '[TemplatesPageController] update failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
      return false;
    } catch (e) {
      if (!mounted) return false;
      printError(e, null, '[TemplatesPageController] update failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
      return false;
    }
  }

  /// Returns `true` when the template was deleted.
  Future<bool> delete(String id) async {
    state = state.copyWith(mutationInFlight: true, clearMutationError: true);
    try {
      await _repository.deleteTemplate(id, cancelToken: _cancelToken);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      if (!mounted) return false;
      printError(e, null, '[TemplatesPageController] delete failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
      return false;
    } catch (e) {
      if (!mounted) return false;
      printError(e, null, '[TemplatesPageController] delete failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
      return false;
    }
    // Deleted server-side: drop it locally right away, then best-effort
    // refresh (a refresh failure must not report the delete as failed).
    if (!mounted) return true;
    state = state.copyWith(
      mutationInFlight: false,
      templates: state.templates
          .where((t) => t.id != id)
          .toList(growable: false),
    );
    await _reloadTemplatesSafely();
    return true;
  }

  /// Pause / resume a template (`isActive`). Partial update: every other
  /// field is null and therefore left untouched by the backend.
  Future<bool> setActive(String id, bool isActive) async {
    state = state.copyWith(mutationInFlight: true, clearMutationError: true);
    try {
      final updated = await _repository.updateTemplate(
        id,
        TemplateUpdate(isActive: isActive),
        cancelToken: _cancelToken,
      );
      if (!mounted) return false;
      state = state.copyWith(
        mutationInFlight: false,
        templates: state.templates
            .map((t) => t.id == id ? updated.copyWith(tagIds: t.tagIds) : t)
            .toList(growable: false),
      );
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      if (!mounted) return false;
      printError(e, null, '[TemplatesPageController] setActive failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
      return false;
    } catch (e) {
      if (!mounted) return false;
      printError(e, null, '[TemplatesPageController] setActive failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
      return false;
    }
  }

  /// Client-side duplicate: fetch the original, post a new template with a
  /// copy name (localised by the caller via [nameBuilder]) and identical
  /// fields. Returns the new [TemplateOut] on success, `null` on failure
  /// (mutationError is set).
  Future<TemplateOut?> duplicate(
    String id, {
    String Function(String name)? nameBuilder,
  }) async {
    state = state.copyWith(mutationInFlight: true, clearMutationError: true);
    try {
      final original = await _repository.fetchTemplate(
        id,
        cancelToken: _cancelToken,
      );
      if (!mounted) return null;
      final body = TemplateCreate(
        name: nameBuilder?.call(original.name) ?? '${original.name} (copy)',
        templateType: original.templateType.isEmpty
            ? _templateTypeScheduled
            : original.templateType,
        transactionType: original.transactionType,
        accountId: original.accountId,
        categoryId: original.categoryId,
        amount: original.amount,
        relatedAccountId: original.relatedAccountId,
        relatedAccountAmount: original.relatedAccountAmount,
        comment: original.comment,
        scheduleType: original.scheduleType,
        scheduleInterval: original.scheduleInterval,
        scheduleNextTime: original.scheduleNextTime,
        autoExecute: original.autoExecute,
        isActive: original.isActive,
        scheduleDaysOfWeek: original.scheduleDaysOfWeek,
        scheduleDayOfMonth: original.scheduleDayOfMonth == 0
            ? null
            : original.scheduleDayOfMonth,
        scheduleMonthAnchor: original.scheduleMonthAnchor == 0
            ? null
            : original.scheduleMonthAnchor,
        scheduleDayAnchor: original.scheduleDayAnchor == 0
            ? null
            : original.scheduleDayAnchor,
        scheduleTimezone: original.scheduleTimezone,
        scheduleStartDate: original.scheduleStartDate,
        scheduleEndDate: original.scheduleEndDate,
        scheduleOccurrenceCount: original.scheduleOccurrenceCount == 0
            ? null
            : original.scheduleOccurrenceCount,
      );
      final created = await _repository.createTemplate(
        body,
        cancelToken: _cancelToken,
      );
      // Carry the tags over too — a duplicate without tags is surprising.
      if (original.tagIds.isNotEmpty) {
        try {
          await _repository.setTemplateTags(
            created.id,
            AssignTagsRequest(tagIds: original.tagIds),
            cancelToken: _cancelToken,
          );
        } catch (e) {
          printError(e, null, '[TemplatesPageController] duplicate tags');
        }
      }
      await _reloadTemplatesSafely();
      if (!mounted) return null;
      state = state.copyWith(mutationInFlight: false);
      return created;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return null;
      if (!mounted) return null;
      printError(e, null, '[TemplatesPageController] duplicate failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
      return null;
    } catch (e) {
      if (!mounted) return null;
      printError(e, null, '[TemplatesPageController] duplicate failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
      return null;
    }
  }

  Future<bool> setTags(String id, List<String> tagIds) async {
    state = state.copyWith(mutationInFlight: true, clearMutationError: true);
    try {
      await _repository.setTemplateTags(
        id,
        AssignTagsRequest(tagIds: tagIds),
        cancelToken: _cancelToken,
      );
      // Refresh the template so its `tagIds` reflects the new state.
      final updated = await _repository.fetchTemplate(
        id,
        cancelToken: _cancelToken,
      );
      if (!mounted) return false;
      final next = state.templates
          .map((t) => t.id == id ? updated : t)
          .toList(growable: false);
      state = state.copyWith(mutationInFlight: false, templates: next);
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      if (!mounted) return false;
      printError(e, null, '[TemplatesPageController] setTags failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
      return false;
    } catch (e) {
      if (!mounted) return false;
      printError(e, null, '[TemplatesPageController] setTags failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
      return false;
    }
  }

  Future<void> _reloadTemplatesSafely() async {
    try {
      await _reloadTemplates();
    } catch (e) {
      printError(e, null, '[TemplatesPageController] reload failed');
    }
  }

  Future<void> _reloadTemplates() async {
    final tpls = await _repository.fetchTemplates(cancelToken: _cancelToken);
    if (!mounted) return;
    state = state.copyWith(templates: tpls);
  }

  // ─── JSON import / export ──────────────────────────────────────────────────

  /// Parse [json], create each entry via [createTemplate], and refresh the
  /// template list. The summary is stashed on [TemplatesPageState.importResult]
  /// so the screen can surface imported/failed counts.
  Future<TemplatesImportResult> importFromJson(String json) async {
    dynamic decoded;
    try {
      decoded = jsonDecode(json);
    } catch (e) {
      // The import dialog reports this; no mutationError so the screen does
      // not show a second, generic snackbar.
      final result = TemplatesImportResult(
        imported: 0,
        failed: 1,
        error: e.toString(),
      );
      state = state.copyWith(importResult: result);
      return result;
    }
    if (decoded is! List) {
      final result = TemplatesImportResult(
        imported: 0,
        failed: 1,
        error: 'Expected JSON array',
      );
      state = state.copyWith(importResult: result);
      return result;
    }
    var imported = 0;
    var failed = 0;
    for (final entry in decoded) {
      if (entry is! Map<String, dynamic>) {
        failed++;
        continue;
      }
      try {
        final body = _templateCreateFromImportJson(entry);
        await _repository.createTemplate(body, cancelToken: _cancelToken);
        imported++;
      } catch (_) {
        failed++;
      }
    }
    await _reloadTemplatesSafely();
    final result = TemplatesImportResult(imported: imported, failed: failed);
    if (!mounted) return result;
    state = state.copyWith(importResult: result);
    return result;
  }

  String exportToJson() {
    final list = state.templates.map((t) => t.toJson()).toList(growable: false);
    return jsonEncode(list);
  }

  TemplateCreate _templateCreateFromImportJson(Map<String, dynamic> json) {
    final name = (json['name'] as String?)?.trim();
    if (name == null || name.isEmpty) {
      throw const FormatException('name required');
    }
    final typeStr = json['transactionType'] as String? ?? 'expense';
    final type = TransactionType.values.firstWhere(
      (t) => t.wireValue == typeStr,
      orElse: () => TransactionType.expense,
    );
    final scheduleStr = json['scheduleType'] as String? ?? 'daily';
    final schedule = ScheduleType.values.firstWhere(
      (s) => _scheduleTypeWire(s) == scheduleStr,
      orElse: () => ScheduleType.daily,
    );
    final templateType =
        _stringOrNull(json['templateType']) == _templateTypeNormal
        ? _templateTypeNormal
        : _templateTypeScheduled;
    final isScheduled = templateType == _templateTypeScheduled;
    final interval = _intOrNull(json['scheduleInterval']) ?? 0;
    final nextTime = _intOrNull(json['scheduleNextTime']) ?? 0;
    // A scheduled row with interval 0 would hang the backend scheduler (its
    // advance loop never moves past "now"), and one without a next run would
    // post immediately — reject both instead of guessing.
    if (isScheduled && (interval <= 0 || nextTime <= 0)) {
      throw const FormatException('scheduled template needs interval + next');
    }
    // Amounts in an export are wire values (minor units) — keep them as-is.
    return TemplateCreate(
      name: name,
      templateType: templateType,
      transactionType: type,
      accountId: _stringOrNull(json['accountId']),
      categoryId: _stringOrNull(json['categoryId']),
      amount: (_intOrNull(json['amount']) ?? 0).toString(),
      relatedAccountId: _stringOrNull(json['relatedAccountId']),
      relatedAccountAmount: (_intOrNull(json['relatedAccountAmount']) ?? 0)
          .toString(),
      comment: _stringOrNull(json['comment']) ?? '',
      scheduleType: isScheduled ? schedule : ScheduleType.daily,
      scheduleInterval: isScheduled ? interval : 0,
      scheduleNextTime: isScheduled ? nextTime.toString() : '0',
      autoExecute: (json['autoExecute'] as bool?) ?? false,
      isActive: (json['isActive'] as bool?) ?? true,
      scheduleDaysOfWeek: _stringOrNull(json['scheduleDaysOfWeek']) ?? '',
      scheduleDayOfMonth: _positiveOrNull(json['scheduleDayOfMonth']),
      scheduleMonthAnchor: _positiveOrNull(json['scheduleMonthAnchor']),
      scheduleDayAnchor: _positiveOrNull(json['scheduleDayAnchor']),
      scheduleTimezone: _stringOrNull(json['scheduleTimezone']) ?? '',
      scheduleStartDate: _intOrNull(json['scheduleStartDate']) ?? 0,
      scheduleEndDate: _intOrNull(json['scheduleEndDate']) ?? 0,
      scheduleOccurrenceCount: _positiveOrNull(json['scheduleOccurrenceCount']),
    );
  }

  static int? _positiveOrNull(Object? v) {
    final n = _intOrNull(v);
    return (n == null || n <= 0) ? null : n;
  }

  // ─── Import-rule mutations ────────────────────────────────────────────────

  Future<void> addRule({
    required String pattern,
    String? categoryId,
    required int priority,
  }) async {
    state = state.copyWith(mutationInFlight: true, clearMutationError: true);
    try {
      await _repository.createImportRule(
        ImportRuleCreate(
          payeePattern: pattern,
          categoryId: categoryId,
          priority: priority,
        ),
        cancelToken: _cancelToken,
      );
      final rules = await _repository.fetchImportRules(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(mutationInFlight: false, importRules: rules);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[TemplatesPageController] addRule failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
    } catch (e) {
      if (!mounted) return;
      printError(e, null, '[TemplatesPageController] addRule failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
    }
  }

  Future<void> deleteRule(String id) async {
    state = state.copyWith(mutationInFlight: true, clearMutationError: true);
    try {
      await _repository.deleteImportRule(id, cancelToken: _cancelToken);
      final rules = await _repository.fetchImportRules(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(mutationInFlight: false, importRules: rules);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[TemplatesPageController] deleteRule failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
    } catch (e) {
      if (!mounted) return;
      printError(e, null, '[TemplatesPageController] deleteRule failed');
      state = state.copyWith(mutationInFlight: false, mutationError: e);
    }
  }

  // ─── Tag presets ──────────────────────────────────────────────────────────

  /// Create the missing tag names in the given group. Returns the number of
  /// tags created. Tag names that already exist in the group are skipped.
  Future<int> createPreset({
    required String groupId,
    required List<String> names,
  }) async {
    state = state.copyWith(presetInFlight: true, clearMutationError: true);
    var created = 0;
    try {
      final existing = await _repository.fetchTags(
        tagGroupId: groupId,
        cancelToken: _cancelToken,
      );
      final existingNames = {for (final t in existing) t.name.toLowerCase()};
      final newTags = <TagOut>[];
      for (final name in names) {
        if (name.trim().isEmpty) continue;
        if (existingNames.contains(name.toLowerCase())) continue;
        final createdTag = await _repository.createTag(
          TagCreate(
            name: name.trim(),
            color: '#9E9E9E',
            displayOrder: newTags.length,
            tagGroupId: groupId,
          ),
          cancelToken: _cancelToken,
        );
        newTags.add(createdTag);
        created++;
      }
      if (!mounted) return created;
      state = state.copyWith(
        presetInFlight: false,
        tags: [...state.tags, ...newTags],
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return created;
      if (!mounted) return created;
      printError(e, null, '[TemplatesPageController] createPreset failed');
      state = state.copyWith(presetInFlight: false, mutationError: e);
    } catch (e) {
      if (!mounted) return created;
      printError(e, null, '[TemplatesPageController] createPreset failed');
      state = state.copyWith(presetInFlight: false, mutationError: e);
    }
    return created;
  }
}
