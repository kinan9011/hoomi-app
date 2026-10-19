// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FoodCategoryCreateImpl _$$FoodCategoryCreateImplFromJson(
  Map<String, dynamic> json,
) => _$FoodCategoryCreateImpl(
  name: json['name'] as String,
  description: json['description'] as String,
);

Map<String, dynamic> _$$FoodCategoryCreateImplToJson(
  _$FoodCategoryCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
};

_$FoodCategoryUpdateImpl _$$FoodCategoryUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$FoodCategoryUpdateImpl(
  name: json['name'] as String,
  description: json['description'] as String,
);

Map<String, dynamic> _$$FoodCategoryUpdateImplToJson(
  _$FoodCategoryUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
};

_$FoodCategoryOutImpl _$$FoodCategoryOutImplFromJson(
  Map<String, dynamic> json,
) => _$FoodCategoryOutImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
  itemCount: (json['itemCount'] as num).toInt(),
);

Map<String, dynamic> _$$FoodCategoryOutImplToJson(
  _$FoodCategoryOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
  'itemCount': instance.itemCount,
};

_$FoodItemBatchCreateImpl _$$FoodItemBatchCreateImplFromJson(
  Map<String, dynamic> json,
) => _$FoodItemBatchCreateImpl(
  quantity: _numFromJson(json['quantity']),
  expiryDate: _nullableDateTimeFromJson(json['expiryDate']),
  price: _centsFromJson(json['price']),
  batchNumber: json['batchNumber'] as String,
  lotNumber: json['lotNumber'] as String,
  manufacturer: json['manufacturer'] as String,
  purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
  notes: json['notes'] as String,
);

Map<String, dynamic> _$$FoodItemBatchCreateImplToJson(
  _$FoodItemBatchCreateImpl instance,
) => <String, dynamic>{
  'quantity': _wireQuantityToJson(instance.quantity),
  if (apiDateOnlyOrNull(instance.expiryDate) case final value?)
    'expiryDate': value,
  'price': _centsToJson(instance.price),
  'batchNumber': instance.batchNumber,
  'lotNumber': instance.lotNumber,
  'manufacturer': instance.manufacturer,
  if (apiDateOnlyOrNull(instance.purchaseDate) case final value?)
    'purchaseDate': value,
  'notes': instance.notes,
};

_$FoodItemBatchUpdateImpl _$$FoodItemBatchUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$FoodItemBatchUpdateImpl(
  quantity: _numFromJson(json['quantity']),
  expiryDate: _nullableDateTimeFromJson(json['expiryDate']),
  price: _centsFromJson(json['price']),
  batchNumber: json['batchNumber'] as String,
  lotNumber: json['lotNumber'] as String,
  manufacturer: json['manufacturer'] as String,
  purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
  notes: json['notes'] as String,
);

Map<String, dynamic> _$$FoodItemBatchUpdateImplToJson(
  _$FoodItemBatchUpdateImpl instance,
) => <String, dynamic>{
  'quantity': _wireQuantityToJson(instance.quantity),
  'expiryDate': _dateOrClearToJson(instance.expiryDate),
  'price': _centsOrClearToJson(instance.price),
  'batchNumber': instance.batchNumber,
  'lotNumber': instance.lotNumber,
  'manufacturer': instance.manufacturer,
  'purchaseDate': _dateOrClearToJson(instance.purchaseDate),
  'notes': instance.notes,
};

_$FoodItemBatchOutImpl _$$FoodItemBatchOutImplFromJson(
  Map<String, dynamic> json,
) => _$FoodItemBatchOutImpl(
  id: json['id'] as String,
  quantity: _numFromJson(json['quantity']),
  expiryDate: _nullableDateTimeFromJson(json['expiryDate']),
  price: _centsFromJson(json['price']),
  batchNumber: json['batchNumber'] as String,
  lotNumber: json['lotNumber'] as String,
  manufacturer: json['manufacturer'] as String,
  purchaseDate: _nullableDateTimeFromJson(json['purchaseDate']),
  notes: json['notes'] as String,
  consumedAt: _nullableDateTimeFromJson(json['consumedAt']),
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$$FoodItemBatchOutImplToJson(
  _$FoodItemBatchOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'quantity': _numToJson(instance.quantity),
  'expiryDate': apiDateOnlyOrNull(instance.expiryDate),
  'price': _centsToJson(instance.price),
  'batchNumber': instance.batchNumber,
  'lotNumber': instance.lotNumber,
  'manufacturer': instance.manufacturer,
  'purchaseDate': apiDateOnlyOrNull(instance.purchaseDate),
  'notes': instance.notes,
  'consumedAt': apiDateTimeOrNull(instance.consumedAt),
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
};

_$FoodItemCreateImpl _$$FoodItemCreateImplFromJson(Map<String, dynamic> json) =>
    _$FoodItemCreateImpl(
      name: json['name'] as String,
      description: json['description'] as String,
      categoryId: json['categoryId'] as String?,
      locationId: json['locationId'] as String?,
      unit: PantryUnit.fromJson(json['unit'] as String),
      lowStockThreshold: (json['lowStockThreshold'] as num).toInt(),
      barcode: json['barcode'] as String,
      notes: json['notes'] as String,
      icon: json['icon'] as String,
      imageURL: json['imageURL'] as String,
      firstBatch: FoodItemBatchCreate.fromJson(
        json['firstBatch'] as Map<String, dynamic>,
      ),
      brand: json['brand'] as String? ?? '',
      packageSize: json['packageSize'] as String? ?? '',
      allergens:
          (json['allergens'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      nutriScore: json['nutriScore'] as String? ?? '',
      nutrimentsPer100g: json['nutrimentsPer100g'] == null
          ? null
          : FoodNutriments.fromJson(
              json['nutrimentsPer100g'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$$FoodItemCreateImplToJson(
  _$FoodItemCreateImpl instance,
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
  'imageURL': instance.imageURL,
  'firstBatch': instance.firstBatch.toJson(),
  'brand': instance.brand,
  'packageSize': instance.packageSize,
  'allergens': instance.allergens,
  'nutriScore': instance.nutriScore,
  if (instance.nutrimentsPer100g?.toJson() case final value?)
    'nutrimentsPer100g': value,
};

_$FoodItemUpdateImpl _$$FoodItemUpdateImplFromJson(Map<String, dynamic> json) =>
    _$FoodItemUpdateImpl(
      name: json['name'] as String,
      description: json['description'] as String,
      categoryId: json['categoryId'] as String?,
      locationId: json['locationId'] as String?,
      unit: PantryUnit.fromJson(json['unit'] as String),
      lowStockThreshold: (json['lowStockThreshold'] as num).toInt(),
      barcode: json['barcode'] as String,
      notes: json['notes'] as String,
      icon: json['icon'] as String,
      imageURL: json['imageURL'] as String,
      brand: json['brand'] as String?,
      packageSize: json['packageSize'] as String?,
      allergens: (json['allergens'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      nutriScore: json['nutriScore'] as String?,
      nutrimentsPer100g: json['nutrimentsPer100g'] == null
          ? null
          : FoodNutriments.fromJson(
              json['nutrimentsPer100g'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$$FoodItemUpdateImplToJson(
  _$FoodItemUpdateImpl instance,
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
  'imageURL': instance.imageURL,
  if (instance.brand case final value?) 'brand': value,
  if (instance.packageSize case final value?) 'packageSize': value,
  if (instance.allergens case final value?) 'allergens': value,
  if (instance.nutriScore case final value?) 'nutriScore': value,
  if (instance.nutrimentsPer100g?.toJson() case final value?)
    'nutrimentsPer100g': value,
};

_$FoodItemOutImpl _$$FoodItemOutImplFromJson(
  Map<String, dynamic> json,
) => _$FoodItemOutImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  quantity: json['quantity'] == null ? 0 : _numFromJson(json['quantity']),
  unit: PantryUnit.fromJson(json['unit'] as String),
  expiryDate: _nullableDateTimeFromJson(json['expiryDate']),
  lowStockThreshold: (json['lowStockThreshold'] as num).toInt(),
  price: _centsFromJson(json['price']),
  barcode: json['barcode'] as String,
  notes: json['notes'] as String,
  icon: json['icon'] as String,
  imageURL: json['imageURL'] as String,
  brand: json['brand'] as String? ?? '',
  packageSize: json['packageSize'] as String? ?? '',
  allergens:
      (json['allergens'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  nutriScore: json['nutriScore'] as String? ?? '',
  nutrimentsPer100g: json['nutrimentsPer100g'] == null
      ? const FoodNutriments()
      : FoodNutriments.fromJson(
          json['nutrimentsPer100g'] as Map<String, dynamic>,
        ),
  consumedAt: _nullableDateTimeFromJson(json['consumedAt']),
  firedReminders:
      (json['firedReminders'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const <int>[],
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
  category: json['category'] == null
      ? null
      : FoodCategoryOut.fromJson(json['category'] as Map<String, dynamic>),
  location: json['location'] == null
      ? null
      : FoodLocationSummary.fromJson(json['location'] as Map<String, dynamic>),
  warnings:
      (json['warnings'] as List<dynamic>?)
          ?.map((e) => FoodWarningOut.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <FoodWarningOut>[],
  batches:
      (json['batches'] as List<dynamic>?)
          ?.map((e) => FoodItemBatchOut.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <FoodItemBatchOut>[],
);

Map<String, dynamic> _$$FoodItemOutImplToJson(_$FoodItemOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'quantity': _numToJson(instance.quantity),
      'unit': _pantryUnitToJson(instance.unit),
      'expiryDate': apiDateOnlyOrNull(instance.expiryDate),
      'lowStockThreshold': instance.lowStockThreshold,
      'price': _centsToJson(instance.price),
      'barcode': instance.barcode,
      'notes': instance.notes,
      'icon': instance.icon,
      'imageURL': instance.imageURL,
      'brand': instance.brand,
      'packageSize': instance.packageSize,
      'allergens': instance.allergens,
      'nutriScore': instance.nutriScore,
      'nutrimentsPer100g': instance.nutrimentsPer100g,
      'consumedAt': apiDateTimeOrNull(instance.consumedAt),
      'firedReminders': instance.firedReminders,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
      'category': instance.category,
      'location': instance.location,
      'warnings': instance.warnings,
      'batches': instance.batches,
    };

_$FoodItemQueryImpl _$$FoodItemQueryImplFromJson(Map<String, dynamic> json) =>
    _$FoodItemQueryImpl(
      q: json['q'] as String?,
      name: json['name'] as String?,
      categoryId: json['categoryId'] as String?,
      expired: json['expired'] as bool?,
      expiringSoon: json['expiringSoon'] as bool?,
      lowStock: json['lowStock'] as bool?,
      locationId: json['locationId'] as String?,
      limit: (json['limit'] as num?)?.toInt(),
      offset: (json['offset'] as num?)?.toInt(),
      sort: json['sort'] as String?,
      order: json['order'] as String?,
      expiresWithinDays: (json['expiresWithinDays'] as num?)?.toInt(),
      includeConsumed: json['includeConsumed'] as bool?,
    );

Map<String, dynamic> _$$FoodItemQueryImplToJson(_$FoodItemQueryImpl instance) =>
    <String, dynamic>{
      'q': instance.q,
      'name': instance.name,
      'categoryId': instance.categoryId,
      'expired': instance.expired,
      'expiringSoon': instance.expiringSoon,
      'lowStock': instance.lowStock,
      'locationId': instance.locationId,
      'limit': instance.limit,
      'offset': instance.offset,
      'sort': instance.sort,
      'order': instance.order,
      'expiresWithinDays': instance.expiresWithinDays,
      'includeConsumed': instance.includeConsumed,
    };

_$FoodItemPaginatedResultImpl _$$FoodItemPaginatedResultImplFromJson(
  Map<String, dynamic> json,
) => _$FoodItemPaginatedResultImpl(
  items: (json['items'] as List<dynamic>)
      .map((e) => FoodItemOut.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
);

Map<String, dynamic> _$$FoodItemPaginatedResultImplToJson(
  _$FoodItemPaginatedResultImpl instance,
) => <String, dynamic>{'items': instance.items, 'total': instance.total};

_$ConsumeRequestImpl _$$ConsumeRequestImplFromJson(Map<String, dynamic> json) =>
    _$ConsumeRequestImpl(quantity: _numFromJson(json['quantity']));

Map<String, dynamic> _$$ConsumeRequestImplToJson(
  _$ConsumeRequestImpl instance,
) => <String, dynamic>{'quantity': _wireQuantityToJson(instance.quantity)};

_$FoodWarningOutImpl _$$FoodWarningOutImplFromJson(Map<String, dynamic> json) =>
    _$FoodWarningOutImpl(
      id: json['id'] as String,
      warningId: json['warningId'] as String,
      title: json['title'] as String,
      publishedDate: _nullableDateTimeFromJson(json['publishedDate']),
      detailUrl: json['detailUrl'] as String,
    );

Map<String, dynamic> _$$FoodWarningOutImplToJson(
  _$FoodWarningOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'warningId': instance.warningId,
  'title': instance.title,
  'publishedDate': apiDateOnlyOrNull(instance.publishedDate),
  'detailUrl': instance.detailUrl,
};

_$FoodStatsImpl _$$FoodStatsImplFromJson(Map<String, dynamic> json) =>
    _$FoodStatsImpl(
      totalItems: (json['totalItems'] as num).toInt(),
      expiringSoon: (json['expiringSoon'] as num).toInt(),
      stockValue: json['stockValue'] == null
          ? 0
          : _centsOrZeroFromJson(json['stockValue']),
      healthScore: json['healthScore'] == null
          ? 0
          : _numFromJson(json['healthScore']),
    );

Map<String, dynamic> _$$FoodStatsImplToJson(_$FoodStatsImpl instance) =>
    <String, dynamic>{
      'totalItems': instance.totalItems,
      'expiringSoon': instance.expiringSoon,
      'stockValue': _centsOrZeroToJson(instance.stockValue),
      'healthScore': _numToJson(instance.healthScore),
    };

_$FoodExpiryStatsImpl _$$FoodExpiryStatsImplFromJson(
  Map<String, dynamic> json,
) => _$FoodExpiryStatsImpl(
  expiredCount: (json['expiredCount'] as num?)?.toInt() ?? 0,
  expiringSoonCount: (json['expiringSoonCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$FoodExpiryStatsImplToJson(
  _$FoodExpiryStatsImpl instance,
) => <String, dynamic>{
  'expiredCount': instance.expiredCount,
  'expiringSoonCount': instance.expiringSoonCount,
};

_$LocationCountImpl _$$LocationCountImplFromJson(Map<String, dynamic> json) =>
    _$LocationCountImpl(
      locationId: json['locationId'] as String,
      locationName: json['locationName'] as String,
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$$LocationCountImplToJson(_$LocationCountImpl instance) =>
    <String, dynamic>{
      'locationId': instance.locationId,
      'locationName': instance.locationName,
      'count': instance.count,
    };

_$FoodLocationSummaryImpl _$$FoodLocationSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$FoodLocationSummaryImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$$FoodLocationSummaryImplToJson(
  _$FoodLocationSummaryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
};

_$FoodPriceHistoryOutImpl _$$FoodPriceHistoryOutImplFromJson(
  Map<String, dynamic> json,
) => _$FoodPriceHistoryOutImpl(
  id: json['id'] as String,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  price: _centsFromJson(json['price']),
  previousPrice: _centsFromJson(json['previousPrice']),
);

Map<String, dynamic> _$$FoodPriceHistoryOutImplToJson(
  _$FoodPriceHistoryOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'price': _centsToJson(instance.price),
  'previousPrice': _centsToJson(instance.previousPrice),
};

_$FoodAuditLogOutImpl _$$FoodAuditLogOutImplFromJson(
  Map<String, dynamic> json,
) => _$FoodAuditLogOutImpl(
  id: json['id'] as String,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  foodItemId: json['foodItemId'] as String?,
  itemName: json['itemName'] as String,
  categoryName: json['categoryName'] as String,
  locationName: json['locationName'] as String,
  action: json['action'] as String,
  quantity: json['quantity'] == null ? 0 : _numFromJson(json['quantity']),
  unit: PantryUnit.fromJson(json['unit'] as String),
);

Map<String, dynamic> _$$FoodAuditLogOutImplToJson(
  _$FoodAuditLogOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'foodItemId': instance.foodItemId,
  'itemName': instance.itemName,
  'categoryName': instance.categoryName,
  'locationName': instance.locationName,
  'action': instance.action,
  'quantity': _numToJson(instance.quantity),
  'unit': _pantryUnitToJson(instance.unit),
};

_$FoodAuditLogPaginatedResultImpl _$$FoodAuditLogPaginatedResultImplFromJson(
  Map<String, dynamic> json,
) => _$FoodAuditLogPaginatedResultImpl(
  entries: (json['entries'] as List<dynamic>)
      .map((e) => FoodAuditLogOut.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
);

Map<String, dynamic> _$$FoodAuditLogPaginatedResultImplToJson(
  _$FoodAuditLogPaginatedResultImpl instance,
) => <String, dynamic>{'entries': instance.entries, 'total': instance.total};

_$FoodAuditLogQueryImpl _$$FoodAuditLogQueryImplFromJson(
  Map<String, dynamic> json,
) => _$FoodAuditLogQueryImpl(
  foodItemId: json['foodItemId'] as String?,
  action: json['action'] as String?,
  from: json['from'] as String?,
  limit: (json['limit'] as num?)?.toInt(),
  offset: (json['offset'] as num?)?.toInt(),
);

Map<String, dynamic> _$$FoodAuditLogQueryImplToJson(
  _$FoodAuditLogQueryImpl instance,
) => <String, dynamic>{
  'foodItemId': instance.foodItemId,
  'action': instance.action,
  'from': instance.from,
  'limit': instance.limit,
  'offset': instance.offset,
};

_$FoodBarcodeResultImpl _$$FoodBarcodeResultImplFromJson(
  Map<String, dynamic> json,
) => _$FoodBarcodeResultImpl(
  barcode: json['barcode'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  brand: json['brand'] as String,
  quantity: json['quantity'] as String,
  imageURL: json['imageURL'] as String,
  categories: json['categories'] as String? ?? '',
  ingredients: json['ingredients'] as String? ?? '',
  allergens:
      (json['allergens'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  labels: json['labels'] as String? ?? '',
  nutriScore: json['nutriScore'] as String? ?? '',
  novaGroup: (json['novaGroup'] as num?)?.toInt() ?? 0,
  servingSize: json['servingSize'] as String? ?? '',
  nutrimentsPer100g: json['nutrimentsPer100g'] == null
      ? const FoodNutriments()
      : FoodNutriments.fromJson(
          json['nutrimentsPer100g'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$$FoodBarcodeResultImplToJson(
  _$FoodBarcodeResultImpl instance,
) => <String, dynamic>{
  'barcode': instance.barcode,
  'name': instance.name,
  'description': instance.description,
  'brand': instance.brand,
  'quantity': instance.quantity,
  'imageURL': instance.imageURL,
  'categories': instance.categories,
  'ingredients': instance.ingredients,
  'allergens': instance.allergens,
  'labels': instance.labels,
  'nutriScore': instance.nutriScore,
  'novaGroup': instance.novaGroup,
  'servingSize': instance.servingSize,
  'nutrimentsPer100g': instance.nutrimentsPer100g,
};

_$FoodNutrimentsImpl _$$FoodNutrimentsImplFromJson(Map<String, dynamic> json) =>
    _$FoodNutrimentsImpl(
      energyKcal: (json['energyKcal'] as num?)?.toDouble(),
      fat: (json['fat'] as num?)?.toDouble(),
      saturatedFat: (json['saturatedFat'] as num?)?.toDouble(),
      carbohydrates: (json['carbohydrates'] as num?)?.toDouble(),
      sugars: (json['sugars'] as num?)?.toDouble(),
      fiber: (json['fiber'] as num?)?.toDouble(),
      proteins: (json['proteins'] as num?)?.toDouble(),
      salt: (json['salt'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$FoodNutrimentsImplToJson(
  _$FoodNutrimentsImpl instance,
) => <String, dynamic>{
  'energyKcal': instance.energyKcal,
  'fat': instance.fat,
  'saturatedFat': instance.saturatedFat,
  'carbohydrates': instance.carbohydrates,
  'sugars': instance.sugars,
  'fiber': instance.fiber,
  'proteins': instance.proteins,
  'salt': instance.salt,
};
