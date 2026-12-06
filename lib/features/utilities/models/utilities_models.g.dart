// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'utilities_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MeterCreate _$MeterCreateFromJson(Map<String, dynamic> json) => _MeterCreate(
  name: json['name'] as String,
  type: $enumDecode(_$MeterTypeEnumMap, json['type']),
  unit: json['unit'] as String,
  icon: json['icon'] as String? ?? 'bolt',
  meterNumber: json['meterNumber'] as String?,
  notes: json['notes'] as String? ?? '',
  active: json['active'] as bool? ?? true,
  sumDevices: json['sumDevices'] as bool? ?? false,
);

Map<String, dynamic> _$MeterCreateToJson(_MeterCreate instance) =>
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

_MeterUpdate _$MeterUpdateFromJson(Map<String, dynamic> json) => _MeterUpdate(
  name: json['name'] as String?,
  type: $enumDecodeNullable(_$MeterTypeEnumMap, json['type']),
  unit: json['unit'] as String?,
  icon: json['icon'] as String?,
  meterNumber: json['meterNumber'] as String?,
  notes: json['notes'] as String?,
  active: json['active'] as bool?,
  sumDevices: json['sumDevices'] as bool?,
);

Map<String, dynamic> _$MeterUpdateToJson(_MeterUpdate instance) =>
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

_MeterOut _$MeterOutFromJson(Map<String, dynamic> json) => _MeterOut(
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

Map<String, dynamic> _$MeterOutToJson(_MeterOut instance) => <String, dynamic>{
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

_MeterContractCreate _$MeterContractCreateFromJson(Map<String, dynamic> json) =>
    _MeterContractCreate(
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
          $enumDecodeNullable(
            _$PrepaymentCycleEnumMap,
            json['prepaymentCycle'],
          ) ??
          PrepaymentCycle.monthly,
      notes: json['notes'] as String? ?? '',
      allowanceWarnPercent:
          (json['allowanceWarnPercent'] as num?)?.toDouble() ?? 90.0,
    );

Map<String, dynamic> _$MeterContractCreateToJson(
  _MeterContractCreate instance,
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

_MeterContractUpdate _$MeterContractUpdateFromJson(Map<String, dynamic> json) =>
    _MeterContractUpdate(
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

Map<String, dynamic> _$MeterContractUpdateToJson(
  _MeterContractUpdate instance,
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

_MeterContractOut _$MeterContractOutFromJson(Map<String, dynamic> json) =>
    _MeterContractOut(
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
          $enumDecodeNullable(
            _$PrepaymentCycleEnumMap,
            json['prepaymentCycle'],
          ) ??
          PrepaymentCycle.monthly,
      notes: json['notes'] as String? ?? '',
      allowanceWarnPercent:
          (json['allowanceWarnPercent'] as num?)?.toDouble() ?? 90.0,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$MeterContractOutToJson(_MeterContractOut instance) =>
    <String, dynamic>{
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

_PrepaymentAdjustmentCreate _$PrepaymentAdjustmentCreateFromJson(
  Map<String, dynamic> json,
) => _PrepaymentAdjustmentCreate(
  amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
  effectiveFrom: _dateTimeFromJson(json['effectiveFrom']),
  note: json['note'] as String? ?? '',
);

Map<String, dynamic> _$PrepaymentAdjustmentCreateToJson(
  _PrepaymentAdjustmentCreate instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'effectiveFrom': apiDateWithMidnightUTC(instance.effectiveFrom),
  'note': instance.note,
};

_PrepaymentAdjustmentUpdate _$PrepaymentAdjustmentUpdateFromJson(
  Map<String, dynamic> json,
) => _PrepaymentAdjustmentUpdate(
  amount: (json['amount'] as num?)?.toDouble(),
  effectiveFrom: _nullableDateTimeFromJson(json['effectiveFrom']),
  note: json['note'] as String?,
);

Map<String, dynamic> _$PrepaymentAdjustmentUpdateToJson(
  _PrepaymentAdjustmentUpdate instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'effectiveFrom': apiDateWithMidnightUTCOrNull(instance.effectiveFrom),
  'note': instance.note,
};

_PrepaymentAdjustmentOut _$PrepaymentAdjustmentOutFromJson(
  Map<String, dynamic> json,
) => _PrepaymentAdjustmentOut(
  id: json['id'] as String,
  groupId: json['groupId'] as String,
  contractId: json['contractId'] as String,
  amount: (json['amount'] as num).toDouble(),
  effectiveFrom: _dateTimeFromJson(json['effectiveFrom']),
  note: json['note'] as String? ?? '',
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$PrepaymentAdjustmentOutToJson(
  _PrepaymentAdjustmentOut instance,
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

_MeterPaymentCreate _$MeterPaymentCreateFromJson(Map<String, dynamic> json) =>
    _MeterPaymentCreate(
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      paidAt: _dateTimeFromJson(json['paidAt']),
      note: json['note'] as String? ?? '',
    );

Map<String, dynamic> _$MeterPaymentCreateToJson(_MeterPaymentCreate instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'paidAt': apiDateTime(instance.paidAt),
      'note': instance.note,
    };

_MeterPaymentUpdate _$MeterPaymentUpdateFromJson(Map<String, dynamic> json) =>
    _MeterPaymentUpdate(
      amount: (json['amount'] as num?)?.toDouble(),
      paidAt: _nullableDateTimeFromJson(json['paidAt']),
      note: json['note'] as String?,
    );

Map<String, dynamic> _$MeterPaymentUpdateToJson(_MeterPaymentUpdate instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'paidAt': apiDateTimeOrNull(instance.paidAt),
      'note': instance.note,
    };

_MeterPaymentOut _$MeterPaymentOutFromJson(Map<String, dynamic> json) =>
    _MeterPaymentOut(
      id: json['id'] as String,
      groupId: json['groupId'] as String,
      contractId: json['contractId'] as String,
      amount: (json['amount'] as num).toDouble(),
      paidAt: _dateTimeFromJson(json['paidAt']),
      note: json['note'] as String? ?? '',
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$MeterPaymentOutToJson(_MeterPaymentOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'groupId': instance.groupId,
      'contractId': instance.contractId,
      'amount': instance.amount,
      'paidAt': apiDateTime(instance.paidAt),
      'note': instance.note,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_MeterDeviceCreate _$MeterDeviceCreateFromJson(Map<String, dynamic> json) =>
    _MeterDeviceCreate(
      meterId: json['meterId'] as String,
      name: json['name'] as String,
      externalId: json['externalId'] as String?,
      icon: json['icon'] as String?,
      active: json['active'] as bool? ?? true,
    );

Map<String, dynamic> _$MeterDeviceCreateToJson(_MeterDeviceCreate instance) =>
    <String, dynamic>{
      'meterId': instance.meterId,
      'name': instance.name,
      'externalId': instance.externalId,
      'icon': instance.icon,
      'active': instance.active,
    };

_MeterDeviceUpdate _$MeterDeviceUpdateFromJson(Map<String, dynamic> json) =>
    _MeterDeviceUpdate(
      name: json['name'] as String?,
      externalId: json['externalId'] as String?,
      icon: json['icon'] as String?,
      active: json['active'] as bool?,
    );

Map<String, dynamic> _$MeterDeviceUpdateToJson(_MeterDeviceUpdate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'externalId': instance.externalId,
      'icon': instance.icon,
      'active': instance.active,
    };

_MeterDeviceOut _$MeterDeviceOutFromJson(Map<String, dynamic> json) =>
    _MeterDeviceOut(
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

Map<String, dynamic> _$MeterDeviceOutToJson(_MeterDeviceOut instance) =>
    <String, dynamic>{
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

_MeterReadingCreate _$MeterReadingCreateFromJson(Map<String, dynamic> json) =>
    _MeterReadingCreate(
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

Map<String, dynamic> _$MeterReadingCreateToJson(_MeterReadingCreate instance) =>
    <String, dynamic>{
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

_MeterReadingUpdate _$MeterReadingUpdateFromJson(Map<String, dynamic> json) =>
    _MeterReadingUpdate(
      value: (json['value'] as num?)?.toDouble(),
      readingAt: _nullableDateTimeFromJson(json['readingAt']),
      note: json['note'] as String?,
    );

Map<String, dynamic> _$MeterReadingUpdateToJson(_MeterReadingUpdate instance) =>
    <String, dynamic>{
      'value': instance.value,
      'readingAt': apiDateTimeOrNull(instance.readingAt),
      'note': instance.note,
    };

_ImportReadingRow _$ImportReadingRowFromJson(Map<String, dynamic> json) =>
    _ImportReadingRow(
      readingAt: _dateTimeFromJson(json['readingAt']),
      value: (json['value'] as num).toDouble(),
      readingType: $enumDecode(_$ReadingTypeEnumMap, json['readingType']),
      source:
          $enumDecodeNullable(_$ReadingSourceEnumMap, json['source']) ??
          ReadingSource.manual,
      deviceId: json['deviceId'] as String?,
      note: json['note'] as String? ?? '',
    );

Map<String, dynamic> _$ImportReadingRowToJson(_ImportReadingRow instance) =>
    <String, dynamic>{
      'readingAt': apiDateTime(instance.readingAt),
      'value': instance.value,
      'readingType': _$ReadingTypeEnumMap[instance.readingType]!,
      'source': _$ReadingSourceEnumMap[instance.source]!,
      'deviceId': instance.deviceId,
      'note': instance.note,
    };

_ImportReadingsResult _$ImportReadingsResultFromJson(
  Map<String, dynamic> json,
) => _ImportReadingsResult(
  imported: (json['imported'] as num?)?.toInt() ?? 0,
  failed:
      (json['failed'] as List<dynamic>?)
          ?.map((e) => ImportRowError.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$ImportReadingsResultToJson(
  _ImportReadingsResult instance,
) => <String, dynamic>{
  'imported': instance.imported,
  'failed': instance.failed,
};

_ImportRowError _$ImportRowErrorFromJson(Map<String, dynamic> json) =>
    _ImportRowError(
      row: (json['row'] as num).toInt(),
      error: json['error'] as String,
    );

Map<String, dynamic> _$ImportRowErrorToJson(_ImportRowError instance) =>
    <String, dynamic>{'row': instance.row, 'error': instance.error};

_IngestReadingItem _$IngestReadingItemFromJson(Map<String, dynamic> json) =>
    _IngestReadingItem(
      meterId: json['meter_id'] as String,
      externalId: json['external_id'] as String?,
      type: json['type'] as String,
      value: (json['value'] as num).toDouble(),
      at: DateTime.parse(json['at'] as String),
      source: json['source'] as String?,
    );

Map<String, dynamic> _$IngestReadingItemToJson(_IngestReadingItem instance) =>
    <String, dynamic>{
      'meter_id': instance.meterId,
      'external_id': instance.externalId,
      'type': instance.type,
      'value': instance.value,
      'at': instance.at.toIso8601String(),
      'source': instance.source,
    };

_IngestItemResult _$IngestItemResultFromJson(Map<String, dynamic> json) =>
    _IngestItemResult(
      index: (json['index'] as num).toInt(),
      status: json['status'] as String,
      error: json['error'] as String?,
    );

Map<String, dynamic> _$IngestItemResultToJson(_IngestItemResult instance) =>
    <String, dynamic>{
      'index': instance.index,
      'status': instance.status,
      'error': instance.error,
    };

_IngestResponse _$IngestResponseFromJson(Map<String, dynamic> json) =>
    _IngestResponse(
      accepted: (json['accepted'] as num?)?.toInt() ?? 0,
      duplicate: (json['duplicate'] as num?)?.toInt() ?? 0,
      errors: (json['errors'] as num?)?.toInt() ?? 0,
      results:
          (json['results'] as List<dynamic>?)
              ?.map((e) => IngestItemResult.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$IngestResponseToJson(_IngestResponse instance) =>
    <String, dynamic>{
      'accepted': instance.accepted,
      'duplicate': instance.duplicate,
      'errors': instance.errors,
      'results': instance.results,
    };

_MeterReadingOut _$MeterReadingOutFromJson(Map<String, dynamic> json) =>
    _MeterReadingOut(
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

Map<String, dynamic> _$MeterReadingOutToJson(_MeterReadingOut instance) =>
    <String, dynamic>{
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

_CostResult _$CostResultFromJson(Map<String, dynamic> json) => _CostResult(
  baseCost: (json['baseCost'] as num?)?.toDouble() ?? 0.0,
  overageCost: (json['overageCost'] as num?)?.toDouble() ?? 0.0,
  standingCost: (json['standingCost'] as num?)?.toDouble() ?? 0.0,
  total: (json['total'] as num?)?.toDouble() ?? 0.0,
);

Map<String, dynamic> _$CostResultToJson(_CostResult instance) =>
    <String, dynamic>{
      'baseCost': instance.baseCost,
      'overageCost': instance.overageCost,
      'standingCost': instance.standingCost,
      'total': instance.total,
    };

_Projection _$ProjectionFromJson(Map<String, dynamic> json) => _Projection(
  projectedCost: (json['projectedCost'] as num?)?.toDouble() ?? 0.0,
  projectedPrepaid: (json['projectedPrepaid'] as num?)?.toDouble() ?? 0.0,
  projectedSettlement: (json['projectedSettlement'] as num?)?.toDouble() ?? 0.0,
);

Map<String, dynamic> _$ProjectionToJson(_Projection instance) =>
    <String, dynamic>{
      'projectedCost': instance.projectedCost,
      'projectedPrepaid': instance.projectedPrepaid,
      'projectedSettlement': instance.projectedSettlement,
    };

_TimeSeriesBucket _$TimeSeriesBucketFromJson(Map<String, dynamic> json) =>
    _TimeSeriesBucket(
      at: DateTime.parse(json['at'] as String),
      consumption: (json['consumption'] as num?)?.toDouble() ?? 0.0,
      cost: (json['cost'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$TimeSeriesBucketToJson(_TimeSeriesBucket instance) =>
    <String, dynamic>{
      'at': instance.at.toIso8601String(),
      'consumption': instance.consumption,
      'cost': instance.cost,
    };

_DeviceBreakdownItem _$DeviceBreakdownItemFromJson(Map<String, dynamic> json) =>
    _DeviceBreakdownItem(
      deviceId: json['deviceId'] as String,
      deviceName: json['deviceName'] as String,
      consumed: (json['consumed'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$DeviceBreakdownItemToJson(
  _DeviceBreakdownItem instance,
) => <String, dynamic>{
  'deviceId': instance.deviceId,
  'deviceName': instance.deviceName,
  'consumed': instance.consumed,
};

_AnomalyOut _$AnomalyOutFromJson(Map<String, dynamic> json) => _AnomalyOut(
  readingId: json['readingId'] as String,
  value: (json['value'] as num).toDouble(),
  readingAt: _dateTimeFromJson(json['readingAt']),
  mean: (json['mean'] as num?)?.toDouble() ?? 0.0,
  stdDev: (json['stdDev'] as num?)?.toDouble() ?? 0.0,
  deviation: (json['deviation'] as num?)?.toDouble() ?? 0.0,
);

Map<String, dynamic> _$AnomalyOutToJson(_AnomalyOut instance) =>
    <String, dynamic>{
      'readingId': instance.readingId,
      'value': instance.value,
      'readingAt': apiDateTime(instance.readingAt),
      'mean': instance.mean,
      'stdDev': instance.stdDev,
      'deviation': instance.deviation,
    };

_MeterStatsOut _$MeterStatsOutFromJson(Map<String, dynamic> json) =>
    _MeterStatsOut(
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

Map<String, dynamic> _$MeterStatsOutToJson(_MeterStatsOut instance) =>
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

_StatsQuery _$StatsQueryFromJson(Map<String, dynamic> json) => _StatsQuery(
  granularity: $enumDecodeNullable(
    _$StatsGranularityEnumMap,
    json['granularity'],
  ),
  from: json['from'] == null ? null : DateTime.parse(json['from'] as String),
  to: json['to'] == null ? null : DateTime.parse(json['to'] as String),
  compare: json['compare'] as String?,
);

Map<String, dynamic> _$StatsQueryToJson(_StatsQuery instance) =>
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
