// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'expenses_models.freezed.dart';
part 'expenses_models.g.dart';

// ─── Wallet Models ────────────────────────────────────────────────────────────

@freezed
class WalletCreate with _$WalletCreate {
  const factory WalletCreate({
    required String name,
    required String currency,
    @Default('') String notes,
  }) = _WalletCreate;

  factory WalletCreate.fromJson(Map<String, dynamic> json) =>
      _$WalletCreateFromJson(json);
}

@freezed
class WalletUpdate with _$WalletUpdate {
  const factory WalletUpdate({String? name, String? currency, String? notes}) =
      _WalletUpdate;

  factory WalletUpdate.fromJson(Map<String, dynamic> json) =>
      _$WalletUpdateFromJson(json);
}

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

// ─── Category Models ──────────────────────────────────────────────────────────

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
  }) = _CategoryOut;

  factory CategoryOut.fromJson(Map<String, dynamic> json) =>
      _$CategoryOutFromJson(json);
}

// ─── Transaction Models ──────────────────────────────────────────────────────

enum TransactionType {
  @JsonValue('income')
  income,
  @JsonValue('expense')
  expense,
  @JsonValue('transfer')
  transfer,
  @JsonValue('fx_transfer')
  fxTransfer,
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
    @JsonKey(name: 'attachment_url') String? attachmentUrl,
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

// ─── Budget Models ────────────────────────────────────────────────────────────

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
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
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
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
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
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  }) = _BudgetOut;

  factory BudgetOut.fromJson(Map<String, dynamic> json) =>
      _$BudgetOutFromJson(json);
}

// ─── Recurring Rule Models ────────────────────────────────────────────────────

enum RecurringSchedule {
  @JsonValue('daily')
  daily,
  @JsonValue('weekly')
  weekly,
  @JsonValue('monthly')
  monthly,
  @JsonValue('yearly')
  yearly,
}

@freezed
class RecurringRuleCreate with _$RecurringRuleCreate {
  const factory RecurringRuleCreate({
    @JsonKey(name: 'wallet_id') required String walletId,
    required double amount,
    required TransactionType type,
    @JsonKey(name: 'category_id') String? categoryId,
    required RecurringSchedule schedule,
    @Default('') String payee,
    @Default('') String notes,
  }) = _RecurringRuleCreate;

  factory RecurringRuleCreate.fromJson(Map<String, dynamic> json) =>
      _$RecurringRuleCreateFromJson(json);
}

@freezed
class RecurringRuleUpdate with _$RecurringRuleUpdate {
  const factory RecurringRuleUpdate({
    double? amount,
    TransactionType? type,
    @JsonKey(name: 'category_id') String? categoryId,
    RecurringSchedule? schedule,
    String? payee,
    String? notes,
  }) = _RecurringRuleUpdate;

  factory RecurringRuleUpdate.fromJson(Map<String, dynamic> json) =>
      _$RecurringRuleUpdateFromJson(json);
}

@freezed
class RecurringRuleOut with _$RecurringRuleOut {
  const factory RecurringRuleOut({
    required String id,
    @JsonKey(name: 'wallet_id') required String walletId,
    required double amount,
    required TransactionType type,
    @JsonKey(name: 'category_id') String? categoryId,
    required RecurringSchedule schedule,
    @Default('') String payee,
    @Default('') String notes,
    @JsonKey(
      name: 'next_run_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? nextRunDate,
    @JsonKey(name: 'is_paused') @Default(false) bool isPaused,
  }) = _RecurringRuleOut;

  factory RecurringRuleOut.fromJson(Map<String, dynamic> json) =>
      _$RecurringRuleOutFromJson(json);
}

// ─── Debt Models ──────────────────────────────────────────────────────────────

enum DebtDirection {
  @JsonValue('i_owe')
  iOwe,
  @JsonValue('owed_to_me')
  owedToMe,
}

@freezed
class DebtCreate with _$DebtCreate {
  const factory DebtCreate({
    required String counterparty,
    required double amount,
    required String currency,
    required DebtDirection direction,
    @JsonKey(
      name: 'due_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? dueDate,
    @Default('') String notes,
  }) = _DebtCreate;

  factory DebtCreate.fromJson(Map<String, dynamic> json) =>
      _$DebtCreateFromJson(json);
}

@freezed
class DebtUpdate with _$DebtUpdate {
  const factory DebtUpdate({
    String? counterparty,
    double? amount,
    String? currency,
    DebtDirection? direction,
    @JsonKey(
      name: 'due_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? dueDate,
    String? notes,
  }) = _DebtUpdate;

  factory DebtUpdate.fromJson(Map<String, dynamic> json) =>
      _$DebtUpdateFromJson(json);
}

@freezed
class DebtOut with _$DebtOut {
  const factory DebtOut({
    required String id,
    required String counterparty,
    required double amount,
    required String currency,
    required DebtDirection direction,
    @JsonKey(name: 'is_paid') @Default(false) bool isPaid,
    @JsonKey(
      name: 'due_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? dueDate,
    @JsonKey(
      name: 'settled_at',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? settledAt,
    @Default('') String notes,
  }) = _DebtOut;

  factory DebtOut.fromJson(Map<String, dynamic> json) =>
      _$DebtOutFromJson(json);
}

// ─── Finance Event Models ─────────────────────────────────────────────────────

@freezed
class FinanceEventCreate with _$FinanceEventCreate {
  const factory FinanceEventCreate({
    required String name,
    @Default('') String description,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  }) = _FinanceEventCreate;

  factory FinanceEventCreate.fromJson(Map<String, dynamic> json) =>
      _$FinanceEventCreateFromJson(json);
}

@freezed
class FinanceEventUpdate with _$FinanceEventUpdate {
  const factory FinanceEventUpdate({
    String? name,
    String? description,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  }) = _FinanceEventUpdate;

  factory FinanceEventUpdate.fromJson(Map<String, dynamic> json) =>
      _$FinanceEventUpdateFromJson(json);
}

@freezed
class FinanceEventOut with _$FinanceEventOut {
  const factory FinanceEventOut({
    required String id,
    required String name,
    @Default('') String description,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
    @JsonKey(name: 'total_spend') @Default(0.0) double totalSpend,
  }) = _FinanceEventOut;

  factory FinanceEventOut.fromJson(Map<String, dynamic> json) =>
      _$FinanceEventOutFromJson(json);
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
