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
  'createdAt': _nullableDateTimeToJson(instance.createdAt),
  'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
  'itemCount': instance.itemCount,
};

_$SupplyItemBatchCreateImpl _$$SupplyItemBatchCreateImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyItemBatchCreateImpl(
  quantity: _numFromJson(json['quantity']),
  price: _nullableNumFromJson(json['price']),
  batchNumber: json['batchNumber'] as String,
  lotNumber: json['lotNumber'] as String,
  manufacturer: json['manufacturer'] as String,
  purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
  notes: json['notes'] as String,
);

Map<String, dynamic> _$$SupplyItemBatchCreateImplToJson(
  _$SupplyItemBatchCreateImpl instance,
) => <String, dynamic>{
  'quantity': _numToJson(instance.quantity),
  'price': _nullableNumToJson(instance.price),
  'batchNumber': instance.batchNumber,
  'lotNumber': instance.lotNumber,
  'manufacturer': instance.manufacturer,
  if (_nullableDateTimeToJson(instance.purchaseDate) case final value?)
    'purchaseDate': value,
  'notes': instance.notes,
};

_$SupplyItemBatchUpdateImpl _$$SupplyItemBatchUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyItemBatchUpdateImpl(
  quantity: _numFromJson(json['quantity']),
  price: _nullableNumFromJson(json['price']),
  batchNumber: json['batchNumber'] as String,
  lotNumber: json['lotNumber'] as String,
  manufacturer: json['manufacturer'] as String,
  purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
  notes: json['notes'] as String,
);

Map<String, dynamic> _$$SupplyItemBatchUpdateImplToJson(
  _$SupplyItemBatchUpdateImpl instance,
) => <String, dynamic>{
  'quantity': _numToJson(instance.quantity),
  'price': _nullableNumToJson(instance.price),
  'batchNumber': instance.batchNumber,
  'lotNumber': instance.lotNumber,
  'manufacturer': instance.manufacturer,
  if (_nullableDateTimeToJson(instance.purchaseDate) case final value?)
    'purchaseDate': value,
  'notes': instance.notes,
};

_$SupplyItemBatchOutImpl _$$SupplyItemBatchOutImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyItemBatchOutImpl(
  id: json['id'] as String,
  quantity: _numFromJson(json['quantity']),
  price: _nullableNumFromJson(json['price']),
  batchNumber: json['batchNumber'] as String,
  lotNumber: json['lotNumber'] as String,
  manufacturer: json['manufacturer'] as String,
  purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
  notes: json['notes'] as String,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$$SupplyItemBatchOutImplToJson(
  _$SupplyItemBatchOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'quantity': _numToJson(instance.quantity),
  'price': _nullableNumToJson(instance.price),
  'batchNumber': instance.batchNumber,
  'lotNumber': instance.lotNumber,
  'manufacturer': instance.manufacturer,
  'purchaseDate': _nullableDateTimeToJson(instance.purchaseDate),
  'notes': instance.notes,
  'createdAt': _nullableDateTimeToJson(instance.createdAt),
  'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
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
  notes: json['notes'] as String,
  icon: json['icon'] as String,
  imageURL: json['imageURL'] as String,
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
  'notes': instance.notes,
  'icon': instance.icon,
  'imageURL': instance.imageURL,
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
  notes: json['notes'] as String,
  icon: json['icon'] as String,
  imageURL: json['imageURL'] as String,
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
  'notes': instance.notes,
  'icon': instance.icon,
  'imageURL': instance.imageURL,
};

_$SupplyItemOutImpl _$$SupplyItemOutImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyItemOutImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  quantity: json['quantity'] == null ? 0 : _numFromJson(json['quantity']),
  unit: PantryUnit.fromJson(json['unit'] as String),
  lowStockThreshold: (json['lowStockThreshold'] as num).toInt(),
  price: _nullableNumFromJson(json['price']),
  notes: json['notes'] as String,
  icon: json['icon'] as String,
  imageURL: json['imageURL'] as String,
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
);

Map<String, dynamic> _$$SupplyItemOutImplToJson(_$SupplyItemOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'quantity': _numToJson(instance.quantity),
      'unit': _pantryUnitToJson(instance.unit),
      'lowStockThreshold': instance.lowStockThreshold,
      'price': _nullableNumToJson(instance.price),
      'notes': instance.notes,
      'icon': instance.icon,
      'imageURL': instance.imageURL,
      'createdAt': _nullableDateTimeToJson(instance.createdAt),
      'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
      'categoryId': instance.categoryId,
      'category': instance.category,
      'location': instance.location,
      'batches': instance.batches,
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
  'createdAt': _nullableDateTimeToJson(instance.createdAt),
  'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
};

_$SupplyItemQueryImpl _$$SupplyItemQueryImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyItemQueryImpl(
  categoryId: json['categoryId'] as String?,
  locationId: json['locationId'] as String?,
  search: json['search'] as String?,
  page: (json['page'] as num?)?.toInt(),
  pageSize: (json['pageSize'] as num?)?.toInt(),
);

Map<String, dynamic> _$$SupplyItemQueryImplToJson(
  _$SupplyItemQueryImpl instance,
) => <String, dynamic>{
  'categoryId': instance.categoryId,
  'locationId': instance.locationId,
  'search': instance.search,
  'page': instance.page,
  'pageSize': instance.pageSize,
};

_$SupplyItemPaginatedResultImpl _$$SupplyItemPaginatedResultImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyItemPaginatedResultImpl(
  items: (json['items'] as List<dynamic>)
      .map((e) => SupplyItemOut.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  pageSize: (json['pageSize'] as num).toInt(),
);

Map<String, dynamic> _$$SupplyItemPaginatedResultImplToJson(
  _$SupplyItemPaginatedResultImpl instance,
) => <String, dynamic>{
  'items': instance.items,
  'total': instance.total,
  'page': instance.page,
  'pageSize': instance.pageSize,
};

_$SupplyRestockRequestImpl _$$SupplyRestockRequestImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyRestockRequestImpl(
  quantity: _numFromJson(json['quantity']),
  notes: json['notes'] as String,
  purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
);

Map<String, dynamic> _$$SupplyRestockRequestImplToJson(
  _$SupplyRestockRequestImpl instance,
) => <String, dynamic>{
  'quantity': _numToJson(instance.quantity),
  'notes': instance.notes,
  if (_nullableDateTimeToJson(instance.purchaseDate) case final value?)
    'purchaseDate': value,
};

_$SupplyCategoryCountImpl _$$SupplyCategoryCountImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyCategoryCountImpl(
  categoryId: json['categoryId'] as String,
  name: json['name'] as String,
  count: (json['count'] as num).toInt(),
);

Map<String, dynamic> _$$SupplyCategoryCountImplToJson(
  _$SupplyCategoryCountImpl instance,
) => <String, dynamic>{
  'categoryId': instance.categoryId,
  'name': instance.name,
  'count': instance.count,
};

_$SupplyStatsImpl _$$SupplyStatsImplFromJson(
  Map<String, dynamic> json,
) => _$SupplyStatsImpl(
  totalItems: (json['totalItems'] as num).toInt(),
  totalValue: json['totalValue'] == null ? 0 : _numFromJson(json['totalValue']),
  lowStockCount: (json['lowStockCount'] as num).toInt(),
  categories:
      (json['categories'] as List<dynamic>?)
          ?.map((e) => SupplyCategoryCount.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SupplyCategoryCount>[],
);

Map<String, dynamic> _$$SupplyStatsImplToJson(_$SupplyStatsImpl instance) =>
    <String, dynamic>{
      'totalItems': instance.totalItems,
      'totalValue': _numToJson(instance.totalValue),
      'lowStockCount': instance.lowStockCount,
      'categories': instance.categories,
    };
