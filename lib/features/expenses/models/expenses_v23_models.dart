// Expenses module — Freezed models aligned with Hoomi backend v2.3 contract.
// Adds Phase 22 (async imports), Phase 23 (merchant clustering), and
// Phase 24 (envelope budgeting) DTOs to the v1.x surface in
// `expenses_models.dart`.
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/api/api_date.dart';

part 'expenses_v23_models.freezed.dart';
part 'expenses_v23_models.g.dart';

// ─── Phase 22 — Async imports ────────────────────────────────────────────────

@freezed
abstract class ImportJobEnqueueOut with _$ImportJobEnqueueOut {
  const factory ImportJobEnqueueOut({
    @JsonKey(name: 'job_id') required String jobId,
  }) = _ImportJobEnqueueOut;

  factory ImportJobEnqueueOut.fromJson(Map<String, dynamic> json) =>
      _$ImportJobEnqueueOutFromJson(json);
}

enum ImportJobStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('processing')
  processing,
  @JsonValue('completed')
  completed,
  @JsonValue('failed')
  failed,
  @JsonValue('cancelled')
  cancelled,
}

@freezed
abstract class ImportJobOut with _$ImportJobOut {
  const factory ImportJobOut({
    @JsonKey(name: 'job_id') required String jobId,
    @JsonKey(name: 'job_type') @Default('') String jobType,
    @Default('pending') String status,
    @JsonKey(name: 'retry_count') @Default(0) int retryCount,
    @JsonKey(name: 'error_message') @Default('') String errorMessage,
    @JsonKey(name: 'rows_processed') @Default(0) int rowsProcessed,
    @JsonKey(name: 'total_rows') @Default(0) int totalRows,
    @Default(0) int inserted,
    @Default(0) int skipped,
    @Default(0) int failed,
    @JsonKey(name: 'created_at_ms') @Default(0) int createdAtMs,
    @JsonKey(name: 'updated_at_ms') @Default(0) int updatedAtMs,
  }) = _ImportJobOut;

  factory ImportJobOut.fromJson(Map<String, dynamic> json) =>
      _$ImportJobOutFromJson(json);
}

// ─── Phase 23 — Merchant clustering ─────────────────────────────────────────

enum MerchantClusterStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('accepted')
  accepted,
  @JsonValue('rejected')
  rejected,
}

@freezed
abstract class MerchantClusterOut with _$MerchantClusterOut {
  const factory MerchantClusterOut({
    required String id,
    @JsonKey(name: 'batch_id') @Default('') String batchId,
    @JsonKey(name: 'canonical_name') @Default('') String canonicalName,
    @JsonKey(name: 'member_count') @Default(0) int memberCount,
    @JsonKey(name: 'transaction_count') @Default(0) int transactionCount,
    @JsonKey(name: 'sample_merchants')
    @Default(<String>[])
    List<String> sampleMerchants,
    @Default('pending') String status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _MerchantClusterOut;

  factory MerchantClusterOut.fromJson(Map<String, dynamic> json) =>
      _$MerchantClusterOutFromJson(json);
}

enum NormalizationRuleStatus {
  @JsonValue('active')
  active,
  @JsonValue('inactive')
  inactive,
}

@freezed
abstract class NormalizationRuleOut with _$NormalizationRuleOut {
  const factory NormalizationRuleOut({
    required String id,
    @JsonKey(name: 'batch_id') @Default('') String batchId,
    @JsonKey(name: 'cluster_id') @Default('') String clusterId,
    @Default(<String>[]) List<String> pattern,
    @Default('') String replacement,
    @JsonKey(name: 'target_field') @Default('merchant') String targetField,
    @JsonKey(name: 'category_id') @Default('') String categoryId,
    @Default('active') String status,
    @Default(true) bool active,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _NormalizationRuleOut;

  factory NormalizationRuleOut.fromJson(Map<String, dynamic> json) =>
      _$NormalizationRuleOutFromJson(json);
}

@freezed
abstract class ClusterAcceptRequest with _$ClusterAcceptRequest {
  const factory ClusterAcceptRequest({
    @JsonKey(name: 'canonical_name') required String canonicalName,
    @JsonKey(name: 'category_id') String? categoryId,
  }) = _ClusterAcceptRequest;

  factory ClusterAcceptRequest.fromJson(Map<String, dynamic> json) =>
      _$ClusterAcceptRequestFromJson(json);
}

// ─── Phase 24 — Envelope budgeting ───────────────────────────────────────────

enum EnvelopeKind {
  @JsonValue('goal')
  goal,
  @JsonValue('expense')
  expense,
}

enum EnvelopeStatus {
  @JsonValue('active')
  active,
  @JsonValue('completed')
  completed,
  @JsonValue('archived')
  archived,
}

enum EnvelopeCadence {
  @JsonValue('monthly')
  monthly,
  @JsonValue('biweekly')
  biweekly,
  @JsonValue('weekly')
  weekly,
}

enum ProjectedStatus {
  @JsonValue('behind')
  behind,
  @JsonValue('on_track')
  onTrack,
  @JsonValue('ahead')
  ahead,
}

enum FundingEventStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('applied')
  applied,
  @JsonValue('skipped')
  skipped,
}

@freezed
abstract class EnvelopeOutV2 with _$EnvelopeOutV2 {
  const factory EnvelopeOutV2({
    required String id,
    @JsonKey(name: 'groupId') @Default('') String groupId,
    @Default('') String name,
    @Default('expense') String kind,
    @JsonKey(name: 'targetAmount') @Default('0') String targetAmount,
    @Default('EUR') String currency,
    @JsonKey(name: 'fundingAccountId') @Default('') String fundingAccountId,
    @JsonKey(name: 'currentBalance') @Default('0') String currentBalance,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? dueDate,
    @Default('active') String status,
    @Default('monthly') String cadence,
    @JsonKey(name: 'amountPerOccurrence')
    @Default('0')
    String amountPerOccurrence,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? startDate,
    @JsonKey(name: 'rolloverSurplus') @Default(false) bool rolloverSurplus,
    @JsonKey(name: 'rolloverBalance') @Default('0') String rolloverBalance,
    @Default('') String notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _EnvelopeOutV2;

  factory EnvelopeOutV2.fromJson(Map<String, dynamic> json) =>
      _$EnvelopeOutV2FromJson(json);
}

@freezed
abstract class EnvelopeCreate with _$EnvelopeCreate {
  const factory EnvelopeCreate({
    required String name,
    required String kind,
    @JsonKey(name: 'targetAmount') required String targetAmount,
    required String currency,
    @JsonKey(name: 'fundingAccountId') required String fundingAccountId,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    required DateTime? dueDate,
    required String cadence,
    @JsonKey(name: 'amountPerOccurrence') required String amountPerOccurrence,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? startDate,
    @JsonKey(name: 'rolloverSurplus') @Default(false) bool rolloverSurplus,
    String? notes,
  }) = _EnvelopeCreate;

  factory EnvelopeCreate.fromJson(Map<String, dynamic> json) =>
      _$EnvelopeCreateFromJson(json);
}

@freezed
abstract class EnvelopeUpdate with _$EnvelopeUpdate {
  const factory EnvelopeUpdate({
    String? name,
    @JsonKey(name: 'targetAmount') String? targetAmount,
    String? currency,
    @JsonKey(name: 'fundingAccountId') String? fundingAccountId,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? dueDate,
    String? cadence,
    @JsonKey(name: 'amountPerOccurrence') String? amountPerOccurrence,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? startDate,
    @JsonKey(name: 'rolloverSurplus') bool? rolloverSurplus,
    String? notes,
  }) = _EnvelopeUpdate;

  factory EnvelopeUpdate.fromJson(Map<String, dynamic> json) =>
      _$EnvelopeUpdateFromJson(json);
}

@freezed
abstract class EnvelopeForecastOutV2 with _$EnvelopeForecastOutV2 {
  const factory EnvelopeForecastOutV2({
    @JsonKey(name: 'envelopeId') required String envelopeId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? projectionDate,
    @JsonKey(name: 'projectedBalance') @Default('0') String projectedBalance,
    @JsonKey(name: 'projectedStatus')
    @Default('on_track')
    String projectedStatus,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? computedAt,
  }) = _EnvelopeForecastOutV2;

  factory EnvelopeForecastOutV2.fromJson(Map<String, dynamic> json) =>
      _$EnvelopeForecastOutV2FromJson(json);
}

@freezed
abstract class FundingEventOutV2 with _$FundingEventOutV2 {
  const factory FundingEventOutV2({
    required String id,
    @JsonKey(name: 'envelopeId') @Default('') String envelopeId,
    @JsonKey(name: 'scheduleId') String? scheduleId,
    @JsonKey(name: 'accountId') @Default('') String accountId,
    @Default('0') String amount,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? occurredAt,
    @Default('applied') String status,
    @JsonKey(name: 'allocationTxId') String? allocationTxId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  }) = _FundingEventOutV2;

  factory FundingEventOutV2.fromJson(Map<String, dynamic> json) =>
      _$FundingEventOutV2FromJson(json);
}

// ─── Local helpers (mirrors expenses_models.dart) ───────────────────────────

DateTime? _nullableDateTimeFromJson(Object? value) {
  if (value == null) return null;
  if (value is String) {
    return DateTime.tryParse(value);
  }
  return null;
}

DateTime? _nullableDateOnlyFromJson(Object? value) {
  if (value == null) return null;
  if (value is String) {
    final iso = value.length >= 10 ? value.substring(0, 10) : value;
    return DateTime.tryParse(iso);
  }
  return null;
}
