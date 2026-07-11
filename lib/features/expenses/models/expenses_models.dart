// Expenses module — Freezed models aligned with Hoomi backend v1.0.0.
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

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
class AccountCreate with _$AccountCreate {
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
class AccountUpdate with _$AccountUpdate {
  const factory AccountUpdate({
    String? name,
    @JsonKey(name: 'category') String? category,
    @JsonKey(name: 'accountType') String? accountType,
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
class AccountOut with _$AccountOut {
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
    @JsonKey(name: 'status') @Default(AccountStatus.active) AccountStatus status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? updatedAt,
  }) = _AccountOut;

  factory AccountOut.fromJson(Map<String, dynamic> json) =>
      _$AccountOutFromJson(json);
}

@freezed
class AccountBalanceOut with _$AccountBalanceOut {
  const factory AccountBalanceOut({
    @JsonKey(name: 'accountId') required String accountId,
    @JsonKey(name: 'balance') @Default('0') String balance,
  }) = _AccountBalanceOut;

  factory AccountBalanceOut.fromJson(Map<String, dynamic> json) =>
      _$AccountBalanceOutFromJson(json);
}

@freezed
class MoveTransactionsRequest with _$MoveTransactionsRequest {
  const factory MoveTransactionsRequest({
    @JsonKey(name: 'targetAccountId') required String targetAccountId,
  }) = _MoveTransactionsRequest;

  factory MoveTransactionsRequest.fromJson(Map<String, dynamic> json) =>
      _$MoveTransactionsRequestFromJson(json);
}

@freezed
class ReconciliationRow with _$ReconciliationRow {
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
class ReconciliationStatement with _$ReconciliationStatement {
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
}

@freezed
class CategoryCreate with _$CategoryCreate {
  const factory CategoryCreate({
    required String name,
    @JsonKey(name: 'parent_id') String? parentId,
    @Default('#F44336') String color,
    @Default('category_outlined') String icon,
  }) = _CategoryCreate;

  factory CategoryCreate.fromJson(Map<String, dynamic> json) =>
      _$CategoryCreateFromJson(json);
}

@freezed
class CategoryUpdate with _$CategoryUpdate {
  const factory CategoryUpdate({
    String? name,
    @JsonKey(name: 'parent_id') String? parentId,
    String? color,
    String? icon,
  }) = _CategoryUpdate;

  factory CategoryUpdate.fromJson(Map<String, dynamic> json) =>
      _$CategoryUpdateFromJson(json);
}

@freezed
class CategoryOut with _$CategoryOut {
  const factory CategoryOut({
    required String id,
    required String name,
    @JsonKey(name: 'parent_id') String? parentId,
    @Default('#F44336') String color,
    @Default('category_outlined') String icon,
    @JsonKey(name: 'transaction_count') @Default(0) int transactionCount,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? updatedAt,
  }) = _CategoryOut;

  factory CategoryOut.fromJson(Map<String, dynamic> json) =>
      _$CategoryOutFromJson(json);
}

// ─── Transaction Models (kept; refined in Phase 102) ────────────────────────

@freezed
class TransactionOut with _$TransactionOut {
  const factory TransactionOut({
    required String id,
    @JsonKey(name: 'accountId') required String accountId,
    required String amount,
    required TransactionType type,
    @JsonKey(name: 'categoryId') String? categoryId,
    @Default('') String payee,
    @Default('') String comment,
    @JsonKey(name: 'sourceAccountId') String? sourceAccountId,
    @JsonKey(name: 'destinationAccountId') String? destinationAccountId,
    @JsonKey(name: 'destinationAmount') String? destinationAmount,
    @JsonKey(name: 'rate') String? rate,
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
    @JsonKey(name: 'accountId') required String accountId,
    required String amount,
    required TransactionType type,
    @JsonKey(name: 'categoryId') String? categoryId,
    @Default('') String payee,
    @Default('') String comment,
    @JsonKey(name: 'sourceAccountId') String? sourceAccountId,
    @JsonKey(name: 'destinationAccountId') String? destinationAccountId,
    @JsonKey(name: 'destinationAmount') String? destinationAmount,
    @JsonKey(name: 'rate') String? rate,
    DateTime? date,
  }) = _TransactionCreate;

  factory TransactionCreate.fromJson(Map<String, dynamic> json) =>
      _$TransactionCreateFromJson(json);
}

@freezed
class TransactionUpdate with _$TransactionUpdate {
  const factory TransactionUpdate({
    String? amount,
    TransactionType? type,
    @JsonKey(name: 'categoryId') String? categoryId,
    String? payee,
    String? comment,
    DateTime? date,
  }) = _TransactionUpdate;

  factory TransactionUpdate.fromJson(Map<String, dynamic> json) =>
      _$TransactionUpdateFromJson(json);
}

// ─── Budget Models (kept; refined in Phase 110) ─────────────────────────────

enum BudgetPeriod {
  @JsonValue('monthly')
  monthly,
  @JsonValue('weekly')
  weekly,
  @JsonValue('custom')
  custom,
}

@freezed
class BudgetCreate with _$BudgetCreate {
  const factory BudgetCreate({
    @JsonKey(name: 'category_id') required String categoryId,
    required BudgetPeriod period,
    required double limit,
    @JsonKey(name: 'alert_threshold') @Default(0.75) double alertThreshold,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? startDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? endDate,
  }) = _BudgetCreate;

  factory BudgetCreate.fromJson(Map<String, dynamic> json) =>
      _$BudgetCreateFromJson(json);
}

@freezed
class BudgetUpdate with _$BudgetUpdate {
  const factory BudgetUpdate({
    BudgetPeriod? period,
    double? limit,
    @JsonKey(name: 'alert_threshold') double? alertThreshold,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? startDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? endDate,
  }) = _BudgetUpdate;

  factory BudgetUpdate.fromJson(Map<String, dynamic> json) =>
      _$BudgetUpdateFromJson(json);
}

@freezed
class BudgetOut with _$BudgetOut {
  const factory BudgetOut({
    required String id,
    @JsonKey(name: 'category_id') required String categoryId,
    required BudgetPeriod period,
    required double limit,
    @JsonKey(name: 'current_amount') @Default(0.0) double currentAmount,
    @JsonKey(name: 'alert_threshold') @Default(0.75) double alertThreshold,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? startDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? endDate,
  }) = _BudgetOut;

  factory BudgetOut.fromJson(Map<String, dynamic> json) =>
      _$BudgetOutFromJson(json);
}

// ─── Private Serialization Helpers ───────────────────────────────────────────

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

String? _nullableDateTimeToJson(DateTime? value) => value?.toIso8601String();