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
      notes: json['notes'] as String? ?? '',
    );

Map<String, dynamic> _$$MeterCreateImplToJson(_$MeterCreateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': _$MeterTypeEnumMap[instance.type]!,
      'unit': instance.unit,
      'icon': instance.icon,
      'notes': instance.notes,
    };

const _$MeterTypeEnumMap = {
  MeterType.electricity: 'electricity',
  MeterType.gas: 'gas',
  MeterType.water: 'water',
  MeterType.heating: 'heating',
  MeterType.other: 'other',
};

_$MeterUpdateImpl _$$MeterUpdateImplFromJson(Map<String, dynamic> json) =>
    _$MeterUpdateImpl(
      name: json['name'] as String?,
      type: $enumDecodeNullable(_$MeterTypeEnumMap, json['type']),
      unit: json['unit'] as String?,
      icon: json['icon'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$MeterUpdateImplToJson(_$MeterUpdateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': _$MeterTypeEnumMap[instance.type],
      'unit': instance.unit,
      'icon': instance.icon,
      'notes': instance.notes,
    };

_$MeterOutImpl _$$MeterOutImplFromJson(Map<String, dynamic> json) =>
    _$MeterOutImpl(
      id: json['id'] as String,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
      name: json['name'] as String,
      type: $enumDecode(_$MeterTypeEnumMap, json['type']),
      unit: json['unit'] as String,
      icon: json['icon'] as String? ?? 'bolt',
      notes: json['notes'] as String? ?? '',
    );

Map<String, dynamic> _$$MeterOutImplToJson(_$MeterOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': _nullableDateTimeToJson(instance.createdAt),
      'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
      'name': instance.name,
      'type': _$MeterTypeEnumMap[instance.type]!,
      'unit': instance.unit,
      'icon': instance.icon,
      'notes': instance.notes,
    };

_$MeterContractCreateImpl _$$MeterContractCreateImplFromJson(
  Map<String, dynamic> json,
) => _$MeterContractCreateImpl(
  allowanceAmount: (json['allowanceAmount'] as num).toDouble(),
  allowanceUnit: json['allowanceUnit'] as String,
  costTierRules: json['costTierRules'] as String? ?? '',
  standingCharge: (json['standingCharge'] as num?)?.toDouble() ?? 0.0,
  prepaymentAmount: (json['prepaymentAmount'] as num?)?.toDouble(),
  billingCycle: $enumDecode(_$BillingCycleEnumMap, json['billingCycle']),
  startDate: _nullableDateTimeFromJson(json['startDate']),
  endDate: _nullableDateTimeFromJson(json['endDate']),
);

Map<String, dynamic> _$$MeterContractCreateImplToJson(
  _$MeterContractCreateImpl instance,
) => <String, dynamic>{
  'allowanceAmount': instance.allowanceAmount,
  'allowanceUnit': instance.allowanceUnit,
  'costTierRules': instance.costTierRules,
  'standingCharge': instance.standingCharge,
  'prepaymentAmount': instance.prepaymentAmount,
  'billingCycle': _$BillingCycleEnumMap[instance.billingCycle]!,
  'startDate': _nullableDateTimeToJson(instance.startDate),
  'endDate': _nullableDateTimeToJson(instance.endDate),
};

const _$BillingCycleEnumMap = {
  BillingCycle.monthly: 'monthly',
  BillingCycle.quarterly: 'quarterly',
  BillingCycle.annual: 'annual',
  BillingCycle.custom: 'custom',
};

_$MeterContractUpdateImpl _$$MeterContractUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$MeterContractUpdateImpl(
  allowanceAmount: (json['allowanceAmount'] as num?)?.toDouble(),
  allowanceUnit: json['allowanceUnit'] as String?,
  costTierRules: json['costTierRules'] as String?,
  standingCharge: (json['standingCharge'] as num?)?.toDouble(),
  prepaymentAmount: (json['prepaymentAmount'] as num?)?.toDouble(),
  billingCycle: $enumDecodeNullable(
    _$BillingCycleEnumMap,
    json['billingCycle'],
  ),
  startDate: _nullableDateTimeFromJson(json['startDate']),
  endDate: _nullableDateTimeFromJson(json['endDate']),
);

Map<String, dynamic> _$$MeterContractUpdateImplToJson(
  _$MeterContractUpdateImpl instance,
) => <String, dynamic>{
  'allowanceAmount': instance.allowanceAmount,
  'allowanceUnit': instance.allowanceUnit,
  'costTierRules': instance.costTierRules,
  'standingCharge': instance.standingCharge,
  'prepaymentAmount': instance.prepaymentAmount,
  'billingCycle': _$BillingCycleEnumMap[instance.billingCycle],
  'startDate': _nullableDateTimeToJson(instance.startDate),
  'endDate': _nullableDateTimeToJson(instance.endDate),
};

_$MeterContractOutImpl _$$MeterContractOutImplFromJson(
  Map<String, dynamic> json,
) => _$MeterContractOutImpl(
  id: json['id'] as String,
  meterId: json['meterId'] as String,
  allowanceAmount: (json['allowanceAmount'] as num).toDouble(),
  allowanceUnit: json['allowanceUnit'] as String,
  costTierRules: json['costTierRules'] as String? ?? '',
  standingCharge: (json['standingCharge'] as num?)?.toDouble() ?? 0.0,
  prepaymentAmount: (json['prepaymentAmount'] as num?)?.toDouble(),
  billingCycle: $enumDecode(_$BillingCycleEnumMap, json['billingCycle']),
  startDate: _nullableDateTimeFromJson(json['startDate']),
  endDate: _nullableDateTimeFromJson(json['endDate']),
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$$MeterContractOutImplToJson(
  _$MeterContractOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'meterId': instance.meterId,
  'allowanceAmount': instance.allowanceAmount,
  'allowanceUnit': instance.allowanceUnit,
  'costTierRules': instance.costTierRules,
  'standingCharge': instance.standingCharge,
  'prepaymentAmount': instance.prepaymentAmount,
  'billingCycle': _$BillingCycleEnumMap[instance.billingCycle]!,
  'startDate': _nullableDateTimeToJson(instance.startDate),
  'endDate': _nullableDateTimeToJson(instance.endDate),
  'createdAt': _nullableDateTimeToJson(instance.createdAt),
  'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
};

_$MeterReadingCreateImpl _$$MeterReadingCreateImplFromJson(
  Map<String, dynamic> json,
) => _$MeterReadingCreateImpl(
  value: (json['value'] as num).toDouble(),
  mode: $enumDecode(_$ReadingModeEnumMap, json['mode']),
  recordedAt: _nullableDateTimeFromJson(json['recordedAt']),
  notes: json['notes'] as String? ?? '',
);

Map<String, dynamic> _$$MeterReadingCreateImplToJson(
  _$MeterReadingCreateImpl instance,
) => <String, dynamic>{
  'value': instance.value,
  'mode': _$ReadingModeEnumMap[instance.mode]!,
  'recordedAt': _nullableDateTimeToJson(instance.recordedAt),
  'notes': instance.notes,
};

const _$ReadingModeEnumMap = {
  ReadingMode.cumulative: 'cumulative',
  ReadingMode.delta: 'delta',
};

_$MeterReadingOutImpl _$$MeterReadingOutImplFromJson(
  Map<String, dynamic> json,
) => _$MeterReadingOutImpl(
  id: json['id'] as String,
  meterId: json['meterId'] as String,
  value: (json['value'] as num).toDouble(),
  mode: $enumDecode(_$ReadingModeEnumMap, json['mode']),
  recordedAt: _nullableDateTimeFromJson(json['recordedAt']),
  notes: json['notes'] as String? ?? '',
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
);

Map<String, dynamic> _$$MeterReadingOutImplToJson(
  _$MeterReadingOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'meterId': instance.meterId,
  'value': instance.value,
  'mode': _$ReadingModeEnumMap[instance.mode]!,
  'recordedAt': _nullableDateTimeToJson(instance.recordedAt),
  'notes': instance.notes,
  'createdAt': _nullableDateTimeToJson(instance.createdAt),
};

_$MeterDeviceCreateImpl _$$MeterDeviceCreateImplFromJson(
  Map<String, dynamic> json,
) => _$MeterDeviceCreateImpl(
  name: json['name'] as String,
  powerWatts: (json['powerWatts'] as num?)?.toDouble(),
  notes: json['notes'] as String? ?? '',
);

Map<String, dynamic> _$$MeterDeviceCreateImplToJson(
  _$MeterDeviceCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'powerWatts': instance.powerWatts,
  'notes': instance.notes,
};

_$MeterDeviceUpdateImpl _$$MeterDeviceUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$MeterDeviceUpdateImpl(
  name: json['name'] as String?,
  powerWatts: (json['powerWatts'] as num?)?.toDouble(),
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$$MeterDeviceUpdateImplToJson(
  _$MeterDeviceUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'powerWatts': instance.powerWatts,
  'notes': instance.notes,
};

_$MeterDeviceOutImpl _$$MeterDeviceOutImplFromJson(Map<String, dynamic> json) =>
    _$MeterDeviceOutImpl(
      id: json['id'] as String,
      meterId: json['meterId'] as String,
      name: json['name'] as String,
      powerWatts: (json['powerWatts'] as num?)?.toDouble(),
      notes: json['notes'] as String? ?? '',
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$MeterDeviceOutImplToJson(
  _$MeterDeviceOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'meterId': instance.meterId,
  'name': instance.name,
  'powerWatts': instance.powerWatts,
  'notes': instance.notes,
  'createdAt': _nullableDateTimeToJson(instance.createdAt),
  'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
};
