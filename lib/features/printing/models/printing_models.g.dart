// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'printing_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FilamentCreateImpl _$$FilamentCreateImplFromJson(Map<String, dynamic> json) =>
    _$FilamentCreateImpl(
      name: json['name'] as String,
      material: json['material'] as String,
      manufacturer: json['manufacturer'] as String? ?? '',
      colorName: json['colorName'] as String? ?? '',
      colorHex: json['colorHex'] as String? ?? '',
      diameter: (json['diameter'] as num?)?.toDouble(),
      printTempMin: (json['printTempMin'] as num?)?.toInt(),
      printTempMax: (json['printTempMax'] as num?)?.toInt(),
      bedTempMin: (json['bedTempMin'] as num?)?.toInt(),
      bedTempMax: (json['bedTempMax'] as num?)?.toInt(),
      density: json['density'] == null
          ? 1.24
          : _doubleFromJson(json['density']),
      type: json['type'] as String? ?? 'filament',
      wavelength: (json['wavelength'] as num?)?.toInt(),
      exposureTime: (json['exposureTime'] as num?)?.toDouble(),
      bottomExposureTime: (json['bottomExposureTime'] as num?)?.toDouble(),
      viscosity: (json['viscosity'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$FilamentCreateImplToJson(
  _$FilamentCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'material': instance.material,
  'manufacturer': instance.manufacturer,
  'colorName': instance.colorName,
  'colorHex': instance.colorHex,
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
};

_$FilamentUpdateImpl _$$FilamentUpdateImplFromJson(Map<String, dynamic> json) =>
    _$FilamentUpdateImpl(
      name: json['name'] as String,
      material: json['material'] as String,
      manufacturer: json['manufacturer'] as String? ?? '',
      colorName: json['colorName'] as String? ?? '',
      colorHex: json['colorHex'] as String? ?? '',
      diameter: (json['diameter'] as num?)?.toDouble(),
      printTempMin: (json['printTempMin'] as num?)?.toInt(),
      printTempMax: (json['printTempMax'] as num?)?.toInt(),
      bedTempMin: (json['bedTempMin'] as num?)?.toInt(),
      bedTempMax: (json['bedTempMax'] as num?)?.toInt(),
      density: json['density'] == null
          ? 1.24
          : _doubleFromJson(json['density']),
      type: json['type'] as String? ?? 'filament',
      wavelength: (json['wavelength'] as num?)?.toInt(),
      exposureTime: (json['exposureTime'] as num?)?.toDouble(),
      bottomExposureTime: (json['bottomExposureTime'] as num?)?.toDouble(),
      viscosity: (json['viscosity'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$FilamentUpdateImplToJson(
  _$FilamentUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'material': instance.material,
  'manufacturer': instance.manufacturer,
  'colorName': instance.colorName,
  'colorHex': instance.colorHex,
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
};

_$FilamentOutImpl _$$FilamentOutImplFromJson(Map<String, dynamic> json) =>
    _$FilamentOutImpl(
      id: json['id'] as String,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
      name: json['name'] as String,
      material: json['material'] as String,
      manufacturer: json['manufacturer'] as String? ?? '',
      colorName: json['colorName'] as String? ?? '',
      colorHex: json['colorHex'] as String? ?? '',
      diameter: (json['diameter'] as num?)?.toDouble(),
      printTempMin: (json['printTempMin'] as num?)?.toInt(),
      printTempMax: (json['printTempMax'] as num?)?.toInt(),
      bedTempMin: (json['bedTempMin'] as num?)?.toInt(),
      bedTempMax: (json['bedTempMax'] as num?)?.toInt(),
      density: json['density'] == null
          ? 1.24
          : _doubleFromJson(json['density']),
      type: json['type'] as String? ?? 'filament',
      wavelength: (json['wavelength'] as num?)?.toInt(),
      exposureTime: (json['exposureTime'] as num?)?.toDouble(),
      bottomExposureTime: (json['bottomExposureTime'] as num?)?.toDouble(),
      viscosity: (json['viscosity'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$FilamentOutImplToJson(_$FilamentOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': _nullableDateTimeToJson(instance.createdAt),
      'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
      'name': instance.name,
      'material': instance.material,
      'manufacturer': instance.manufacturer,
      'colorName': instance.colorName,
      'colorHex': instance.colorHex,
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
    };

_$SpoolCreateImpl _$$SpoolCreateImplFromJson(Map<String, dynamic> json) =>
    _$SpoolCreateImpl(
      weightTotal: _doubleFromJson(json['weightTotal']),
      price: json['price'] == null ? 0 : _doubleFromJson(json['price']),
      purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
      lotNumber: json['lotNumber'] as String?,
      notes: json['notes'] as String? ?? '',
      visibility: json['visibility'] as String? ?? 'home',
      materialId: json['materialId'] as String,
      locationId: json['locationId'] as String?,
      volumeTotal: _nullableDoubleFromJson(json['volumeTotal']),
    );

Map<String, dynamic> _$$SpoolCreateImplToJson(_$SpoolCreateImpl instance) =>
    <String, dynamic>{
      'weightTotal': _doubleToJson(instance.weightTotal),
      'price': _doubleToJson(instance.price),
      'purchaseDate': _nullableDateTimeToJson(instance.purchaseDate),
      'lotNumber': instance.lotNumber,
      'notes': instance.notes,
      'visibility': instance.visibility,
      'materialId': instance.materialId,
      'locationId': instance.locationId,
      'volumeTotal': _nullableDoubleToJson(instance.volumeTotal),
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
      volumeTotal: _nullableDoubleFromJson(json['volumeTotal']),
      volumeUsed: _nullableDoubleFromJson(json['volumeUsed']),
    );

Map<String, dynamic> _$$SpoolUpdateImplToJson(_$SpoolUpdateImpl instance) =>
    <String, dynamic>{
      'weightTotal': _nullableDoubleToJson(instance.weightTotal),
      'price': _nullableDoubleToJson(instance.price),
      'purchaseDate': _nullableDateTimeToJson(instance.purchaseDate),
      'openedAt': _nullableDateTimeToJson(instance.openedAt),
      'archived': instance.archived,
      'lotNumber': instance.lotNumber,
      'notes': instance.notes,
      'visibility': instance.visibility,
      'materialId': instance.materialId,
      'locationId': instance.locationId,
      'volumeTotal': _nullableDoubleToJson(instance.volumeTotal),
      'volumeUsed': _nullableDoubleToJson(instance.volumeUsed),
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
      'purchaseDate': _nullableDateTimeToJson(instance.purchaseDate),
      'openedAt': _nullableDateTimeToJson(instance.openedAt),
      'archived': instance.archived,
      'lotNumber': instance.lotNumber,
      'notes': instance.notes,
      'visibility': instance.visibility,
      'filament': instance.filament?.toJson(),
      'locationId': instance.locationId,
      'volumeTotal': _nullableDoubleToJson(instance.volumeTotal),
      'volumeUsed': _nullableDoubleToJson(instance.volumeUsed),
      'volumeRemaining': _nullableDoubleToJson(instance.volumeRemaining),
      'createdAt': _nullableDateTimeToJson(instance.createdAt),
      'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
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

_$PrintJobCreateImpl _$$PrintJobCreateImplFromJson(Map<String, dynamic> json) =>
    _$PrintJobCreateImpl(
      name: json['name'] as String,
      weightUsed: _doubleFromJson(json['weightUsed']),
      durationMins: (json['durationMins'] as num?)?.toInt() ?? 0,
      status: json['status'] as String? ?? 'completed',
      printedAt: DateTime.parse(json['printedAt'] as String),
      printerName: json['printerName'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
    );

Map<String, dynamic> _$$PrintJobCreateImplToJson(
  _$PrintJobCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'weightUsed': _doubleToJson(instance.weightUsed),
  'durationMins': instance.durationMins,
  'status': instance.status,
  'printedAt': instance.printedAt.toIso8601String(),
  'printerName': instance.printerName,
  'notes': instance.notes,
};

_$PrintJobUpdateImpl _$$PrintJobUpdateImplFromJson(Map<String, dynamic> json) =>
    _$PrintJobUpdateImpl(
      name: json['name'] as String?,
      durationMins: (json['durationMins'] as num?)?.toInt(),
      status: json['status'] as String?,
      printedAt: _nullableDateTimeFromJson(json['printedAt']),
      printerName: json['printerName'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$PrintJobUpdateImplToJson(
  _$PrintJobUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'durationMins': instance.durationMins,
  'status': instance.status,
  'printedAt': _nullableDateTimeToJson(instance.printedAt),
  'printerName': instance.printerName,
  'notes': instance.notes,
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
      'printedAt': _nullableDateTimeToJson(instance.printedAt),
      'printerName': instance.printerName,
      'notes': instance.notes,
      'spoolId': instance.spoolId,
      'createdAt': _nullableDateTimeToJson(instance.createdAt),
      'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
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
    );

Map<String, dynamic> _$$SettingsCreateImplToJson(
  _$SettingsCreateImpl instance,
) => <String, dynamic>{
  'lowStockThreshold': _doubleToJson(instance.lowStockThreshold),
  'analyticsWindowMonths': instance.analyticsWindowMonths,
  'historyRetentionMonths': instance.historyRetentionMonths,
};

_$SettingsUpdateImpl _$$SettingsUpdateImplFromJson(Map<String, dynamic> json) =>
    _$SettingsUpdateImpl(
      lowStockThreshold: _nullableDoubleFromJson(json['lowStockThreshold']),
      analyticsWindowMonths: (json['analyticsWindowMonths'] as num?)?.toInt(),
      historyRetentionMonths: (json['historyRetentionMonths'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$SettingsUpdateImplToJson(
  _$SettingsUpdateImpl instance,
) => <String, dynamic>{
  'lowStockThreshold': _nullableDoubleToJson(instance.lowStockThreshold),
  'analyticsWindowMonths': instance.analyticsWindowMonths,
  'historyRetentionMonths': instance.historyRetentionMonths,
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
    );

Map<String, dynamic> _$$SettingsOutImplToJson(_$SettingsOutImpl instance) =>
    <String, dynamic>{
      'lowStockThreshold': _doubleToJson(instance.lowStockThreshold),
      'analyticsWindowMonths': instance.analyticsWindowMonths,
      'historyRetentionMonths': instance.historyRetentionMonths,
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
  source: json['source'] as String? ?? '',
  delta: json['delta'] == null ? 0 : _doubleFromJson(json['delta']),
  resultingWeight: json['resultingWeight'] == null
      ? 0
      : _doubleFromJson(json['resultingWeight']),
  reason: json['reason'] as String? ?? '',
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
);

Map<String, dynamic> _$$WeightHistoryEntryImplToJson(
  _$WeightHistoryEntryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'source': instance.source,
  'delta': _doubleToJson(instance.delta),
  'resultingWeight': _doubleToJson(instance.resultingWeight),
  'reason': instance.reason,
  'createdAt': _nullableDateTimeToJson(instance.createdAt),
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

_$SpoolCreateListImpl _$$SpoolCreateListImplFromJson(
  Map<String, dynamic> json,
) => _$SpoolCreateListImpl(
  spools: (json['spools'] as List<dynamic>)
      .map((e) => SpoolCreate.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$SpoolCreateListImplToJson(
  _$SpoolCreateListImpl instance,
) => <String, dynamic>{
  'spools': instance.spools.map((e) => e.toJson()).toList(),
};

_$BulkSpoolActionImpl _$$BulkSpoolActionImplFromJson(
  Map<String, dynamic> json,
) => _$BulkSpoolActionImpl(action: json['action'] as String);

Map<String, dynamic> _$$BulkSpoolActionImplToJson(
  _$BulkSpoolActionImpl instance,
) => <String, dynamic>{'action': instance.action};

_$BulkOperationRequestImpl _$$BulkOperationRequestImplFromJson(
  Map<String, dynamic> json,
) => _$BulkOperationRequestImpl(
  spoolIds: (json['spoolIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  action: json['action'] as String,
);

Map<String, dynamic> _$$BulkOperationRequestImplToJson(
  _$BulkOperationRequestImpl instance,
) => <String, dynamic>{
  'spoolIds': instance.spoolIds,
  'action': instance.action,
};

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
    );

Map<String, dynamic> _$$PrinterCreateImplToJson(_$PrinterCreateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'moonrakerUrl': instance.moonrakerUrl,
      'apiKey': instance.apiKey,
      'activeSpoolId': instance.activeSpoolId,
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
      'createdAt': _nullableDateTimeToJson(instance.createdAt),
      'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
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
  'exportedAt': _nullableDateTimeToJson(instance.exportedAt),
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
