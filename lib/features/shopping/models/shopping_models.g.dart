// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShoppingFoodItemSummary _$ShoppingFoodItemSummaryFromJson(
  Map<String, dynamic> json,
) => _ShoppingFoodItemSummary(
  id: json['id'] as String,
  name: json['name'] as String,
  quantity: _intFromJson(json['quantity']),
  unit: json['unit'] as String,
  categoryId: json['categoryId'] as String?,
);

Map<String, dynamic> _$ShoppingFoodItemSummaryToJson(
  _ShoppingFoodItemSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'quantity': _intToJson(instance.quantity),
  'unit': instance.unit,
  'categoryId': instance.categoryId,
};

_ShoppingSuppliesItemSummary _$ShoppingSuppliesItemSummaryFromJson(
  Map<String, dynamic> json,
) => _ShoppingSuppliesItemSummary(
  id: json['id'] as String,
  name: json['name'] as String,
  quantity: _intFromJson(json['quantity']),
  unit: json['unit'] as String,
  categoryId: json['categoryId'] as String?,
);

Map<String, dynamic> _$ShoppingSuppliesItemSummaryToJson(
  _ShoppingSuppliesItemSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'quantity': _intToJson(instance.quantity),
  'unit': instance.unit,
  'categoryId': instance.categoryId,
};

_StoreAisle _$StoreAisleFromJson(Map<String, dynamic> json) => _StoreAisle(
  id: json['id'] as String?,
  name: json['name'] as String,
  position: (json['position'] as num).toInt(),
);

Map<String, dynamic> _$StoreAisleToJson(_StoreAisle instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'position': instance.position,
    };

_StoreCreate _$StoreCreateFromJson(Map<String, dynamic> json) => _StoreCreate(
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
        (k, e) =>
            MapEntry(k, (e as List<dynamic>).map((e) => e as String).toList()),
      ) ??
      const <String, List<String>>{},
);

Map<String, dynamic> _$StoreCreateToJson(_StoreCreate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'address': instance.address,
      'color': instance.color,
      'aisles': instance.aisles,
      'aisleCategoryMap': instance.aisleCategoryMap,
    };

_StoreUpdate _$StoreUpdateFromJson(Map<String, dynamic> json) => _StoreUpdate(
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
        (k, e) =>
            MapEntry(k, (e as List<dynamic>).map((e) => e as String).toList()),
      ) ??
      const <String, List<String>>{},
);

Map<String, dynamic> _$StoreUpdateToJson(_StoreUpdate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'address': instance.address,
      'color': instance.color,
      'aisles': instance.aisles,
      'aisleCategoryMap': instance.aisleCategoryMap,
    };

_StoreOut _$StoreOutFromJson(Map<String, dynamic> json) => _StoreOut(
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
        (k, e) =>
            MapEntry(k, (e as List<dynamic>).map((e) => e as String).toList()),
      ) ??
      const <String, List<String>>{},
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$StoreOutToJson(_StoreOut instance) => <String, dynamic>{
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

_ShoppingListCreate _$ShoppingListCreateFromJson(Map<String, dynamic> json) =>
    _ShoppingListCreate(
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      defaultCategory: json['defaultCategory'] as String? ?? '',
      isTemplate: json['isTemplate'] as bool? ?? false,
      sourceTemplateId: json['sourceTemplateId'] as String?,
      budget: json['budget'] == null ? 0 : _intFromJson(json['budget']),
      storeId: json['storeId'] as String?,
      color: json['color'] as String?,
    );

Map<String, dynamic> _$ShoppingListCreateToJson(_ShoppingListCreate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'defaultCategory': instance.defaultCategory,
      'isTemplate': instance.isTemplate,
      'sourceTemplateId': instance.sourceTemplateId,
      'budget': _intToJson(instance.budget),
      'storeId': ?instance.storeId,
      'color': ?instance.color,
    };

_ShoppingListUpdate _$ShoppingListUpdateFromJson(Map<String, dynamic> json) =>
    _ShoppingListUpdate(
      name: json['name'] as String?,
      description: json['description'] as String?,
      defaultCategory: json['defaultCategory'] as String?,
      budget: _nullableIntFromJson(json['budget']),
      storeId: json['storeId'] as String?,
      color: json['color'] as String?,
    );

Map<String, dynamic> _$ShoppingListUpdateToJson(_ShoppingListUpdate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'defaultCategory': instance.defaultCategory,
      'budget': _nullableIntToJson(instance.budget),
      'storeId': ?instance.storeId,
      'color': ?instance.color,
    };

_ShoppingListOut _$ShoppingListOutFromJson(Map<String, dynamic> json) =>
    _ShoppingListOut(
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
      storeId: json['storeId'] as String?,
      color: json['color'] as String? ?? '',
    );

Map<String, dynamic> _$ShoppingListOutToJson(_ShoppingListOut instance) =>
    <String, dynamic>{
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
      'storeId': instance.storeId,
      'color': instance.color,
    };

_ShoppingListQuery _$ShoppingListQueryFromJson(Map<String, dynamic> json) =>
    _ShoppingListQuery(
      status: _nullableShoppingListStatusFromJson(json['status']),
      isTemplate: json['isTemplate'] as bool?,
      storeId: json['storeId'] as String?,
    );

Map<String, dynamic> _$ShoppingListQueryToJson(_ShoppingListQuery instance) =>
    <String, dynamic>{
      'status': _nullableShoppingListStatusToJson(instance.status),
      'isTemplate': instance.isTemplate,
      'storeId': instance.storeId,
    };

_ShoppingItemCreate _$ShoppingItemCreateFromJson(Map<String, dynamic> json) =>
    _ShoppingItemCreate(
      name: json['name'] as String,
      quantity: _intFromJson(json['quantity']),
      unit: json['unit'] as String,
      notes: json['notes'] as String? ?? '',
      category: json['category'] as String? ?? 'food',
      foodItemId: json['foodItemId'] as String?,
      suppliesItemId: json['suppliesItemId'] as String?,
      storeIds:
          (json['storeIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      estimatedPrice: _nullableIntFromJson(json['estimatedPrice']),
    );

Map<String, dynamic> _$ShoppingItemCreateToJson(_ShoppingItemCreate instance) =>
    <String, dynamic>{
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

_ShoppingItemUpdate _$ShoppingItemUpdateFromJson(Map<String, dynamic> json) =>
    _ShoppingItemUpdate(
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

Map<String, dynamic> _$ShoppingItemUpdateToJson(_ShoppingItemUpdate instance) =>
    <String, dynamic>{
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

_ShoppingItemOut _$ShoppingItemOutFromJson(Map<String, dynamic> json) =>
    _ShoppingItemOut(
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

Map<String, dynamic> _$ShoppingItemOutToJson(_ShoppingItemOut instance) =>
    <String, dynamic>{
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

_CompleteItemAction _$CompleteItemActionFromJson(Map<String, dynamic> json) =>
    _CompleteItemAction(
      shoppingItemId: json['shoppingItemId'] as String,
      action: json['action'] as String,
      linkToId: json['linkToId'] as String?,
    );

Map<String, dynamic> _$CompleteItemActionToJson(_CompleteItemAction instance) =>
    <String, dynamic>{
      'shoppingItemId': instance.shoppingItemId,
      'action': instance.action,
      'linkToId': instance.linkToId,
    };

_CompleteListRequest _$CompleteListRequestFromJson(Map<String, dynamic> json) =>
    _CompleteListRequest(
      itemActions:
          (json['itemActions'] as List<dynamic>?)
              ?.map(
                (e) => CompleteItemAction.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <CompleteItemAction>[],
    );

Map<String, dynamic> _$CompleteListRequestToJson(
  _CompleteListRequest instance,
) => <String, dynamic>{'itemActions': instance.itemActions};

_ToggleItemRequest _$ToggleItemRequestFromJson(Map<String, dynamic> json) =>
    _ToggleItemRequest(
      actualQuantity: _nullableIntFromJson(json['actualQuantity']),
      actualPrice: _nullableIntFromJson(json['actualPrice']),
    );

Map<String, dynamic> _$ToggleItemRequestToJson(_ToggleItemRequest instance) =>
    <String, dynamic>{
      'actualQuantity': _nullableIntToJson(instance.actualQuantity),
      'actualPrice': _nullableIntToJson(instance.actualPrice),
    };

_SyncItemsRequest _$SyncItemsRequestFromJson(Map<String, dynamic> json) =>
    _SyncItemsRequest(
      itemIds: (json['itemIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$SyncItemsRequestToJson(_SyncItemsRequest instance) =>
    <String, dynamic>{'itemIds': instance.itemIds};

_SyncItemsResult _$SyncItemsResultFromJson(Map<String, dynamic> json) =>
    _SyncItemsResult(
      created: (json['created'] as num?)?.toInt() ?? 0,
      failed: (json['failed'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$SyncItemsResultToJson(_SyncItemsResult instance) =>
    <String, dynamic>{'created': instance.created, 'failed': instance.failed};

_ShoppingPriceHistoryOut _$ShoppingPriceHistoryOutFromJson(
  Map<String, dynamic> json,
) => _ShoppingPriceHistoryOut(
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

Map<String, dynamic> _$ShoppingPriceHistoryOutToJson(
  _ShoppingPriceHistoryOut instance,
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

_SpendingPeriod _$SpendingPeriodFromJson(Map<String, dynamic> json) =>
    _SpendingPeriod(
      period: json['period'] as String,
      total: _intFromJson(json['total']),
      itemCount: (json['itemCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$SpendingPeriodToJson(_SpendingPeriod instance) =>
    <String, dynamic>{
      'period': instance.period,
      'total': _intToJson(instance.total),
      'itemCount': instance.itemCount,
    };

_StoreSpending _$StoreSpendingFromJson(Map<String, dynamic> json) =>
    _StoreSpending(
      storeId: json['storeId'] as String?,
      storeName: json['storeName'] as String,
      total: _intFromJson(json['total']),
    );

Map<String, dynamic> _$StoreSpendingToJson(_StoreSpending instance) =>
    <String, dynamic>{
      'storeId': instance.storeId,
      'storeName': instance.storeName,
      'total': _intToJson(instance.total),
    };

_TopItem _$TopItemFromJson(Map<String, dynamic> json) => _TopItem(
  name: json['name'] as String,
  total: _intFromJson(json['total']),
  count: (json['count'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$TopItemToJson(_TopItem instance) => <String, dynamic>{
  'name': instance.name,
  'total': _intToJson(instance.total),
  'count': instance.count,
};

_SpendingOverview _$SpendingOverviewFromJson(Map<String, dynamic> json) =>
    _SpendingOverview(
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

Map<String, dynamic> _$SpendingOverviewToJson(_SpendingOverview instance) =>
    <String, dynamic>{
      'totals': instance.totals.map((e) => e.toJson()).toList(),
      'byStore': instance.byStore.map((e) => e.toJson()).toList(),
      'topItems': instance.topItems.map((e) => e.toJson()).toList(),
    };

_FrequencyItem _$FrequencyItemFromJson(Map<String, dynamic> json) =>
    _FrequencyItem(
      name: json['name'] as String,
      purchaseCount: (json['purchaseCount'] as num?)?.toInt() ?? 0,
      avgDaysBetween: (json['avgDaysBetween'] as num?)?.toInt() ?? 0,
      lastPurchased: _nullableDateTimeFromJson(json['lastPurchased']),
      predictedNext: _nullableDateTimeFromJson(json['predictedNext']),
    );

Map<String, dynamic> _$FrequencyItemToJson(_FrequencyItem instance) =>
    <String, dynamic>{
      'name': instance.name,
      'purchaseCount': instance.purchaseCount,
      'avgDaysBetween': instance.avgDaysBetween,
      'lastPurchased': apiDateTimeOrNull(instance.lastPurchased),
      'predictedNext': apiDateTimeOrNull(instance.predictedNext),
    };

_FrequencyResult _$FrequencyResultFromJson(Map<String, dynamic> json) =>
    _FrequencyResult(
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => FrequencyItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <FrequencyItem>[],
    );

Map<String, dynamic> _$FrequencyResultToJson(_FrequencyResult instance) =>
    <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

_SeasonalItem _$SeasonalItemFromJson(Map<String, dynamic> json) =>
    _SeasonalItem(
      name: json['name'] as String,
      lastBought: _nullableDateTimeFromJson(json['lastBought']),
      yearsBought: (json['yearsBought'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$SeasonalItemToJson(_SeasonalItem instance) =>
    <String, dynamic>{
      'name': instance.name,
      'lastBought': apiDateTimeOrNull(instance.lastBought),
      'yearsBought': instance.yearsBought,
    };

_SeasonalResult _$SeasonalResultFromJson(Map<String, dynamic> json) =>
    _SeasonalResult(
      suggestions:
          (json['suggestions'] as List<dynamic>?)
              ?.map((e) => SeasonalItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SeasonalItem>[],
    );

Map<String, dynamic> _$SeasonalResultToJson(_SeasonalResult instance) =>
    <String, dynamic>{
      'suggestions': instance.suggestions.map((e) => e.toJson()).toList(),
    };

_ShoppingSSEEvent _$ShoppingSSEEventFromJson(Map<String, dynamic> json) =>
    _ShoppingSSEEvent(
      type: ShoppingSSEEventType.fromJson(json['type'] as String),
      userId: json['userId'] as String?,
      count: _nullableIntFromJson(json['count']),
      item: json['item'] == null
          ? null
          : ShoppingItemOut.fromJson(json['item'] as Map<String, dynamic>),
      list: json['list'] == null
          ? null
          : ShoppingListOut.fromJson(json['list'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ShoppingSSEEventToJson(_ShoppingSSEEvent instance) =>
    <String, dynamic>{
      'type': _shoppingSSEEventTypeToJson(instance.type),
      'userId': instance.userId,
      'count': _nullableIntToJson(instance.count),
      'item': instance.item?.toJson(),
      'list': instance.list?.toJson(),
    };
