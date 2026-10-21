// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'utilities_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MeterCreateImpl _$$MeterCreateImplFromJson(Map<String, dynamic> json) =>
    _$MeterCreateImpl(
      name: json['name'] as String,
      type: $enumDecode(_$MeterTypeEnumMap, json['type']),
      unit: json['unit'] as String,
      icon: json['icon'] as String? ?? 'bolt',
      meterNumber: json['meterNumber'] as String?,
      notes: json['notes'] as String? ?? '',
      active: json['active'] as bool? ?? true,
      sumDevices: json['sumDevices'] as bool? ?? false,
    );

Map<String, dynamic> _$$MeterCreateImplToJson(_$MeterCreateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': _$MeterTypeEnumMap[instance.type]!,
      'unit': instance.unit,
      'icon': instance.icon,
      'meterNumber': instance.meterNumber,
      'notes': instance.notes,
      'active': instance.active,
      'sumDevices': instance.sumDevices,
    };

const _$MeterTypeEnumMap = {
  MeterType.electricity: 'electricity',
  MeterType.gas: 'gas',
  MeterType.water: 'water',
  MeterType.heating: 'heating',
  MeterType.heat: 'heat',
  MeterType.solar: 'solar',
  MeterType.other: 'other',
};

_$MeterUpdateImpl _$$MeterUpdateImplFromJson(Map<String, dynamic> json) =>
    _$MeterUpdateImpl(
      name: json['name'] as String?,
      type: $enumDecodeNullable(_$MeterTypeEnumMap, json['type']),
      unit: json['unit'] as String?,
      icon: json['icon'] as String?,
      meterNumber: json['meterNumber'] as String?,
      notes: json['notes'] as String?,
      active: json['active'] as bool?,
      sumDevices: json['sumDevices'] as bool?,
    );

Map<String, dynamic> _$$MeterUpdateImplToJson(_$MeterUpdateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': _$MeterTypeEnumMap[instance.type],
      'unit': instance.unit,
      'icon': instance.icon,
      'meterNumber': instance.meterNumber,
      'notes': instance.notes,
      'active': instance.active,
      'sumDevices': instance.sumDevices,
    };

_$MeterOutImpl _$$MeterOutImplFromJson(Map<String, dynamic> json) =>
    _$MeterOutImpl(
      id: json['id'] as String,
      groupId: json['groupId'] as String,
      name: json['name'] as String,
      type: $enumDecode(_$MeterTypeEnumMap, json['type']),
      unit: json['unit'] as String,
      icon: json['icon'] as String?,
      meterNumber: json['meterNumber'] as String?,
      notes: json['notes'] as String? ?? '',
      active: json['active'] as bool? ?? true,
      sumDevices: json['sumDevices'] as bool? ?? false,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
      lastReadingAt: _nullableDateTimeFromJson(json['lastReadingAt']),
    );

Map<String, dynamic> _$$MeterOutImplToJson(_$MeterOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'groupId': instance.groupId,
      'name': instance.name,
      'type': _$MeterTypeEnumMap[instance.type]!,
      'unit': instance.unit,
      'icon': instance.icon,
      'meterNumber': instance.meterNumber,
      'notes': instance.notes,
      'active': instance.active,
      'sumDevices': instance.sumDevices,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
      'lastReadingAt': apiDateTimeOrNull(instance.lastReadingAt),
    };

_$MeterContractCreateImpl _$$MeterContractCreateImplFromJson(
  Map<String, dynamic> json,
) => _$MeterContractCreateImpl(
  billingModel: $enumDecode(_$BillingModelEnumMap, json['billingModel']),
  provider: json['provider'] as String? ?? '',
  contractNumber: json['contractNumber'] as String?,
  currency: json['currency'] as String? ?? 'EUR',
  periodKind: $enumDecode(_$PeriodKindEnumMap, json['periodKind']),
  periodStart: _dateTimeFromJson(json['periodStart']),
  validFrom: _dateTimeFromJson(json['validFrom']),
  validUntil: _nullableDateTimeFromJson(json['validUntil']),
  autoRenew: json['autoRenew'] as bool? ?? false,
  basePrice: (json['basePrice'] as num?)?.toDouble() ?? 0.0,
  includedUnits: (json['includedUnits'] as num?)?.toDouble() ?? 0.0,
  unitRate: (json['unitRate'] as num?)?.toDouble() ?? 0.0,
  standingCharge: (json['standingCharge'] as num?)?.toDouble() ?? 0.0,
  standingChargeCycle:
      $enumDecodeNullable(
        _$StandingChargeCycleEnumMap,
        json['standingChargeCycle'],
      ) ??
      StandingChargeCycle.none,
  prepaymentAmount: (json['prepaymentAmount'] as num?)?.toDouble() ?? 0.0,
  prepaymentCycle:
      $enumDecodeNullable(_$PrepaymentCycleEnumMap, json['prepaymentCycle']) ??
      PrepaymentCycle.monthly,
  notes: json['notes'] as String? ?? '',
  allowanceWarnPercent:
      (json['allowanceWarnPercent'] as num?)?.toDouble() ?? 90.0,
);

Map<String, dynamic> _$$MeterContractCreateImplToJson(
  _$MeterContractCreateImpl instance,
) => <String, dynamic>{
  'billingModel': _$BillingModelEnumMap[instance.billingModel]!,
  'provider': instance.provider,
  'contractNumber': instance.contractNumber,
  'currency': instance.currency,
  'periodKind': _$PeriodKindEnumMap[instance.periodKind]!,
  'periodStart': apiDateWithMidnightUTC(instance.periodStart),
  'validFrom': apiDateWithMidnightUTC(instance.validFrom),
  'validUntil': apiDateWithMidnightUTCOrNull(instance.validUntil),
  'autoRenew': instance.autoRenew,
  'basePrice': instance.basePrice,
  'includedUnits': instance.includedUnits,
  'unitRate': instance.unitRate,
  'standingCharge': instance.standingCharge,
  'standingChargeCycle':
      _$StandingChargeCycleEnumMap[instance.standingChargeCycle]!,
  'prepaymentAmount': instance.prepaymentAmount,
  'prepaymentCycle': _$PrepaymentCycleEnumMap[instance.prepaymentCycle]!,
  'notes': instance.notes,
  'allowanceWarnPercent': instance.allowanceWarnPercent,
};

const _$BillingModelEnumMap = {
  BillingModel.perUnit: 'per_unit',
  BillingModel.allowance: 'allowance',
  BillingModel.flatRate: 'flat_rate',
};

const _$PeriodKindEnumMap = {
  PeriodKind.monthly: 'monthly',
  PeriodKind.quarterly: 'quarterly',
  PeriodKind.yearly: 'yearly',
};

const _$StandingChargeCycleEnumMap = {
  StandingChargeCycle.none: 'none',
  StandingChargeCycle.daily: 'daily',
  StandingChargeCycle.monthly: 'monthly',
  StandingChargeCycle.yearly: 'yearly',
};

const _$PrepaymentCycleEnumMap = {
  PrepaymentCycle.monthly: 'monthly',
  PrepaymentCycle.quarterly: 'quarterly',
  PrepaymentCycle.yearly: 'yearly',
};

_$MeterContractUpdateImpl _$$MeterContractUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$MeterContractUpdateImpl(
  billingModel: $enumDecodeNullable(
    _$BillingModelEnumMap,
    json['billingModel'],
  ),
  provider: json['provider'] as String?,
  contractNumber: json['contractNumber'] as String?,
  currency: json['currency'] as String?,
  periodKind: $enumDecodeNullable(_$PeriodKindEnumMap, json['periodKind']),
  periodStart: _nullableDateTimeFromJson(json['periodStart']),
  validFrom: _nullableDateTimeFromJson(json['validFrom']),
  validUntil: _nullableDateTimeFromJson(json['validUntil']),
  clearValidUntil: json['clearValidUntil'] as bool? ?? false,
  autoRenew: json['autoRenew'] as bool?,
  basePrice: (json['basePrice'] as num?)?.toDouble(),
  includedUnits: (json['includedUnits'] as num?)?.toDouble(),
  unitRate: (json['unitRate'] as num?)?.toDouble(),
  standingCharge: (json['standingCharge'] as num?)?.toDouble(),
  standingChargeCycle: $enumDecodeNullable(
    _$StandingChargeCycleEnumMap,
    json['standingChargeCycle'],
  ),
  prepaymentAmount: (json['prepaymentAmount'] as num?)?.toDouble(),
  prepaymentCycle: $enumDecodeNullable(
    _$PrepaymentCycleEnumMap,
    json['prepaymentCycle'],
  ),
  notes: json['notes'] as String?,
  allowanceWarnPercent: (json['allowanceWarnPercent'] as num?)?.toDouble(),
);

Map<String, dynamic> _$$MeterContractUpdateImplToJson(
  _$MeterContractUpdateImpl instance,
) => <String, dynamic>{
  'billingModel': _$BillingModelEnumMap[instance.billingModel],
  'provider': instance.provider,
  'contractNumber': instance.contractNumber,
  'currency': instance.currency,
  'periodKind': _$PeriodKindEnumMap[instance.periodKind],
  'periodStart': apiDateWithMidnightUTCOrNull(instance.periodStart),
  'validFrom': apiDateWithMidnightUTCOrNull(instance.validFrom),
  'validUntil': apiDateWithMidnightUTCOrNull(instance.validUntil),
  'clearValidUntil': instance.clearValidUntil,
  'autoRenew': instance.autoRenew,
  'basePrice': instance.basePrice,
  'includedUnits': instance.includedUnits,
  'unitRate': instance.unitRate,
  'standingCharge': instance.standingCharge,
  'standingChargeCycle':
      _$StandingChargeCycleEnumMap[instance.standingChargeCycle],
  'prepaymentAmount': instance.prepaymentAmount,
  'prepaymentCycle': _$PrepaymentCycleEnumMap[instance.prepaymentCycle],
  'notes': instance.notes,
  'allowanceWarnPercent': instance.allowanceWarnPercent,
};

_$MeterContractOutImpl _$$MeterContractOutImplFromJson(
  Map<String, dynamic> json,
) => _$MeterContractOutImpl(
  id: json['id'] as String,
  groupId: json['groupId'] as String,
  meterId: json['meterId'] as String,
  billingModel: $enumDecode(_$BillingModelEnumMap, json['billingModel']),
  provider: json['provider'] as String,
  contractNumber: json['contractNumber'] as String?,
  currency: json['currency'] as String,
  periodKind: $enumDecode(_$PeriodKindEnumMap, json['periodKind']),
  periodStart: _dateTimeFromJson(json['periodStart']),
  validFrom: _dateTimeFromJson(json['validFrom']),
  validUntil: _nullableDateTimeFromJson(json['validUntil']),
  autoRenew: json['autoRenew'] as bool,
  basePrice: (json['basePrice'] as num?)?.toDouble() ?? 0.0,
  includedUnits: (json['includedUnits'] as num?)?.toDouble() ?? 0.0,
  unitRate: (json['unitRate'] as num?)?.toDouble() ?? 0.0,
  standingCharge: (json['standingCharge'] as num?)?.toDouble() ?? 0.0,
  standingChargeCycle:
      $enumDecodeNullable(
        _$StandingChargeCycleEnumMap,
        json['standingChargeCycle'],
      ) ??
      StandingChargeCycle.none,
  prepaymentAmount: (json['prepaymentAmount'] as num?)?.toDouble() ?? 0.0,
  prepaymentCycle:
      $enumDecodeNullable(_$PrepaymentCycleEnumMap, json['prepaymentCycle']) ??
      PrepaymentCycle.monthly,
  notes: json['notes'] as String? ?? '',
  allowanceWarnPercent:
      (json['allowanceWarnPercent'] as num?)?.toDouble() ?? 90.0,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$$MeterContractOutImplToJson(
  _$MeterContractOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'groupId': instance.groupId,
  'meterId': instance.meterId,
  'billingModel': _$BillingModelEnumMap[instance.billingModel]!,
  'provider': instance.provider,
  'contractNumber': instance.contractNumber,
  'currency': instance.currency,
  'periodKind': _$PeriodKindEnumMap[instance.periodKind]!,
  'periodStart': apiDateWithMidnightUTC(instance.periodStart),
  'validFrom': apiDateWithMidnightUTC(instance.validFrom),
  'validUntil': apiDateWithMidnightUTCOrNull(instance.validUntil),
  'autoRenew': instance.autoRenew,
  'basePrice': instance.basePrice,
  'includedUnits': instance.includedUnits,
  'unitRate': instance.unitRate,
  'standingCharge': instance.standingCharge,
  'standingChargeCycle':
      _$StandingChargeCycleEnumMap[instance.standingChargeCycle]!,
  'prepaymentAmount': instance.prepaymentAmount,
  'prepaymentCycle': _$PrepaymentCycleEnumMap[instance.prepaymentCycle]!,
  'notes': instance.notes,
  'allowanceWarnPercent': instance.allowanceWarnPercent,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
};

_$PrepaymentAdjustmentCreateImpl _$$PrepaymentAdjustmentCreateImplFromJson(
  Map<String, dynamic> json,
) => _$PrepaymentAdjustmentCreateImpl(
  amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
  effectiveFrom: _dateTimeFromJson(json['effectiveFrom']),
  note: json['note'] as String? ?? '',
);

Map<String, dynamic> _$$PrepaymentAdjustmentCreateImplToJson(
  _$PrepaymentAdjustmentCreateImpl instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'effectiveFrom': apiDateWithMidnightUTC(instance.effectiveFrom),
  'note': instance.note,
};

_$PrepaymentAdjustmentUpdateImpl _$$PrepaymentAdjustmentUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$PrepaymentAdjustmentUpdateImpl(
  amount: (json['amount'] as num?)?.toDouble(),
  effectiveFrom: _nullableDateTimeFromJson(json['effectiveFrom']),
  note: json['note'] as String?,
);

Map<String, dynamic> _$$PrepaymentAdjustmentUpdateImplToJson(
  _$PrepaymentAdjustmentUpdateImpl instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'effectiveFrom': apiDateWithMidnightUTCOrNull(instance.effectiveFrom),
  'note': instance.note,
};

_$PrepaymentAdjustmentOutImpl _$$PrepaymentAdjustmentOutImplFromJson(
  Map<String, dynamic> json,
) => _$PrepaymentAdjustmentOutImpl(
  id: json['id'] as String,
  groupId: json['groupId'] as String,
  contractId: json['contractId'] as String,
  amount: (json['amount'] as num).toDouble(),
  effectiveFrom: _dateTimeFromJson(json['effectiveFrom']),
  note: json['note'] as String? ?? '',
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$$PrepaymentAdjustmentOutImplToJson(
  _$PrepaymentAdjustmentOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'groupId': instance.groupId,
  'contractId': instance.contractId,
  'amount': instance.amount,
  'effectiveFrom': apiDateWithMidnightUTC(instance.effectiveFrom),
  'note': instance.note,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
};

_$MeterPaymentCreateImpl _$$MeterPaymentCreateImplFromJson(
  Map<String, dynamic> json,
) => _$MeterPaymentCreateImpl(
  amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
  paidAt: _dateTimeFromJson(json['paidAt']),
  note: json['note'] as String? ?? '',
);

Map<String, dynamic> _$$MeterPaymentCreateImplToJson(
  _$MeterPaymentCreateImpl instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'paidAt': apiDateTime(instance.paidAt),
  'note': instance.note,
};

_$MeterPaymentUpdateImpl _$$MeterPaymentUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$MeterPaymentUpdateImpl(
  amount: (json['amount'] as num?)?.toDouble(),
  paidAt: _nullableDateTimeFromJson(json['paidAt']),
  note: json['note'] as String?,
);

Map<String, dynamic> _$$MeterPaymentUpdateImplToJson(
  _$MeterPaymentUpdateImpl instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'paidAt': apiDateTimeOrNull(instance.paidAt),
  'note': instance.note,
};

_$MeterPaymentOutImpl _$$MeterPaymentOutImplFromJson(
  Map<String, dynamic> json,
) => _$MeterPaymentOutImpl(
  id: json['id'] as String,
  groupId: json['groupId'] as String,
  contractId: json['contractId'] as String,
  amount: (json['amount'] as num).toDouble(),
  paidAt: _dateTimeFromJson(json['paidAt']),
  note: json['note'] as String? ?? '',
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$$MeterPaymentOutImplToJson(
  _$MeterPaymentOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'groupId': instance.groupId,
  'contractId': instance.contractId,
  'amount': instance.amount,
  'paidAt': apiDateTime(instance.paidAt),
  'note': instance.note,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
};

_$MeterDeviceCreateImpl _$$MeterDeviceCreateImplFromJson(
  Map<String, dynamic> json,
) => _$MeterDeviceCreateImpl(
  meterId: json['meterId'] as String,
  name: json['name'] as String,
  externalId: json['externalId'] as String?,
  icon: json['icon'] as String?,
  active: json['active'] as bool? ?? true,
);

Map<String, dynamic> _$$MeterDeviceCreateImplToJson(
  _$MeterDeviceCreateImpl instance,
) => <String, dynamic>{
  'meterId': instance.meterId,
  'name': instance.name,
  'externalId': instance.externalId,
  'icon': instance.icon,
  'active': instance.active,
};

_$MeterDeviceUpdateImpl _$$MeterDeviceUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$MeterDeviceUpdateImpl(
  name: json['name'] as String?,
  externalId: json['externalId'] as String?,
  icon: json['icon'] as String?,
  active: json['active'] as bool?,
);

Map<String, dynamic> _$$MeterDeviceUpdateImplToJson(
  _$MeterDeviceUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'externalId': instance.externalId,
  'icon': instance.icon,
  'active': instance.active,
};

_$MeterDeviceOutImpl _$$MeterDeviceOutImplFromJson(Map<String, dynamic> json) =>
    _$MeterDeviceOutImpl(
      id: json['id'] as String,
      groupId: json['groupId'] as String,
      meterId: json['meterId'] as String,
      name: json['name'] as String,
      externalId: json['externalId'] as String?,
      icon: json['icon'] as String?,
      active: json['active'] as bool? ?? true,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$MeterDeviceOutImplToJson(
  _$MeterDeviceOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'groupId': instance.groupId,
  'meterId': instance.meterId,
  'name': instance.name,
  'externalId': instance.externalId,
  'icon': instance.icon,
  'active': instance.active,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
};

_$MeterReadingCreateImpl _$$MeterReadingCreateImplFromJson(
  Map<String, dynamic> json,
) => _$MeterReadingCreateImpl(
  meterId: json['MeterID'] as String?,
  deviceId: json['deviceId'] as String?,
  value: (json['value'] as num).toDouble(),
  readingType: $enumDecode(_$ReadingTypeEnumMap, json['readingType']),
  readingAt: _dateTimeFromJson(json['readingAt']),
  source:
      $enumDecodeNullable(_$ReadingSourceEnumMap, json['source']) ??
      ReadingSource.manual,
  note: json['note'] as String? ?? '',
);

Map<String, dynamic> _$$MeterReadingCreateImplToJson(
  _$MeterReadingCreateImpl instance,
) => <String, dynamic>{
  'MeterID': instance.meterId,
  'deviceId': instance.deviceId,
  'value': instance.value,
  'readingType': _$ReadingTypeEnumMap[instance.readingType]!,
  'readingAt': apiDateTime(instance.readingAt),
  'source': _$ReadingSourceEnumMap[instance.source]!,
  'note': instance.note,
};

const _$ReadingTypeEnumMap = {
  ReadingType.cumulative: 'cumulative',
  ReadingType.delta: 'delta',
};

const _$ReadingSourceEnumMap = {
  ReadingSource.manual: 'manual',
  ReadingSource.api: 'api',
  ReadingSource.homeassistant: 'homeassistant',
  ReadingSource.import: 'import',
};

_$MeterReadingUpdateImpl _$$MeterReadingUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$MeterReadingUpdateImpl(
  value: (json['value'] as num?)?.toDouble(),
  readingAt: _nullableDateTimeFromJson(json['readingAt']),
  note: json['note'] as String?,
);

Map<String, dynamic> _$$MeterReadingUpdateImplToJson(
  _$MeterReadingUpdateImpl instance,
) => <String, dynamic>{
  'value': instance.value,
  'readingAt': apiDateTimeOrNull(instance.readingAt),
  'note': instance.note,
};

_$ImportReadingRowImpl _$$ImportReadingRowImplFromJson(
  Map<String, dynamic> json,
) => _$ImportReadingRowImpl(
  readingAt: _dateTimeFromJson(json['readingAt']),
  value: (json['value'] as num).toDouble(),
  readingType: $enumDecode(_$ReadingTypeEnumMap, json['readingType']),
  source:
      $enumDecodeNullable(_$ReadingSourceEnumMap, json['source']) ??
      ReadingSource.manual,
  deviceId: json['deviceId'] as String?,
  note: json['note'] as String? ?? '',
);

Map<String, dynamic> _$$ImportReadingRowImplToJson(
  _$ImportReadingRowImpl instance,
) => <String, dynamic>{
  'readingAt': apiDateTime(instance.readingAt),
  'value': instance.value,
  'readingType': _$ReadingTypeEnumMap[instance.readingType]!,
  'source': _$ReadingSourceEnumMap[instance.source]!,
  'deviceId': instance.deviceId,
  'note': instance.note,
};

_$ImportReadingsResultImpl _$$ImportReadingsResultImplFromJson(
  Map<String, dynamic> json,
) => _$ImportReadingsResultImpl(
  imported: (json['imported'] as num?)?.toInt() ?? 0,
  failed:
      (json['failed'] as List<dynamic>?)
          ?.map((e) => ImportRowError.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ImportReadingsResultImplToJson(
  _$ImportReadingsResultImpl instance,
) => <String, dynamic>{
  'imported': instance.imported,
  'failed': instance.failed,
};

_$ImportRowErrorImpl _$$ImportRowErrorImplFromJson(Map<String, dynamic> json) =>
    _$ImportRowErrorImpl(
      row: (json['row'] as num).toInt(),
      error: json['error'] as String,
    );

Map<String, dynamic> _$$ImportRowErrorImplToJson(
  _$ImportRowErrorImpl instance,
) => <String, dynamic>{'row': instance.row, 'error': instance.error};

_$IngestReadingItemImpl _$$IngestReadingItemImplFromJson(
  Map<String, dynamic> json,
) => _$IngestReadingItemImpl(
  meterId: json['meter_id'] as String,
  externalId: json['external_id'] as String?,
  type: json['type'] as String,
  value: (json['value'] as num).toDouble(),
  at: DateTime.parse(json['at'] as String),
  source: json['source'] as String?,
);

Map<String, dynamic> _$$IngestReadingItemImplToJson(
  _$IngestReadingItemImpl instance,
) => <String, dynamic>{
  'meter_id': instance.meterId,
  'external_id': instance.externalId,
  'type': instance.type,
  'value': instance.value,
  'at': instance.at.toIso8601String(),
  'source': instance.source,
};

_$IngestItemResultImpl _$$IngestItemResultImplFromJson(
  Map<String, dynamic> json,
) => _$IngestItemResultImpl(
  index: (json['index'] as num).toInt(),
  status: json['status'] as String,
  error: json['error'] as String?,
);

Map<String, dynamic> _$$IngestItemResultImplToJson(
  _$IngestItemResultImpl instance,
) => <String, dynamic>{
  'index': instance.index,
  'status': instance.status,
  'error': instance.error,
};

_$IngestResponseImpl _$$IngestResponseImplFromJson(Map<String, dynamic> json) =>
    _$IngestResponseImpl(
      accepted: (json['accepted'] as num?)?.toInt() ?? 0,
      duplicate: (json['duplicate'] as num?)?.toInt() ?? 0,
      errors: (json['errors'] as num?)?.toInt() ?? 0,
      results:
          (json['results'] as List<dynamic>?)
              ?.map((e) => IngestItemResult.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$IngestResponseImplToJson(
  _$IngestResponseImpl instance,
) => <String, dynamic>{
  'accepted': instance.accepted,
  'duplicate': instance.duplicate,
  'errors': instance.errors,
  'results': instance.results,
};

_$MeterReadingOutImpl _$$MeterReadingOutImplFromJson(
  Map<String, dynamic> json,
) => _$MeterReadingOutImpl(
  id: json['id'] as String,
  groupId: json['groupId'] as String,
  meterId: json['meterId'] as String,
  deviceId: json['deviceId'] as String?,
  value: (json['value'] as num).toDouble(),
  readingType: $enumDecode(_$ReadingTypeEnumMap, json['readingType']),
  readingAt: _dateTimeFromJson(json['readingAt']),
  source: $enumDecode(_$ReadingSourceEnumMap, json['source']),
  externalId: json['externalId'] as String?,
  note: json['note'] as String? ?? '',
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$$MeterReadingOutImplToJson(
  _$MeterReadingOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'groupId': instance.groupId,
  'meterId': instance.meterId,
  'deviceId': instance.deviceId,
  'value': instance.value,
  'readingType': _$ReadingTypeEnumMap[instance.readingType]!,
  'readingAt': apiDateTime(instance.readingAt),
  'source': _$ReadingSourceEnumMap[instance.source]!,
  'externalId': instance.externalId,
  'note': instance.note,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
};

_$CostResultImpl _$$CostResultImplFromJson(Map<String, dynamic> json) =>
    _$CostResultImpl(
      baseCost: (json['baseCost'] as num?)?.toDouble() ?? 0.0,
      overageCost: (json['overageCost'] as num?)?.toDouble() ?? 0.0,
      standingCost: (json['standingCost'] as num?)?.toDouble() ?? 0.0,
      total: (json['total'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$CostResultImplToJson(_$CostResultImpl instance) =>
    <String, dynamic>{
      'baseCost': instance.baseCost,
      'overageCost': instance.overageCost,
      'standingCost': instance.standingCost,
      'total': instance.total,
    };

_$ProjectionImpl _$$ProjectionImplFromJson(Map<String, dynamic> json) =>
    _$ProjectionImpl(
      projectedCost: (json['projectedCost'] as num?)?.toDouble() ?? 0.0,
      projectedPrepaid: (json['projectedPrepaid'] as num?)?.toDouble() ?? 0.0,
      projectedSettlement:
          (json['projectedSettlement'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$ProjectionImplToJson(_$ProjectionImpl instance) =>
    <String, dynamic>{
      'projectedCost': instance.projectedCost,
      'projectedPrepaid': instance.projectedPrepaid,
      'projectedSettlement': instance.projectedSettlement,
    };

_$TimeSeriesBucketImpl _$$TimeSeriesBucketImplFromJson(
  Map<String, dynamic> json,
) => _$TimeSeriesBucketImpl(
  at: DateTime.parse(json['at'] as String),
  consumption: (json['consumption'] as num?)?.toDouble() ?? 0.0,
  cost: (json['cost'] as num?)?.toDouble(),
);

Map<String, dynamic> _$$TimeSeriesBucketImplToJson(
  _$TimeSeriesBucketImpl instance,
) => <String, dynamic>{
  'at': instance.at.toIso8601String(),
  'consumption': instance.consumption,
  'cost': instance.cost,
};

_$DeviceBreakdownItemImpl _$$DeviceBreakdownItemImplFromJson(
  Map<String, dynamic> json,
) => _$DeviceBreakdownItemImpl(
  deviceId: json['deviceId'] as String,
  deviceName: json['deviceName'] as String,
  consumed: (json['consumed'] as num?)?.toDouble() ?? 0.0,
);

Map<String, dynamic> _$$DeviceBreakdownItemImplToJson(
  _$DeviceBreakdownItemImpl instance,
) => <String, dynamic>{
  'deviceId': instance.deviceId,
  'deviceName': instance.deviceName,
  'consumed': instance.consumed,
};

_$AnomalyOutImpl _$$AnomalyOutImplFromJson(Map<String, dynamic> json) =>
    _$AnomalyOutImpl(
      readingId: json['readingId'] as String,
      value: (json['value'] as num).toDouble(),
      readingAt: _dateTimeFromJson(json['readingAt']),
      mean: (json['mean'] as num?)?.toDouble() ?? 0.0,
      stdDev: (json['stdDev'] as num?)?.toDouble() ?? 0.0,
      deviation: (json['deviation'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$AnomalyOutImplToJson(_$AnomalyOutImpl instance) =>
    <String, dynamic>{
      'readingId': instance.readingId,
      'value': instance.value,
      'readingAt': apiDateTime(instance.readingAt),
      'mean': instance.mean,
      'stdDev': instance.stdDev,
      'deviation': instance.deviation,
    };

_$MeterStatsOutImpl _$$MeterStatsOutImplFromJson(Map<String, dynamic> json) =>
    _$MeterStatsOutImpl(
      meterId: json['meterId'] as String,
      currency: json['currency'] as String?,
      periodStart: _dateTimeFromJson(json['periodStart']),
      periodEnd: _dateTimeFromJson(json['periodEnd']),
      consumed: (json['consumed'] as num?)?.toDouble() ?? 0.0,
      costToDate: json['costToDate'] == null
          ? const CostResult()
          : CostResult.fromJson(json['costToDate'] as Map<String, dynamic>),
      prepaidToDate: (json['prepaidToDate'] as num?)?.toDouble() ?? 0.0,
      balance: (json['balance'] as num?)?.toDouble() ?? 0.0,
      projection: json['projection'] == null
          ? const Projection()
          : Projection.fromJson(json['projection'] as Map<String, dynamic>),
      deviceBreakdown:
          (json['deviceBreakdown'] as List<dynamic>?)
              ?.map(
                (e) => DeviceBreakdownItem.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      timeSeries:
          (json['timeSeries'] as List<dynamic>?)
              ?.map((e) => TimeSeriesBucket.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      anomalies:
          (json['anomalies'] as List<dynamic>?)
              ?.map((e) => AnomalyOut.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      comparison: json['comparison'] == null
          ? null
          : MeterStatsOut.fromJson(json['comparison'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$MeterStatsOutImplToJson(_$MeterStatsOutImpl instance) =>
    <String, dynamic>{
      'meterId': instance.meterId,
      'currency': instance.currency,
      'periodStart': apiDateWithMidnightUTC(instance.periodStart),
      'periodEnd': apiDateWithMidnightUTC(instance.periodEnd),
      'consumed': instance.consumed,
      'costToDate': instance.costToDate,
      'prepaidToDate': instance.prepaidToDate,
      'balance': instance.balance,
      'projection': instance.projection,
      'deviceBreakdown': instance.deviceBreakdown,
      'timeSeries': instance.timeSeries,
      'anomalies': instance.anomalies,
      'comparison': instance.comparison,
    };

_$StatsQueryImpl _$$StatsQueryImplFromJson(Map<String, dynamic> json) =>
    _$StatsQueryImpl(
      granularity: $enumDecodeNullable(
        _$StatsGranularityEnumMap,
        json['granularity'],
      ),
      from: json['from'] == null
          ? null
          : DateTime.parse(json['from'] as String),
      to: json['to'] == null ? null : DateTime.parse(json['to'] as String),
      compare: json['compare'] as String?,
    );

Map<String, dynamic> _$$StatsQueryImplToJson(_$StatsQueryImpl instance) =>
    <String, dynamic>{
      'granularity': _$StatsGranularityEnumMap[instance.granularity],
      'from': instance.from?.toIso8601String(),
      'to': instance.to?.toIso8601String(),
      'compare': instance.compare,
    };

const _$StatsGranularityEnumMap = {
  StatsGranularity.day: 'day',
  StatsGranularity.week: 'week',
  StatsGranularity.month: 'month',
  StatsGranularity.quarter: 'quarter',
  StatsGranularity.year: 'year',
};
