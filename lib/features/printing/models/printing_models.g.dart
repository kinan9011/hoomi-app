// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'printing_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FilamentCreate _$FilamentCreateFromJson(
  Map<String, dynamic> json,
) => _FilamentCreate(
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

Map<String, dynamic> _$FilamentCreateToJson(_FilamentCreate instance) =>
    <String, dynamic>{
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

_FilamentUpdate _$FilamentUpdateFromJson(
  Map<String, dynamic> json,
) => _FilamentUpdate(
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

Map<String, dynamic> _$FilamentUpdateToJson(_FilamentUpdate instance) =>
    <String, dynamic>{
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

_FilamentOut _$FilamentOutFromJson(Map<String, dynamic> json) => _FilamentOut(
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

Map<String, dynamic> _$FilamentOutToJson(_FilamentOut instance) =>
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

_ManufacturerCreate _$ManufacturerCreateFromJson(Map<String, dynamic> json) =>
    _ManufacturerCreate(
      name: json['name'] as String,
      comment: json['comment'] as String? ?? '',
      emptySpoolWeight: (json['emptySpoolWeight'] as num?)?.toDouble(),
      extraFields:
          json['extraFields'] as Map<String, dynamic>? ??
          const <String, dynamic>{},
      externalId: json['externalId'] as String?,
    );

Map<String, dynamic> _$ManufacturerCreateToJson(_ManufacturerCreate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'comment': instance.comment,
      'emptySpoolWeight': instance.emptySpoolWeight,
      'extraFields': instance.extraFields,
      'externalId': instance.externalId,
    };

_ManufacturerUpdate _$ManufacturerUpdateFromJson(Map<String, dynamic> json) =>
    _ManufacturerUpdate(
      name: json['name'] as String,
      comment: json['comment'] as String? ?? '',
      emptySpoolWeight: (json['emptySpoolWeight'] as num?)?.toDouble(),
      clearEmptySpoolWeight: json['clearEmptySpoolWeight'] as bool? ?? false,
      extraFields: json['extraFields'] as Map<String, dynamic>?,
      clearExtraFields: json['clearExtraFields'] as bool? ?? false,
      externalId: json['externalId'] as String?,
    );

Map<String, dynamic> _$ManufacturerUpdateToJson(_ManufacturerUpdate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'comment': instance.comment,
      'emptySpoolWeight': instance.emptySpoolWeight,
      'clearEmptySpoolWeight': instance.clearEmptySpoolWeight,
      'extraFields': instance.extraFields,
      'clearExtraFields': instance.clearExtraFields,
      'externalId': instance.externalId,
    };

_ManufacturerOut _$ManufacturerOutFromJson(Map<String, dynamic> json) =>
    _ManufacturerOut(
      id: json['id'] as String,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
      name: json['name'] as String,
      comment: json['comment'] as String? ?? '',
      emptySpoolWeight: (json['emptySpoolWeight'] as num?)?.toDouble(),
      extraFields:
          json['extraFields'] as Map<String, dynamic>? ??
          const <String, dynamic>{},
      externalId: json['externalId'] as String?,
    );

Map<String, dynamic> _$ManufacturerOutToJson(_ManufacturerOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
      'name': instance.name,
      'comment': instance.comment,
      'emptySpoolWeight': instance.emptySpoolWeight,
      'extraFields': instance.extraFields,
      'externalId': instance.externalId,
    };

_SpoolCreate _$SpoolCreateFromJson(Map<String, dynamic> json) => _SpoolCreate(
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
);

Map<String, dynamic> _$SpoolCreateToJson(_SpoolCreate instance) =>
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

_SpoolBatchCreate _$SpoolBatchCreateFromJson(Map<String, dynamic> json) =>
    _SpoolBatchCreate(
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
      count: (json['count'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$SpoolBatchCreateToJson(_SpoolBatchCreate instance) =>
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
      'count': instance.count,
    };

_SpoolUpdate _$SpoolUpdateFromJson(Map<String, dynamic> json) => _SpoolUpdate(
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

Map<String, dynamic> _$SpoolUpdateToJson(_SpoolUpdate instance) =>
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

_SpoolOut _$SpoolOutFromJson(Map<String, dynamic> json) => _SpoolOut(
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
      json['extraFields'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$SpoolOutToJson(_SpoolOut instance) => <String, dynamic>{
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

_SpoolQuery _$SpoolQueryFromJson(Map<String, dynamic> json) =>
    _SpoolQuery(archived: json['archived'] as bool?);

Map<String, dynamic> _$SpoolQueryToJson(_SpoolQuery instance) =>
    <String, dynamic>{'archived': instance.archived};

_WeightAdjustment _$WeightAdjustmentFromJson(Map<String, dynamic> json) =>
    _WeightAdjustment(weightUsed: _doubleFromJson(json['weightUsed']));

Map<String, dynamic> _$WeightAdjustmentToJson(_WeightAdjustment instance) =>
    <String, dynamic>{'weightUsed': _doubleToJson(instance.weightUsed)};

_SpoolUseRequest _$SpoolUseRequestFromJson(Map<String, dynamic> json) =>
    _SpoolUseRequest(
      useWeightG: _doubleFromJson(json['useWeightG']),
      useLengthMm: _doubleFromJson(json['useLengthMm']),
    );

Map<String, dynamic> _$SpoolUseRequestToJson(_SpoolUseRequest instance) =>
    <String, dynamic>{
      'useWeightG': ?_nullableDoubleToJson(instance.useWeightG),
      'useLengthMm': ?_nullableDoubleToJson(instance.useLengthMm),
    };

_SpoolMeasureRequest _$SpoolMeasureRequestFromJson(Map<String, dynamic> json) =>
    _SpoolMeasureRequest(grossWeightG: _doubleFromJson(json['grossWeightG']));

Map<String, dynamic> _$SpoolMeasureRequestToJson(
  _SpoolMeasureRequest instance,
) => <String, dynamic>{'grossWeightG': _doubleToJson(instance.grossWeightG)};

_PrintJobCreate _$PrintJobCreateFromJson(Map<String, dynamic> json) =>
    _PrintJobCreate(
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

Map<String, dynamic> _$PrintJobCreateToJson(_PrintJobCreate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'weightUsed': _doubleToJson(instance.weightUsed),
      'durationMins': instance.durationMins,
      'status': instance.status,
      'printedAt': apiDateTime(instance.printedAt),
      'printerName': instance.printerName,
      'notes': instance.notes,
      'source': instance.source,
      'moonrakerJobId': ?instance.moonrakerJobId,
      'printerId': ?instance.printerId,
    };

_PrintJobUpdate _$PrintJobUpdateFromJson(Map<String, dynamic> json) =>
    _PrintJobUpdate(
      name: json['name'] as String?,
      weightUsed: (json['weightUsed'] as num?)?.toDouble(),
      printerId: json['printerId'] as String?,
      durationMins: (json['durationMins'] as num?)?.toInt(),
      status: json['status'] as String?,
      printedAt: _nullableDateTimeFromJson(json['printedAt']),
      printerName: json['printerName'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$PrintJobUpdateToJson(_PrintJobUpdate instance) =>
    <String, dynamic>{
      'name': ?instance.name,
      'weightUsed': ?instance.weightUsed,
      'printerId': ?instance.printerId,
      'durationMins': ?instance.durationMins,
      'status': ?instance.status,
      'printedAt': ?apiDateTimeOrNull(instance.printedAt),
      'printerName': ?instance.printerName,
      'notes': ?instance.notes,
    };

_PrintJobOut _$PrintJobOutFromJson(Map<String, dynamic> json) => _PrintJobOut(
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
  reviewReason: json['reviewReason'] as String?,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$PrintJobOutToJson(_PrintJobOut instance) =>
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
      'reviewReason': instance.reviewReason,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_PrintingStats _$PrintingStatsFromJson(Map<String, dynamic> json) =>
    _PrintingStats(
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

Map<String, dynamic> _$PrintingStatsToJson(_PrintingStats instance) =>
    <String, dynamic>{
      'totalJobs': instance.totalJobs,
      'completedJobs': instance.completedJobs,
      'failedJobs': instance.failedJobs,
      'totalWeight': _doubleToJson(instance.totalWeight),
      'successRate': _doubleToJson(instance.successRate),
    };

_AnalyticsSummary _$AnalyticsSummaryFromJson(Map<String, dynamic> json) =>
    _AnalyticsSummary(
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

Map<String, dynamic> _$AnalyticsSummaryToJson(_AnalyticsSummary instance) =>
    <String, dynamic>{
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

_ConsumptionMonth _$ConsumptionMonthFromJson(Map<String, dynamic> json) =>
    _ConsumptionMonth(
      month: json['month'] as String? ?? '',
      weightUsedG: json['weightUsedG'] == null
          ? 0
          : _doubleFromJson(json['weightUsedG']),
      volumeUsedMl: json['volumeUsedMl'] == null
          ? 0
          : _doubleFromJson(json['volumeUsedMl']),
    );

Map<String, dynamic> _$ConsumptionMonthToJson(_ConsumptionMonth instance) =>
    <String, dynamic>{
      'month': instance.month,
      'weightUsedG': _doubleToJson(instance.weightUsedG),
      'volumeUsedMl': _doubleToJson(instance.volumeUsedMl),
    };

_ConsumptionResponse _$ConsumptionResponseFromJson(Map<String, dynamic> json) =>
    _ConsumptionResponse(
      months:
          (json['months'] as List<dynamic>?)
              ?.map((e) => ConsumptionMonth.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ConsumptionMonth>[],
    );

Map<String, dynamic> _$ConsumptionResponseToJson(
  _ConsumptionResponse instance,
) => <String, dynamic>{
  'months': instance.months.map((e) => e.toJson()).toList(),
};

_MaterialBreakdown _$MaterialBreakdownFromJson(Map<String, dynamic> json) =>
    _MaterialBreakdown(
      material: json['material'] as String? ?? '',
      spoolCount: (json['spoolCount'] as num?)?.toInt() ?? 0,
      weightG: json['weightG'] == null ? 0 : _doubleFromJson(json['weightG']),
    );

Map<String, dynamic> _$MaterialBreakdownToJson(_MaterialBreakdown instance) =>
    <String, dynamic>{
      'material': instance.material,
      'spoolCount': instance.spoolCount,
      'weightG': _doubleToJson(instance.weightG),
    };

_QuarterlySpend _$QuarterlySpendFromJson(Map<String, dynamic> json) =>
    _QuarterlySpend(
      quarter: json['quarter'] as String? ?? '',
      amount: json['amount'] == null ? 0 : _doubleFromJson(json['amount']),
    );

Map<String, dynamic> _$QuarterlySpendToJson(_QuarterlySpend instance) =>
    <String, dynamic>{
      'quarter': instance.quarter,
      'amount': _doubleToJson(instance.amount),
    };

_BreakdownResponse _$BreakdownResponseFromJson(Map<String, dynamic> json) =>
    _BreakdownResponse(
      byMaterial:
          (json['byMaterial'] as List<dynamic>?)
              ?.map(
                (e) => MaterialBreakdown.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <MaterialBreakdown>[],
      spendByQuarter:
          (json['spendByQuarter'] as List<dynamic>?)
              ?.map((e) => QuarterlySpend.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <QuarterlySpend>[],
    );

Map<String, dynamic> _$BreakdownResponseToJson(_BreakdownResponse instance) =>
    <String, dynamic>{
      'byMaterial': instance.byMaterial.map((e) => e.toJson()).toList(),
      'spendByQuarter': instance.spendByQuarter.map((e) => e.toJson()).toList(),
    };

_TimeBreakdownItem _$TimeBreakdownItemFromJson(Map<String, dynamic> json) =>
    _TimeBreakdownItem(
      material: json['material'] as String? ?? '',
      totalJobs: (json['totalJobs'] as num?)?.toInt() ?? 0,
      totalDurationMins: (json['totalDurationMins'] as num?)?.toInt() ?? 0,
      avgDurationMins: json['avgDurationMins'] == null
          ? 0
          : _doubleFromJson(json['avgDurationMins']),
    );

Map<String, dynamic> _$TimeBreakdownItemToJson(_TimeBreakdownItem instance) =>
    <String, dynamic>{
      'material': instance.material,
      'totalJobs': instance.totalJobs,
      'totalDurationMins': instance.totalDurationMins,
      'avgDurationMins': _doubleToJson(instance.avgDurationMins),
    };

_PrinterTimeBreakdownItem _$PrinterTimeBreakdownItemFromJson(
  Map<String, dynamic> json,
) => _PrinterTimeBreakdownItem(
  printerId: json['printerId'] as String? ?? '',
  printerName: json['printerName'] as String? ?? '',
  totalJobs: (json['totalJobs'] as num?)?.toInt() ?? 0,
  totalDurationMins: (json['totalDurationMins'] as num?)?.toInt() ?? 0,
  avgDurationMins: json['avgDurationMins'] == null
      ? 0
      : _doubleFromJson(json['avgDurationMins']),
);

Map<String, dynamic> _$PrinterTimeBreakdownItemToJson(
  _PrinterTimeBreakdownItem instance,
) => <String, dynamic>{
  'printerId': instance.printerId,
  'printerName': instance.printerName,
  'totalJobs': instance.totalJobs,
  'totalDurationMins': instance.totalDurationMins,
  'avgDurationMins': _doubleToJson(instance.avgDurationMins),
};

_TimeBreakdownResponse _$TimeBreakdownResponseFromJson(
  Map<String, dynamic> json,
) => _TimeBreakdownResponse(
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

Map<String, dynamic> _$TimeBreakdownResponseToJson(
  _TimeBreakdownResponse instance,
) => <String, dynamic>{
  'byMaterial': instance.byMaterial.map((e) => e.toJson()).toList(),
  'byPrinter': instance.byPrinter.map((e) => e.toJson()).toList(),
  'hasPrinters': instance.hasPrinters,
};

_CostBreakdownItem _$CostBreakdownItemFromJson(Map<String, dynamic> json) =>
    _CostBreakdownItem(
      material: json['material'] as String? ?? '',
      spoolCount: (json['spoolCount'] as num?)?.toInt() ?? 0,
      totalSpend: json['totalSpend'] == null
          ? 0
          : _doubleFromJson(json['totalSpend']),
      avgCostPerGram: json['avgCostPerGram'] == null
          ? 0
          : _doubleFromJson(json['avgCostPerGram']),
    );

Map<String, dynamic> _$CostBreakdownItemToJson(_CostBreakdownItem instance) =>
    <String, dynamic>{
      'material': instance.material,
      'spoolCount': instance.spoolCount,
      'totalSpend': _doubleToJson(instance.totalSpend),
      'avgCostPerGram': _doubleToJson(instance.avgCostPerGram),
    };

_CostBreakdownResponse _$CostBreakdownResponseFromJson(
  Map<String, dynamic> json,
) => _CostBreakdownResponse(
  byMaterial:
      (json['byMaterial'] as List<dynamic>?)
          ?.map((e) => CostBreakdownItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CostBreakdownItem>[],
);

Map<String, dynamic> _$CostBreakdownResponseToJson(
  _CostBreakdownResponse instance,
) => <String, dynamic>{
  'byMaterial': instance.byMaterial.map((e) => e.toJson()).toList(),
};

_SettingsCreate _$SettingsCreateFromJson(Map<String, dynamic> json) =>
    _SettingsCreate(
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

Map<String, dynamic> _$SettingsCreateToJson(_SettingsCreate instance) =>
    <String, dynamic>{
      'lowStockThreshold': _doubleToJson(instance.lowStockThreshold),
      'analyticsWindowMonths': instance.analyticsWindowMonths,
      'historyRetentionMonths': instance.historyRetentionMonths,
      'autoArchiveEmpty': instance.autoArchiveEmpty,
      'externalCatalogEnabled': instance.externalCatalogEnabled,
    };

_SettingsUpdate _$SettingsUpdateFromJson(Map<String, dynamic> json) =>
    _SettingsUpdate(
      lowStockThreshold: _nullableDoubleFromJson(json['lowStockThreshold']),
      analyticsWindowMonths: (json['analyticsWindowMonths'] as num?)?.toInt(),
      historyRetentionMonths: (json['historyRetentionMonths'] as num?)?.toInt(),
      autoArchiveEmpty: json['autoArchiveEmpty'] as bool?,
      externalCatalogEnabled: json['externalCatalogEnabled'] as bool?,
    );

Map<String, dynamic> _$SettingsUpdateToJson(_SettingsUpdate instance) =>
    <String, dynamic>{
      'lowStockThreshold': _nullableDoubleToJson(instance.lowStockThreshold),
      'analyticsWindowMonths': instance.analyticsWindowMonths,
      'historyRetentionMonths': instance.historyRetentionMonths,
      'autoArchiveEmpty': ?instance.autoArchiveEmpty,
      'externalCatalogEnabled': ?instance.externalCatalogEnabled,
    };

_SettingsOut _$SettingsOutFromJson(Map<String, dynamic> json) => _SettingsOut(
  lowStockThreshold: json['lowStockThreshold'] == null
      ? 0.10
      : _doubleFromJson(json['lowStockThreshold']),
  analyticsWindowMonths: (json['analyticsWindowMonths'] as num?)?.toInt() ?? 3,
  historyRetentionMonths:
      (json['historyRetentionMonths'] as num?)?.toInt() ?? 12,
  autoArchiveEmpty: json['autoArchiveEmpty'] as bool? ?? true,
  externalCatalogEnabled: json['externalCatalogEnabled'] as bool? ?? false,
);

Map<String, dynamic> _$SettingsOutToJson(_SettingsOut instance) =>
    <String, dynamic>{
      'lowStockThreshold': _doubleToJson(instance.lowStockThreshold),
      'analyticsWindowMonths': instance.analyticsWindowMonths,
      'historyRetentionMonths': instance.historyRetentionMonths,
      'autoArchiveEmpty': instance.autoArchiveEmpty,
      'externalCatalogEnabled': instance.externalCatalogEnabled,
    };

_CatalogCandidate _$CatalogCandidateFromJson(Map<String, dynamic> json) =>
    _CatalogCandidate(
      externalId: json['externalId'] as String,
      manufacturerExternalId: json['manufacturerExternalId'] as String,
      manufacturerName: json['manufacturerName'] as String,
      name: json['name'] as String,
      material: json['material'] as String,
      density: (json['density'] as num).toDouble(),
      diameter: (json['diameter'] as num).toDouble(),
      colorName: json['colorName'] as String,
      colors:
          (json['colors'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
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

Map<String, dynamic> _$CatalogCandidateToJson(_CatalogCandidate instance) =>
    <String, dynamic>{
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

_CatalogPreview _$CatalogPreviewFromJson(Map<String, dynamic> json) =>
    _CatalogPreview(
      sourceFormat: json['sourceFormat'] as String,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => CatalogCandidate.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <CatalogCandidate>[],
      total: (json['total'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$CatalogPreviewToJson(_CatalogPreview instance) =>
    <String, dynamic>{
      'sourceFormat': instance.sourceFormat,
      'items': instance.items,
      'total': instance.total,
    };

_CatalogImportSuccess _$CatalogImportSuccessFromJson(
  Map<String, dynamic> json,
) => _CatalogImportSuccess(
  externalId: json['externalId'] as String,
  id: json['id'] as String,
);

Map<String, dynamic> _$CatalogImportSuccessToJson(
  _CatalogImportSuccess instance,
) => <String, dynamic>{'externalId': instance.externalId, 'id': instance.id};

_CatalogImportSkip _$CatalogImportSkipFromJson(Map<String, dynamic> json) =>
    _CatalogImportSkip(
      externalId: json['externalId'] as String,
      reason: json['reason'] as String,
    );

Map<String, dynamic> _$CatalogImportSkipToJson(_CatalogImportSkip instance) =>
    <String, dynamic>{
      'externalId': instance.externalId,
      'reason': instance.reason,
    };

_CatalogImportError _$CatalogImportErrorFromJson(Map<String, dynamic> json) =>
    _CatalogImportError(
      externalId: json['externalId'] as String,
      error: json['error'] as String,
      code: json['code'] as String? ?? '',
    );

Map<String, dynamic> _$CatalogImportErrorToJson(_CatalogImportError instance) =>
    <String, dynamic>{
      'externalId': instance.externalId,
      'error': instance.error,
      'code': instance.code,
    };

_CatalogBulkImportResult _$CatalogBulkImportResultFromJson(
  Map<String, dynamic> json,
) => _CatalogBulkImportResult(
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

Map<String, dynamic> _$CatalogBulkImportResultToJson(
  _CatalogBulkImportResult instance,
) => <String, dynamic>{
  'imported': instance.imported,
  'skipped': instance.skipped,
  'errors': instance.errors,
  'conflicts': instance.conflicts,
};

_CatalogImportRowError _$CatalogImportRowErrorFromJson(
  Map<String, dynamic> json,
) => _CatalogImportRowError(
  row: (json['row'] as num?)?.toInt() ?? 0,
  family: (json['family'] as num?)?.toInt(),
  color: (json['color'] as num?)?.toInt(),
  message: json['message'] as String? ?? '',
);

Map<String, dynamic> _$CatalogImportRowErrorToJson(
  _CatalogImportRowError instance,
) => <String, dynamic>{
  'row': instance.row,
  'family': instance.family,
  'color': instance.color,
  'message': instance.message,
};

_CatalogSyncResult _$CatalogSyncResultFromJson(Map<String, dynamic> json) =>
    _CatalogSyncResult(
      synced: (json['synced'] as num?)?.toInt() ?? 0,
      skipped: (json['skipped'] as num?)?.toInt(),
      errors:
          (json['errors'] as List<dynamic>?)
              ?.map(
                (e) =>
                    CatalogImportRowError.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <CatalogImportRowError>[],
      fetchedAt: _dateTimeFromJson(json['fetchedAt']),
    );

Map<String, dynamic> _$CatalogSyncResultToJson(_CatalogSyncResult instance) =>
    <String, dynamic>{
      'synced': instance.synced,
      'skipped': instance.skipped,
      'errors': instance.errors,
      'fetchedAt': apiDateTimeOrNull(instance.fetchedAt),
    };

_CatalogFacets _$CatalogFacetsFromJson(
  Map<String, dynamic> json,
) => _CatalogFacets(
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

Map<String, dynamic> _$CatalogFacetsToJson(_CatalogFacets instance) =>
    <String, dynamic>{
      'materials': instance.materials,
      'manufacturers': instance.manufacturers,
      'diameters': instance.diameters,
      'colors': instance.colors,
      'densityMin': instance.densityMin,
      'densityMax': instance.densityMax,
    };

_CatalogSource _$CatalogSourceFromJson(Map<String, dynamic> json) =>
    _CatalogSource(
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

Map<String, dynamic> _$CatalogSourceToJson(_CatalogSource instance) =>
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

_CatalogSourceCreate _$CatalogSourceCreateFromJson(Map<String, dynamic> json) =>
    _CatalogSourceCreate(
      name: json['name'] as String,
      kind: $enumDecode(_$CatalogSourceKindEnumMap, json['kind']),
      url: json['url'] as String,
      branch: json['branch'] as String?,
      path: json['path'] as String?,
    );

Map<String, dynamic> _$CatalogSourceCreateToJson(
  _CatalogSourceCreate instance,
) => <String, dynamic>{
  'name': instance.name,
  'kind': _$CatalogSourceKindEnumMap[instance.kind]!,
  'url': instance.url,
  'branch': instance.branch,
  'path': instance.path,
};

_CatalogSourceUpdate _$CatalogSourceUpdateFromJson(Map<String, dynamic> json) =>
    _CatalogSourceUpdate(
      name: json['name'] as String?,
      url: json['url'] as String?,
      branch: json['branch'] as String?,
      path: json['path'] as String?,
      enabled: json['enabled'] as bool?,
    );

Map<String, dynamic> _$CatalogSourceUpdateToJson(
  _CatalogSourceUpdate instance,
) => <String, dynamic>{
  'name': instance.name,
  'url': instance.url,
  'branch': instance.branch,
  'path': instance.path,
  'enabled': instance.enabled,
};

_ExistingFilamentSummary _$ExistingFilamentSummaryFromJson(
  Map<String, dynamic> json,
) => _ExistingFilamentSummary(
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

Map<String, dynamic> _$ExistingFilamentSummaryToJson(
  _ExistingFilamentSummary instance,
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

_CatalogConflict _$CatalogConflictFromJson(Map<String, dynamic> json) =>
    _CatalogConflict(
      externalId: json['externalId'] as String,
      existing: ExistingFilamentSummary.fromJson(
        json['existing'] as Map<String, dynamic>,
      ),
      candidate: CatalogCandidate.fromJson(
        json['candidate'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$CatalogConflictToJson(_CatalogConflict instance) =>
    <String, dynamic>{
      'externalId': instance.externalId,
      'existing': instance.existing.toJson(),
      'candidate': instance.candidate.toJson(),
    };

_ConflictResolutionOut _$ConflictResolutionOutFromJson(
  Map<String, dynamic> json,
) => _ConflictResolutionOut(
  externalId: json['externalId'] as String,
  candidate: CatalogCandidate.fromJson(
    json['candidate'] as Map<String, dynamic>,
  ),
  action: $enumDecode(_$ConflictActionEnumMap, json['action']),
  renameTo: json['renameTo'] as String?,
  mergeFields:
      json['mergeFields'] as Map<String, dynamic>? ?? const <String, dynamic>{},
);

Map<String, dynamic> _$ConflictResolutionOutToJson(
  _ConflictResolutionOut instance,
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

_ExternalFilament _$ExternalFilamentFromJson(Map<String, dynamic> json) =>
    _ExternalFilament(
      id: json['id'] as String,
      externalId: json['externalId'] as String?,
      name: json['name'] as String,
      manufacturer: json['manufacturer'] as String,
      material: json['material'] as String,
      density: (json['density'] as num?)?.toDouble(),
      diameter: (json['diameter'] as num?)?.toDouble(),
      colors:
          (json['colors'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      colorHex: json['colorHex'] as String?,
      fetchedAt: _nullableDateTimeFromJson(json['fetchedAt']),
      sourceId: json['sourceId'] as String?,
      sourceKind: $enumDecodeNullable(
        _$CatalogSourceKindEnumMap,
        json['sourceKind'],
      ),
    );

Map<String, dynamic> _$ExternalFilamentToJson(_ExternalFilament instance) =>
    <String, dynamic>{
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

_ExternalFilamentPage _$ExternalFilamentPageFromJson(
  Map<String, dynamic> json,
) => _ExternalFilamentPage(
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

Map<String, dynamic> _$ExternalFilamentPageToJson(
  _ExternalFilamentPage instance,
) => <String, dynamic>{
  'items': instance.items,
  'total': instance.total,
  'page': instance.page,
  'pageSize': instance.pageSize,
  'totalPages': instance.totalPages,
};

_ExternalFilamentImportRequest _$ExternalFilamentImportRequestFromJson(
  Map<String, dynamic> json,
) => _ExternalFilamentImportRequest(
  name: json['name'] as String?,
  material: json['material'] as String?,
  density: (json['density'] as num?)?.toDouble(),
  diameter: (json['diameter'] as num?)?.toDouble(),
  colors:
      (json['colors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$ExternalFilamentImportRequestToJson(
  _ExternalFilamentImportRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'material': instance.material,
  'density': instance.density,
  'diameter': instance.diameter,
  'colors': instance.colors,
};

_WidgetConfig _$WidgetConfigFromJson(Map<String, dynamic> json) =>
    _WidgetConfig(
      id: json['id'] as String,
      visible: json['visible'] as bool? ?? true,
      order: (json['order'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$WidgetConfigToJson(_WidgetConfig instance) =>
    <String, dynamic>{
      'id': instance.id,
      'visible': instance.visible,
      'order': instance.order,
    };

_DashboardConfigOut _$DashboardConfigOutFromJson(Map<String, dynamic> json) =>
    _DashboardConfigOut(
      widgets:
          (json['widgets'] as List<dynamic>?)
              ?.map((e) => WidgetConfig.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <WidgetConfig>[],
    );

Map<String, dynamic> _$DashboardConfigOutToJson(_DashboardConfigOut instance) =>
    <String, dynamic>{
      'widgets': instance.widgets.map((e) => e.toJson()).toList(),
    };

_DashboardConfigUpdate _$DashboardConfigUpdateFromJson(
  Map<String, dynamic> json,
) => _DashboardConfigUpdate(
  widgets: (json['widgets'] as List<dynamic>)
      .map((e) => WidgetConfig.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DashboardConfigUpdateToJson(
  _DashboardConfigUpdate instance,
) => <String, dynamic>{
  'widgets': instance.widgets.map((e) => e.toJson()).toList(),
};

_WeightHistoryEntry _$WeightHistoryEntryFromJson(Map<String, dynamic> json) =>
    _WeightHistoryEntry(
      id: json['id'] as String,
      source: json['source'] as String? ?? 'manual',
      delta: json['delta'] == null ? 0 : _doubleFromJson(json['delta']),
      resultingWeight: json['resultingWeight'] == null
          ? 0
          : _doubleFromJson(json['resultingWeight']),
      printJobId: json['printJobId'] as String?,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
    );

Map<String, dynamic> _$WeightHistoryEntryToJson(_WeightHistoryEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'source': instance.source,
      'delta': _doubleToJson(instance.delta),
      'resultingWeight': _doubleToJson(instance.resultingWeight),
      'printJobId': instance.printJobId,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
    };

_PaginatedResult<T> _$PaginatedResultFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => _PaginatedResult<T>(
  items: (json['items'] as List<dynamic>).map(fromJsonT).toList(),
  total: (json['total'] as num?)?.toInt(),
  page: (json['page'] as num?)?.toInt(),
  pageSize: (json['pageSize'] as num?)?.toInt(),
);

Map<String, dynamic> _$PaginatedResultToJson<T>(
  _PaginatedResult<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'items': instance.items.map(toJsonT).toList(),
  'total': instance.total,
  'page': instance.page,
  'pageSize': instance.pageSize,
};

_WeightHistoryList _$WeightHistoryListFromJson(Map<String, dynamic> json) =>
    _WeightHistoryList(
      entries:
          (json['entries'] as List<dynamic>?)
              ?.map(
                (e) => WeightHistoryEntry.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <WeightHistoryEntry>[],
    );

Map<String, dynamic> _$WeightHistoryListToJson(_WeightHistoryList instance) =>
    <String, dynamic>{
      'entries': instance.entries.map((e) => e.toJson()).toList(),
    };

_BulkSpoolRequest _$BulkSpoolRequestFromJson(Map<String, dynamic> json) =>
    _BulkSpoolRequest(
      action: json['action'] as String,
      ids:
          (json['ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
    );

Map<String, dynamic> _$BulkSpoolRequestToJson(_BulkSpoolRequest instance) =>
    <String, dynamic>{'action': instance.action, 'ids': instance.ids};

_BulkSpoolAction _$BulkSpoolActionFromJson(Map<String, dynamic> json) =>
    _BulkSpoolAction(action: json['action'] as String);

Map<String, dynamic> _$BulkSpoolActionToJson(_BulkSpoolAction instance) =>
    <String, dynamic>{'action': instance.action};

_BulkOperationResult _$BulkOperationResultFromJson(Map<String, dynamic> json) =>
    _BulkOperationResult(
      affected: (json['affected'] as num?)?.toInt() ?? 0,
      requested: (json['requested'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$BulkOperationResultToJson(
  _BulkOperationResult instance,
) => <String, dynamic>{
  'affected': instance.affected,
  'requested': instance.requested,
};

_PrinterCreate _$PrinterCreateFromJson(Map<String, dynamic> json) =>
    _PrinterCreate(
      name: json['name'] as String,
      moonrakerUrl: json['moonrakerUrl'] as String,
      kind: json['kind'] == null
          ? PrinterKind.moonraker
          : printerKindFromJson(json['kind']),
      deviceSerial: json['deviceSerial'] as String?,
      apiKey: json['apiKey'] as String? ?? '',
      activeSpoolId: json['activeSpoolId'] as String?,
      enabled: json['enabled'] as bool? ?? true,
    );

Map<String, dynamic> _$PrinterCreateToJson(_PrinterCreate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'moonrakerUrl': instance.moonrakerUrl,
      'kind': printerKindToJson(instance.kind),
      'deviceSerial': instance.deviceSerial,
      'apiKey': instance.apiKey,
      'activeSpoolId': instance.activeSpoolId,
      'enabled': instance.enabled,
    };

_PrinterUpdate _$PrinterUpdateFromJson(Map<String, dynamic> json) =>
    _PrinterUpdate(
      name: json['name'] as String? ?? '',
      moonrakerUrl: json['moonrakerUrl'] as String? ?? '',
      kind: $enumDecodeNullable(_$PrinterKindEnumMap, json['kind']),
      deviceSerial: json['deviceSerial'] as String?,
      apiKey: json['apiKey'] as String? ?? '',
      activeSpoolId: json['activeSpoolId'] as String?,
      clearApiKey: json['clearApiKey'] as bool? ?? false,
      clearActiveSpool: json['clearActiveSpool'] as bool? ?? false,
      enabled: json['enabled'] as bool?,
    );

Map<String, dynamic> _$PrinterUpdateToJson(_PrinterUpdate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'moonrakerUrl': instance.moonrakerUrl,
      'kind': _$PrinterKindEnumMap[instance.kind],
      'deviceSerial': instance.deviceSerial,
      'apiKey': instance.apiKey,
      'activeSpoolId': instance.activeSpoolId,
      'clearApiKey': instance.clearApiKey,
      'clearActiveSpool': instance.clearActiveSpool,
      'enabled': instance.enabled,
    };

const _$PrinterKindEnumMap = {
  PrinterKind.moonraker: 'moonraker',
  PrinterKind.octoprint: 'octoprint',
  PrinterKind.prusalink: 'prusalink',
  PrinterKind.bambu: 'bambu',
  PrinterKind.sdcp: 'sdcp',
};

_PrinterOut _$PrinterOutFromJson(Map<String, dynamic> json) => _PrinterOut(
  id: json['id'] as String,
  name: json['name'] as String? ?? '',
  moonrakerUrl: json['moonrakerUrl'] as String? ?? '',
  kind: json['kind'] == null
      ? PrinterKind.moonraker
      : printerKindFromJson(json['kind']),
  deviceSerial: json['deviceSerial'] as String?,
  hasApiKey: json['hasApiKey'] as bool? ?? false,
  enabled: json['enabled'] as bool? ?? true,
  status: json['status'] as String? ?? 'disconnected',
  lastError: json['lastError'] as String? ?? '',
  activeSpoolId: json['activeSpoolId'] as String?,
  activeSpoolName: json['activeSpoolName'] as String? ?? '',
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$PrinterOutToJson(_PrinterOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'moonrakerUrl': instance.moonrakerUrl,
      'kind': printerKindToJson(instance.kind),
      'deviceSerial': instance.deviceSerial,
      'hasApiKey': instance.hasApiKey,
      'enabled': instance.enabled,
      'status': instance.status,
      'lastError': instance.lastError,
      'activeSpoolId': instance.activeSpoolId,
      'activeSpoolName': instance.activeSpoolName,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_PrinterTestResult _$PrinterTestResultFromJson(Map<String, dynamic> json) =>
    _PrinterTestResult(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      version: json['version'] as String? ?? '',
    );

Map<String, dynamic> _$PrinterTestResultToJson(_PrinterTestResult instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'version': instance.version,
    };

_PendingUsage _$PendingUsageFromJson(
  Map<String, dynamic> json,
) => _PendingUsage(
  id: json['id'] as String,
  printerId: json['printerId'] as String? ?? '',
  printerName: json['printerName'] as String? ?? '',
  externalId: json['externalId'] as String? ?? '',
  name: json['name'] as String? ?? '',
  status: json['status'] as String? ?? 'completed',
  weightG: json['weightG'] == null ? 0 : _doubleFromJson(json['weightG']),
  lengthMm: json['lengthMm'] == null ? 0 : _doubleFromJson(json['lengthMm']),
  volumeMl: json['volumeMl'] == null ? 0 : _doubleFromJson(json['volumeMl']),
  durationMins: (json['durationMins'] as num?)?.toInt() ?? 0,
  printedAt: _nullableDateTimeFromJson(json['printedAt']),
  materialHint: json['materialHint'] as String? ?? '',
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
);

Map<String, dynamic> _$PendingUsageToJson(_PendingUsage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'printerId': instance.printerId,
      'printerName': instance.printerName,
      'externalId': instance.externalId,
      'name': instance.name,
      'status': instance.status,
      'weightG': _doubleToJson(instance.weightG),
      'lengthMm': _doubleToJson(instance.lengthMm),
      'volumeMl': _doubleToJson(instance.volumeMl),
      'durationMins': instance.durationMins,
      'printedAt': apiDateTimeOrNull(instance.printedAt),
      'materialHint': instance.materialHint,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
    };

_PrinterSlot _$PrinterSlotFromJson(Map<String, dynamic> json) => _PrinterSlot(
  slotIndex: (json['slotIndex'] as num).toInt(),
  spoolId: json['spoolId'] as String?,
  spoolName: json['spoolName'] as String?,
  externalRef: json['externalRef'] as String? ?? '',
  reportedMaterial: json['reportedMaterial'] as String? ?? '',
  reportedColor: json['reportedColor'] as String? ?? '',
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$PrinterSlotToJson(_PrinterSlot instance) =>
    <String, dynamic>{
      'slotIndex': instance.slotIndex,
      'spoolId': instance.spoolId,
      'spoolName': instance.spoolName,
      'externalRef': instance.externalRef,
      'reportedMaterial': instance.reportedMaterial,
      'reportedColor': instance.reportedColor,
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_BackupExportResponse _$BackupExportResponseFromJson(
  Map<String, dynamic> json,
) => _BackupExportResponse(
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

Map<String, dynamic> _$BackupExportResponseToJson(
  _BackupExportResponse instance,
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

_BackupImportResult _$BackupImportResultFromJson(Map<String, dynamic> json) =>
    _BackupImportResult(
      imported: (json['imported'] as num?)?.toInt() ?? 0,
      skipped: (json['skipped'] as num?)?.toInt() ?? 0,
      errors:
          (json['errors'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$BackupImportResultToJson(_BackupImportResult instance) =>
    <String, dynamic>{
      'imported': instance.imported,
      'skipped': instance.skipped,
      'errors': instance.errors,
    };

_ExtraFieldDefCreate _$ExtraFieldDefCreateFromJson(Map<String, dynamic> json) =>
    _ExtraFieldDefCreate(
      entityType: json['entityType'] as String,
      name: json['name'] as String,
      fieldType: json['fieldType'] as String,
      unit: json['unit'] as String?,
      defaultValue: json['defaultValue'] as String?,
      choices:
          (json['choices'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      multiChoice: json['multiChoice'] as bool? ?? false,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ExtraFieldDefCreateToJson(
  _ExtraFieldDefCreate instance,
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

_ExtraFieldDefUpdate _$ExtraFieldDefUpdateFromJson(Map<String, dynamic> json) =>
    _ExtraFieldDefUpdate(
      name: json['name'] as String,
      fieldType: json['fieldType'] as String,
      unit: json['unit'] as String?,
      defaultValue: json['defaultValue'] as String?,
      choices:
          (json['choices'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      multiChoice: json['multiChoice'] as bool? ?? false,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ExtraFieldDefUpdateToJson(
  _ExtraFieldDefUpdate instance,
) => <String, dynamic>{
  'name': instance.name,
  'fieldType': instance.fieldType,
  'unit': instance.unit,
  'defaultValue': instance.defaultValue,
  'choices': instance.choices,
  'multiChoice': instance.multiChoice,
  'sortOrder': instance.sortOrder,
};

_ExtraFieldDefOut _$ExtraFieldDefOutFromJson(Map<String, dynamic> json) =>
    _ExtraFieldDefOut(
      id: json['id'] as String,
      entityType: json['entityType'] as String,
      name: json['name'] as String,
      fieldType: json['fieldType'] as String,
      unit: json['unit'] as String?,
      defaultValue: json['defaultValue'] as String?,
      choices:
          (json['choices'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      multiChoice: json['multiChoice'] as bool? ?? false,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$ExtraFieldDefOutToJson(_ExtraFieldDefOut instance) =>
    <String, dynamic>{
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

_LabelPresetCreate _$LabelPresetCreateFromJson(Map<String, dynamic> json) =>
    _LabelPresetCreate(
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

Map<String, dynamic> _$LabelPresetCreateToJson(_LabelPresetCreate instance) =>
    <String, dynamic>{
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

_LabelPresetUpdate _$LabelPresetUpdateFromJson(Map<String, dynamic> json) =>
    _LabelPresetUpdate(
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

Map<String, dynamic> _$LabelPresetUpdateToJson(_LabelPresetUpdate instance) =>
    <String, dynamic>{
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

_LabelPreset _$LabelPresetFromJson(Map<String, dynamic> json) => _LabelPreset(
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

Map<String, dynamic> _$LabelPresetToJson(_LabelPreset instance) =>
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
