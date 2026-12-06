// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expenses_v23_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ImportJobEnqueueOut _$ImportJobEnqueueOutFromJson(Map<String, dynamic> json) =>
    _ImportJobEnqueueOut(jobId: json['job_id'] as String);

Map<String, dynamic> _$ImportJobEnqueueOutToJson(
  _ImportJobEnqueueOut instance,
) => <String, dynamic>{'job_id': instance.jobId};

_ImportJobOut _$ImportJobOutFromJson(Map<String, dynamic> json) =>
    _ImportJobOut(
      jobId: json['job_id'] as String,
      jobType: json['job_type'] as String? ?? '',
      status: json['status'] as String? ?? 'pending',
      retryCount: (json['retry_count'] as num?)?.toInt() ?? 0,
      errorMessage: json['error_message'] as String? ?? '',
      rowsProcessed: (json['rows_processed'] as num?)?.toInt() ?? 0,
      totalRows: (json['total_rows'] as num?)?.toInt() ?? 0,
      inserted: (json['inserted'] as num?)?.toInt() ?? 0,
      skipped: (json['skipped'] as num?)?.toInt() ?? 0,
      failed: (json['failed'] as num?)?.toInt() ?? 0,
      createdAtMs: (json['created_at_ms'] as num?)?.toInt() ?? 0,
      updatedAtMs: (json['updated_at_ms'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ImportJobOutToJson(_ImportJobOut instance) =>
    <String, dynamic>{
      'job_id': instance.jobId,
      'job_type': instance.jobType,
      'status': instance.status,
      'retry_count': instance.retryCount,
      'error_message': instance.errorMessage,
      'rows_processed': instance.rowsProcessed,
      'total_rows': instance.totalRows,
      'inserted': instance.inserted,
      'skipped': instance.skipped,
      'failed': instance.failed,
      'created_at_ms': instance.createdAtMs,
      'updated_at_ms': instance.updatedAtMs,
    };

_MerchantClusterOut _$MerchantClusterOutFromJson(Map<String, dynamic> json) =>
    _MerchantClusterOut(
      id: json['id'] as String,
      batchId: json['batch_id'] as String? ?? '',
      canonicalName: json['canonical_name'] as String? ?? '',
      memberCount: (json['member_count'] as num?)?.toInt() ?? 0,
      transactionCount: (json['transaction_count'] as num?)?.toInt() ?? 0,
      sampleMerchants:
          (json['sample_merchants'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      status: json['status'] as String? ?? 'pending',
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$MerchantClusterOutToJson(_MerchantClusterOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'batch_id': instance.batchId,
      'canonical_name': instance.canonicalName,
      'member_count': instance.memberCount,
      'transaction_count': instance.transactionCount,
      'sample_merchants': instance.sampleMerchants,
      'status': instance.status,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_NormalizationRuleOut _$NormalizationRuleOutFromJson(
  Map<String, dynamic> json,
) => _NormalizationRuleOut(
  id: json['id'] as String,
  batchId: json['batch_id'] as String? ?? '',
  clusterId: json['cluster_id'] as String? ?? '',
  pattern:
      (json['pattern'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  replacement: json['replacement'] as String? ?? '',
  targetField: json['target_field'] as String? ?? 'merchant',
  categoryId: json['category_id'] as String? ?? '',
  status: json['status'] as String? ?? 'active',
  active: json['active'] as bool? ?? true,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$NormalizationRuleOutToJson(
  _NormalizationRuleOut instance,
) => <String, dynamic>{
  'id': instance.id,
  'batch_id': instance.batchId,
  'cluster_id': instance.clusterId,
  'pattern': instance.pattern,
  'replacement': instance.replacement,
  'target_field': instance.targetField,
  'category_id': instance.categoryId,
  'status': instance.status,
  'active': instance.active,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
};

_ClusterAcceptRequest _$ClusterAcceptRequestFromJson(
  Map<String, dynamic> json,
) => _ClusterAcceptRequest(
  canonicalName: json['canonical_name'] as String,
  categoryId: json['category_id'] as String?,
);

Map<String, dynamic> _$ClusterAcceptRequestToJson(
  _ClusterAcceptRequest instance,
) => <String, dynamic>{
  'canonical_name': instance.canonicalName,
  'category_id': instance.categoryId,
};

_EnvelopeOutV2 _$EnvelopeOutV2FromJson(Map<String, dynamic> json) =>
    _EnvelopeOutV2(
      id: json['id'] as String,
      groupId: json['groupId'] as String? ?? '',
      name: json['name'] as String? ?? '',
      kind: json['kind'] as String? ?? 'expense',
      targetAmount: json['targetAmount'] as String? ?? '0',
      currency: json['currency'] as String? ?? 'EUR',
      fundingAccountId: json['fundingAccountId'] as String? ?? '',
      currentBalance: json['currentBalance'] as String? ?? '0',
      dueDate: _nullableDateOnlyFromJson(json['dueDate']),
      status: json['status'] as String? ?? 'active',
      cadence: json['cadence'] as String? ?? 'monthly',
      amountPerOccurrence: json['amountPerOccurrence'] as String? ?? '0',
      startDate: _nullableDateOnlyFromJson(json['startDate']),
      rolloverSurplus: json['rolloverSurplus'] as bool? ?? false,
      rolloverBalance: json['rolloverBalance'] as String? ?? '0',
      notes: json['notes'] as String? ?? '',
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$EnvelopeOutV2ToJson(_EnvelopeOutV2 instance) =>
    <String, dynamic>{
      'id': instance.id,
      'groupId': instance.groupId,
      'name': instance.name,
      'kind': instance.kind,
      'targetAmount': instance.targetAmount,
      'currency': instance.currency,
      'fundingAccountId': instance.fundingAccountId,
      'currentBalance': instance.currentBalance,
      'dueDate': apiDateOnlyOrNull(instance.dueDate),
      'status': instance.status,
      'cadence': instance.cadence,
      'amountPerOccurrence': instance.amountPerOccurrence,
      'startDate': apiDateOnlyOrNull(instance.startDate),
      'rolloverSurplus': instance.rolloverSurplus,
      'rolloverBalance': instance.rolloverBalance,
      'notes': instance.notes,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_EnvelopeCreate _$EnvelopeCreateFromJson(Map<String, dynamic> json) =>
    _EnvelopeCreate(
      name: json['name'] as String,
      kind: json['kind'] as String,
      targetAmount: json['targetAmount'] as String,
      currency: json['currency'] as String,
      fundingAccountId: json['fundingAccountId'] as String,
      dueDate: _nullableDateOnlyFromJson(json['dueDate']),
      cadence: json['cadence'] as String,
      amountPerOccurrence: json['amountPerOccurrence'] as String,
      startDate: _nullableDateOnlyFromJson(json['startDate']),
      rolloverSurplus: json['rolloverSurplus'] as bool? ?? false,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$EnvelopeCreateToJson(_EnvelopeCreate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'kind': instance.kind,
      'targetAmount': instance.targetAmount,
      'currency': instance.currency,
      'fundingAccountId': instance.fundingAccountId,
      'dueDate': apiDateWithMidnightUTCOrNull(instance.dueDate),
      'cadence': instance.cadence,
      'amountPerOccurrence': instance.amountPerOccurrence,
      'startDate': apiDateWithMidnightUTCOrNull(instance.startDate),
      'rolloverSurplus': instance.rolloverSurplus,
      'notes': instance.notes,
    };

_EnvelopeUpdate _$EnvelopeUpdateFromJson(Map<String, dynamic> json) =>
    _EnvelopeUpdate(
      name: json['name'] as String?,
      targetAmount: json['targetAmount'] as String?,
      currency: json['currency'] as String?,
      fundingAccountId: json['fundingAccountId'] as String?,
      dueDate: _nullableDateOnlyFromJson(json['dueDate']),
      cadence: json['cadence'] as String?,
      amountPerOccurrence: json['amountPerOccurrence'] as String?,
      startDate: _nullableDateOnlyFromJson(json['startDate']),
      rolloverSurplus: json['rolloverSurplus'] as bool?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$EnvelopeUpdateToJson(_EnvelopeUpdate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'targetAmount': instance.targetAmount,
      'currency': instance.currency,
      'fundingAccountId': instance.fundingAccountId,
      'dueDate': apiDateWithMidnightUTCOrNull(instance.dueDate),
      'cadence': instance.cadence,
      'amountPerOccurrence': instance.amountPerOccurrence,
      'startDate': apiDateWithMidnightUTCOrNull(instance.startDate),
      'rolloverSurplus': instance.rolloverSurplus,
      'notes': instance.notes,
    };

_EnvelopeForecastOutV2 _$EnvelopeForecastOutV2FromJson(
  Map<String, dynamic> json,
) => _EnvelopeForecastOutV2(
  envelopeId: json['envelopeId'] as String,
  projectionDate: _nullableDateOnlyFromJson(json['projectionDate']),
  projectedBalance: json['projectedBalance'] as String? ?? '0',
  projectedStatus: json['projectedStatus'] as String? ?? 'on_track',
  computedAt: _nullableDateTimeFromJson(json['computedAt']),
);

Map<String, dynamic> _$EnvelopeForecastOutV2ToJson(
  _EnvelopeForecastOutV2 instance,
) => <String, dynamic>{
  'envelopeId': instance.envelopeId,
  'projectionDate': apiDateOnlyOrNull(instance.projectionDate),
  'projectedBalance': instance.projectedBalance,
  'projectedStatus': instance.projectedStatus,
  'computedAt': apiDateTimeOrNull(instance.computedAt),
};

_FundingEventOutV2 _$FundingEventOutV2FromJson(Map<String, dynamic> json) =>
    _FundingEventOutV2(
      id: json['id'] as String,
      envelopeId: json['envelopeId'] as String? ?? '',
      scheduleId: json['scheduleId'] as String?,
      accountId: json['accountId'] as String? ?? '',
      amount: json['amount'] as String? ?? '0',
      occurredAt: _nullableDateTimeFromJson(json['occurredAt']),
      status: json['status'] as String? ?? 'applied',
      allocationTxId: json['allocationTxId'] as String?,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
    );

Map<String, dynamic> _$FundingEventOutV2ToJson(_FundingEventOutV2 instance) =>
    <String, dynamic>{
      'id': instance.id,
      'envelopeId': instance.envelopeId,
      'scheduleId': instance.scheduleId,
      'accountId': instance.accountId,
      'amount': instance.amount,
      'occurredAt': apiDateTimeOrNull(instance.occurredAt),
      'status': instance.status,
      'allocationTxId': instance.allocationTxId,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
    };
