// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'printing_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FilamentCreateImpl _$$FilamentCreateImplFromJson(
  Map<String, dynamic> json,
) => _$FilamentCreateImpl(
  name: json['name'] as String,
  material: json['material'] as String,
  manufacturerId: json['manufacturerId'] as String?,
  colorName: json['colorName'] as String? ?? '',
  colors:
      (json['colors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  diameter: (json['diameter'] as num?)?.toDouble(),
  printTempMin: (json['printTempMin'] as num?)?.toInt(),
  printTempMax: (json['printTempMax'] as num?)?.toInt(),
  bedTempMin: (json['bedTempMin'] as num?)?.toInt(),
  bedTempMax: (json['bedTempMax'] as num?)?.toInt(),
  density: json['density'] == null ? 1.24 : _doubleFromJson(json['density']),
  type: json['type'] as String? ?? 'filament',
  wavelength: (json['wavelength'] as num?)?.toInt(),
  exposureTime: (json['exposureTime'] as num?)?.toDouble(),
  bottomExposureTime: (json['bottomExposureTime'] as num?)?.toDouble(),
  viscosity: (json['viscosity'] as num?)?.toDouble(),
  price: (json['price'] as num?)?.toDouble(),
  netWeight: (json['netWeight'] as num?)?.toDouble(),
  spoolWeight: (json['spoolWeight'] as num?)?.toDouble(),
  articleNumber: json['articleNumber'] as String?,
  comment: json['comment'] as String? ?? '',
  extraFields:
      json['extraFields'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  multiColorDirection: $enumDecodeNullable(
    _$MultiColorDirectionEnumMap,
    json['multiColorDirection'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  finish: $enumDecodeNullable(
    _$FinishEnumMap,
    json['finish'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  pattern: $enumDecodeNullable(
    _$PatternEnumMap,
    json['pattern'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  translucent: json['translucent'] as bool?,
  glow: json['glow'] as bool?,
  externalId: json['externalId'] as String?,
);

Map<String, dynamic> _$$FilamentCreateImplToJson(
  _$FilamentCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'material': instance.material,
  'manufacturerId': instance.manufacturerId,
  'colorName': instance.colorName,
  'colors': instance.colors,
  'diameter': instance.diameter,
  'printTempMin': instance.printTempMin,
  'printTempMax': instance.printTempMax,
  'bedTempMin': instance.bedTempMin,
  'bedTempMax': instance.bedTempMax,
  'density': _doubleToJson(instance.density),
  'type': instance.type,
  'wavelength': instance.wavelength,
  'exposureTime': instance.exposureTime,
  'bottomExposureTime': instance.bottomExposureTime,
  'viscosity': instance.viscosity,
  'price': instance.price,
  'netWeight': instance.netWeight,
  'spoolWeight': instance.spoolWeight,
  'articleNumber': instance.articleNumber,
  'comment': instance.comment,
  'extraFields': instance.extraFields,
  'multiColorDirection':
      _$MultiColorDirectionEnumMap[instance.multiColorDirection],
  'finish': _$FinishEnumMap[instance.finish],
  'pattern': _$PatternEnumMap[instance.pattern],
  'translucent': instance.translucent,
  'glow': instance.glow,
  'externalId': instance.externalId,
};

const _$MultiColorDirectionEnumMap = {
  MultiColorDirection.coaxial: 'coaxial',
  MultiColorDirection.longitudinal: 'longitudinal',
};

const _$FinishEnumMap = {Finish.matte: 'matte', Finish.glossy: 'glossy'};

const _$PatternEnumMap = {Pattern.marble: 'marble', Pattern.sparkle: 'sparkle'};

_$FilamentUpdateImpl _$$FilamentUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$FilamentUpdateImpl(
  name: json['name'] as String,
  material: json['material'] as String,
  manufacturerId: json['manufacturerId'] as String?,
  colorName: json['colorName'] as String? ?? '',
  colors:
      (json['colors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  diameter: (json['diameter'] as num?)?.toDouble(),
  printTempMin: (json['printTempMin'] as num?)?.toInt(),
  printTempMax: (json['printTempMax'] as num?)?.toInt(),
  bedTempMin: (json['bedTempMin'] as num?)?.toInt(),
  bedTempMax: (json['bedTempMax'] as num?)?.toInt(),
  density: _nullableDoubleFromJson(json['density']),
  type: json['type'] as String? ?? 'filament',
  wavelength: (json['wavelength'] as num?)?.toInt(),
  exposureTime: (json['exposureTime'] as num?)?.toDouble(),
  bottomExposureTime: (json['bottomExposureTime'] as num?)?.toDouble(),
  viscosity: (json['viscosity'] as num?)?.toDouble(),
  price: (json['price'] as num?)?.toDouble(),
  netWeight: (json['netWeight'] as num?)?.toDouble(),
  spoolWeight: (json['spoolWeight'] as num?)?.toDouble(),
  articleNumber: json['articleNumber'] as String?,
  comment: json['comment'] as String? ?? '',
  extraFields:
      json['extraFields'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  multiColorDirection: $enumDecodeNullable(
    _$MultiColorDirectionEnumMap,
    json['multiColorDirection'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  finish: $enumDecodeNullable(
    _$FinishEnumMap,
    json['finish'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  pattern: $enumDecodeNullable(
    _$PatternEnumMap,
    json['pattern'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  translucent: json['translucent'] as bool?,
  glow: json['glow'] as bool?,
  externalId: json['externalId'] as String?,
);

Map<String, dynamic> _$$FilamentUpdateImplToJson(
  _$FilamentUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'material': instance.material,
  'manufacturerId': instance.manufacturerId,
  'colorName': instance.colorName,
  'colors': instance.colors,
  'diameter': instance.diameter,
  'printTempMin': instance.printTempMin,
  'printTempMax': instance.printTempMax,
  'bedTempMin': instance.bedTempMin,
  'bedTempMax': instance.bedTempMax,
  'density': _nullableDoubleToJson(instance.density),
  'type': instance.type,
  'wavelength': instance.wavelength,
  'exposureTime': instance.exposureTime,
  'bottomExposureTime': instance.bottomExposureTime,
  'viscosity': instance.viscosity,
  'price': instance.price,
  'netWeight': instance.netWeight,
  'spoolWeight': instance.spoolWeight,
  'articleNumber': instance.articleNumber,
  'comment': instance.comment,
  'extraFields': instance.extraFields,
  'multiColorDirection':
      _$MultiColorDirectionEnumMap[instance.multiColorDirection],
  'finish': _$FinishEnumMap[instance.finish],
  'pattern': _$PatternEnumMap[instance.pattern],
  'translucent': instance.translucent,
  'glow': instance.glow,
  'externalId': instance.externalId,
};

_$FilamentOutImpl _$$FilamentOutImplFromJson(
  Map<String, dynamic> json,
) => _$FilamentOutImpl(
  id: json['id'] as String,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
  name: json['name'] as String,
  material: json['material'] as String,
  manufacturerId: json['manufacturerId'] as String?,
  manufacturer: json['manufacturer'] == null
      ? null
      : ManufacturerOut.fromJson(json['manufacturer'] as Map<String, dynamic>),
  colorName: json['colorName'] as String? ?? '',
  colors:
      (json['colors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  diameter: (json['diameter'] as num?)?.toDouble(),
  printTempMin: (json['printTempMin'] as num?)?.toInt(),
  printTempMax: (json['printTempMax'] as num?)?.toInt(),
  bedTempMin: (json['bedTempMin'] as num?)?.toInt(),
  bedTempMax: (json['bedTempMax'] as num?)?.toInt(),
  density: json['density'] == null ? 1.24 : _doubleFromJson(json['density']),
  type: json['type'] as String? ?? 'filament',
  wavelength: (json['wavelength'] as num?)?.toInt(),
  exposureTime: (json['exposureTime'] as num?)?.toDouble(),
  bottomExposureTime: (json['bottomExposureTime'] as num?)?.toDouble(),
  viscosity: (json['viscosity'] as num?)?.toDouble(),
  price: (json['price'] as num?)?.toDouble(),
  netWeight: (json['netWeight'] as num?)?.toDouble(),
  spoolWeight: (json['spoolWeight'] as num?)?.toDouble(),
  articleNumber: json['articleNumber'] as String?,
  comment: json['comment'] as String? ?? '',
  extraFields:
      json['extraFields'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  multiColorDirection: $enumDecodeNullable(
    _$MultiColorDirectionEnumMap,
    json['multiColorDirection'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  finish: $enumDecodeNullable(
    _$FinishEnumMap,
    json['finish'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  pattern: $enumDecodeNullable(
    _$PatternEnumMap,
    json['pattern'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  translucent: json['translucent'] as bool?,
  glow: json['glow'] as bool?,
  externalId: json['externalId'] as String?,
);

Map<String, dynamic> _$$FilamentOutImplToJson(_$FilamentOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
      'name': instance.name,
      'material': instance.material,
      'manufacturerId': instance.manufacturerId,
      'manufacturer': instance.manufacturer?.toJson(),
      'colorName': instance.colorName,
      'colors': instance.colors,
      'diameter': instance.diameter,
      'printTempMin': instance.printTempMin,
      'printTempMax': instance.printTempMax,
      'bedTempMin': instance.bedTempMin,
      'bedTempMax': instance.bedTempMax,
      'density': _doubleToJson(instance.density),
      'type': instance.type,
      'wavelength': instance.wavelength,
      'exposureTime': instance.exposureTime,
      'bottomExposureTime': instance.bottomExposureTime,
      'viscosity': instance.viscosity,
      'price': instance.price,
      'netWeight': instance.netWeight,
      'spoolWeight': instance.spoolWeight,
      'articleNumber': instance.articleNumber,
      'comment': instance.comment,
      'extraFields': instance.extraFields,
      'multiColorDirection':
          _$MultiColorDirectionEnumMap[instance.multiColorDirection],
      'finish': _$FinishEnumMap[instance.finish],
      'pattern': _$PatternEnumMap[instance.pattern],
      'translucent': instance.translucent,
      'glow': instance.glow,
      'externalId': instance.externalId,
    };

_$ManufacturerCreateImpl _$$ManufacturerCreateImplFromJson(
  Map<String, dynamic> json,
) => _$ManufacturerCreateImpl(
  name: json['name'] as String,
  comment: json['comment'] as String? ?? '',
  emptySpoolWeight: (json['emptySpoolWeight'] as num?)?.toDouble(),
  extraFields:
      json['extraFields'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  externalId: json['externalId'] as String?,
);

Map<String, dynamic> _$$ManufacturerCreateImplToJson(
  _$ManufacturerCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'comment': instance.comment,
  'emptySpoolWeight': instance.emptySpoolWeight,
  'extraFields': instance.extraFields,
  'externalId': instance.externalId,
};

_$ManufacturerUpdateImpl _$$ManufacturerUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$ManufacturerUpdateImpl(
  name: json['name'] as String,
  comment: json['comment'] as String? ?? '',
  emptySpoolWeight: (json['emptySpoolWeight'] as num?)?.toDouble(),
  clearEmptySpoolWeight: json['clearEmptySpoolWeight'] as bool? ?? false,
  extraFields: json['extraFields'] as Map<String, dynamic>?,
  clearExtraFields: json['clearExtraFields'] as bool? ?? false,
  externalId: json['externalId'] as String?,
);

Map<String, dynamic> _$$ManufacturerUpdateImplToJson(
  _$ManufacturerUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'comment': instance.comment,
  'emptySpoolWeight': instance.emptySpoolWeight,
  'clearEmptySpoolWeight': instance.clearEmptySpoolWeight,
  'extraFields': instance.extraFields,
  'clearExtraFields': instance.clearExtraFields,
  'externalId': instance.externalId,
};

_$ManufacturerOutImpl _$$ManufacturerOutImplFromJson(
  Map<String, dynamic> json,
) => _$ManufacturerOutImpl(
  id: json['id'] as String,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
  name: json['name'] as String,
  comment: json['comment'] as String? ?? '',
  emptySpoolWeight: (json['emptySpoolWeight'] as num?)?.toDouble(),
  extraFields:
      json['extraFields'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  externalId: json['externalId'] as String?,
);

Map<String, dynamic> _$$ManufacturerOutImplToJson(
  _$ManufacturerOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
  'name': instance.name,
  'comment': instance.comment,
  'emptySpoolWeight': instance.emptySpoolWeight,
  'extraFields': instance.extraFields,
  'externalId': instance.externalId,
};

_$SpoolCreateImpl _$$SpoolCreateImplFromJson(Map<String, dynamic> json) =>
    _$SpoolCreateImpl(
      weightTotal: json['weightTotal'] == null
          ? 0
          : _doubleFromJson(json['weightTotal']),
      weightUsed: json['weightUsed'] == null
          ? 0
          : _doubleFromJson(json['weightUsed']),
      price: json['price'] == null ? 0 : _doubleFromJson(json['price']),
      purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
      lotNumber: json['lotNumber'] as String?,
      notes: json['notes'] as String? ?? '',
      visibility: json['visibility'] as String? ?? 'home',
      materialId: json['materialId'] as String,
      locationId: json['locationId'] as String?,
      volumeTotal: _nullableDoubleFromJson(json['volumeTotal']),
      emptySpoolWeight: _nullableDoubleFromJson(json['emptySpoolWeight']),
      extraFields:
          json['extraFields'] as Map<String, dynamic>? ??
          const <String, dynamic>{},
    );

Map<String, dynamic> _$$SpoolCreateImplToJson(_$SpoolCreateImpl instance) =>
    <String, dynamic>{
      'weightTotal': _doubleToJson(instance.weightTotal),
      'weightUsed': _doubleToJson(instance.weightUsed),
      'price': _doubleToJson(instance.price),
      'purchaseDate': apiDateWithMidnightUTCOrNull(instance.purchaseDate),
      'lotNumber': instance.lotNumber,
      'notes': instance.notes,
      'visibility': instance.visibility,
      'materialId': instance.materialId,
      'locationId': instance.locationId,
      'volumeTotal': _nullableDoubleToJson(instance.volumeTotal),
      'emptySpoolWeight': _nullableDoubleToJson(instance.emptySpoolWeight),
      'extraFields': instance.extraFields,
    };

_$SpoolBatchCreateImpl _$$SpoolBatchCreateImplFromJson(
  Map<String, dynamic> json,
) => _$SpoolBatchCreateImpl(
  weightTotal: json['weightTotal'] == null
      ? 0
      : _doubleFromJson(json['weightTotal']),
  weightUsed: json['weightUsed'] == null
      ? 0
      : _doubleFromJson(json['weightUsed']),
  price: json['price'] == null ? 0 : _doubleFromJson(json['price']),
  purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
  lotNumber: json['lotNumber'] as String?,
  notes: json['notes'] as String? ?? '',
  visibility: json['visibility'] as String? ?? 'home',
  materialId: json['materialId'] as String,
  locationId: json['locationId'] as String?,
  volumeTotal: _nullableDoubleFromJson(json['volumeTotal']),
  emptySpoolWeight: _nullableDoubleFromJson(json['emptySpoolWeight']),
  extraFields:
      json['extraFields'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  count: (json['count'] as num?)?.toInt() ?? 1,
);

Map<String, dynamic> _$$SpoolBatchCreateImplToJson(
  _$SpoolBatchCreateImpl instance,
) => <String, dynamic>{
  'weightTotal': _doubleToJson(instance.weightTotal),
  'weightUsed': _doubleToJson(instance.weightUsed),
  'price': _doubleToJson(instance.price),
  'purchaseDate': apiDateWithMidnightUTCOrNull(instance.purchaseDate),
  'lotNumber': instance.lotNumber,
  'notes': instance.notes,
  'visibility': instance.visibility,
  'materialId': instance.materialId,
  'locationId': instance.locationId,
  'volumeTotal': _nullableDoubleToJson(instance.volumeTotal),
  'emptySpoolWeight': _nullableDoubleToJson(instance.emptySpoolWeight),
  'extraFields': instance.extraFields,
  'count': instance.count,
};

_$SpoolUpdateImpl _$$SpoolUpdateImplFromJson(Map<String, dynamic> json) =>
    _$SpoolUpdateImpl(
      weightTotal: _nullableDoubleFromJson(json['weightTotal']),
      price: _nullableDoubleFromJson(json['price']),
      purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
      openedAt: _nullableDateTimeFromJson(json['openedAt']),
      archived: json['archived'] as bool?,
      lotNumber: json['lotNumber'] as String?,
      notes: json['notes'] as String?,
      visibility: json['visibility'] as String?,
      materialId: json['materialId'] as String?,
      locationId: json['locationId'] as String?,
      clearLocationId: json['clearLocationId'] as bool? ?? false,
      volumeTotal: _nullableDoubleFromJson(json['volumeTotal']),
      volumeUsed: _nullableDoubleFromJson(json['volumeUsed']),
      emptySpoolWeight: _nullableDoubleFromJson(json['emptySpoolWeight']),
      extraFields: json['extraFields'] as Map<String, dynamic>?,
      clearExtraFields: json['clearExtraFields'] as bool? ?? false,
    );

Map<String, dynamic> _$$SpoolUpdateImplToJson(_$SpoolUpdateImpl instance) =>
    <String, dynamic>{
      'weightTotal': _nullableDoubleToJson(instance.weightTotal),
      'price': _nullableDoubleToJson(instance.price),
      'purchaseDate': apiDateOnlyOrNull(instance.purchaseDate),
      'openedAt': apiDateTimeOrNull(instance.openedAt),
      'archived': instance.archived,
      'lotNumber': instance.lotNumber,
      'notes': instance.notes,
      'visibility': instance.visibility,
      'materialId': instance.materialId,
      'locationId': instance.locationId,
      'clearLocationId': instance.clearLocationId,
      'volumeTotal': _nullableDoubleToJson(instance.volumeTotal),
      'volumeUsed': _nullableDoubleToJson(instance.volumeUsed),
      'emptySpoolWeight': _nullableDoubleToJson(instance.emptySpoolWeight),
      'extraFields': instance.extraFields,
      'clearExtraFields': instance.clearExtraFields,
    };

_$SpoolOutImpl _$$SpoolOutImplFromJson(Map<String, dynamic> json) =>
    _$SpoolOutImpl(
      id: json['id'] as String,
      weightTotal: json['weightTotal'] == null
          ? 0
          : _doubleFromJson(json['weightTotal']),
      weightUsed: json['weightUsed'] == null
          ? 0
          : _doubleFromJson(json['weightUsed']),
      weightRemaining: json['weightRemaining'] == null
          ? 0
          : _doubleFromJson(json['weightRemaining']),
      percentRemaining: json['percentRemaining'] == null
          ? 0
          : _doubleFromJson(json['percentRemaining']),
      price: json['price'] == null ? 0 : _doubleFromJson(json['price']),
      purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
      openedAt: _nullableDateTimeFromJson(json['openedAt']),
      archived: json['archived'] as bool? ?? false,
      autoArchived: json['autoArchived'] as bool? ?? false,
      lotNumber: json['lotNumber'] as String?,
      notes: json['notes'] as String? ?? '',
      visibility: json['visibility'] as String? ?? 'home',
      filament: json['filament'] == null
          ? null
          : FilamentOut.fromJson(json['filament'] as Map<String, dynamic>),
      locationId: json['locationId'] as String?,
      volumeTotal: _nullableDoubleFromJson(json['volumeTotal']),
      volumeUsed: _nullableDoubleFromJson(json['volumeUsed']),
      volumeRemaining: _nullableDoubleFromJson(json['volumeRemaining']),
      emptySpoolWeight: _nullableDoubleFromJson(json['emptySpoolWeight']),
      firstUsedAt: _nullableDateTimeFromJson(json['firstUsedAt']),
      lastUsedAt: _nullableDateTimeFromJson(json['lastUsedAt']),
      extraFields:
          json['extraFields'] as Map<String, dynamic>? ??
          const <String, dynamic>{},
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$SpoolOutImplToJson(_$SpoolOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'weightTotal': _doubleToJson(instance.weightTotal),
      'weightUsed': _doubleToJson(instance.weightUsed),
      'weightRemaining': _doubleToJson(instance.weightRemaining),
      'percentRemaining': _doubleToJson(instance.percentRemaining),
      'price': _doubleToJson(instance.price),
      'purchaseDate': apiDateOnlyOrNull(instance.purchaseDate),
      'openedAt': apiDateTimeOrNull(instance.openedAt),
      'archived': instance.archived,
      'autoArchived': instance.autoArchived,
      'lotNumber': instance.lotNumber,
      'notes': instance.notes,
      'visibility': instance.visibility,
      'filament': instance.filament?.toJson(),
      'locationId': instance.locationId,
      'volumeTotal': _nullableDoubleToJson(instance.volumeTotal),
      'volumeUsed': _nullableDoubleToJson(instance.volumeUsed),
      'volumeRemaining': _nullableDoubleToJson(instance.volumeRemaining),
      'emptySpoolWeight': _nullableDoubleToJson(instance.emptySpoolWeight),
      'firstUsedAt': apiDateTimeOrNull(instance.firstUsedAt),
      'lastUsedAt': apiDateTimeOrNull(instance.lastUsedAt),
      'extraFields': instance.extraFields,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_$SpoolQueryImpl _$$SpoolQueryImplFromJson(Map<String, dynamic> json) =>
    _$SpoolQueryImpl(archived: json['archived'] as bool?);

Map<String, dynamic> _$$SpoolQueryImplToJson(_$SpoolQueryImpl instance) =>
    <String, dynamic>{'archived': instance.archived};

_$WeightAdjustmentImpl _$$WeightAdjustmentImplFromJson(
  Map<String, dynamic> json,
) => _$WeightAdjustmentImpl(weightUsed: _doubleFromJson(json['weightUsed']));

Map<String, dynamic> _$$WeightAdjustmentImplToJson(
  _$WeightAdjustmentImpl instance,
) => <String, dynamic>{'weightUsed': _doubleToJson(instance.weightUsed)};

_$SpoolUseRequestImpl _$$SpoolUseRequestImplFromJson(
  Map<String, dynamic> json,
) => _$SpoolUseRequestImpl(
  useWeightG: _doubleFromJson(json['useWeightG']),
  useLengthMm: _doubleFromJson(json['useLengthMm']),
);

Map<String, dynamic> _$$SpoolUseRequestImplToJson(
  _$SpoolUseRequestImpl instance,
) => <String, dynamic>{
  if (_nullableDoubleToJson(instance.useWeightG) case final value?)
    'useWeightG': value,
  if (_nullableDoubleToJson(instance.useLengthMm) case final value?)
    'useLengthMm': value,
};

_$SpoolMeasureRequestImpl _$$SpoolMeasureRequestImplFromJson(
  Map<String, dynamic> json,
) => _$SpoolMeasureRequestImpl(
  grossWeightG: _doubleFromJson(json['grossWeightG']),
);

Map<String, dynamic> _$$SpoolMeasureRequestImplToJson(
  _$SpoolMeasureRequestImpl instance,
) => <String, dynamic>{'grossWeightG': _doubleToJson(instance.grossWeightG)};

_$PrintJobCreateImpl _$$PrintJobCreateImplFromJson(Map<String, dynamic> json) =>
    _$PrintJobCreateImpl(
      name: json['name'] as String,
      weightUsed: _doubleFromJson(json['weightUsed']),
      durationMins: (json['durationMins'] as num?)?.toInt() ?? 0,
      status: json['status'] as String? ?? 'completed',
      printedAt: DateTime.parse(json['printedAt'] as String),
      printerName: json['printerName'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
      source: json['source'] as String? ?? 'manual',
      moonrakerJobId: json['moonrakerJobId'] as String?,
      printerId: json['printerId'] as String?,
    );

Map<String, dynamic> _$$PrintJobCreateImplToJson(
  _$PrintJobCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'weightUsed': _doubleToJson(instance.weightUsed),
  'durationMins': instance.durationMins,
  'status': instance.status,
  'printedAt': apiDateTime(instance.printedAt),
  'printerName': instance.printerName,
  'notes': instance.notes,
  'source': instance.source,
  if (instance.moonrakerJobId case final value?) 'moonrakerJobId': value,
  if (instance.printerId case final value?) 'printerId': value,
};

_$PrintJobUpdateImpl _$$PrintJobUpdateImplFromJson(Map<String, dynamic> json) =>
    _$PrintJobUpdateImpl(
      name: json['name'] as String?,
      weightUsed: (json['weightUsed'] as num?)?.toDouble(),
      printerId: json['printerId'] as String?,
      durationMins: (json['durationMins'] as num?)?.toInt(),
      status: json['status'] as String?,
      printedAt: _nullableDateTimeFromJson(json['printedAt']),
      printerName: json['printerName'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$PrintJobUpdateImplToJson(
  _$PrintJobUpdateImpl instance,
) => <String, dynamic>{
  if (instance.name case final value?) 'name': value,
  if (instance.weightUsed case final value?) 'weightUsed': value,
  if (instance.printerId case final value?) 'printerId': value,
  if (instance.durationMins case final value?) 'durationMins': value,
  if (instance.status case final value?) 'status': value,
  if (apiDateTimeOrNull(instance.printedAt) case final value?)
    'printedAt': value,
  if (instance.printerName case final value?) 'printerName': value,
  if (instance.notes case final value?) 'notes': value,
};

_$PrintJobOutImpl _$$PrintJobOutImplFromJson(Map<String, dynamic> json) =>
    _$PrintJobOutImpl(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      weightUsed: json['weightUsed'] == null
          ? 0
          : _doubleFromJson(json['weightUsed']),
      durationMins: (json['durationMins'] as num?)?.toInt() ?? 0,
      status: json['status'] as String? ?? 'completed',
      printedAt: _nullableDateTimeFromJson(json['printedAt']),
      printerName: json['printerName'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
      spoolId: json['spoolId'] as String? ?? '',
      source: json['source'] as String? ?? 'manual',
      moonrakerJobId: json['moonrakerJobId'] as String?,
      printerId: json['printerId'] as String?,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$PrintJobOutImplToJson(_$PrintJobOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'weightUsed': _doubleToJson(instance.weightUsed),
      'durationMins': instance.durationMins,
      'status': instance.status,
      'printedAt': apiDateTimeOrNull(instance.printedAt),
      'printerName': instance.printerName,
      'notes': instance.notes,
      'spoolId': instance.spoolId,
      'source': instance.source,
      'moonrakerJobId': instance.moonrakerJobId,
      'printerId': instance.printerId,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_$PrintingStatsImpl _$$PrintingStatsImplFromJson(Map<String, dynamic> json) =>
    _$PrintingStatsImpl(
      totalJobs: (json['totalJobs'] as num?)?.toInt() ?? 0,
      completedJobs: (json['completedJobs'] as num?)?.toInt() ?? 0,
      failedJobs: (json['failedJobs'] as num?)?.toInt() ?? 0,
      totalWeight: json['totalWeight'] == null
          ? 0
          : _doubleFromJson(json['totalWeight']),
      successRate: json['successRate'] == null
          ? 0
          : _doubleFromJson(json['successRate']),
    );

Map<String, dynamic> _$$PrintingStatsImplToJson(_$PrintingStatsImpl instance) =>
    <String, dynamic>{
      'totalJobs': instance.totalJobs,
      'completedJobs': instance.completedJobs,
      'failedJobs': instance.failedJobs,
      'totalWeight': _doubleToJson(instance.totalWeight),
      'successRate': _doubleToJson(instance.successRate),
    };

_$AnalyticsSummaryImpl _$$AnalyticsSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$AnalyticsSummaryImpl(
  totalSpools: (json['totalSpools'] as num?)?.toInt() ?? 0,
  activeSpools: (json['activeSpools'] as num?)?.toInt() ?? 0,
  totalSpend: json['totalSpend'] == null
      ? 0
      : _doubleFromJson(json['totalSpend']),
  totalVolumeMl: json['totalVolumeMl'] == null
      ? 0
      : _doubleFromJson(json['totalVolumeMl']),
  totalWeightG: json['totalWeightG'] == null
      ? 0
      : _doubleFromJson(json['totalWeightG']),
  totalJobs: (json['totalJobs'] as num?)?.toInt() ?? 0,
  completedJobs: (json['completedJobs'] as num?)?.toInt() ?? 0,
  failedJobs: (json['failedJobs'] as num?)?.toInt() ?? 0,
  successRate: json['successRate'] == null
      ? 0
      : _doubleFromJson(json['successRate']),
);

Map<String, dynamic> _$$AnalyticsSummaryImplToJson(
  _$AnalyticsSummaryImpl instance,
) => <String, dynamic>{
  'totalSpools': instance.totalSpools,
  'activeSpools': instance.activeSpools,
  'totalSpend': _doubleToJson(instance.totalSpend),
  'totalVolumeMl': _doubleToJson(instance.totalVolumeMl),
  'totalWeightG': _doubleToJson(instance.totalWeightG),
  'totalJobs': instance.totalJobs,
  'completedJobs': instance.completedJobs,
  'failedJobs': instance.failedJobs,
  'successRate': _doubleToJson(instance.successRate),
};

_$ConsumptionMonthImpl _$$ConsumptionMonthImplFromJson(
  Map<String, dynamic> json,
) => _$ConsumptionMonthImpl(
  month: json['month'] as String? ?? '',
  weightUsedG: json['weightUsedG'] == null
      ? 0
      : _doubleFromJson(json['weightUsedG']),
  volumeUsedMl: json['volumeUsedMl'] == null
      ? 0
      : _doubleFromJson(json['volumeUsedMl']),
);

Map<String, dynamic> _$$ConsumptionMonthImplToJson(
  _$ConsumptionMonthImpl instance,
) => <String, dynamic>{
  'month': instance.month,
  'weightUsedG': _doubleToJson(instance.weightUsedG),
  'volumeUsedMl': _doubleToJson(instance.volumeUsedMl),
};

_$ConsumptionResponseImpl _$$ConsumptionResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ConsumptionResponseImpl(
  months:
      (json['months'] as List<dynamic>?)
          ?.map((e) => ConsumptionMonth.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ConsumptionMonth>[],
);

Map<String, dynamic> _$$ConsumptionResponseImplToJson(
  _$ConsumptionResponseImpl instance,
) => <String, dynamic>{
  'months': instance.months.map((e) => e.toJson()).toList(),
};

_$MaterialBreakdownImpl _$$MaterialBreakdownImplFromJson(
  Map<String, dynamic> json,
) => _$MaterialBreakdownImpl(
  material: json['material'] as String? ?? '',
  spoolCount: (json['spoolCount'] as num?)?.toInt() ?? 0,
  weightG: json['weightG'] == null ? 0 : _doubleFromJson(json['weightG']),
);

Map<String, dynamic> _$$MaterialBreakdownImplToJson(
  _$MaterialBreakdownImpl instance,
) => <String, dynamic>{
  'material': instance.material,
  'spoolCount': instance.spoolCount,
  'weightG': _doubleToJson(instance.weightG),
};

_$QuarterlySpendImpl _$$QuarterlySpendImplFromJson(Map<String, dynamic> json) =>
    _$QuarterlySpendImpl(
      quarter: json['quarter'] as String? ?? '',
      amount: json['amount'] == null ? 0 : _doubleFromJson(json['amount']),
    );

Map<String, dynamic> _$$QuarterlySpendImplToJson(
  _$QuarterlySpendImpl instance,
) => <String, dynamic>{
  'quarter': instance.quarter,
  'amount': _doubleToJson(instance.amount),
};

_$BreakdownResponseImpl _$$BreakdownResponseImplFromJson(
  Map<String, dynamic> json,
) => _$BreakdownResponseImpl(
  byMaterial:
      (json['byMaterial'] as List<dynamic>?)
          ?.map((e) => MaterialBreakdown.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MaterialBreakdown>[],
  spendByQuarter:
      (json['spendByQuarter'] as List<dynamic>?)
          ?.map((e) => QuarterlySpend.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <QuarterlySpend>[],
);

Map<String, dynamic> _$$BreakdownResponseImplToJson(
  _$BreakdownResponseImpl instance,
) => <String, dynamic>{
  'byMaterial': instance.byMaterial.map((e) => e.toJson()).toList(),
  'spendByQuarter': instance.spendByQuarter.map((e) => e.toJson()).toList(),
};

_$TimeBreakdownItemImpl _$$TimeBreakdownItemImplFromJson(
  Map<String, dynamic> json,
) => _$TimeBreakdownItemImpl(
  material: json['material'] as String? ?? '',
  totalJobs: (json['totalJobs'] as num?)?.toInt() ?? 0,
  totalDurationMins: (json['totalDurationMins'] as num?)?.toInt() ?? 0,
  avgDurationMins: json['avgDurationMins'] == null
      ? 0
      : _doubleFromJson(json['avgDurationMins']),
);

Map<String, dynamic> _$$TimeBreakdownItemImplToJson(
  _$TimeBreakdownItemImpl instance,
) => <String, dynamic>{
  'material': instance.material,
  'totalJobs': instance.totalJobs,
  'totalDurationMins': instance.totalDurationMins,
  'avgDurationMins': _doubleToJson(instance.avgDurationMins),
};

_$PrinterTimeBreakdownItemImpl _$$PrinterTimeBreakdownItemImplFromJson(
  Map<String, dynamic> json,
) => _$PrinterTimeBreakdownItemImpl(
  printerId: json['printerId'] as String? ?? '',
  printerName: json['printerName'] as String? ?? '',
  totalJobs: (json['totalJobs'] as num?)?.toInt() ?? 0,
  totalDurationMins: (json['totalDurationMins'] as num?)?.toInt() ?? 0,
  avgDurationMins: json['avgDurationMins'] == null
      ? 0
      : _doubleFromJson(json['avgDurationMins']),
);

Map<String, dynamic> _$$PrinterTimeBreakdownItemImplToJson(
  _$PrinterTimeBreakdownItemImpl instance,
) => <String, dynamic>{
  'printerId': instance.printerId,
  'printerName': instance.printerName,
  'totalJobs': instance.totalJobs,
  'totalDurationMins': instance.totalDurationMins,
  'avgDurationMins': _doubleToJson(instance.avgDurationMins),
};

_$TimeBreakdownResponseImpl _$$TimeBreakdownResponseImplFromJson(
  Map<String, dynamic> json,
) => _$TimeBreakdownResponseImpl(
  byMaterial:
      (json['byMaterial'] as List<dynamic>?)
          ?.map((e) => TimeBreakdownItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TimeBreakdownItem>[],
  byPrinter:
      (json['byPrinter'] as List<dynamic>?)
          ?.map(
            (e) => PrinterTimeBreakdownItem.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <PrinterTimeBreakdownItem>[],
  hasPrinters: json['hasPrinters'] as bool? ?? false,
);

Map<String, dynamic> _$$TimeBreakdownResponseImplToJson(
  _$TimeBreakdownResponseImpl instance,
) => <String, dynamic>{
  'byMaterial': instance.byMaterial.map((e) => e.toJson()).toList(),
  'byPrinter': instance.byPrinter.map((e) => e.toJson()).toList(),
  'hasPrinters': instance.hasPrinters,
};

_$CostBreakdownItemImpl _$$CostBreakdownItemImplFromJson(
  Map<String, dynamic> json,
) => _$CostBreakdownItemImpl(
  material: json['material'] as String? ?? '',
  spoolCount: (json['spoolCount'] as num?)?.toInt() ?? 0,
  totalSpend: json['totalSpend'] == null
      ? 0
      : _doubleFromJson(json['totalSpend']),
  avgCostPerGram: json['avgCostPerGram'] == null
      ? 0
      : _doubleFromJson(json['avgCostPerGram']),
);

Map<String, dynamic> _$$CostBreakdownItemImplToJson(
  _$CostBreakdownItemImpl instance,
) => <String, dynamic>{
  'material': instance.material,
  'spoolCount': instance.spoolCount,
  'totalSpend': _doubleToJson(instance.totalSpend),
  'avgCostPerGram': _doubleToJson(instance.avgCostPerGram),
};

_$CostBreakdownResponseImpl _$$CostBreakdownResponseImplFromJson(
  Map<String, dynamic> json,
) => _$CostBreakdownResponseImpl(
  byMaterial:
      (json['byMaterial'] as List<dynamic>?)
          ?.map((e) => CostBreakdownItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CostBreakdownItem>[],
);

Map<String, dynamic> _$$CostBreakdownResponseImplToJson(
  _$CostBreakdownResponseImpl instance,
) => <String, dynamic>{
  'byMaterial': instance.byMaterial.map((e) => e.toJson()).toList(),
};

_$SettingsCreateImpl _$$SettingsCreateImplFromJson(Map<String, dynamic> json) =>
    _$SettingsCreateImpl(
      lowStockThreshold: json['lowStockThreshold'] == null
          ? 0.10
          : _doubleFromJson(json['lowStockThreshold']),
      analyticsWindowMonths:
          (json['analyticsWindowMonths'] as num?)?.toInt() ?? 3,
      historyRetentionMonths:
          (json['historyRetentionMonths'] as num?)?.toInt() ?? 12,
      autoArchiveEmpty: json['autoArchiveEmpty'] as bool? ?? true,
      externalCatalogEnabled: json['externalCatalogEnabled'] as bool? ?? false,
    );

Map<String, dynamic> _$$SettingsCreateImplToJson(
  _$SettingsCreateImpl instance,
) => <String, dynamic>{
  'lowStockThreshold': _doubleToJson(instance.lowStockThreshold),
  'analyticsWindowMonths': instance.analyticsWindowMonths,
  'historyRetentionMonths': instance.historyRetentionMonths,
  'autoArchiveEmpty': instance.autoArchiveEmpty,
  'externalCatalogEnabled': instance.externalCatalogEnabled,
};

_$SettingsUpdateImpl _$$SettingsUpdateImplFromJson(Map<String, dynamic> json) =>
    _$SettingsUpdateImpl(
      lowStockThreshold: _nullableDoubleFromJson(json['lowStockThreshold']),
      analyticsWindowMonths: (json['analyticsWindowMonths'] as num?)?.toInt(),
      historyRetentionMonths: (json['historyRetentionMonths'] as num?)?.toInt(),
      autoArchiveEmpty: json['autoArchiveEmpty'] as bool?,
      externalCatalogEnabled: json['externalCatalogEnabled'] as bool?,
    );

Map<String, dynamic> _$$SettingsUpdateImplToJson(
  _$SettingsUpdateImpl instance,
) => <String, dynamic>{
  'lowStockThreshold': _nullableDoubleToJson(instance.lowStockThreshold),
  'analyticsWindowMonths': instance.analyticsWindowMonths,
  'historyRetentionMonths': instance.historyRetentionMonths,
  if (instance.autoArchiveEmpty case final value?) 'autoArchiveEmpty': value,
  if (instance.externalCatalogEnabled case final value?)
    'externalCatalogEnabled': value,
};

_$SettingsOutImpl _$$SettingsOutImplFromJson(Map<String, dynamic> json) =>
    _$SettingsOutImpl(
      lowStockThreshold: json['lowStockThreshold'] == null
          ? 0.10
          : _doubleFromJson(json['lowStockThreshold']),
      analyticsWindowMonths:
          (json['analyticsWindowMonths'] as num?)?.toInt() ?? 3,
      historyRetentionMonths:
          (json['historyRetentionMonths'] as num?)?.toInt() ?? 12,
      autoArchiveEmpty: json['autoArchiveEmpty'] as bool? ?? true,
      externalCatalogEnabled: json['externalCatalogEnabled'] as bool? ?? false,
    );

Map<String, dynamic> _$$SettingsOutImplToJson(_$SettingsOutImpl instance) =>
    <String, dynamic>{
      'lowStockThreshold': _doubleToJson(instance.lowStockThreshold),
      'analyticsWindowMonths': instance.analyticsWindowMonths,
      'historyRetentionMonths': instance.historyRetentionMonths,
      'autoArchiveEmpty': instance.autoArchiveEmpty,
      'externalCatalogEnabled': instance.externalCatalogEnabled,
    };

_$CatalogCandidateImpl _$$CatalogCandidateImplFromJson(
  Map<String, dynamic> json,
) => _$CatalogCandidateImpl(
  externalId: json['externalId'] as String,
  manufacturerExternalId: json['manufacturerExternalId'] as String,
  manufacturerName: json['manufacturerName'] as String,
  name: json['name'] as String,
  material: json['material'] as String,
  density: (json['density'] as num).toDouble(),
  diameter: (json['diameter'] as num).toDouble(),
  colorName: json['colorName'] as String,
  colors:
      (json['colors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  netWeight: (json['netWeight'] as num?)?.toDouble(),
  spoolWeight: (json['spoolWeight'] as num?)?.toDouble(),
  spoolType: json['spoolType'] as String?,
  printTempMin: (json['printTempMin'] as num?)?.toInt(),
  printTempMax: (json['printTempMax'] as num?)?.toInt(),
  bedTempMin: (json['bedTempMin'] as num?)?.toInt(),
  bedTempMax: (json['bedTempMax'] as num?)?.toInt(),
  finish: $enumDecodeNullable(
    _$FinishEnumMap,
    json['finish'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  multiColorDirection: $enumDecodeNullable(
    _$MultiColorDirectionEnumMap,
    json['multiColorDirection'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  pattern: $enumDecodeNullable(
    _$PatternEnumMap,
    json['pattern'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  translucent: json['translucent'] as bool? ?? false,
  glow: json['glow'] as bool? ?? false,
  sourceId: json['sourceId'] as String?,
);

Map<String, dynamic> _$$CatalogCandidateImplToJson(
  _$CatalogCandidateImpl instance,
) => <String, dynamic>{
  'externalId': instance.externalId,
  'manufacturerExternalId': instance.manufacturerExternalId,
  'manufacturerName': instance.manufacturerName,
  'name': instance.name,
  'material': instance.material,
  'density': instance.density,
  'diameter': instance.diameter,
  'colorName': instance.colorName,
  'colors': instance.colors,
  'netWeight': instance.netWeight,
  'spoolWeight': instance.spoolWeight,
  'spoolType': instance.spoolType,
  'printTempMin': instance.printTempMin,
  'printTempMax': instance.printTempMax,
  'bedTempMin': instance.bedTempMin,
  'bedTempMax': instance.bedTempMax,
  'finish': _$FinishEnumMap[instance.finish],
  'multiColorDirection':
      _$MultiColorDirectionEnumMap[instance.multiColorDirection],
  'pattern': _$PatternEnumMap[instance.pattern],
  'translucent': instance.translucent,
  'glow': instance.glow,
  'sourceId': instance.sourceId,
};

_$CatalogPreviewImpl _$$CatalogPreviewImplFromJson(Map<String, dynamic> json) =>
    _$CatalogPreviewImpl(
      sourceFormat: json['sourceFormat'] as String,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => CatalogCandidate.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <CatalogCandidate>[],
      total: (json['total'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CatalogPreviewImplToJson(
  _$CatalogPreviewImpl instance,
) => <String, dynamic>{
  'sourceFormat': instance.sourceFormat,
  'items': instance.items,
  'total': instance.total,
};

_$CatalogImportSuccessImpl _$$CatalogImportSuccessImplFromJson(
  Map<String, dynamic> json,
) => _$CatalogImportSuccessImpl(
  externalId: json['externalId'] as String,
  id: json['id'] as String,
);

Map<String, dynamic> _$$CatalogImportSuccessImplToJson(
  _$CatalogImportSuccessImpl instance,
) => <String, dynamic>{'externalId': instance.externalId, 'id': instance.id};

_$CatalogImportSkipImpl _$$CatalogImportSkipImplFromJson(
  Map<String, dynamic> json,
) => _$CatalogImportSkipImpl(
  externalId: json['externalId'] as String,
  reason: json['reason'] as String,
);

Map<String, dynamic> _$$CatalogImportSkipImplToJson(
  _$CatalogImportSkipImpl instance,
) => <String, dynamic>{
  'externalId': instance.externalId,
  'reason': instance.reason,
};

_$CatalogImportErrorImpl _$$CatalogImportErrorImplFromJson(
  Map<String, dynamic> json,
) => _$CatalogImportErrorImpl(
  externalId: json['externalId'] as String,
  error: json['error'] as String,
  code: json['code'] as String? ?? '',
);

Map<String, dynamic> _$$CatalogImportErrorImplToJson(
  _$CatalogImportErrorImpl instance,
) => <String, dynamic>{
  'externalId': instance.externalId,
  'error': instance.error,
  'code': instance.code,
};

_$CatalogBulkImportResultImpl _$$CatalogBulkImportResultImplFromJson(
  Map<String, dynamic> json,
) => _$CatalogBulkImportResultImpl(
  imported:
      (json['imported'] as List<dynamic>?)
          ?.map((e) => CatalogImportSuccess.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CatalogImportSuccess>[],
  skipped:
      (json['skipped'] as List<dynamic>?)
          ?.map((e) => CatalogImportSkip.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CatalogImportSkip>[],
  errors:
      (json['errors'] as List<dynamic>?)
          ?.map((e) => CatalogImportError.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CatalogImportError>[],
  conflicts:
      (json['conflicts'] as List<dynamic>?)
          ?.map((e) => CatalogConflict.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CatalogConflict>[],
);

Map<String, dynamic> _$$CatalogBulkImportResultImplToJson(
  _$CatalogBulkImportResultImpl instance,
) => <String, dynamic>{
  'imported': instance.imported,
  'skipped': instance.skipped,
  'errors': instance.errors,
  'conflicts': instance.conflicts,
};

_$CatalogImportRowErrorImpl _$$CatalogImportRowErrorImplFromJson(
  Map<String, dynamic> json,
) => _$CatalogImportRowErrorImpl(
  row: (json['row'] as num?)?.toInt() ?? 0,
  family: (json['family'] as num?)?.toInt(),
  color: (json['color'] as num?)?.toInt(),
  message: json['message'] as String? ?? '',
);

Map<String, dynamic> _$$CatalogImportRowErrorImplToJson(
  _$CatalogImportRowErrorImpl instance,
) => <String, dynamic>{
  'row': instance.row,
  'family': instance.family,
  'color': instance.color,
  'message': instance.message,
};

_$CatalogSyncResultImpl _$$CatalogSyncResultImplFromJson(
  Map<String, dynamic> json,
) => _$CatalogSyncResultImpl(
  synced: (json['synced'] as num?)?.toInt() ?? 0,
  skipped: (json['skipped'] as num?)?.toInt(),
  errors:
      (json['errors'] as List<dynamic>?)
          ?.map(
            (e) => CatalogImportRowError.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <CatalogImportRowError>[],
  fetchedAt: _dateTimeFromJson(json['fetchedAt']),
);

Map<String, dynamic> _$$CatalogSyncResultImplToJson(
  _$CatalogSyncResultImpl instance,
) => <String, dynamic>{
  'synced': instance.synced,
  'skipped': instance.skipped,
  'errors': instance.errors,
  'fetchedAt': apiDateTimeOrNull(instance.fetchedAt),
};

_$CatalogFacetsImpl _$$CatalogFacetsImplFromJson(
  Map<String, dynamic> json,
) => _$CatalogFacetsImpl(
  materials:
      (json['materials'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  manufacturers:
      (json['manufacturers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  diameters:
      (json['diameters'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList() ??
      const <double>[],
  colors:
      (json['colors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  densityMin: (json['densityMin'] as num?)?.toDouble(),
  densityMax: (json['densityMax'] as num?)?.toDouble(),
);

Map<String, dynamic> _$$CatalogFacetsImplToJson(_$CatalogFacetsImpl instance) =>
    <String, dynamic>{
      'materials': instance.materials,
      'manufacturers': instance.manufacturers,
      'diameters': instance.diameters,
      'colors': instance.colors,
      'densityMin': instance.densityMin,
      'densityMax': instance.densityMax,
    };

_$CatalogSourceImpl _$$CatalogSourceImplFromJson(Map<String, dynamic> json) =>
    _$CatalogSourceImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      kind: $enumDecode(_$CatalogSourceKindEnumMap, json['kind']),
      url: json['url'] as String,
      branch: json['branch'] as String?,
      path: json['path'] as String?,
      enabled: json['enabled'] as bool? ?? true,
      fetchedAt: _nullableDateTimeFromJson(json['fetchedAt']),
      lastError: json['lastError'] as String?,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$CatalogSourceImplToJson(_$CatalogSourceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'kind': _$CatalogSourceKindEnumMap[instance.kind]!,
      'url': instance.url,
      'branch': instance.branch,
      'path': instance.path,
      'enabled': instance.enabled,
      'fetchedAt': apiDateTimeOrNull(instance.fetchedAt),
      'lastError': instance.lastError,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

const _$CatalogSourceKindEnumMap = {
  CatalogSourceKind.builtinSpoolmandb: 'builtin_spoolmandb',
  CatalogSourceKind.jsonUrl: 'json_url',
  CatalogSourceKind.githubRepo: 'github_repo',
};

_$CatalogSourceCreateImpl _$$CatalogSourceCreateImplFromJson(
  Map<String, dynamic> json,
) => _$CatalogSourceCreateImpl(
  name: json['name'] as String,
  kind: $enumDecode(_$CatalogSourceKindEnumMap, json['kind']),
  url: json['url'] as String,
  branch: json['branch'] as String?,
  path: json['path'] as String?,
);

Map<String, dynamic> _$$CatalogSourceCreateImplToJson(
  _$CatalogSourceCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'kind': _$CatalogSourceKindEnumMap[instance.kind]!,
  'url': instance.url,
  'branch': instance.branch,
  'path': instance.path,
};

_$CatalogSourceUpdateImpl _$$CatalogSourceUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$CatalogSourceUpdateImpl(
  name: json['name'] as String?,
  url: json['url'] as String?,
  branch: json['branch'] as String?,
  path: json['path'] as String?,
  enabled: json['enabled'] as bool?,
);

Map<String, dynamic> _$$CatalogSourceUpdateImplToJson(
  _$CatalogSourceUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'url': instance.url,
  'branch': instance.branch,
  'path': instance.path,
  'enabled': instance.enabled,
};

_$ExistingFilamentSummaryImpl _$$ExistingFilamentSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$ExistingFilamentSummaryImpl(
  id: json['id'] as String,
  name: json['name'] as String? ?? '',
  material: json['material'] as String? ?? '',
  density: (json['density'] as num?)?.toDouble() ?? 0,
  diameter: (json['diameter'] as num?)?.toDouble(),
  colors:
      (json['colors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  colorName: json['colorName'] as String? ?? '',
  netWeight: (json['netWeight'] as num?)?.toDouble(),
  spoolWeight: (json['spoolWeight'] as num?)?.toDouble(),
  finish: $enumDecodeNullable(_$FinishEnumMap, json['finish']),
  printTempMin: (json['printTempMin'] as num?)?.toInt(),
  printTempMax: (json['printTempMax'] as num?)?.toInt(),
);

Map<String, dynamic> _$$ExistingFilamentSummaryImplToJson(
  _$ExistingFilamentSummaryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'material': instance.material,
  'density': instance.density,
  'diameter': instance.diameter,
  'colors': instance.colors,
  'colorName': instance.colorName,
  'netWeight': instance.netWeight,
  'spoolWeight': instance.spoolWeight,
  'finish': _$FinishEnumMap[instance.finish],
  'printTempMin': instance.printTempMin,
  'printTempMax': instance.printTempMax,
};

_$CatalogConflictImpl _$$CatalogConflictImplFromJson(
  Map<String, dynamic> json,
) => _$CatalogConflictImpl(
  externalId: json['externalId'] as String,
  existing: ExistingFilamentSummary.fromJson(
    json['existing'] as Map<String, dynamic>,
  ),
  candidate: CatalogCandidate.fromJson(
    json['candidate'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$$CatalogConflictImplToJson(
  _$CatalogConflictImpl instance,
) => <String, dynamic>{
  'externalId': instance.externalId,
  'existing': instance.existing.toJson(),
  'candidate': instance.candidate.toJson(),
};

_$ConflictResolutionOutImpl _$$ConflictResolutionOutImplFromJson(
  Map<String, dynamic> json,
) => _$ConflictResolutionOutImpl(
  externalId: json['externalId'] as String,
  candidate: CatalogCandidate.fromJson(
    json['candidate'] as Map<String, dynamic>,
  ),
  action: $enumDecode(_$ConflictActionEnumMap, json['action']),
  renameTo: json['renameTo'] as String?,
  mergeFields:
      json['mergeFields'] as Map<String, dynamic>? ?? const <String, dynamic>{},
);

Map<String, dynamic> _$$ConflictResolutionOutImplToJson(
  _$ConflictResolutionOutImpl instance,
) => <String, dynamic>{
  'externalId': instance.externalId,
  'candidate': instance.candidate.toJson(),
  'action': _$ConflictActionEnumMap[instance.action]!,
  'renameTo': instance.renameTo,
  'mergeFields': instance.mergeFields,
};

const _$ConflictActionEnumMap = {
  ConflictAction.skip: 'skip',
  ConflictAction.replace: 'replace',
  ConflictAction.merge: 'merge',
  ConflictAction.rename: 'rename',
};

_$ExternalFilamentImpl _$$ExternalFilamentImplFromJson(
  Map<String, dynamic> json,
) => _$ExternalFilamentImpl(
  id: json['id'] as String,
  externalId: json['externalId'] as String?,
  name: json['name'] as String,
  manufacturer: json['manufacturer'] as String,
  material: json['material'] as String,
  density: (json['density'] as num?)?.toDouble(),
  diameter: (json['diameter'] as num?)?.toDouble(),
  colors:
      (json['colors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  colorHex: json['colorHex'] as String?,
  fetchedAt: _nullableDateTimeFromJson(json['fetchedAt']),
  sourceId: json['sourceId'] as String?,
  sourceKind: $enumDecodeNullable(
    _$CatalogSourceKindEnumMap,
    json['sourceKind'],
  ),
);

Map<String, dynamic> _$$ExternalFilamentImplToJson(
  _$ExternalFilamentImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'externalId': instance.externalId,
  'name': instance.name,
  'manufacturer': instance.manufacturer,
  'material': instance.material,
  'density': instance.density,
  'diameter': instance.diameter,
  'colors': instance.colors,
  'colorHex': instance.colorHex,
  'fetchedAt': apiDateTimeOrNull(instance.fetchedAt),
  'sourceId': instance.sourceId,
  'sourceKind': _$CatalogSourceKindEnumMap[instance.sourceKind],
};

_$ExternalFilamentPageImpl _$$ExternalFilamentPageImplFromJson(
  Map<String, dynamic> json,
) => _$ExternalFilamentPageImpl(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => ExternalFilament.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ExternalFilament>[],
  total: (json['total'] as num?)?.toInt() ?? 0,
  page: (json['page'] as num?)?.toInt() ?? 1,
  pageSize: (json['pageSize'] as num?)?.toInt() ?? 20,
  totalPages: (json['totalPages'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$ExternalFilamentPageImplToJson(
  _$ExternalFilamentPageImpl instance,
) => <String, dynamic>{
  'items': instance.items,
  'total': instance.total,
  'page': instance.page,
  'pageSize': instance.pageSize,
  'totalPages': instance.totalPages,
};

_$ExternalFilamentImportRequestImpl
_$$ExternalFilamentImportRequestImplFromJson(Map<String, dynamic> json) =>
    _$ExternalFilamentImportRequestImpl(
      name: json['name'] as String?,
      material: json['material'] as String?,
      density: (json['density'] as num?)?.toDouble(),
      diameter: (json['diameter'] as num?)?.toDouble(),
      colors:
          (json['colors'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$$ExternalFilamentImportRequestImplToJson(
  _$ExternalFilamentImportRequestImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'material': instance.material,
  'density': instance.density,
  'diameter': instance.diameter,
  'colors': instance.colors,
};

_$WidgetConfigImpl _$$WidgetConfigImplFromJson(Map<String, dynamic> json) =>
    _$WidgetConfigImpl(
      id: json['id'] as String,
      visible: json['visible'] as bool? ?? true,
      order: (json['order'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$WidgetConfigImplToJson(_$WidgetConfigImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'visible': instance.visible,
      'order': instance.order,
    };

_$DashboardConfigOutImpl _$$DashboardConfigOutImplFromJson(
  Map<String, dynamic> json,
) => _$DashboardConfigOutImpl(
  widgets:
      (json['widgets'] as List<dynamic>?)
          ?.map((e) => WidgetConfig.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WidgetConfig>[],
);

Map<String, dynamic> _$$DashboardConfigOutImplToJson(
  _$DashboardConfigOutImpl instance,
) => <String, dynamic>{
  'widgets': instance.widgets.map((e) => e.toJson()).toList(),
};

_$DashboardConfigUpdateImpl _$$DashboardConfigUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$DashboardConfigUpdateImpl(
  widgets: (json['widgets'] as List<dynamic>)
      .map((e) => WidgetConfig.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$DashboardConfigUpdateImplToJson(
  _$DashboardConfigUpdateImpl instance,
) => <String, dynamic>{
  'widgets': instance.widgets.map((e) => e.toJson()).toList(),
};

_$WeightHistoryEntryImpl _$$WeightHistoryEntryImplFromJson(
  Map<String, dynamic> json,
) => _$WeightHistoryEntryImpl(
  id: json['id'] as String,
  source: json['source'] as String? ?? 'manual',
  delta: json['delta'] == null ? 0 : _doubleFromJson(json['delta']),
  resultingWeight: json['resultingWeight'] == null
      ? 0
      : _doubleFromJson(json['resultingWeight']),
  printJobId: json['printJobId'] as String?,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
);

Map<String, dynamic> _$$WeightHistoryEntryImplToJson(
  _$WeightHistoryEntryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'source': instance.source,
  'delta': _doubleToJson(instance.delta),
  'resultingWeight': _doubleToJson(instance.resultingWeight),
  'printJobId': instance.printJobId,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
};

_$PaginatedResultImpl<T> _$$PaginatedResultImplFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => _$PaginatedResultImpl<T>(
  items: (json['items'] as List<dynamic>).map(fromJsonT).toList(),
  total: (json['total'] as num?)?.toInt(),
  page: (json['page'] as num?)?.toInt(),
  pageSize: (json['pageSize'] as num?)?.toInt(),
);

Map<String, dynamic> _$$PaginatedResultImplToJson<T>(
  _$PaginatedResultImpl<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'items': instance.items.map(toJsonT).toList(),
  'total': instance.total,
  'page': instance.page,
  'pageSize': instance.pageSize,
};

_$WeightHistoryListImpl _$$WeightHistoryListImplFromJson(
  Map<String, dynamic> json,
) => _$WeightHistoryListImpl(
  entries:
      (json['entries'] as List<dynamic>?)
          ?.map((e) => WeightHistoryEntry.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WeightHistoryEntry>[],
);

Map<String, dynamic> _$$WeightHistoryListImplToJson(
  _$WeightHistoryListImpl instance,
) => <String, dynamic>{
  'entries': instance.entries.map((e) => e.toJson()).toList(),
};

_$BulkSpoolRequestImpl _$$BulkSpoolRequestImplFromJson(
  Map<String, dynamic> json,
) => _$BulkSpoolRequestImpl(
  action: json['action'] as String,
  ids:
      (json['ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$$BulkSpoolRequestImplToJson(
  _$BulkSpoolRequestImpl instance,
) => <String, dynamic>{'action': instance.action, 'ids': instance.ids};

_$BulkSpoolActionImpl _$$BulkSpoolActionImplFromJson(
  Map<String, dynamic> json,
) => _$BulkSpoolActionImpl(action: json['action'] as String);

Map<String, dynamic> _$$BulkSpoolActionImplToJson(
  _$BulkSpoolActionImpl instance,
) => <String, dynamic>{'action': instance.action};

_$BulkOperationResultImpl _$$BulkOperationResultImplFromJson(
  Map<String, dynamic> json,
) => _$BulkOperationResultImpl(
  affected: (json['affected'] as num?)?.toInt() ?? 0,
  requested: (json['requested'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$BulkOperationResultImplToJson(
  _$BulkOperationResultImpl instance,
) => <String, dynamic>{
  'affected': instance.affected,
  'requested': instance.requested,
};

_$PrinterCreateImpl _$$PrinterCreateImplFromJson(Map<String, dynamic> json) =>
    _$PrinterCreateImpl(
      name: json['name'] as String,
      moonrakerUrl: json['moonrakerUrl'] as String,
      apiKey: json['apiKey'] as String? ?? '',
      activeSpoolId: json['activeSpoolId'] as String?,
      enabled: json['enabled'] as bool? ?? true,
    );

Map<String, dynamic> _$$PrinterCreateImplToJson(_$PrinterCreateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'moonrakerUrl': instance.moonrakerUrl,
      'apiKey': instance.apiKey,
      'activeSpoolId': instance.activeSpoolId,
      'enabled': instance.enabled,
    };

_$PrinterUpdateImpl _$$PrinterUpdateImplFromJson(Map<String, dynamic> json) =>
    _$PrinterUpdateImpl(
      name: json['name'] as String? ?? '',
      moonrakerUrl: json['moonrakerUrl'] as String? ?? '',
      apiKey: json['apiKey'] as String? ?? '',
      activeSpoolId: json['activeSpoolId'] as String?,
      clearApiKey: json['clearApiKey'] as bool? ?? false,
      clearActiveSpool: json['clearActiveSpool'] as bool? ?? false,
      enabled: json['enabled'] as bool?,
    );

Map<String, dynamic> _$$PrinterUpdateImplToJson(_$PrinterUpdateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'moonrakerUrl': instance.moonrakerUrl,
      'apiKey': instance.apiKey,
      'activeSpoolId': instance.activeSpoolId,
      'clearApiKey': instance.clearApiKey,
      'clearActiveSpool': instance.clearActiveSpool,
      'enabled': instance.enabled,
    };

_$PrinterOutImpl _$$PrinterOutImplFromJson(Map<String, dynamic> json) =>
    _$PrinterOutImpl(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      moonrakerUrl: json['moonrakerUrl'] as String? ?? '',
      hasApiKey: json['hasApiKey'] as bool? ?? false,
      enabled: json['enabled'] as bool? ?? true,
      status: json['status'] as String? ?? 'disconnected',
      lastError: json['lastError'] as String? ?? '',
      activeSpoolId: json['activeSpoolId'] as String?,
      activeSpoolName: json['activeSpoolName'] as String? ?? '',
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$PrinterOutImplToJson(_$PrinterOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'moonrakerUrl': instance.moonrakerUrl,
      'hasApiKey': instance.hasApiKey,
      'enabled': instance.enabled,
      'status': instance.status,
      'lastError': instance.lastError,
      'activeSpoolId': instance.activeSpoolId,
      'activeSpoolName': instance.activeSpoolName,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_$PrinterTestResultImpl _$$PrinterTestResultImplFromJson(
  Map<String, dynamic> json,
) => _$PrinterTestResultImpl(
  success: json['success'] as bool? ?? false,
  message: json['message'] as String? ?? '',
  version: json['version'] as String? ?? '',
);

Map<String, dynamic> _$$PrinterTestResultImplToJson(
  _$PrinterTestResultImpl instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'version': instance.version,
};

_$BackupExportResponseImpl _$$BackupExportResponseImplFromJson(
  Map<String, dynamic> json,
) => _$BackupExportResponseImpl(
  version: (json['version'] as num?)?.toInt() ?? 1,
  exportedAt: _nullableDateTimeFromJson(json['exportedAt']),
  filaments: json['filaments'] as List<dynamic>? ?? const <dynamic>[],
  spools: json['spools'] as List<dynamic>? ?? const <dynamic>[],
  printJobs: json['printJobs'] as List<dynamic>? ?? const <dynamic>[],
  manufacturers: json['manufacturers'] as List<dynamic>? ?? const <dynamic>[],
  settings:
      json['settings'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  extraFieldDefs: json['extraFieldDefs'] as List<dynamic>? ?? const <dynamic>[],
);

Map<String, dynamic> _$$BackupExportResponseImplToJson(
  _$BackupExportResponseImpl instance,
) => <String, dynamic>{
  'version': instance.version,
  'exportedAt': apiDateTimeOrNull(instance.exportedAt),
  'filaments': instance.filaments,
  'spools': instance.spools,
  'printJobs': instance.printJobs,
  'manufacturers': instance.manufacturers,
  'settings': instance.settings,
  'extraFieldDefs': instance.extraFieldDefs,
};

_$BackupImportResultImpl _$$BackupImportResultImplFromJson(
  Map<String, dynamic> json,
) => _$BackupImportResultImpl(
  imported: (json['imported'] as num?)?.toInt() ?? 0,
  skipped: (json['skipped'] as num?)?.toInt() ?? 0,
  errors:
      (json['errors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$$BackupImportResultImplToJson(
  _$BackupImportResultImpl instance,
) => <String, dynamic>{
  'imported': instance.imported,
  'skipped': instance.skipped,
  'errors': instance.errors,
};

_$ExtraFieldDefCreateImpl _$$ExtraFieldDefCreateImplFromJson(
  Map<String, dynamic> json,
) => _$ExtraFieldDefCreateImpl(
  entityType: json['entityType'] as String,
  name: json['name'] as String,
  fieldType: json['fieldType'] as String,
  unit: json['unit'] as String?,
  defaultValue: json['defaultValue'] as String?,
  choices:
      (json['choices'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  multiChoice: json['multiChoice'] as bool? ?? false,
  sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$ExtraFieldDefCreateImplToJson(
  _$ExtraFieldDefCreateImpl instance,
) => <String, dynamic>{
  'entityType': instance.entityType,
  'name': instance.name,
  'fieldType': instance.fieldType,
  'unit': instance.unit,
  'defaultValue': instance.defaultValue,
  'choices': instance.choices,
  'multiChoice': instance.multiChoice,
  'sortOrder': instance.sortOrder,
};

_$ExtraFieldDefUpdateImpl _$$ExtraFieldDefUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$ExtraFieldDefUpdateImpl(
  name: json['name'] as String,
  fieldType: json['fieldType'] as String,
  unit: json['unit'] as String?,
  defaultValue: json['defaultValue'] as String?,
  choices:
      (json['choices'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  multiChoice: json['multiChoice'] as bool? ?? false,
  sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$ExtraFieldDefUpdateImplToJson(
  _$ExtraFieldDefUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'fieldType': instance.fieldType,
  'unit': instance.unit,
  'defaultValue': instance.defaultValue,
  'choices': instance.choices,
  'multiChoice': instance.multiChoice,
  'sortOrder': instance.sortOrder,
};

_$ExtraFieldDefOutImpl _$$ExtraFieldDefOutImplFromJson(
  Map<String, dynamic> json,
) => _$ExtraFieldDefOutImpl(
  id: json['id'] as String,
  entityType: json['entityType'] as String,
  name: json['name'] as String,
  fieldType: json['fieldType'] as String,
  unit: json['unit'] as String?,
  defaultValue: json['defaultValue'] as String?,
  choices:
      (json['choices'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  multiChoice: json['multiChoice'] as bool? ?? false,
  sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$$ExtraFieldDefOutImplToJson(
  _$ExtraFieldDefOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'entityType': instance.entityType,
  'name': instance.name,
  'fieldType': instance.fieldType,
  'unit': instance.unit,
  'defaultValue': instance.defaultValue,
  'choices': instance.choices,
  'multiChoice': instance.multiChoice,
  'sortOrder': instance.sortOrder,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};

_$LabelPresetCreateImpl _$$LabelPresetCreateImplFromJson(
  Map<String, dynamic> json,
) => _$LabelPresetCreateImpl(
  name: json['name'] as String,
  paperSize:
      $enumDecodeNullable(_$PaperSizeEnumMap, json['paperSize']) ??
      PaperSize.a4,
  widthMm: (json['widthMm'] as num?)?.toDouble(),
  heightMm: (json['heightMm'] as num?)?.toDouble(),
  columns: (json['columns'] as num?)?.toInt() ?? 1,
  rows: (json['rows'] as num?)?.toInt() ?? 8,
  marginTopMm: (json['marginTopMm'] as num?)?.toDouble() ?? 5.0,
  marginRightMm: (json['marginRightMm'] as num?)?.toDouble() ?? 5.0,
  marginBottomMm: (json['marginBottomMm'] as num?)?.toDouble() ?? 5.0,
  marginLeftMm: (json['marginLeftMm'] as num?)?.toDouble() ?? 5.0,
  perItemCopies: (json['perItemCopies'] as num?)?.toInt() ?? 1,
  template: json['template'] as String? ?? 'default',
  qrDisplayMode:
      $enumDecodeNullable(_$QRDisplayModeEnumMap, json['qrDisplayMode']) ??
      QRDisplayMode.both,
);

Map<String, dynamic> _$$LabelPresetCreateImplToJson(
  _$LabelPresetCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'paperSize': _$PaperSizeEnumMap[instance.paperSize]!,
  'widthMm': instance.widthMm,
  'heightMm': instance.heightMm,
  'columns': instance.columns,
  'rows': instance.rows,
  'marginTopMm': instance.marginTopMm,
  'marginRightMm': instance.marginRightMm,
  'marginBottomMm': instance.marginBottomMm,
  'marginLeftMm': instance.marginLeftMm,
  'perItemCopies': instance.perItemCopies,
  'template': instance.template,
  'qrDisplayMode': _$QRDisplayModeEnumMap[instance.qrDisplayMode]!,
};

const _$PaperSizeEnumMap = {
  PaperSize.a4: 'A4',
  PaperSize.letter: 'Letter',
  PaperSize.mm62: '62mm',
  PaperSize.custom: 'custom',
};

const _$QRDisplayModeEnumMap = {
  QRDisplayMode.url: 'url',
  QRDisplayMode.webscheme: 'webscheme',
  QRDisplayMode.both: 'both',
  QRDisplayMode.none: 'none',
};

_$LabelPresetUpdateImpl _$$LabelPresetUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$LabelPresetUpdateImpl(
  name: json['name'] as String,
  paperSize:
      $enumDecodeNullable(_$PaperSizeEnumMap, json['paperSize']) ??
      PaperSize.a4,
  widthMm: (json['widthMm'] as num?)?.toDouble(),
  heightMm: (json['heightMm'] as num?)?.toDouble(),
  columns: (json['columns'] as num?)?.toInt() ?? 1,
  rows: (json['rows'] as num?)?.toInt() ?? 8,
  marginTopMm: (json['marginTopMm'] as num?)?.toDouble() ?? 5.0,
  marginRightMm: (json['marginRightMm'] as num?)?.toDouble() ?? 5.0,
  marginBottomMm: (json['marginBottomMm'] as num?)?.toDouble() ?? 5.0,
  marginLeftMm: (json['marginLeftMm'] as num?)?.toDouble() ?? 5.0,
  perItemCopies: (json['perItemCopies'] as num?)?.toInt() ?? 1,
  template: json['template'] as String? ?? 'default',
  qrDisplayMode:
      $enumDecodeNullable(_$QRDisplayModeEnumMap, json['qrDisplayMode']) ??
      QRDisplayMode.both,
);

Map<String, dynamic> _$$LabelPresetUpdateImplToJson(
  _$LabelPresetUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'paperSize': _$PaperSizeEnumMap[instance.paperSize]!,
  'widthMm': instance.widthMm,
  'heightMm': instance.heightMm,
  'columns': instance.columns,
  'rows': instance.rows,
  'marginTopMm': instance.marginTopMm,
  'marginRightMm': instance.marginRightMm,
  'marginBottomMm': instance.marginBottomMm,
  'marginLeftMm': instance.marginLeftMm,
  'perItemCopies': instance.perItemCopies,
  'template': instance.template,
  'qrDisplayMode': _$QRDisplayModeEnumMap[instance.qrDisplayMode]!,
};

_$LabelPresetImpl _$$LabelPresetImplFromJson(Map<String, dynamic> json) =>
    _$LabelPresetImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      paperSize:
          $enumDecodeNullable(_$PaperSizeEnumMap, json['paperSize']) ??
          PaperSize.a4,
      widthMm: (json['widthMm'] as num?)?.toDouble(),
      heightMm: (json['heightMm'] as num?)?.toDouble(),
      columns: (json['columns'] as num?)?.toInt() ?? 1,
      rows: (json['rows'] as num?)?.toInt() ?? 8,
      marginTopMm: (json['marginTopMm'] as num?)?.toDouble() ?? 5.0,
      marginRightMm: (json['marginRightMm'] as num?)?.toDouble() ?? 5.0,
      marginBottomMm: (json['marginBottomMm'] as num?)?.toDouble() ?? 5.0,
      marginLeftMm: (json['marginLeftMm'] as num?)?.toDouble() ?? 5.0,
      perItemCopies: (json['perItemCopies'] as num?)?.toInt() ?? 1,
      template: json['template'] as String? ?? 'default',
      qrDisplayMode:
          $enumDecodeNullable(_$QRDisplayModeEnumMap, json['qrDisplayMode']) ??
          QRDisplayMode.both,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$LabelPresetImplToJson(_$LabelPresetImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'paperSize': _$PaperSizeEnumMap[instance.paperSize]!,
      'widthMm': instance.widthMm,
      'heightMm': instance.heightMm,
      'columns': instance.columns,
      'rows': instance.rows,
      'marginTopMm': instance.marginTopMm,
      'marginRightMm': instance.marginRightMm,
      'marginBottomMm': instance.marginBottomMm,
      'marginLeftMm': instance.marginLeftMm,
      'perItemCopies': instance.perItemCopies,
      'template': instance.template,
      'qrDisplayMode': _$QRDisplayModeEnumMap[instance.qrDisplayMode]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
