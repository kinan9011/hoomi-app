// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplies_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SupplyCategoryCreate _$SupplyCategoryCreateFromJson(
  Map<String, dynamic> json,
) => _SupplyCategoryCreate(
  name: json['name'] as String,
  description: json['description'] as String,
);

Map<String, dynamic> _$SupplyCategoryCreateToJson(
  _SupplyCategoryCreate instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
};

_SupplyCategoryUpdate _$SupplyCategoryUpdateFromJson(
  Map<String, dynamic> json,
) => _SupplyCategoryUpdate(
  name: json['name'] as String,
  description: json['description'] as String,
);

Map<String, dynamic> _$SupplyCategoryUpdateToJson(
  _SupplyCategoryUpdate instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
};

_SupplyCategoryOut _$SupplyCategoryOutFromJson(Map<String, dynamic> json) =>
    _SupplyCategoryOut(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
      itemCount: (json['itemCount'] as num).toInt(),
    );

Map<String, dynamic> _$SupplyCategoryOutToJson(_SupplyCategoryOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
      'itemCount': instance.itemCount,
    };

_SupplyItemBatchCreate _$SupplyItemBatchCreateFromJson(
  Map<String, dynamic> json,
) => _SupplyItemBatchCreate(
  quantity: _numFromJson(json['quantity']),
  price: _centsFromJson(json['price']),
  expiryDate: _nullableDateTimeFromJson(json['expiryDate']),
  batchNumber: json['batchNumber'] as String,
  lotNumber: json['lotNumber'] as String,
  manufacturer: json['manufacturer'] as String,
  purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
  notes: json['notes'] as String,
);

Map<String, dynamic> _$SupplyItemBatchCreateToJson(
  _SupplyItemBatchCreate instance,
) => <String, dynamic>{
  'quantity': _quantityToJson(instance.quantity),
  'price': _centsToJson(instance.price),
  'expiryDate': ?apiDateOnlyOrNull(instance.expiryDate),
  'batchNumber': instance.batchNumber,
  'lotNumber': instance.lotNumber,
  'manufacturer': instance.manufacturer,
  'purchaseDate': ?apiDateOnlyOrNull(instance.purchaseDate),
  'notes': instance.notes,
};

_SupplyItemBatchUpdate _$SupplyItemBatchUpdateFromJson(
  Map<String, dynamic> json,
) => _SupplyItemBatchUpdate(
  quantity: _numFromJson(json['quantity']),
  price: _centsFromJson(json['price']),
  expiryDate: _nullableDateTimeFromJson(json['expiryDate']),
  batchNumber: json['batchNumber'] as String,
  lotNumber: json['lotNumber'] as String,
  manufacturer: json['manufacturer'] as String,
  purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
  notes: json['notes'] as String,
);

Map<String, dynamic> _$SupplyItemBatchUpdateToJson(
  _SupplyItemBatchUpdate instance,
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

_SupplyItemBatchOut _$SupplyItemBatchOutFromJson(Map<String, dynamic> json) =>
    _SupplyItemBatchOut(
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

Map<String, dynamic> _$SupplyItemBatchOutToJson(_SupplyItemBatchOut instance) =>
    <String, dynamic>{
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

_SupplyItemCreate _$SupplyItemCreateFromJson(Map<String, dynamic> json) =>
    _SupplyItemCreate(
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

Map<String, dynamic> _$SupplyItemCreateToJson(_SupplyItemCreate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'categoryId': instance.categoryId,
      'locationId': instance.locationId,
      'unit': _pantryUnitToJson(instance.unit),
      'lowStockThreshold': instance.lowStockThreshold,
      'barcode': instance.barcode,
      'notes': instance.notes,
      'icon': instance.icon,
      'firstBatch': ?instance.firstBatch?.toJson(),
    };

_SupplyItemUpdate _$SupplyItemUpdateFromJson(Map<String, dynamic> json) =>
    _SupplyItemUpdate(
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

Map<String, dynamic> _$SupplyItemUpdateToJson(_SupplyItemUpdate instance) =>
    <String, dynamic>{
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

_SupplyItemOut _$SupplyItemOutFromJson(
  Map<String, dynamic> json,
) => _SupplyItemOut(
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

Map<String, dynamic> _$SupplyItemOutToJson(_SupplyItemOut instance) =>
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

_SupplyLocationSummary _$SupplyLocationSummaryFromJson(
  Map<String, dynamic> json,
) => _SupplyLocationSummary(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$SupplyLocationSummaryToJson(
  _SupplyLocationSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
};

_SupplyItemQuery _$SupplyItemQueryFromJson(Map<String, dynamic> json) =>
    _SupplyItemQuery(
      categoryId: json['categoryId'] as String?,
      locationId: json['locationId'] as String?,
      search: json['search'] as String?,
      lowStock: json['lowStock'] as bool?,
      page: (json['page'] as num?)?.toInt(),
      pageSize: (json['pageSize'] as num?)?.toInt(),
      sort: json['sort'] as String?,
      order: json['order'] as String?,
    );

Map<String, dynamic> _$SupplyItemQueryToJson(_SupplyItemQuery instance) =>
    <String, dynamic>{
      'categoryId': instance.categoryId,
      'locationId': instance.locationId,
      'search': instance.search,
      'lowStock': instance.lowStock,
      'page': instance.page,
      'pageSize': instance.pageSize,
      'sort': instance.sort,
      'order': instance.order,
    };

_SupplyItemPaginatedResult _$SupplyItemPaginatedResultFromJson(
  Map<String, dynamic> json,
) => _SupplyItemPaginatedResult(
  items: (json['items'] as List<dynamic>)
      .map((e) => SupplyItemOut.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
);

Map<String, dynamic> _$SupplyItemPaginatedResultToJson(
  _SupplyItemPaginatedResult instance,
) => <String, dynamic>{'items': instance.items, 'total': instance.total};

_SupplyRestockRequest _$SupplyRestockRequestFromJson(
  Map<String, dynamic> json,
) => _SupplyRestockRequest(quantity: _numFromJson(json['quantity']));

Map<String, dynamic> _$SupplyRestockRequestToJson(
  _SupplyRestockRequest instance,
) => <String, dynamic>{'quantity': _quantityToJson(instance.quantity)};

_SupplyConsumeRequest _$SupplyConsumeRequestFromJson(
  Map<String, dynamic> json,
) => _SupplyConsumeRequest(quantity: _numFromJson(json['quantity']));

Map<String, dynamic> _$SupplyConsumeRequestToJson(
  _SupplyConsumeRequest instance,
) => <String, dynamic>{'quantity': _quantityToJson(instance.quantity)};

_SupplyStats _$SupplyStatsFromJson(Map<String, dynamic> json) => _SupplyStats(
  totalItems: (json['totalItems'] as num).toInt(),
  lowStockCount: (json['lowStockCount'] as num).toInt(),
  categoriesCount: (json['categoriesCount'] as num).toInt(),
);

Map<String, dynamic> _$SupplyStatsToJson(_SupplyStats instance) =>
    <String, dynamic>{
      'totalItems': instance.totalItems,
      'lowStockCount': instance.lowStockCount,
      'categoriesCount': instance.categoriesCount,
    };
