// Expenses module — Freezed models aligned with Hoomi backend v1.0.0.
// ignore_for_file: invalid_annotation_target

import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/api/api_date.dart';

part 'expenses_models.freezed.dart';
part 'expenses_models.g.dart';

enum AccountStatus {
  @JsonValue('active')
  active,
  @JsonValue('archived')
  archived,
  @JsonValue('closed')
  closed,
}

@freezed
abstract class AccountCreate with _$AccountCreate {
  const factory AccountCreate({
    required String name,
    @JsonKey(name: 'category') @Default('') String category,
    @JsonKey(name: 'accountType') @Default('') String accountType,
    @JsonKey(name: 'parentAccountId') String? parentAccountId,
    @Default('eur') String currency,
    @JsonKey(name: 'icon') @Default('0') String icon,
    @JsonKey(name: 'color') @Default('#9E9E9E') String color,
    @JsonKey(name: 'initialBalance') @Default('0') String initialBalance,
    @JsonKey(name: 'comment') @Default('') String comment,
    @JsonKey(name: 'status') AccountStatus? status,
  }) = _AccountCreate;

  factory AccountCreate.fromJson(Map<String, dynamic> json) =>
      _$AccountCreateFromJson(json);
}

@freezed
abstract class AccountUpdate with _$AccountUpdate {
  const factory AccountUpdate({
    String? name,
    @JsonKey(name: 'category') String? category,
    @JsonKey(name: 'accountType') String? accountType,
    @JsonKey(name: 'parentAccountId') String? parentAccountId,
    @JsonKey(name: 'currency') String? currency,
    @JsonKey(name: 'icon') String? icon,
    @JsonKey(name: 'color') String? color,
    @JsonKey(name: 'comment') String? comment,
    @JsonKey(name: 'hidden') bool? hidden,
    @JsonKey(name: 'displayOrder') int? displayOrder,
    @JsonKey(name: 'status') AccountStatus? status,
  }) = _AccountUpdate;

  factory AccountUpdate.fromJson(Map<String, dynamic> json) =>
      _$AccountUpdateFromJson(json);
}

@freezed
abstract class AccountOut with _$AccountOut {
  const factory AccountOut({
    required String id,
    required String name,
    @JsonKey(name: 'category') @Default('') String category,
    @JsonKey(name: 'accountType') @Default('') String accountType,
    @JsonKey(name: 'parentAccountId') String? parentAccountId,
    @Default('eur') String currency,
    @JsonKey(name: 'balance') @Default('0') String balance,
    @JsonKey(name: 'icon') @Default('0') String icon,
    @JsonKey(name: 'color') @Default('#9E9E9E') String color,
    @JsonKey(name: 'comment') @Default('') String comment,
    @JsonKey(name: 'displayOrder') @Default(0) int displayOrder,
    @JsonKey(name: 'hidden') @Default(false) bool hidden,
    @JsonKey(name: 'deleted') @Default(false) bool deleted,
    @JsonKey(name: 'status')
    @Default(AccountStatus.active)
    AccountStatus status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _AccountOut;

  factory AccountOut.fromJson(Map<String, dynamic> json) =>
      _$AccountOutFromJson(json);
}

extension AccountOutDisplay on AccountOut {
  /// Balance in major units (e.g. dollars). Wire value is Int64String cents.
  /// Returns 0 on parse errors.
  double get displayBalance {
    final n = double.tryParse(balance);
    if (n == null) return 0;
    return n / 100;
  }
}

@freezed
abstract class AccountBalanceOut with _$AccountBalanceOut {
  const factory AccountBalanceOut({
    // ponytail: live-balance endpoint returns only {"balance": "..."}.
    // The caller already knows the id from the URL path, so it's optional.
    @JsonKey(name: 'accountId') @Default('') String accountId,
    @JsonKey(name: 'balance') @Default('0') String balance,
  }) = _AccountBalanceOut;

  factory AccountBalanceOut.fromJson(Map<String, dynamic> json) =>
      _$AccountBalanceOutFromJson(json);
}

extension AccountBalanceOutDisplay on AccountBalanceOut {
  /// Balance in major units (e.g. dollars). Wire value is Int64String cents
  /// (same wire shape as [AccountOut.balance]).
  /// Returns 0 on parse errors.
  double get displayBalance {
    final n = double.tryParse(balance);
    if (n == null) return 0;
    return n / 100;
  }
}

@freezed
abstract class MoveTransactionsRequest with _$MoveTransactionsRequest {
  const factory MoveTransactionsRequest({
    @JsonKey(name: 'targetAccountId') required String targetAccountId,
  }) = _MoveTransactionsRequest;

  factory MoveTransactionsRequest.fromJson(Map<String, dynamic> json) =>
      _$MoveTransactionsRequestFromJson(json);
}

@freezed
abstract class ReconciliationRow with _$ReconciliationRow {
  const factory ReconciliationRow({
    required String id,
    @JsonKey(name: 'transactionTime') @Default('0') String transactionTime,
    @JsonKey(name: 'amount') @Default('0') String amount,
    @JsonKey(name: 'runningBalance') @Default('0') String runningBalance,
    @Default('') String comment,
  }) = _ReconciliationRow;

  factory ReconciliationRow.fromJson(Map<String, dynamic> json) =>
      _$ReconciliationRowFromJson(json);
}

@freezed
abstract class ReconciliationStatement with _$ReconciliationStatement {
  const factory ReconciliationStatement({
    @JsonKey(name: 'accountId') required String accountId,
    @Default(<ReconciliationRow>[]) List<ReconciliationRow> rows,
  }) = _ReconciliationStatement;

  factory ReconciliationStatement.fromJson(Map<String, dynamic> json) =>
      _$ReconciliationStatementFromJson(json);
}

// ─── Category Models (kept; refined in Phase 102) ───────────────────────────

enum TransactionType {
  @JsonValue('income')
  income,
  @JsonValue('expense')
  expense,
  @JsonValue('transfer')
  transfer,
  @JsonValue('modify_balance')
  modifyBalance,
}

enum TransactionStatus {
  @JsonValue('cleared')
  cleared,
  @JsonValue('pending')
  pending,
  @JsonValue('reconciled')
  reconciled,
}

@freezed
abstract class CategoryCreate with _$CategoryCreate {
  const factory CategoryCreate({
    required String name,
    @JsonKey(name: 'parentCategoryId') String? parentId,
    @Default('#F44336') String color,
    @Default('category_outlined') String icon,
    @JsonKey(name: 'categoryType') String? categoryType,
  }) = _CategoryCreate;

  factory CategoryCreate.fromJson(Map<String, dynamic> json) =>
      _$CategoryCreateFromJson(json);
}

@freezed
abstract class CategoryUpdate with _$CategoryUpdate {
  const factory CategoryUpdate({
    String? name,
    @JsonKey(name: 'parentCategoryId') String? parentId,
    String? color,
    String? icon,
    @JsonKey(name: 'categoryType') String? categoryType,
  }) = _CategoryUpdate;

  factory CategoryUpdate.fromJson(Map<String, dynamic> json) =>
      _$CategoryUpdateFromJson(json);
}

@freezed
abstract class CategoryOut with _$CategoryOut {
  const factory CategoryOut({
    required String id,
    required String name,
    @JsonKey(name: 'parentCategoryId') String? parentId,
    @Default('#F44336') String color,
    @Default('category_outlined') String icon,
    @JsonKey(name: 'transactionCount') @Default(0) int transactionCount,
    @JsonKey(name: 'categoryType') String? categoryType,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _CategoryOut;

  factory CategoryOut.fromJson(Map<String, dynamic> json) =>
      _$CategoryOutFromJson(json);
}

// ─── Transaction Models (Phase 102 — backend DTO parity) ───────────────────

@freezed
abstract class TagOut with _$TagOut {
  const factory TagOut({
    required String id,
    required String name,
    @Default('#9E9E9E') String color,
    @Default(0) int displayOrder,
    @Default(false) bool hidden,
    @Default(false) bool deleted,
    @JsonKey(name: 'tagGroupId') String? tagGroupId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _TagOut;

  factory TagOut.fromJson(Map<String, dynamic> json) => _$TagOutFromJson(json);
}

@freezed
abstract class AssignTagsRequest with _$AssignTagsRequest {
  const factory AssignTagsRequest({@Default(<String>[]) List<String> tagIds}) =
      _AssignTagsRequest;

  factory AssignTagsRequest.fromJson(Map<String, dynamic> json) =>
      _$AssignTagsRequestFromJson(json);
}

@freezed
abstract class TagGroupCreate with _$TagGroupCreate {
  const factory TagGroupCreate({
    required String name,
    @JsonKey(name: 'displayOrder') @Default(0) int displayOrder,
  }) = _TagGroupCreate;

  factory TagGroupCreate.fromJson(Map<String, dynamic> json) =>
      _$TagGroupCreateFromJson(json);
}

@freezed
abstract class TagGroupUpdate with _$TagGroupUpdate {
  const factory TagGroupUpdate({
    String? name,
    @JsonKey(name: 'displayOrder') int? displayOrder,
    bool? hidden,
  }) = _TagGroupUpdate;

  factory TagGroupUpdate.fromJson(Map<String, dynamic> json) =>
      _$TagGroupUpdateFromJson(json);
}

@freezed
abstract class TagGroupOut with _$TagGroupOut {
  const factory TagGroupOut({
    required String id,
    required String name,
    @JsonKey(name: 'displayOrder') @Default(0) int displayOrder,
    @JsonKey(name: 'hidden') @Default(false) bool hidden,
    @JsonKey(name: 'deleted') @Default(false) bool deleted,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _TagGroupOut;

  factory TagGroupOut.fromJson(Map<String, dynamic> json) =>
      _$TagGroupOutFromJson(json);
}

@freezed
abstract class TagCreate with _$TagCreate {
  const factory TagCreate({
    required String name,
    @Default('#9E9E9E') String color,
    @JsonKey(name: 'displayOrder') @Default(0) int displayOrder,
    @JsonKey(name: 'tagGroupId') String? tagGroupId,
  }) = _TagCreate;

  factory TagCreate.fromJson(Map<String, dynamic> json) =>
      _$TagCreateFromJson(json);
}

@freezed
abstract class TagUpdate with _$TagUpdate {
  const factory TagUpdate({
    String? name,
    String? color,
    @JsonKey(name: 'displayOrder') int? displayOrder,
    bool? hidden,
    @JsonKey(name: 'tagGroupId') String? tagGroupId,
  }) = _TagUpdate;

  factory TagUpdate.fromJson(Map<String, dynamic> json) =>
      _$TagUpdateFromJson(json);
}

@freezed
abstract class ReorderItem with _$ReorderItem {
  const factory ReorderItem({
    required String id,
    @JsonKey(name: 'displayOrder') required int displayOrder,
  }) = _ReorderItem;

  factory ReorderItem.fromJson(Map<String, dynamic> json) =>
      _$ReorderItemFromJson(json);
}

@freezed
abstract class ReorderRequest with _$ReorderRequest {
  const factory ReorderRequest({
    @Default(<ReorderItem>[]) List<ReorderItem> items,
  }) = _ReorderRequest;

  factory ReorderRequest.fromJson(Map<String, dynamic> json) =>
      _$ReorderRequestFromJson(json);
}

// ─── Template Models (Phase 104) ─────────────────────────────────────────────

@freezed
abstract class TemplateCreate with _$TemplateCreate {
  const factory TemplateCreate({
    required String name,
    @Default('scheduled') String templateType,
    @Default(TransactionType.expense) TransactionType transactionType,
    @JsonKey(name: 'accountId') String? accountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    @Default('0') String amount,
    @JsonKey(name: 'relatedAccountId') String? relatedAccountId,
    @JsonKey(name: 'relatedAccountAmount')
    @Default('0')
    String relatedAccountAmount,
    @Default('') String comment,
    required ScheduleType scheduleType,
    required int scheduleInterval,
    @JsonKey(name: 'scheduleNextTime') required String scheduleNextTime,
    @JsonKey(name: 'autoExecute') @Default(false) bool autoExecute,
    @JsonKey(name: 'isActive') @Default(true) bool isActive,
    @JsonKey(name: 'scheduleDaysOfWeek') @Default('') String scheduleDaysOfWeek,
    @JsonKey(name: 'scheduleDayOfMonth') int? scheduleDayOfMonth,
    @JsonKey(name: 'scheduleMonthAnchor') int? scheduleMonthAnchor,
    @JsonKey(name: 'scheduleDayAnchor') int? scheduleDayAnchor,
    @JsonKey(name: 'scheduleTimezone') @Default('') String scheduleTimezone,
    @JsonKey(name: 'scheduleStartDate') @Default(0) int scheduleStartDate,
    @JsonKey(name: 'scheduleEndDate') @Default(0) int scheduleEndDate,
    @JsonKey(name: 'scheduleOccurrenceCount') int? scheduleOccurrenceCount,
  }) = _TemplateCreate;

  factory TemplateCreate.fromJson(Map<String, dynamic> json) =>
      _$TemplateCreateFromJson(json);
}

@freezed
abstract class TemplateUpdate with _$TemplateUpdate {
  const factory TemplateUpdate({
    String? name,
    TransactionType? transactionType,
    @JsonKey(name: 'accountId') String? accountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String? amount,
    @JsonKey(name: 'relatedAccountId') String? relatedAccountId,
    @JsonKey(name: 'relatedAccountAmount') String? relatedAccountAmount,
    String? comment,
    ScheduleType? scheduleType,
    int? scheduleInterval,
    @JsonKey(name: 'scheduleNextTime') String? scheduleNextTime,
    @JsonKey(name: 'autoExecute') bool? autoExecute,
    @JsonKey(name: 'isActive') bool? isActive,
    @JsonKey(name: 'scheduleDaysOfWeek') String? scheduleDaysOfWeek,
    @JsonKey(name: 'scheduleDayOfMonth') int? scheduleDayOfMonth,
    @JsonKey(name: 'scheduleMonthAnchor') int? scheduleMonthAnchor,
    @JsonKey(name: 'scheduleDayAnchor') int? scheduleDayAnchor,
    @JsonKey(name: 'scheduleTimezone') String? scheduleTimezone,
    @JsonKey(name: 'scheduleStartDate') int? scheduleStartDate,
    @JsonKey(name: 'scheduleEndDate') int? scheduleEndDate,
    @JsonKey(name: 'scheduleOccurrenceCount') int? scheduleOccurrenceCount,
  }) = _TemplateUpdate;

  factory TemplateUpdate.fromJson(Map<String, dynamic> json) =>
      _$TemplateUpdateFromJson(json);
}

@freezed
abstract class TemplateOut with _$TemplateOut {
  const factory TemplateOut({
    required String id,
    @JsonKey(name: 'groupId') required String groupId,
    @Default('') String templateType,
    required String name,
    @Default(TransactionType.expense) TransactionType transactionType,
    @JsonKey(name: 'accountId') String? accountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    @Default('0') String amount,
    @JsonKey(name: 'relatedAccountId') String? relatedAccountId,
    @JsonKey(name: 'relatedAccountAmount')
    @Default('0')
    String relatedAccountAmount,
    @Default('') String comment,
    required ScheduleType scheduleType,
    required int scheduleInterval,
    @JsonKey(name: 'scheduleNextTime') required String scheduleNextTime,
    @JsonKey(name: 'lastPostedAt') @Default('') String lastPostedAt,
    @JsonKey(name: 'autoExecute') @Default(false) bool autoExecute,
    @JsonKey(name: 'isActive') @Default(true) bool isActive,
    @JsonKey(name: 'scheduleDaysOfWeek') @Default('') String scheduleDaysOfWeek,
    @JsonKey(name: 'scheduleDayOfMonth') @Default(0) int scheduleDayOfMonth,
    @JsonKey(name: 'scheduleMonthAnchor') @Default(0) int scheduleMonthAnchor,
    @JsonKey(name: 'scheduleDayAnchor') @Default(0) int scheduleDayAnchor,
    @JsonKey(name: 'scheduleTimezone') @Default('') String scheduleTimezone,
    @JsonKey(name: 'scheduleStartDate') @Default(0) int scheduleStartDate,
    @JsonKey(name: 'scheduleEndDate') @Default(0) int scheduleEndDate,
    @JsonKey(name: 'scheduleOccurrenceCount')
    @Default(0)
    int scheduleOccurrenceCount,
    @JsonKey(name: 'tagIds') @Default(<String>[]) List<String> tagIds,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _TemplateOut;

  factory TemplateOut.fromJson(Map<String, dynamic> json) =>
      _$TemplateOutFromJson(json);
}

enum ScheduleType {
  @JsonValue('daily')
  daily,
  @JsonValue('weekly')
  weekly,
  @JsonValue('monthly')
  monthly,
  @JsonValue('yearly')
  yearly,
  @JsonValue('every-n-days')
  everyNdays,
}

@freezed
abstract class TransactionSplitLine with _$TransactionSplitLine {
  const factory TransactionSplitLine({
    @JsonKey(name: 'categoryId') String? categoryId,
    @Default('0') String amount,
  }) = _TransactionSplitLine;

  factory TransactionSplitLine.fromJson(Map<String, dynamic> json) =>
      _$TransactionSplitLineFromJson(json);
}

@freezed
abstract class TransactionCreate with _$TransactionCreate {
  const factory TransactionCreate({
    required TransactionType type,
    @JsonKey(name: 'accountId') required String accountId,
    @JsonKey(name: 'destAccountId') String? destAccountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    required String amount,
    @JsonKey(name: 'destAmount') @Default('0') String destAmount,
    @JsonKey(name: 'transactionTime') @Default('0') String transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') @Default(0) int timezoneUtcOffset,
    @Default('') String comment,
    @JsonKey(name: 'hideAmount') @Default(false) bool hideAmount,
    @JsonKey(name: 'scheduledCreated') @Default(false) bool scheduledCreated,
    @JsonKey(name: 'geoLongitude') double? geoLongitude,
    @JsonKey(name: 'geoLatitude') double? geoLatitude,
    @JsonKey(name: 'locationName') String? locationName,
    @Default('') String merchant,
    TransactionStatus? status,
    @JsonKey(name: 'referenceId') String? referenceId,
    @JsonKey(name: 'batchId') String? batchId,
  }) = _TransactionCreate;

  factory TransactionCreate.fromJson(Map<String, dynamic> json) =>
      _$TransactionCreateFromJson(json);
}

@freezed
abstract class TransactionCreateWithSplits with _$TransactionCreateWithSplits {
  const factory TransactionCreateWithSplits({
    required TransactionType type,
    @JsonKey(name: 'accountId') required String accountId,
    @JsonKey(name: 'destAccountId') String? destAccountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    required String amount,
    @JsonKey(name: 'destAmount') @Default('0') String destAmount,
    @JsonKey(name: 'transactionTime') @Default('0') String transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') @Default(0) int timezoneUtcOffset,
    @Default('') String comment,
    @JsonKey(name: 'hideAmount') @Default(false) bool hideAmount,
    @JsonKey(name: 'scheduledCreated') @Default(false) bool scheduledCreated,
    @JsonKey(name: 'geoLongitude') double? geoLongitude,
    @JsonKey(name: 'geoLatitude') double? geoLatitude,
    @JsonKey(name: 'locationName') String? locationName,
    @Default('') String merchant,
    TransactionStatus? status,
    @JsonKey(name: 'referenceId') String? referenceId,
    @JsonKey(name: 'batchId') String? batchId,
    @Default(<TransactionSplitLine>[]) List<TransactionSplitLine> splits,
  }) = _TransactionCreateWithSplits;

  factory TransactionCreateWithSplits.fromJson(Map<String, dynamic> json) =>
      _$TransactionCreateWithSplitsFromJson(json);
}

@freezed
abstract class TransactionUpdate with _$TransactionUpdate {
  const factory TransactionUpdate({
    @JsonKey(name: 'accountId') String? accountId,
    @JsonKey(name: 'destAccountId') String? destAccountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String? amount,
    @JsonKey(name: 'destAmount') String? destAmount,
    @JsonKey(name: 'transactionTime') String? transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') int? timezoneUtcOffset,
    String? comment,
    @JsonKey(name: 'hideAmount') bool? hideAmount,
    @JsonKey(name: 'geoLongitude') double? geoLongitude,
    @JsonKey(name: 'geoLatitude') double? geoLatitude,
    @JsonKey(name: 'locationName') String? locationName,
    String? merchant,
    TransactionStatus? status,
    @JsonKey(name: 'referenceId') String? referenceId,
  }) = _TransactionUpdate;

  factory TransactionUpdate.fromJson(Map<String, dynamic> json) =>
      _$TransactionUpdateFromJson(json);
}

@freezed
abstract class TransactionOut with _$TransactionOut {
  const factory TransactionOut({
    required String id,
    required TransactionType type,
    @JsonKey(name: 'accountId') required String accountId,
    @JsonKey(name: 'destAccountId') String? destAccountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    required String amount,
    @JsonKey(name: 'destAmount') @Default('0') String destAmount,
    @JsonKey(name: 'transactionTime') @Default('0') String transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') @Default(0) int timezoneUtcOffset,
    @Default('') String comment,
    @JsonKey(name: 'hideAmount') @Default(false) bool hideAmount,
    @JsonKey(name: 'scheduledCreated') @Default(false) bool scheduledCreated,
    @JsonKey(name: 'relatedId') String? relatedId,
    @JsonKey(name: 'geoLongitude') double? geoLongitude,
    @JsonKey(name: 'geoLatitude') double? geoLatitude,
    @JsonKey(name: 'locationName') String? locationName,
    @Default('') String merchant,
    @Default(TransactionStatus.cleared) TransactionStatus status,
    @JsonKey(name: 'exchangeRate') @Default('1') String exchangeRate,
    @JsonKey(name: 'referenceId') String? referenceId,
    @Default(<TagOut>[]) List<TagOut> tags,
    @JsonKey(name: 'splitLines')
    @Default(<TransactionSplitLine>[])
    List<TransactionSplitLine> splitLines,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _TransactionOut;

  factory TransactionOut.fromJson(Map<String, dynamic> json) =>
      _$TransactionOutFromJson(json);
}

extension TransactionOutDate on TransactionOut {
  /// Derived DateTime from Int64String `transactionTime` (ms epoch).
  /// Returns null for empty or zero values.
  DateTime? get date {
    final ts = transactionTime.trim();
    if (ts.isEmpty || ts == '0') return null;
    final ms = int.tryParse(ts);
    if (ms == null || ms == 0) return null;
    return DateTime.fromMillisecondsSinceEpoch(ms);
  }
}

/// Converts an Int64String minor-unit (cents) wire amount to major units
/// (e.g. `"1250"` → `12.5`). Returns 0 on parse errors. All transaction,
/// template, receipt and map-point amounts use this wire convention.
double expensesMinorToMajor(String? minor) {
  final n = num.tryParse((minor ?? '').trim());
  return n == null ? 0 : n / 100;
}

/// Converts a major-unit amount to its Int64String minor-unit wire value.
String expensesMajorToMinor(double major) => (major * 100).round().toString();

extension TransactionOutMoney on TransactionOut {
  /// [amount] in major units (wire value is Int64String cents).
  double get displayAmount => expensesMinorToMajor(amount);

  /// [destAmount] in major units (wire value is Int64String cents).
  double get displayDestAmount => expensesMinorToMajor(destAmount);
}

@freezed
abstract class CalendarOut with _$CalendarOut {
  const factory CalendarOut({
    @Default(<String, List<TransactionOut>>{})
    Map<String, List<TransactionOut>> days,
  }) = _CalendarOut;

  factory CalendarOut.fromJson(Map<String, dynamic> json) =>
      _$CalendarOutFromJson(json);
}

@freezed
abstract class TransactionMapPoint with _$TransactionMapPoint {
  const factory TransactionMapPoint({
    required String id,
    @JsonKey(name: 'transactionTime') @Default('0') String transactionTime,
    @Default('0') String amount,
    @Default('') String comment,
    @JsonKey(name: 'geoLongitude') @Default(0.0) double geoLongitude,
    @JsonKey(name: 'geoLatitude') @Default(0.0) double geoLatitude,
    @JsonKey(name: 'locationName') @Default('') String locationName,
    @Default(TransactionType.expense) TransactionType type,
    @JsonKey(name: 'category_name') @Default('') String categoryName,
  }) = _TransactionMapPoint;

  factory TransactionMapPoint.fromJson(Map<String, dynamic> json) =>
      _$TransactionMapPointFromJson(json);
}

@freezed
abstract class DuplicateCheckOut with _$DuplicateCheckOut {
  const factory DuplicateCheckOut({
    @JsonKey(name: 'isDuplicate') @Default(false) bool isDuplicate,
    @JsonKey(name: 'existingTransactionId') String? existingTransactionId,
  }) = _DuplicateCheckOut;

  factory DuplicateCheckOut.fromJson(Map<String, dynamic> json) =>
      _$DuplicateCheckOutFromJson(json);
}

@freezed
abstract class SetLocationRequest with _$SetLocationRequest {
  const factory SetLocationRequest({
    @JsonKey(name: 'geoLongitude') required double geoLongitude,
    @JsonKey(name: 'geoLatitude') required double geoLatitude,
    @JsonKey(name: 'locationName') required String locationName,
  }) = _SetLocationRequest;

  factory SetLocationRequest.fromJson(Map<String, dynamic> json) =>
      _$SetLocationRequestFromJson(json);
}

@freezed
abstract class BatchDeleteRequest with _$BatchDeleteRequest {
  const factory BatchDeleteRequest({@Default(<String>[]) List<String> ids}) =
      _BatchDeleteRequest;

  factory BatchDeleteRequest.fromJson(Map<String, dynamic> json) =>
      _$BatchDeleteRequestFromJson(json);
}

@freezed
abstract class PictureOut with _$PictureOut {
  const factory PictureOut({
    required String id,
    @JsonKey(name: 'transactionId') required String transactionId,
    @JsonKey(name: 'groupId') required String groupId,
    @JsonKey(name: 'storageBackend') @Default('') String storageBackend,
    @JsonKey(name: 'storagePath') @Default('') String storagePath,
    @JsonKey(name: 'originalFilename') @Default('') String originalFilename,
    @JsonKey(name: 'fileSize') @Default('0') String fileSize,
    @JsonKey(name: 'mimeType') @Default('') String mimeType,
    @Default(false) bool deleted,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _PictureOut;

  factory PictureOut.fromJson(Map<String, dynamic> json) =>
      _$PictureOutFromJson(json);
}

/// Advisory fields parsed from a receipt image (MOD-10). Response of
/// `POST /receipts/recognize`. `amount`/`taxAmount` are Int64String; `date` is
/// a `YYYY-MM-DD` string; `confidence` is 0..1.
@freezed
abstract class ReceiptResult with _$ReceiptResult {
  const factory ReceiptResult({
    @JsonKey(name: 'amount') @Default('0') String amount,
    @JsonKey(name: 'currency') @Default('') String currency,
    @JsonKey(name: 'merchant') @Default('') String merchant,
    @JsonKey(name: 'date') @Default('') String date,
    @JsonKey(name: 'categoryHint') @Default('') String categoryHint,
    @JsonKey(name: 'confidence') @Default(0.0) double confidence,
    @JsonKey(name: 'taxAmount') String? taxAmount,
  }) = _ReceiptResult;

  factory ReceiptResult.fromJson(Map<String, dynamic> json) =>
      _$ReceiptResultFromJson(json);
}

// ─── Budget Models (Phase 110 — MOD-13) ──────────────────────────────────────

/// Kept as transitional helper for the budget form UI; maps to [RepeatCycle]
/// values for backend serialization. New code should use [RepeatCycle].
enum BudgetPeriod {
  @JsonValue('monthly')
  monthly,
  @JsonValue('weekly')
  weekly,
  @JsonValue('custom')
  custom,
}

extension BudgetPeriodToRepeatCycle on BudgetPeriod {
  RepeatCycle toRepeatCycle() {
    switch (this) {
      case BudgetPeriod.weekly:
        return RepeatCycle.weekly;
      case BudgetPeriod.monthly:
        return RepeatCycle.monthly;
      case BudgetPeriod.custom:
        return RepeatCycle.none;
    }
  }
}

enum RepeatCycle {
  @JsonValue('none')
  none,
  @JsonValue('weekly')
  weekly,
  @JsonValue('monthly')
  monthly,
  @JsonValue('quarterly')
  quarterly,
  @JsonValue('yearly')
  yearly;

  String get wireValue => name;
}

@freezed
abstract class BudgetCreate with _$BudgetCreate {
  const factory BudgetCreate({
    required String name,
    @JsonKey(name: 'categoryId') String? categoryId,
    @JsonKey(name: 'walletId') String? walletId,
    required double amount,
    required String currency,
    @JsonKey(name: 'periodStart') required String periodStart,
    @JsonKey(name: 'periodEnd') required String periodEnd,
    @JsonKey(name: 'repeatCycle') required RepeatCycle repeatCycle,
    @JsonKey(name: 'rollover') required bool rollover,
  }) = _BudgetCreate;

  factory BudgetCreate.fromJson(Map<String, dynamic> json) =>
      _$BudgetCreateFromJson(json);
}

@freezed
abstract class BudgetUpdate with _$BudgetUpdate {
  const factory BudgetUpdate({
    String? name,
    @JsonKey(name: 'categoryId') String? categoryId,
    @JsonKey(name: 'walletId') String? walletId,
    double? amount,
    String? currency,
    @JsonKey(name: 'periodStart') String? periodStart,
    @JsonKey(name: 'periodEnd') String? periodEnd,
    @JsonKey(name: 'repeatCycle') RepeatCycle? repeatCycle,
    @JsonKey(name: 'rollover') bool? rollover,
  }) = _BudgetUpdate;

  factory BudgetUpdate.fromJson(Map<String, dynamic> json) =>
      _$BudgetUpdateFromJson(json);
}

@freezed
abstract class BudgetOut with _$BudgetOut {
  const factory BudgetOut({
    required String id,
    @JsonKey(name: 'groupId') required String groupId,
    required String name,
    @JsonKey(name: 'categoryId') String? categoryId,
    @JsonKey(name: 'walletId') String? walletId,
    required double amount,
    required String currency,
    @JsonKey(name: 'periodStart') required String periodStart,
    @JsonKey(name: 'periodEnd') required String periodEnd,
    @JsonKey(name: 'repeatCycle') required RepeatCycle repeatCycle,
    @JsonKey(name: 'rollover') required bool rollover,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _BudgetOut;

  factory BudgetOut.fromJson(Map<String, dynamic> json) =>
      _$BudgetOutFromJson(json);
}

@freezed
abstract class BudgetProgressOut with _$BudgetProgressOut {
  const factory BudgetProgressOut({
    @JsonKey(name: 'spent') required String spent,
    @JsonKey(name: 'limit') required String limit,
    @JsonKey(name: 'percent') required double percent,
    @JsonKey(name: 'remaining') required String remaining,
    @JsonKey(name: 'currency') required String currency,
    @JsonKey(name: 'periodStart') required String periodStart,
    @JsonKey(name: 'periodEnd') required String periodEnd,
  }) = _BudgetProgressOut;

  factory BudgetProgressOut.fromJson(Map<String, dynamic> json) =>
      _$BudgetProgressOutFromJson(json);
}

extension BudgetProgressOutX on BudgetProgressOut {
  double get displaySpent => double.tryParse(spent) ?? 0.0;
  double get displayLimit => double.tryParse(limit) ?? 0.0;
  double get displayRemaining => double.tryParse(remaining) ?? 0.0;

  /// The backend sends spent / limit / remaining as minor units (cents) in an
  /// Int64String, while `BudgetOut.amount` is in major units. These getters
  /// convert to major units for display (see docs/api/divergences.md #1).
  double get spentMajor => displaySpent / 100;
  double get limitMajor => displayLimit / 100;
  double get remainingMajor => displayRemaining / 100;

  /// Current period bounds — unix-ms Int64Strings on the wire. The end is
  /// exclusive (the first instant of the next period).
  DateTime? get periodStartDate => _budgetMsToUtc(periodStart);
  DateTime? get periodEndDate => _budgetMsToUtc(periodEnd);
}

DateTime? _budgetMsToUtc(String raw) {
  final ms = int.tryParse(raw);
  if (ms == null) return null;
  return DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);
}

// ─── Exchange Rate Models (Phase 105, MOD-08) ────────────────────────────────

enum ExchangeRateHistoryRange {
  @JsonValue('24H')
  h24,
  @JsonValue('7D')
  d7,
  @JsonValue('30D')
  d30,
  @JsonValue('90D')
  d90,
  @JsonValue('1Y')
  y1;

  String get wireValue {
    switch (this) {
      case ExchangeRateHistoryRange.h24:
        return '24H';
      case ExchangeRateHistoryRange.d7:
        return '7D';
      case ExchangeRateHistoryRange.d30:
        return '30D';
      case ExchangeRateHistoryRange.d90:
        return '90D';
      case ExchangeRateHistoryRange.y1:
        return '1Y';
    }
  }
}

@freezed
abstract class ExchangeRateOut with _$ExchangeRateOut {
  const factory ExchangeRateOut({
    @JsonKey(name: 'from_currency') required String fromCurrency,
    @JsonKey(name: 'to_currency') required String toCurrency,
    required String rate,
    @JsonKey(name: 'source_name') required String sourceName,
    @JsonKey(name: 'fetched_at_ms') required int fetchedAtMs,
    @JsonKey(name: 'is_custom') required bool isCustom,
  }) = _ExchangeRateOut;

  factory ExchangeRateOut.fromJson(Map<String, dynamic> json) =>
      _$ExchangeRateOutFromJson(json);
}

extension ExchangeRateOutDisplay on ExchangeRateOut {
  /// Display rate (divide Int64String-by-1e8 backing value). Returns 0 on parse errors.
  double get displayRate {
    final n = int.tryParse(rate);
    if (n == null) return 0;
    return n / 1e8;
  }

  DateTime get fetchedAt => DateTime.fromMillisecondsSinceEpoch(fetchedAtMs);
}

@freezed
abstract class RateFetchResult with _$RateFetchResult {
  const factory RateFetchResult({
    required String source,
    required int count,
    String? error,
  }) = _RateFetchResult;

  factory RateFetchResult.fromJson(Map<String, dynamic> json) =>
      _$RateFetchResultFromJson(json);
}

@freezed
abstract class SetExchangeRateRequest with _$SetExchangeRateRequest {
  const factory SetExchangeRateRequest({required String rate}) =
      _SetExchangeRateRequest;

  factory SetExchangeRateRequest.fromJson(Map<String, dynamic> json) =>
      _$SetExchangeRateRequestFromJson(json);
}

@freezed
abstract class ExchangeRateHistoryQuery with _$ExchangeRateHistoryQuery {
  const factory ExchangeRateHistoryQuery({
    @JsonKey(name: 'fromCurrency') required String fromCurrency,
    @JsonKey(name: 'toCurrency') required String toCurrency,
    @Default(ExchangeRateHistoryRange.d7) ExchangeRateHistoryRange range,
  }) = _ExchangeRateHistoryQuery;

  factory ExchangeRateHistoryQuery.fromJson(Map<String, dynamic> json) =>
      _$ExchangeRateHistoryQueryFromJson(json);

  const ExchangeRateHistoryQuery._();

  /// Composite cache key for the family-keyed history controller.
  String get cacheKey =>
      '${fromCurrency.toUpperCase()}|'
      '${toCurrency.toUpperCase()}|${range.wireValue}';

  Map<String, dynamic> toQueryParameters() => <String, dynamic>{
    'fromCurrency': fromCurrency,
    'toCurrency': toCurrency,
    'range': range.wireValue,
  };
}

@freezed
abstract class RateHistoryOut with _$RateHistoryOut {
  // `sourceName` + `fetchedAtMs` + `rate` are wire-camelCase. The backend
  // serialises `rate` and `fetchedAtMs` with Go's `,string` tag (int64 as a
  // JSON string, e.g. "10850000000"); older deployments sent bare integers.
  // [_flexibleIntFromJson] accepts both so neither shape throws.
  const factory RateHistoryOut({
    required String id,
    @JsonKey(fromJson: _flexibleIntFromJson) required int rate,
    @JsonKey(name: 'sourceName') required String sourceName,
    @JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson)
    required int fetchedAtMs,
    @JsonKey(name: 'deltaPct') required double deltaPct,
  }) = _RateHistoryOut;

  factory RateHistoryOut.fromJson(Map<String, dynamic> json) =>
      _$RateHistoryOutFromJson(json);
}

extension RateHistoryOutDisplay on RateHistoryOut {
  DateTime get fetchedAt {
    if (fetchedAtMs == 0) return DateTime.fromMillisecondsSinceEpoch(0);
    return DateTime.fromMillisecondsSinceEpoch(fetchedAtMs);
  }

  double get displayRate {
    return rate == 0 ? 0 : rate / 1e8;
  }
}

// ─── Import Models (Phase 106, MOD-09) ─────────────────────────────────────

@freezed
abstract class ParsedRowOut with _$ParsedRowOut {
  /// `amount` is signed minor units (cents, negative = outflow) and `date`
  /// is unix ms — see backend `importers.ParsedRow`. The backend struct has no
  /// JSON tags, so it serialises PascalCase keys (`Date`, `Amount`, …); every
  /// field reads either spelling via [_parsedRowValue].
  const factory ParsedRowOut({
    @JsonKey(readValue: _parsedRowValue) required int date,
    @JsonKey(readValue: _parsedRowValue) required double amount,
    @JsonKey(readValue: _parsedRowValue) @Default('') String currency,
    @JsonKey(readValue: _parsedRowValue) @Default('') String description,
    @JsonKey(readValue: _parsedRowValue) @Default('') String type,
    @JsonKey(readValue: _parsedRowValue) @Default('') String hash,
    @JsonKey(readValue: _parsedRowValue) @Default('') String comment,
    @JsonKey(readValue: _parsedRowValue) @Default('') String categoryName,
  }) = _ParsedRowOut;

  factory ParsedRowOut.fromJson(Map<String, dynamic> json) =>
      _$ParsedRowOutFromJson(json);
}

@freezed
abstract class ImportPreviewResponse with _$ImportPreviewResponse {
  const factory ImportPreviewResponse({
    @JsonKey(name: 'total_rows') required int totalRows,
    @Default(<ParsedRowOut>[]) List<ParsedRowOut> rows,
  }) = _ImportPreviewResponse;

  factory ImportPreviewResponse.fromJson(Map<String, dynamic> json) =>
      _$ImportPreviewResponseFromJson(json);
}

@freezed
abstract class ImportResult with _$ImportResult {
  const factory ImportResult({
    @Default(0) int inserted,
    @Default(0) int skipped,
    @Default(0) int failed,
  }) = _ImportResult;

  factory ImportResult.fromJson(Map<String, dynamic> json) =>
      _$ImportResultFromJson(json);
}

/// `ImportBatchOut` uses camelCase on the wire (`filename`, `format`,
/// `rowCount`, `importedAtMs`, `notes`) — diverges from the rest of the
/// OpenAPI which is snake_case. Explicit `@JsonKey(name: ...)` annotations
/// preserve intent against future codegen changes.
@freezed
abstract class ImportBatchOut with _$ImportBatchOut {
  const factory ImportBatchOut({
    required String id,
    @JsonKey(name: 'filename') @Default('') String filename,
    @JsonKey(name: 'format') @Default('') String format,
    @JsonKey(name: 'rowCount') @Default(0) int rowCount,
    // Backend sends a JSON number (int64 without `,string`); OpenAPI says
    // Int64String. Accept both.
    @JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson)
    @Default('0')
    String importedAtMs,
    @JsonKey(name: 'notes') @Default('') String notes,
  }) = _ImportBatchOut;

  factory ImportBatchOut.fromJson(Map<String, dynamic> json) =>
      _$ImportBatchOutFromJson(json);
}

extension ImportBatchOutDisplay on ImportBatchOut {
  /// Parse the Int64String `importedAtMs` into a DateTime. Falls back to
  /// epoch-0 on parse errors so callers can format unconditionally.
  DateTime get importedAt {
    final ms = int.tryParse(importedAtMs);
    if (ms == null || ms == 0) return DateTime.fromMillisecondsSinceEpoch(0);
    return DateTime.fromMillisecondsSinceEpoch(ms);
  }
}

@freezed
abstract class DeletedCount with _$DeletedCount {
  const factory DeletedCount({@Default(0) int deleted}) = _DeletedCount;

  factory DeletedCount.fromJson(Map<String, dynamic> json) =>
      _$DeletedCountFromJson(json);
}

/// `ImportRuleOut`, `ImportRuleCreate`, and `ImportRuleCreated` all use
/// camelCase on the wire (`payeePattern`, `categoryId`, `priority`).
/// Explicit `@JsonKey(name: ...)` annotations match the OpenAPI exactly.
@freezed
abstract class ImportRuleOut with _$ImportRuleOut {
  const factory ImportRuleOut({
    required String id,
    @JsonKey(name: 'payeePattern') required String payeePattern,
    @JsonKey(name: 'categoryId') String? categoryId,
    @JsonKey(name: 'priority') @Default(0) int priority,
  }) = _ImportRuleOut;

  factory ImportRuleOut.fromJson(Map<String, dynamic> json) =>
      _$ImportRuleOutFromJson(json);
}

@freezed
abstract class ImportRuleCreate with _$ImportRuleCreate {
  const factory ImportRuleCreate({
    @JsonKey(name: 'payeePattern') required String payeePattern,
    @JsonKey(name: 'categoryId') String? categoryId,
    @JsonKey(name: 'priority') required int priority,
  }) = _ImportRuleCreate;

  factory ImportRuleCreate.fromJson(Map<String, dynamic> json) =>
      _$ImportRuleCreateFromJson(json);
}

@freezed
abstract class ImportRuleCreated with _$ImportRuleCreated {
  const factory ImportRuleCreated({required String id}) = _ImportRuleCreated;

  factory ImportRuleCreated.fromJson(Map<String, dynamic> json) =>
      _$ImportRuleCreatedFromJson(json);
}

// ─── Statistics Models (Phase 108, MOD-11) ───────────────────────────────────

/// Date-range / filter envelope shared by all 6 `/statistics/*` endpoints.
/// All `Int64` shape values are `String` (epoch ms). `tagIds` defaults to an
/// empty list so the wire `tagIds=[]` is emitted only when non-empty.
@freezed
abstract class StatsQuery with _$StatsQuery {
  const factory StatsQuery({
    @Default('0') String startTime,
    @Default('0') String endTime,
    String? accountId,
    String? categoryId,
    @Default(<String>[]) List<String> tagIds,
    TransactionType? type,
    StatsGranularity? granularity,
    // Phase 21 (v2.3): forwarded to `/statistics/monthly`; 1..12 (default 1),
    // 0 = calendar January. UI uses this to compute fiscal-year buckets.
    @Default(0) int fiscalYearStart,
  }) = _StatsQuery;

  factory StatsQuery.fromJson(Map<String, dynamic> json) =>
      _$StatsQueryFromJson(json);

  const StatsQuery._();

  /// Composite cache key for the family-keyed dashboard controller.
  String get cacheKey =>
      '$startTime|$endTime|'
      '${accountId ?? ''}|${categoryId ?? ''}|'
      '${tagIds.join(",")}|${type?.wireValue ?? ""}|'
      '${granularity?.wireValue ?? ""}|'
      'fys=$fiscalYearStart';

  /// Build the Dio query string, omitting empty/optional fields.
  Map<String, dynamic> toQueryParameters() {
    final out = <String, dynamic>{'startTime': startTime, 'endTime': endTime};
    if (accountId != null && accountId!.isNotEmpty) {
      out['accountId'] = accountId;
    }
    if (categoryId != null && categoryId!.isNotEmpty) {
      out['categoryId'] = categoryId;
    }
    if (tagIds.isNotEmpty) {
      out['tagIds'] = tagIds;
    }
    if (type != null) {
      out['type'] = type!.wireValue;
    }
    if (granularity != null) {
      out['granularity'] = granularity!.wireValue;
    }
    // Phase 21 (v2.3): always forward when non-zero so the server uses the
    // configured fiscal year. Omit when 0 (calendar year = same as default).
    if (fiscalYearStart > 0) {
      out['fiscalYearStart'] = fiscalYearStart;
    }
    return out;
  }
}

enum StatsGranularity {
  @JsonValue('daily')
  daily,
  @JsonValue('weekly')
  weekly,
  @JsonValue('monthly')
  monthly;

  String get wireValue {
    switch (this) {
      case StatsGranularity.daily:
        return 'daily';
      case StatsGranularity.weekly:
        return 'weekly';
      case StatsGranularity.monthly:
        return 'monthly';
    }
  }
}

extension TransactionTypeWire on TransactionType {
  String get wireValue {
    switch (this) {
      case TransactionType.income:
        return 'income';
      case TransactionType.expense:
        return 'expense';
      case TransactionType.transfer:
        return 'transfer';
      case TransactionType.modifyBalance:
        return 'modify_balance';
    }
  }
}

@freezed
abstract class CategoryStatRow with _$CategoryStatRow {
  const factory CategoryStatRow({
    @JsonKey(name: 'categoryId') required String categoryId,
    @JsonKey(name: 'categoryName') required String categoryName,
    @JsonKey(name: 'color') @Default('#9E9E9E') String color,
    @JsonKey(name: 'amount') @Default('0') String amount,
    @JsonKey(name: 'currency') @Default('') String currency,
  }) = _CategoryStatRow;

  factory CategoryStatRow.fromJson(Map<String, dynamic> json) =>
      _$CategoryStatRowFromJson(json);
}

extension CategoryStatRowDisplay on CategoryStatRow {
  /// Display amount as a `double` (Int64String → double). Returns 0 on parse errors.
  double get displayAmount {
    final n = double.tryParse(amount);
    return n ?? 0;
  }
}

@freezed
abstract class MonthlyTrendRow with _$MonthlyTrendRow {
  const factory MonthlyTrendRow({
    @JsonKey(name: 'month') required String month,
    @JsonKey(name: 'income') @Default('0') String income,
    @JsonKey(name: 'expense') @Default('0') String expense,
  }) = _MonthlyTrendRow;

  factory MonthlyTrendRow.fromJson(Map<String, dynamic> json) =>
      _$MonthlyTrendRowFromJson(json);
}

extension MonthlyTrendRowDisplay on MonthlyTrendRow {
  double get displayIncome {
    final n = double.tryParse(income);
    return n ?? 0;
  }

  double get displayExpense {
    final n = double.tryParse(expense);
    return n ?? 0;
  }
}

@freezed
abstract class AssetTrendPoint with _$AssetTrendPoint {
  const factory AssetTrendPoint({
    @JsonKey(name: 'date') required String date,
    @JsonKey(name: 'accountId') required String accountId,
    @JsonKey(name: 'balance') @Default('0') String balance,
  }) = _AssetTrendPoint;

  factory AssetTrendPoint.fromJson(Map<String, dynamic> json) =>
      _$AssetTrendPointFromJson(json);
}

extension AssetTrendPointDisplay on AssetTrendPoint {
  double get displayBalance {
    final n = double.tryParse(balance);
    return n ?? 0;
  }
}

@freezed
abstract class SankeyFlowRow with _$SankeyFlowRow {
  const factory SankeyFlowRow({
    @JsonKey(name: 'source') required String source,
    @JsonKey(name: 'target') required String target,
    @JsonKey(name: 'value') @Default('0') String value,
  }) = _SankeyFlowRow;

  factory SankeyFlowRow.fromJson(Map<String, dynamic> json) =>
      _$SankeyFlowRowFromJson(json);
}

extension SankeyFlowRowDisplay on SankeyFlowRow {
  double get displayValue {
    final n = double.tryParse(value);
    return n ?? 0;
  }
}

@freezed
abstract class HeatmapDayRow with _$HeatmapDayRow {
  const factory HeatmapDayRow({
    @JsonKey(name: 'date') required String date,
    @JsonKey(name: 'count') @Default(0) int count,
    @JsonKey(name: 'amount') @Default('0') String amount,
  }) = _HeatmapDayRow;

  factory HeatmapDayRow.fromJson(Map<String, dynamic> json) =>
      _$HeatmapDayRowFromJson(json);
}

extension HeatmapDayRowDisplay on HeatmapDayRow {
  double get displayAmount {
    final n = double.tryParse(amount);
    return n ?? 0;
  }
}

@freezed
abstract class AmountsQueryRow with _$AmountsQueryRow {
  const factory AmountsQueryRow({
    @JsonKey(name: 'dimensionId') required String dimensionId,
    @JsonKey(name: 'dimensionName') required String dimensionName,
    @JsonKey(name: 'totalIncome') @Default('0') String totalIncome,
    @JsonKey(name: 'totalExpense') @Default('0') String totalExpense,
    @JsonKey(name: 'net') @Default('0') String net,
    @JsonKey(name: 'transactionCount') @Default(0) int transactionCount,
  }) = _AmountsQueryRow;

  factory AmountsQueryRow.fromJson(Map<String, dynamic> json) =>
      _$AmountsQueryRowFromJson(json);
}

extension AmountsQueryRowDisplay on AmountsQueryRow {
  double get displayIncome {
    final n = double.tryParse(totalIncome);
    return n ?? 0;
  }

  double get displayExpense {
    final n = double.tryParse(totalExpense);
    return n ?? 0;
  }

  double get displayNet {
    final n = double.tryParse(net);
    return n ?? 0;
  }
}

enum AmountsGroupBy {
  @JsonValue('account')
  account,
  @JsonValue('category')
  category,
  @JsonValue('tag')
  tag;

  String get wireValue {
    switch (this) {
      case AmountsGroupBy.account:
        return 'account';
      case AmountsGroupBy.category:
        return 'category';
      case AmountsGroupBy.tag:
        return 'tag';
    }
  }
}

// ─── Explorers (Phase 109 — MOD-12) ──────────────────────────────────────────

enum ExplorerChartType {
  @JsonValue('category')
  category,
  @JsonValue('trend')
  trend,
  @JsonValue('asset')
  asset,
  @JsonValue('sankey')
  sankey,
  @JsonValue('heatmap')
  heatmap;

  String get wireValue {
    switch (this) {
      case ExplorerChartType.category:
        return 'category';
      case ExplorerChartType.trend:
        return 'trend';
      case ExplorerChartType.asset:
        return 'asset';
      case ExplorerChartType.sankey:
        return 'sankey';
      case ExplorerChartType.heatmap:
        return 'heatmap';
    }
  }
}

/// In-memory representation of the JSON-string blob stored in
/// `ExplorerOut.settingsJson`. See OpenAPI Appendix B.
@freezed
abstract class ExplorerSettings with _$ExplorerSettings {
  const ExplorerSettings._();

  const factory ExplorerSettings({
    @JsonKey(name: 'chartType') required ExplorerChartType chartType,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'startTime') int? startTime,
    @JsonKey(name: 'endTime') int? endTime,
    @JsonKey(name: 'accountIds') List<String>? accountIds,
    @JsonKey(name: 'categoryIds') List<String>? categoryIds,
    @JsonKey(name: 'tagIds') List<String>? tagIds,
    @JsonKey(name: 'type') TransactionType? type,
    @JsonKey(name: 'favorite') bool? isFavorite,
    @JsonKey(name: 'pinned') bool? isPinned,
    @JsonKey(name: 'shared') bool? isShared,
    @JsonKey(name: 'accountScope') List<String>? accountScope,
  }) = _ExplorerSettings;

  factory ExplorerSettings.fromJson(Map<String, dynamic> json) =>
      _$ExplorerSettingsFromJson(json);

  /// Serialise to the JSON-string wire shape stored in `settingsJson`.
  String encode() => jsonEncode(toJson());

  static ExplorerSettings decode(String s) {
    final raw = jsonDecode(s);
    if (raw is! Map<String, dynamic>) {
      throw FormatException(
        'ExplorerSettings expected JSON object, got ${raw.runtimeType}',
      );
    }
    return ExplorerSettings.fromJson(raw);
  }
}

@freezed
abstract class ExplorerCreate with _$ExplorerCreate {
  const factory ExplorerCreate({
    required String name,
    @JsonKey(name: 'settingsJson') required String settingsJson,
    @JsonKey(name: 'displayOrder') required int displayOrder,
  }) = _ExplorerCreate;

  factory ExplorerCreate.fromJson(Map<String, dynamic> json) =>
      _$ExplorerCreateFromJson(json);
}

@freezed
abstract class ExplorerUpdate with _$ExplorerUpdate {
  const factory ExplorerUpdate({
    String? name,
    @JsonKey(name: 'settingsJson') String? settingsJson,
    @JsonKey(name: 'displayOrder') int? displayOrder,
  }) = _ExplorerUpdate;

  factory ExplorerUpdate.fromJson(Map<String, dynamic> json) =>
      _$ExplorerUpdateFromJson(json);
}

@freezed
abstract class ExplorerOut with _$ExplorerOut {
  const ExplorerOut._();

  const factory ExplorerOut({
    required String id,
    required String name,
    @JsonKey(name: 'settingsJson') required String settingsJson,
    @JsonKey(name: 'displayOrder') required int displayOrder,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _ExplorerOut;

  factory ExplorerOut.fromJson(Map<String, dynamic> json) =>
      _$ExplorerOutFromJson(json);

  /// Parsed view of `settingsJson`. Throws `FormatException` on malformed JSON.
  ExplorerSettings get decodedSettings => ExplorerSettings.decode(settingsJson);
}

// ─── Private Serialization Helpers ───────────────────────────────────────────

/// Reads [key] or its PascalCase twin (`date` → `Date`).
Object? _parsedRowValue(Map<dynamic, dynamic> json, String key) =>
    json[key] ?? json['${key[0].toUpperCase()}${key.substring(1)}'];

/// Int64String tolerant of a bare JSON number.
String _int64StringFromJson(Object? value) {
  if (value == null) return '0';
  if (value is num) return value.toInt().toString();
  return value.toString();
}

/// Parses an int64 that may arrive as a JSON number or as a decimal string
/// (Go `json:",string"`). Unparseable values fall back to 0.
int _flexibleIntFromJson(Object? value) {
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value.trim()) ?? 0;
  return 0;
}

DateTime? _nullableDateTimeFromJson(Object? value) {
  if (value == null) {
    return null;
  }
  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty ||
        trimmed == '0001-01-01T00:00:00Z' ||
        trimmed == '0001-01-01T00:00:00.000Z' ||
        trimmed == '0001-01-01T00:00:00+00:00' ||
        trimmed == '0001-01-01T00:00:00.000+00:00' ||
        trimmed == '0001-01-01') {
      return null;
    }
    return DateTime.parse(trimmed);
  }
  return null;
}

// ─── Format Preferences / JSON-RPC / Map (Phase 111, MOD-14) ────────────────

enum TimeFormat {
  @JsonValue('12h')
  h12,
  @JsonValue('24h')
  h24,
}

enum FirstDayOfWeek {
  @JsonValue(0)
  sunday,
  @JsonValue(1)
  monday,
}

enum CalendarSystem {
  @JsonValue('gregorian')
  gregorian,
  @JsonValue('jalali')
  jalali,
  @JsonValue('lunar-annotation')
  lunarAnnotation,
}

enum NegativeFormat {
  @JsonValue('minus')
  minus,
  @JsonValue('parens')
  parens,
  @JsonValue('')
  none,
}

enum MapTileProvider {
  @JsonValue('osm')
  osm,
  @JsonValue('maptiler')
  maptiler,
  @JsonValue('stamen')
  stamen,
}

@freezed
abstract class FormatPreferences with _$FormatPreferences {
  const factory FormatPreferences({
    @JsonKey(name: 'dateFormat') required String dateFormat,
    @JsonKey(name: 'timeFormat') required TimeFormat timeFormat,
    @JsonKey(name: 'numberFormat') required String numberFormat,
    @JsonKey(name: 'firstDayOfWeek') required FirstDayOfWeek firstDayOfWeek,
    @JsonKey(name: 'calendarSystem') required CalendarSystem calendarSystem,
    @JsonKey(name: 'decimalPrecision') @Default(2) int decimalPrecision,
    @JsonKey(name: 'negativeFormat')
    @Default(NegativeFormat.minus)
    NegativeFormat negativeFormat,
    @JsonKey(name: 'fiscalYearStart') @Default(0) int fiscalYearStart,
  }) = _FormatPreferences;

  factory FormatPreferences.fromJson(Map<String, dynamic> json) =>
      _$FormatPreferencesFromJson(json);
}

@freezed
abstract class JsonRpcRequest with _$JsonRpcRequest {
  const factory JsonRpcRequest({
    @Default('2.0') String jsonrpc,
    @JsonKey(includeIfNull: false) Object? id,
    required String method,
    @JsonKey(includeIfNull: false) Map<String, dynamic>? params,
  }) = _JsonRpcRequest;

  factory JsonRpcRequest.fromJson(Map<String, dynamic> json) =>
      _$JsonRpcRequestFromJson(json);
}

@freezed
abstract class JsonRpcError with _$JsonRpcError {
  const factory JsonRpcError({
    required int code,
    required String message,
    Map<String, dynamic>? data,
  }) = _JsonRpcError;

  factory JsonRpcError.fromJson(Map<String, dynamic> json) =>
      _$JsonRpcErrorFromJson(json);
}

@freezed
abstract class JsonRpcResponse with _$JsonRpcResponse {
  const factory JsonRpcResponse({
    @Default('2.0') String jsonrpc,
    required Object? id,
    Map<String, dynamic>? result,
    JsonRpcError? error,
  }) = _JsonRpcResponse;

  factory JsonRpcResponse.fromJson(Map<String, dynamic> json) =>
      _$JsonRpcResponseFromJson(json);
}
