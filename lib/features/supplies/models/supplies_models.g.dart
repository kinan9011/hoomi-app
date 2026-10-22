// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplies_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SupplyCategoryCreateImpl _$$SupplyCategoryCreateImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyCategoryCreateImpl(
  name: json['name'] as String,
  description: json['description'] as String,
);

Map<String, dynamic> _$$SupplyCategoryCreateImplToJson(
  _$SupplyCategoryCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
};

_$SupplyCategoryUpdateImpl _$$SupplyCategoryUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyCategoryUpdateImpl(
  name: json['name'] as String,
  description: json['description'] as String,
);

Map<String, dynamic> _$$SupplyCategoryUpdateImplToJson(
  _$SupplyCategoryUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
};

_$SupplyCategoryOutImpl _$$SupplyCategoryOutImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyCategoryOutImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
  itemCount: (json['itemCount'] as num).toInt(),
);

Map<String, dynamic> _$$SupplyCategoryOutImplToJson(
  _$SupplyCategoryOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
  'itemCount': instance.itemCount,
};

_$SupplyItemBatchCreateImpl _$$SupplyItemBatchCreateImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyItemBatchCreateImpl(
  quantity: _numFromJson(json['quantity']),
  price: _centsFromJson(json['price']),
  expiryDate: _nullableDateTimeFromJson(json['expiryDate']),
  batchNumber: json['batchNumber'] as String,
  lotNumber: json['lotNumber'] as String,
  manufacturer: json['manufacturer'] as String,
  purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
  notes: json['notes'] as String,
);

Map<String, dynamic> _$$SupplyItemBatchCreateImplToJson(
  _$SupplyItemBatchCreateImpl instance,
) => <String, dynamic>{
  'quantity': _quantityToJson(instance.quantity),
  'price': _centsToJson(instance.price),
  if (apiDateOnlyOrNull(instance.expiryDate) case final value?)
    'expiryDate': value,
  'batchNumber': instance.batchNumber,
  'lotNumber': instance.lotNumber,
  'manufacturer': instance.manufacturer,
  if (apiDateOnlyOrNull(instance.purchaseDate) case final value?)
    'purchaseDate': value,
  'notes': instance.notes,
};

_$SupplyItemBatchUpdateImpl _$$SupplyItemBatchUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyItemBatchUpdateImpl(
  quantity: _numFromJson(json['quantity']),
  price: _centsFromJson(json['price']),
  expiryDate: _nullableDateTimeFromJson(json['expiryDate']),
  batchNumber: json['batchNumber'] as String,
  lotNumber: json['lotNumber'] as String,
  manufacturer: json['manufacturer'] as String,
  purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
  notes: json['notes'] as String,
);

Map<String, dynamic> _$$SupplyItemBatchUpdateImplToJson(
  _$SupplyItemBatchUpdateImpl instance,
) => <String, dynamic>{
  'quantity': _quantityToJson(instance.quantity),
  'price': _centsOrClearToJson(instance.price),
  'expiryDate': _dateOrClearToJson(instance.expiryDate),
  'batchNumber': instance.batchNumber,
  'lotNumber': instance.lotNumber,
  'manufacturer': instance.manufacturer,
  'purchaseDate': _dateOrClearToJson(instance.purchaseDate),
  'notes': instance.notes,
};

_$SupplyItemBatchOutImpl _$$SupplyItemBatchOutImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyItemBatchOutImpl(
  id: json['id'] as String,
  quantity: _numFromJson(json['quantity']),
  price: _centsFromJson(json['price']),
  expiryDate: _nullableDateTimeFromJson(json['expiryDate']),
  batchNumber: json['batchNumber'] as String,
  lotNumber: json['lotNumber'] as String,
  manufacturer: json['manufacturer'] as String,
  purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
  notes: json['notes'] as String,
  consumedAt: _nullableDateTimeFromJson(json['consumedAt']),
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$$SupplyItemBatchOutImplToJson(
  _$SupplyItemBatchOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'quantity': _quantityToJson(instance.quantity),
  'price': _centsToJson(instance.price),
  'expiryDate': apiDateOnlyOrNull(instance.expiryDate),
  'batchNumber': instance.batchNumber,
  'lotNumber': instance.lotNumber,
  'manufacturer': instance.manufacturer,
  'purchaseDate': apiDateOnlyOrNull(instance.purchaseDate),
  'notes': instance.notes,
  'consumedAt': apiDateTimeOrNull(instance.consumedAt),
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
};

_$SupplyItemCreateImpl _$$SupplyItemCreateImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyItemCreateImpl(
  name: json['name'] as String,
  description: json['description'] as String,
  categoryId: json['categoryId'] as String?,
  locationId: json['locationId'] as String?,
  unit: PantryUnit.fromJson(json['unit'] as String),
  lowStockThreshold: (json['lowStockThreshold'] as num).toInt(),
  barcode: json['barcode'] as String? ?? '',
  notes: json['notes'] as String,
  icon: json['icon'] as String,
  firstBatch: json['firstBatch'] == null
      ? null
      : SupplyItemBatchCreate.fromJson(
          json['firstBatch'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$$SupplyItemCreateImplToJson(
  _$SupplyItemCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'categoryId': instance.categoryId,
  'locationId': instance.locationId,
  'unit': _pantryUnitToJson(instance.unit),
  'lowStockThreshold': instance.lowStockThreshold,
  'barcode': instance.barcode,
  'notes': instance.notes,
  'icon': instance.icon,
  if (instance.firstBatch?.toJson() case final value?) 'firstBatch': value,
};

_$SupplyItemUpdateImpl _$$SupplyItemUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyItemUpdateImpl(
  name: json['name'] as String,
  description: json['description'] as String,
  categoryId: json['categoryId'] as String?,
  locationId: json['locationId'] as String?,
  unit: PantryUnit.fromJson(json['unit'] as String),
  lowStockThreshold: (json['lowStockThreshold'] as num).toInt(),
  barcode: json['barcode'] as String? ?? '',
  notes: json['notes'] as String,
  icon: json['icon'] as String,
);

Map<String, dynamic> _$$SupplyItemUpdateImplToJson(
  _$SupplyItemUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'categoryId': instance.categoryId,
  'locationId': instance.locationId,
  'unit': _pantryUnitToJson(instance.unit),
  'lowStockThreshold': instance.lowStockThreshold,
  'barcode': instance.barcode,
  'notes': instance.notes,
  'icon': instance.icon,
};

_$SupplyItemOutImpl _$$SupplyItemOutImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyItemOutImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  quantity: json['quantity'] == null ? 0 : _numFromJson(json['quantity']),
  unit: PantryUnit.fromJson(json['unit'] as String),
  expiryDate: _nullableExpiryFromJson(json['expiryDate']),
  lowStockThreshold: (json['lowStockThreshold'] as num).toInt(),
  price: _centsFromJson(json['price']),
  barcode: json['barcode'] as String,
  notes: json['notes'] as String,
  icon: json['icon'] as String,
  consumedAt: _nullableDateTimeFromJson(json['consumedAt']),
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
  categoryId: json['categoryId'] as String?,
  category: json['category'] == null
      ? null
      : SupplyCategoryOut.fromJson(json['category'] as Map<String, dynamic>),
  location: json['location'] == null
      ? null
      : SupplyLocationSummary.fromJson(
          json['location'] as Map<String, dynamic>,
        ),
  batches:
      (json['batches'] as List<dynamic>?)
          ?.map((e) => SupplyItemBatchOut.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SupplyItemBatchOut>[],
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$$SupplyItemOutImplToJson(_$SupplyItemOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'quantity': _quantityToJson(instance.quantity),
      'unit': _pantryUnitToJson(instance.unit),
      'expiryDate': instance.expiryDate,
      'lowStockThreshold': instance.lowStockThreshold,
      'price': _centsToJson(instance.price),
      'barcode': instance.barcode,
      'notes': instance.notes,
      'icon': instance.icon,
      'consumedAt': apiDateTimeOrNull(instance.consumedAt),
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
      'categoryId': instance.categoryId,
      'category': instance.category,
      'location': instance.location,
      'batches': instance.batches,
      'version': instance.version,
    };

_$SupplyLocationSummaryImpl _$$SupplyLocationSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyLocationSummaryImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$$SupplyLocationSummaryImplToJson(
  _$SupplyLocationSummaryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
};

_$SupplyItemQueryImpl _$$SupplyItemQueryImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyItemQueryImpl(
  categoryId: json['categoryId'] as String?,
  locationId: json['locationId'] as String?,
  search: json['search'] as String?,
  lowStock: json['lowStock'] as bool?,
  page: (json['page'] as num?)?.toInt(),
  pageSize: (json['pageSize'] as num?)?.toInt(),
  sort: json['sort'] as String?,
  order: json['order'] as String?,
);

Map<String, dynamic> _$$SupplyItemQueryImplToJson(
  _$SupplyItemQueryImpl instance,
) => <String, dynamic>{
  'categoryId': instance.categoryId,
  'locationId': instance.locationId,
  'search': instance.search,
  'lowStock': instance.lowStock,
  'page': instance.page,
  'pageSize': instance.pageSize,
  'sort': instance.sort,
  'order': instance.order,
};

_$SupplyItemPaginatedResultImpl _$$SupplyItemPaginatedResultImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyItemPaginatedResultImpl(
  items: (json['items'] as List<dynamic>)
      .map((e) => SupplyItemOut.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
);

Map<String, dynamic> _$$SupplyItemPaginatedResultImplToJson(
  _$SupplyItemPaginatedResultImpl instance,
) => <String, dynamic>{'items': instance.items, 'total': instance.total};

_$SupplyRestockRequestImpl _$$SupplyRestockRequestImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyRestockRequestImpl(quantity: _numFromJson(json['quantity']));

Map<String, dynamic> _$$SupplyRestockRequestImplToJson(
  _$SupplyRestockRequestImpl instance,
) => <String, dynamic>{'quantity': _quantityToJson(instance.quantity)};

_$SupplyConsumeRequestImpl _$$SupplyConsumeRequestImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyConsumeRequestImpl(quantity: _numFromJson(json['quantity']));

Map<String, dynamic> _$$SupplyConsumeRequestImplToJson(
  _$SupplyConsumeRequestImpl instance,
) => <String, dynamic>{'quantity': _quantityToJson(instance.quantity)};

_$SupplyStatsImpl _$$SupplyStatsImplFromJson(Map<String, dynamic> json) =>
    _$SupplyStatsImpl(
      totalItems: (json['totalItems'] as num).toInt(),
      lowStockCount: (json['lowStockCount'] as num).toInt(),
      categoriesCount: (json['categoriesCount'] as num).toInt(),
    );

Map<String, dynamic> _$$SupplyStatsImplToJson(_$SupplyStatsImpl instance) =>
    <String, dynamic>{
      'totalItems': instance.totalItems,
      'lowStockCount': instance.lowStockCount,
      'categoriesCount': instance.categoriesCount,
    };
