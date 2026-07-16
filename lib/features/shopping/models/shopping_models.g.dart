// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ShoppingFoodItemSummaryImpl _$$ShoppingFoodItemSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingFoodItemSummaryImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  quantity: _intFromJson(json['quantity']),
  unit: json['unit'] as String,
  categoryId: json['categoryId'] as String?,
);

Map<String, dynamic> _$$ShoppingFoodItemSummaryImplToJson(
  _$ShoppingFoodItemSummaryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'quantity': _intToJson(instance.quantity),
  'unit': instance.unit,
  'categoryId': instance.categoryId,
};

_$ShoppingSuppliesItemSummaryImpl _$$ShoppingSuppliesItemSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingSuppliesItemSummaryImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  quantity: _intFromJson(json['quantity']),
  unit: json['unit'] as String,
  categoryId: json['categoryId'] as String?,
);

Map<String, dynamic> _$$ShoppingSuppliesItemSummaryImplToJson(
  _$ShoppingSuppliesItemSummaryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'quantity': _intToJson(instance.quantity),
  'unit': instance.unit,
  'categoryId': instance.categoryId,
};

_$StoreAisleImpl _$$StoreAisleImplFromJson(Map<String, dynamic> json) =>
    _$StoreAisleImpl(
      id: json['id'] as String?,
      name: json['name'] as String,
      position: (json['position'] as num).toInt(),
    );

Map<String, dynamic> _$$StoreAisleImplToJson(_$StoreAisleImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'position': instance.position,
    };

_$StoreCreateImpl _$$StoreCreateImplFromJson(Map<String, dynamic> json) =>
    _$StoreCreateImpl(
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      address: json['address'] as String? ?? '',
      color: json['color'] as String? ?? '#000000',
      aisles:
          (json['aisles'] as List<dynamic>?)
              ?.map((e) => StoreAisle.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StoreAisle>[],
      aisleCategoryMap:
          (json['aisleCategoryMap'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              k,
              (e as List<dynamic>).map((e) => e as String).toList(),
            ),
          ) ??
          const <String, List<String>>{},
    );

Map<String, dynamic> _$$StoreCreateImplToJson(_$StoreCreateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'address': instance.address,
      'color': instance.color,
      'aisles': instance.aisles,
      'aisleCategoryMap': instance.aisleCategoryMap,
    };

_$StoreUpdateImpl _$$StoreUpdateImplFromJson(Map<String, dynamic> json) =>
    _$StoreUpdateImpl(
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      address: json['address'] as String? ?? '',
      color: json['color'] as String? ?? '#000000',
      aisles:
          (json['aisles'] as List<dynamic>?)
              ?.map((e) => StoreAisle.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StoreAisle>[],
      aisleCategoryMap:
          (json['aisleCategoryMap'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              k,
              (e as List<dynamic>).map((e) => e as String).toList(),
            ),
          ) ??
          const <String, List<String>>{},
    );

Map<String, dynamic> _$$StoreUpdateImplToJson(_$StoreUpdateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'address': instance.address,
      'color': instance.color,
      'aisles': instance.aisles,
      'aisleCategoryMap': instance.aisleCategoryMap,
    };

_$StoreOutImpl _$$StoreOutImplFromJson(Map<String, dynamic> json) =>
    _$StoreOutImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      address: json['address'] as String? ?? '',
      color: json['color'] as String? ?? '#000000',
      logoPath: json['logoPath'] as String? ?? '',
      aisles:
          (json['aisles'] as List<dynamic>?)
              ?.map((e) => StoreAisle.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StoreAisle>[],
      aisleCategoryMap:
          (json['aisleCategoryMap'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              k,
              (e as List<dynamic>).map((e) => e as String).toList(),
            ),
          ) ??
          const <String, List<String>>{},
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$StoreOutImplToJson(_$StoreOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'address': instance.address,
      'color': instance.color,
      'logoPath': instance.logoPath,
      'aisles': instance.aisles.map((e) => e.toJson()).toList(),
      'aisleCategoryMap': instance.aisleCategoryMap,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_$AisleCreateImpl _$$AisleCreateImplFromJson(Map<String, dynamic> json) =>
    _$AisleCreateImpl(
      name: json['name'] as String,
      position: (json['position'] as num).toInt(),
    );

Map<String, dynamic> _$$AisleCreateImplToJson(_$AisleCreateImpl instance) =>
    <String, dynamic>{'name': instance.name, 'position': instance.position};

_$AisleUpdateImpl _$$AisleUpdateImplFromJson(Map<String, dynamic> json) =>
    _$AisleUpdateImpl(
      name: json['name'] as String,
      position: (json['position'] as num).toInt(),
    );

Map<String, dynamic> _$$AisleUpdateImplToJson(_$AisleUpdateImpl instance) =>
    <String, dynamic>{'name': instance.name, 'position': instance.position};

_$AisleOutImpl _$$AisleOutImplFromJson(Map<String, dynamic> json) =>
    _$AisleOutImpl(
      id: json['id'] as String,
      storeId: json['storeId'] as String,
      name: json['name'] as String,
      position: (json['position'] as num).toInt(),
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$AisleOutImplToJson(_$AisleOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'storeId': instance.storeId,
      'name': instance.name,
      'position': instance.position,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_$AisleCategoryEntryImpl _$$AisleCategoryEntryImplFromJson(
  Map<String, dynamic> json,
) => _$AisleCategoryEntryImpl(
  aisleId: json['aisleId'] as String,
  aisleName: json['aisleName'] as String,
  categoryIds:
      (json['categoryIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$$AisleCategoryEntryImplToJson(
  _$AisleCategoryEntryImpl instance,
) => <String, dynamic>{
  'aisleId': instance.aisleId,
  'aisleName': instance.aisleName,
  'categoryIds': instance.categoryIds,
};

_$StoreCategoryMappingImpl _$$StoreCategoryMappingImplFromJson(
  Map<String, dynamic> json,
) => _$StoreCategoryMappingImpl(
  storeId: json['storeId'] as String,
  mappings:
      (json['mappings'] as List<dynamic>?)
          ?.map((e) => AisleCategoryEntry.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AisleCategoryEntry>[],
);

Map<String, dynamic> _$$StoreCategoryMappingImplToJson(
  _$StoreCategoryMappingImpl instance,
) => <String, dynamic>{
  'storeId': instance.storeId,
  'mappings': instance.mappings.map((e) => e.toJson()).toList(),
};

_$ShoppingListCreateImpl _$$ShoppingListCreateImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingListCreateImpl(
  name: json['name'] as String,
  description: json['description'] as String? ?? '',
  defaultCategory: json['defaultCategory'] as String? ?? '',
  isTemplate: json['isTemplate'] as bool? ?? false,
  sourceTemplateId: json['sourceTemplateId'] as String?,
  budget: json['budget'] == null ? 0 : _intFromJson(json['budget']),
);

Map<String, dynamic> _$$ShoppingListCreateImplToJson(
  _$ShoppingListCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'defaultCategory': instance.defaultCategory,
  'isTemplate': instance.isTemplate,
  'sourceTemplateId': instance.sourceTemplateId,
  'budget': _intToJson(instance.budget),
};

_$ShoppingListUpdateImpl _$$ShoppingListUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingListUpdateImpl(
  name: json['name'] as String?,
  description: json['description'] as String?,
  defaultCategory: json['defaultCategory'] as String?,
  budget: _nullableIntFromJson(json['budget']),
);

Map<String, dynamic> _$$ShoppingListUpdateImplToJson(
  _$ShoppingListUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'defaultCategory': instance.defaultCategory,
  'budget': _nullableIntToJson(instance.budget),
};

_$ShoppingListOutImpl _$$ShoppingListOutImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingListOutImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String? ?? '',
  status: ShoppingListStatus.fromJson(json['status'] as String),
  completedAt: _nullableDateTimeFromJson(json['completedAt']),
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
  itemCount: (json['itemCount'] as num?)?.toInt() ?? 0,
  checkedCount: (json['checkedCount'] as num?)?.toInt() ?? 0,
  defaultCategory: json['defaultCategory'] as String? ?? '',
  isTemplate: json['isTemplate'] as bool? ?? false,
  sourceTemplateId: json['sourceTemplateId'] as String?,
  budget: json['budget'] == null ? 0 : _intFromJson(json['budget']),
  estimatedTotal: json['estimatedTotal'] == null
      ? 0
      : _intFromJson(json['estimatedTotal']),
  actualTotal: json['actualTotal'] == null
      ? 0
      : _intFromJson(json['actualTotal']),
);

Map<String, dynamic> _$$ShoppingListOutImplToJson(
  _$ShoppingListOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'status': _shoppingListStatusToJson(instance.status),
  'completedAt': apiDateTimeOrNull(instance.completedAt),
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
  'itemCount': instance.itemCount,
  'checkedCount': instance.checkedCount,
  'defaultCategory': instance.defaultCategory,
  'isTemplate': instance.isTemplate,
  'sourceTemplateId': instance.sourceTemplateId,
  'budget': _intToJson(instance.budget),
  'estimatedTotal': _intToJson(instance.estimatedTotal),
  'actualTotal': _intToJson(instance.actualTotal),
};

_$ShoppingListQueryImpl _$$ShoppingListQueryImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingListQueryImpl(
  status: _nullableShoppingListStatusFromJson(json['status']),
  isTemplate: json['isTemplate'] as bool?,
);

Map<String, dynamic> _$$ShoppingListQueryImplToJson(
  _$ShoppingListQueryImpl instance,
) => <String, dynamic>{
  'status': _nullableShoppingListStatusToJson(instance.status),
  'isTemplate': instance.isTemplate,
};

_$ShoppingItemCreateImpl _$$ShoppingItemCreateImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingItemCreateImpl(
  name: json['name'] as String,
  quantity: _intFromJson(json['quantity']),
  unit: json['unit'] as String,
  notes: json['notes'] as String? ?? '',
  category: json['category'] as String? ?? 'food',
  foodItemId: json['foodItemId'] as String?,
  suppliesItemId: json['suppliesItemId'] as String?,
  storeIds:
      (json['storeIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  estimatedPrice: _nullableIntFromJson(json['estimatedPrice']),
);

Map<String, dynamic> _$$ShoppingItemCreateImplToJson(
  _$ShoppingItemCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'quantity': _intToJson(instance.quantity),
  'unit': instance.unit,
  'notes': instance.notes,
  'category': instance.category,
  'foodItemId': instance.foodItemId,
  'suppliesItemId': instance.suppliesItemId,
  'storeIds': instance.storeIds,
  'estimatedPrice': _nullableIntToJson(instance.estimatedPrice),
};

_$ShoppingItemUpdateImpl _$$ShoppingItemUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingItemUpdateImpl(
  name: json['name'] as String?,
  quantity: _nullableIntFromJson(json['quantity']),
  unit: json['unit'] as String?,
  notes: json['notes'] as String?,
  category: json['category'] as String?,
  foodItemId: json['foodItemId'] as String?,
  suppliesItemId: json['suppliesItemId'] as String?,
  storeIds: (json['storeIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  estimatedPrice: _nullableIntFromJson(json['estimatedPrice']),
  actualPrice: _nullableIntFromJson(json['actualPrice']),
  actualQuantity: _nullableIntFromJson(json['actualQuantity']),
);

Map<String, dynamic> _$$ShoppingItemUpdateImplToJson(
  _$ShoppingItemUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'quantity': _nullableIntToJson(instance.quantity),
  'unit': instance.unit,
  'notes': instance.notes,
  'category': instance.category,
  'foodItemId': instance.foodItemId,
  'suppliesItemId': instance.suppliesItemId,
  'storeIds': instance.storeIds,
  'estimatedPrice': _nullableIntToJson(instance.estimatedPrice),
  'actualPrice': _nullableIntToJson(instance.actualPrice),
  'actualQuantity': _nullableIntToJson(instance.actualQuantity),
};

_$ShoppingItemOutImpl _$$ShoppingItemOutImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingItemOutImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  quantity: _intFromJson(json['quantity']),
  unit: json['unit'] as String,
  checked: json['checked'] as bool,
  origin: json['origin'] as String? ?? '',
  notes: json['notes'] as String? ?? '',
  category: json['category'] as String? ?? 'food',
  sourceItemId: json['sourceItemId'] as String?,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
  foodItem: json['foodItem'] == null
      ? null
      : ShoppingFoodItemSummary.fromJson(
          json['foodItem'] as Map<String, dynamic>,
        ),
  suppliesItem: json['suppliesItem'] == null
      ? null
      : ShoppingSuppliesItemSummary.fromJson(
          json['suppliesItem'] as Map<String, dynamic>,
        ),
  stores:
      (json['stores'] as List<dynamic>?)
          ?.map((e) => StoreOut.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StoreOut>[],
  estimatedPrice: json['estimatedPrice'] == null
      ? 0
      : _intFromJson(json['estimatedPrice']),
  actualPrice: json['actualPrice'] == null
      ? 0
      : _intFromJson(json['actualPrice']),
  actualQuantity: _nullableIntFromJson(json['actualQuantity']),
  photoPath: json['photoPath'] as String? ?? '',
);

Map<String, dynamic> _$$ShoppingItemOutImplToJson(
  _$ShoppingItemOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'quantity': _intToJson(instance.quantity),
  'unit': instance.unit,
  'checked': instance.checked,
  'origin': instance.origin,
  'notes': instance.notes,
  'category': instance.category,
  'sourceItemId': instance.sourceItemId,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
  'foodItem': instance.foodItem?.toJson(),
  'suppliesItem': instance.suppliesItem?.toJson(),
  'stores': instance.stores.map((e) => e.toJson()).toList(),
  'estimatedPrice': _intToJson(instance.estimatedPrice),
  'actualPrice': _intToJson(instance.actualPrice),
  'actualQuantity': _nullableIntToJson(instance.actualQuantity),
  'photoPath': instance.photoPath,
};

_$CompleteItemActionImpl _$$CompleteItemActionImplFromJson(
  Map<String, dynamic> json,
) => _$CompleteItemActionImpl(
  shoppingItemId: json['shoppingItemId'] as String,
  action: json['action'] as String,
  linkToId: json['linkToId'] as String?,
);

Map<String, dynamic> _$$CompleteItemActionImplToJson(
  _$CompleteItemActionImpl instance,
) => <String, dynamic>{
  'shoppingItemId': instance.shoppingItemId,
  'action': instance.action,
  'linkToId': instance.linkToId,
};

_$CompleteListRequestImpl _$$CompleteListRequestImplFromJson(
  Map<String, dynamic> json,
) => _$CompleteListRequestImpl(
  itemActions:
      (json['itemActions'] as List<dynamic>?)
          ?.map((e) => CompleteItemAction.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CompleteItemAction>[],
);

Map<String, dynamic> _$$CompleteListRequestImplToJson(
  _$CompleteListRequestImpl instance,
) => <String, dynamic>{'itemActions': instance.itemActions};

_$ToggleItemRequestImpl _$$ToggleItemRequestImplFromJson(
  Map<String, dynamic> json,
) => _$ToggleItemRequestImpl(
  actualQuantity: _nullableIntFromJson(json['actualQuantity']),
  actualPrice: _nullableIntFromJson(json['actualPrice']),
);

Map<String, dynamic> _$$ToggleItemRequestImplToJson(
  _$ToggleItemRequestImpl instance,
) => <String, dynamic>{
  'actualQuantity': _nullableIntToJson(instance.actualQuantity),
  'actualPrice': _nullableIntToJson(instance.actualPrice),
};

_$SyncItemsRequestImpl _$$SyncItemsRequestImplFromJson(
  Map<String, dynamic> json,
) => _$SyncItemsRequestImpl(
  itemIds: (json['itemIds'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$$SyncItemsRequestImplToJson(
  _$SyncItemsRequestImpl instance,
) => <String, dynamic>{'itemIds': instance.itemIds};

_$ShoppingPriceHistoryOutImpl _$$ShoppingPriceHistoryOutImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingPriceHistoryOutImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  price: _intFromJson(json['price']),
  quantity: (json['quantity'] as num).toInt(),
  unit: json['unit'] as String,
  purchasedAt: _nullableDateTimeFromJson(json['purchasedAt']),
  storeId: json['storeId'] as String?,
  storeName: json['storeName'] as String?,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
);

Map<String, dynamic> _$$ShoppingPriceHistoryOutImplToJson(
  _$ShoppingPriceHistoryOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'price': _intToJson(instance.price),
  'quantity': instance.quantity,
  'unit': instance.unit,
  'purchasedAt': apiDateTimeOrNull(instance.purchasedAt),
  'storeId': instance.storeId,
  'storeName': instance.storeName,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
};

_$SpendingPeriodImpl _$$SpendingPeriodImplFromJson(Map<String, dynamic> json) =>
    _$SpendingPeriodImpl(
      period: json['period'] as String,
      total: _intFromJson(json['total']),
      itemCount: (json['itemCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$SpendingPeriodImplToJson(
  _$SpendingPeriodImpl instance,
) => <String, dynamic>{
  'period': instance.period,
  'total': _intToJson(instance.total),
  'itemCount': instance.itemCount,
};

_$StoreSpendingImpl _$$StoreSpendingImplFromJson(Map<String, dynamic> json) =>
    _$StoreSpendingImpl(
      storeId: json['storeId'] as String?,
      storeName: json['storeName'] as String,
      total: _intFromJson(json['total']),
    );

Map<String, dynamic> _$$StoreSpendingImplToJson(_$StoreSpendingImpl instance) =>
    <String, dynamic>{
      'storeId': instance.storeId,
      'storeName': instance.storeName,
      'total': _intToJson(instance.total),
    };

_$TopItemImpl _$$TopItemImplFromJson(Map<String, dynamic> json) =>
    _$TopItemImpl(
      name: json['name'] as String,
      total: _intFromJson(json['total']),
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$TopItemImplToJson(_$TopItemImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'total': _intToJson(instance.total),
      'count': instance.count,
    };

_$SpendingOverviewImpl _$$SpendingOverviewImplFromJson(
  Map<String, dynamic> json,
) => _$SpendingOverviewImpl(
  totals:
      (json['totals'] as List<dynamic>?)
          ?.map((e) => SpendingPeriod.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SpendingPeriod>[],
  byStore:
      (json['byStore'] as List<dynamic>?)
          ?.map((e) => StoreSpending.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StoreSpending>[],
  topItems:
      (json['topItems'] as List<dynamic>?)
          ?.map((e) => TopItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TopItem>[],
);

Map<String, dynamic> _$$SpendingOverviewImplToJson(
  _$SpendingOverviewImpl instance,
) => <String, dynamic>{
  'totals': instance.totals.map((e) => e.toJson()).toList(),
  'byStore': instance.byStore.map((e) => e.toJson()).toList(),
  'topItems': instance.topItems.map((e) => e.toJson()).toList(),
};

_$FrequencyItemImpl _$$FrequencyItemImplFromJson(Map<String, dynamic> json) =>
    _$FrequencyItemImpl(
      name: json['name'] as String,
      purchaseCount: (json['purchaseCount'] as num?)?.toInt() ?? 0,
      avgIntervalDays: _nullableIntFromJson(json['avgIntervalDays']),
    );

Map<String, dynamic> _$$FrequencyItemImplToJson(_$FrequencyItemImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'purchaseCount': instance.purchaseCount,
      'avgIntervalDays': _nullableIntToJson(instance.avgIntervalDays),
    };

_$FrequencyResultImpl _$$FrequencyResultImplFromJson(
  Map<String, dynamic> json,
) => _$FrequencyResultImpl(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => FrequencyItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <FrequencyItem>[],
);

Map<String, dynamic> _$$FrequencyResultImplToJson(
  _$FrequencyResultImpl instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

_$SeasonalItemImpl _$$SeasonalItemImplFromJson(Map<String, dynamic> json) =>
    _$SeasonalItemImpl(
      name: json['name'] as String,
      lastBought: _nullableDateTimeFromJson(json['lastBought']),
      yearsBought: (json['yearsBought'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$SeasonalItemImplToJson(_$SeasonalItemImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'lastBought': apiDateTimeOrNull(instance.lastBought),
      'yearsBought': instance.yearsBought,
    };

_$SeasonalResultImpl _$$SeasonalResultImplFromJson(Map<String, dynamic> json) =>
    _$SeasonalResultImpl(
      suggestions:
          (json['suggestions'] as List<dynamic>?)
              ?.map((e) => SeasonalItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SeasonalItem>[],
    );

Map<String, dynamic> _$$SeasonalResultImplToJson(
  _$SeasonalResultImpl instance,
) => <String, dynamic>{
  'suggestions': instance.suggestions.map((e) => e.toJson()).toList(),
};

_$SpendingByCategoryImpl _$$SpendingByCategoryImplFromJson(
  Map<String, dynamic> json,
) => _$SpendingByCategoryImpl(
  categoryId: json['categoryId'] as String,
  categoryName: json['categoryName'] as String,
  amount: _intFromJson(json['amount']),
);

Map<String, dynamic> _$$SpendingByCategoryImplToJson(
  _$SpendingByCategoryImpl instance,
) => <String, dynamic>{
  'categoryId': instance.categoryId,
  'categoryName': instance.categoryName,
  'amount': _intToJson(instance.amount),
};

_$SpendingByMonthImpl _$$SpendingByMonthImplFromJson(
  Map<String, dynamic> json,
) => _$SpendingByMonthImpl(
  month: json['month'] as String,
  amount: _intFromJson(json['amount']),
);

Map<String, dynamic> _$$SpendingByMonthImplToJson(
  _$SpendingByMonthImpl instance,
) => <String, dynamic>{
  'month': instance.month,
  'amount': _intToJson(instance.amount),
};

_$ShoppingSpendingAnalyticsImpl _$$ShoppingSpendingAnalyticsImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingSpendingAnalyticsImpl(
  totalSpent: _intFromJson(json['totalSpent']),
  byCategory:
      (json['byCategory'] as List<dynamic>?)
          ?.map((e) => SpendingByCategory.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SpendingByCategory>[],
  byMonth:
      (json['byMonth'] as List<dynamic>?)
          ?.map((e) => SpendingByMonth.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SpendingByMonth>[],
);

Map<String, dynamic> _$$ShoppingSpendingAnalyticsImplToJson(
  _$ShoppingSpendingAnalyticsImpl instance,
) => <String, dynamic>{
  'totalSpent': _intToJson(instance.totalSpent),
  'byCategory': instance.byCategory.map((e) => e.toJson()).toList(),
  'byMonth': instance.byMonth.map((e) => e.toJson()).toList(),
};

_$FrequentItemImpl _$$FrequentItemImplFromJson(Map<String, dynamic> json) =>
    _$FrequentItemImpl(
      itemName: json['itemName'] as String,
      purchaseCount: (json['purchaseCount'] as num).toInt(),
      avgIntervalDays: _nullableIntFromJson(json['avgIntervalDays']),
    );

Map<String, dynamic> _$$FrequentItemImplToJson(_$FrequentItemImpl instance) =>
    <String, dynamic>{
      'itemName': instance.itemName,
      'purchaseCount': instance.purchaseCount,
      'avgIntervalDays': _nullableIntToJson(instance.avgIntervalDays),
    };

_$ShoppingFrequencyAnalyticsImpl _$$ShoppingFrequencyAnalyticsImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingFrequencyAnalyticsImpl(
  mostPurchased:
      (json['mostPurchased'] as List<dynamic>?)
          ?.map((e) => FrequentItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <FrequentItem>[],
  avgReorderIntervalDays: _nullableIntFromJson(json['avgReorderIntervalDays']),
);

Map<String, dynamic> _$$ShoppingFrequencyAnalyticsImplToJson(
  _$ShoppingFrequencyAnalyticsImpl instance,
) => <String, dynamic>{
  'mostPurchased': instance.mostPurchased.map((e) => e.toJson()).toList(),
  'avgReorderIntervalDays': _nullableIntToJson(instance.avgReorderIntervalDays),
};

_$SeasonalSuggestionImpl _$$SeasonalSuggestionImplFromJson(
  Map<String, dynamic> json,
) => _$SeasonalSuggestionImpl(
  itemName: json['itemName'] as String,
  categoryId: json['categoryId'] as String?,
  season: json['season'] as String,
);

Map<String, dynamic> _$$SeasonalSuggestionImplToJson(
  _$SeasonalSuggestionImpl instance,
) => <String, dynamic>{
  'itemName': instance.itemName,
  'categoryId': instance.categoryId,
  'season': instance.season,
};

_$ShoppingSeasonalSuggestionsImpl _$$ShoppingSeasonalSuggestionsImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingSeasonalSuggestionsImpl(
  suggestions:
      (json['suggestions'] as List<dynamic>?)
          ?.map((e) => SeasonalSuggestion.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SeasonalSuggestion>[],
  currentSeason: json['currentSeason'] as String,
);

Map<String, dynamic> _$$ShoppingSeasonalSuggestionsImplToJson(
  _$ShoppingSeasonalSuggestionsImpl instance,
) => <String, dynamic>{
  'suggestions': instance.suggestions.map((e) => e.toJson()).toList(),
  'currentSeason': instance.currentSeason,
};

_$ShoppingAnalyticsOutImpl _$$ShoppingAnalyticsOutImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingAnalyticsOutImpl(
  spending: json['spending'] == null
      ? null
      : ShoppingSpendingAnalytics.fromJson(
          json['spending'] as Map<String, dynamic>,
        ),
  frequency: json['frequency'] == null
      ? null
      : ShoppingFrequencyAnalytics.fromJson(
          json['frequency'] as Map<String, dynamic>,
        ),
  seasonal: json['seasonal'] == null
      ? null
      : ShoppingSeasonalSuggestions.fromJson(
          json['seasonal'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$$ShoppingAnalyticsOutImplToJson(
  _$ShoppingAnalyticsOutImpl instance,
) => <String, dynamic>{
  'spending': instance.spending?.toJson(),
  'frequency': instance.frequency?.toJson(),
  'seasonal': instance.seasonal?.toJson(),
};

_$ShoppingSSEEventImpl _$$ShoppingSSEEventImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingSSEEventImpl(
  type: ShoppingSSEEventType.fromJson(json['type'] as String),
  item: json['item'] == null
      ? null
      : ShoppingItemOut.fromJson(json['item'] as Map<String, dynamic>),
  list: json['list'] == null
      ? null
      : ShoppingListOut.fromJson(json['list'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$ShoppingSSEEventImplToJson(
  _$ShoppingSSEEventImpl instance,
) => <String, dynamic>{
  'type': _shoppingSSEEventTypeToJson(instance.type),
  'item': instance.item?.toJson(),
  'list': instance.list?.toJson(),
};
