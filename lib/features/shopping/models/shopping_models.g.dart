// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StoreCreateImpl _$$StoreCreateImplFromJson(Map<String, dynamic> json) =>
    _$StoreCreateImpl(
      name: json['name'] as String,
      address: json['address'] as String,
      notes: json['notes'] as String,
    );

Map<String, dynamic> _$$StoreCreateImplToJson(_$StoreCreateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'address': instance.address,
      'notes': instance.notes,
    };

_$StoreUpdateImpl _$$StoreUpdateImplFromJson(Map<String, dynamic> json) =>
    _$StoreUpdateImpl(
      name: json['name'] as String,
      address: json['address'] as String,
      notes: json['notes'] as String,
    );

Map<String, dynamic> _$$StoreUpdateImplToJson(_$StoreUpdateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'address': instance.address,
      'notes': instance.notes,
    };

_$StoreOutImpl _$$StoreOutImplFromJson(Map<String, dynamic> json) =>
    _$StoreOutImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      notes: json['notes'] as String,
      aisleCount: (json['aisleCount'] as num?)?.toInt(),
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$StoreOutImplToJson(_$StoreOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'notes': instance.notes,
      'aisleCount': instance.aisleCount,
      'createdAt': _nullableDateTimeToJson(instance.createdAt),
      'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
    };

_$AisleCreateImpl _$$AisleCreateImplFromJson(Map<String, dynamic> json) =>
    _$AisleCreateImpl(
      name: json['name'] as String,
      order: (json['order'] as num).toInt(),
    );

Map<String, dynamic> _$$AisleCreateImplToJson(_$AisleCreateImpl instance) =>
    <String, dynamic>{'name': instance.name, 'order': instance.order};

_$AisleUpdateImpl _$$AisleUpdateImplFromJson(Map<String, dynamic> json) =>
    _$AisleUpdateImpl(
      name: json['name'] as String,
      order: (json['order'] as num).toInt(),
    );

Map<String, dynamic> _$$AisleUpdateImplToJson(_$AisleUpdateImpl instance) =>
    <String, dynamic>{'name': instance.name, 'order': instance.order};

_$AisleOutImpl _$$AisleOutImplFromJson(Map<String, dynamic> json) =>
    _$AisleOutImpl(
      id: json['id'] as String,
      storeId: json['storeId'] as String,
      name: json['name'] as String,
      order: (json['order'] as num).toInt(),
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$AisleOutImplToJson(_$AisleOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'storeId': instance.storeId,
      'name': instance.name,
      'order': instance.order,
      'createdAt': _nullableDateTimeToJson(instance.createdAt),
      'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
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
  description: json['description'] as String?,
  storeId: json['storeId'] as String?,
  budget: _nullableNumFromJson(json['budget']),
  templateId: json['templateId'] as String?,
);

Map<String, dynamic> _$$ShoppingListCreateImplToJson(
  _$ShoppingListCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'storeId': instance.storeId,
  'budget': _nullableNumToJson(instance.budget),
  'templateId': instance.templateId,
};

_$ShoppingListUpdateImpl _$$ShoppingListUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingListUpdateImpl(
  name: json['name'] as String?,
  description: json['description'] as String?,
  storeId: json['storeId'] as String?,
  budget: _nullableNumFromJson(json['budget']),
  status: _nullableShoppingListStatusFromJson(json['status']),
);

Map<String, dynamic> _$$ShoppingListUpdateImplToJson(
  _$ShoppingListUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'storeId': instance.storeId,
  'budget': _nullableNumToJson(instance.budget),
  'status': _nullableShoppingListStatusToJson(instance.status),
};

_$ShoppingListOutImpl _$$ShoppingListOutImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingListOutImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  status: ShoppingListStatus.fromJson(json['status'] as String),
  budget: _nullableNumFromJson(json['budget']),
  spent: _nullableNumFromJson(json['spent']),
  storeId: json['storeId'] as String?,
  store: json['store'] == null
      ? null
      : StoreOut.fromJson(json['store'] as Map<String, dynamic>),
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => ShoppingItemOut.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ShoppingItemOut>[],
  completedAt: _nullableDateTimeFromJson(json['completedAt']),
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$$ShoppingListOutImplToJson(
  _$ShoppingListOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'status': _shoppingListStatusToJson(instance.status),
  'budget': _nullableNumToJson(instance.budget),
  'spent': _nullableNumToJson(instance.spent),
  'storeId': instance.storeId,
  'store': instance.store?.toJson(),
  'items': instance.items.map((e) => e.toJson()).toList(),
  'completedAt': _nullableDateTimeToJson(instance.completedAt),
  'createdAt': _nullableDateTimeToJson(instance.createdAt),
  'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
};

_$ShoppingListPaginatedResultImpl _$$ShoppingListPaginatedResultImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingListPaginatedResultImpl(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => ShoppingListOut.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ShoppingListOut>[],
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  pageSize: (json['pageSize'] as num).toInt(),
);

Map<String, dynamic> _$$ShoppingListPaginatedResultImplToJson(
  _$ShoppingListPaginatedResultImpl instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'total': instance.total,
  'page': instance.page,
  'pageSize': instance.pageSize,
};

_$ShoppingListQueryImpl _$$ShoppingListQueryImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingListQueryImpl(
  status: _nullableShoppingListStatusFromJson(json['status']),
  search: json['search'] as String?,
  page: (json['page'] as num?)?.toInt(),
  pageSize: (json['pageSize'] as num?)?.toInt(),
);

Map<String, dynamic> _$$ShoppingListQueryImplToJson(
  _$ShoppingListQueryImpl instance,
) => <String, dynamic>{
  'status': _nullableShoppingListStatusToJson(instance.status),
  'search': instance.search,
  'page': instance.page,
  'pageSize': instance.pageSize,
};

_$ShoppingItemCreateImpl _$$ShoppingItemCreateImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingItemCreateImpl(
  name: json['name'] as String,
  quantity: _numFromJson(json['quantity']),
  unit: PantryUnit.fromJson(json['unit'] as String),
  categoryId: json['categoryId'] as String?,
  notes: json['notes'] as String?,
  linkedFoodItemId: json['linkedFoodItemId'] as String?,
  linkedSupplyItemId: json['linkedSupplyItemId'] as String?,
);

Map<String, dynamic> _$$ShoppingItemCreateImplToJson(
  _$ShoppingItemCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'quantity': _numToJson(instance.quantity),
  'unit': _pantryUnitToJson(instance.unit),
  'categoryId': instance.categoryId,
  'notes': instance.notes,
  'linkedFoodItemId': instance.linkedFoodItemId,
  'linkedSupplyItemId': instance.linkedSupplyItemId,
};

_$ShoppingItemUpdateImpl _$$ShoppingItemUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingItemUpdateImpl(
  name: json['name'] as String?,
  quantity: _nullableNumFromJson(json['quantity']),
  unit: _nullablePantryUnitFromJson(json['unit']),
  status: _nullableShoppingItemStatusFromJson(json['status']),
  notes: json['notes'] as String?,
  linkedFoodItemId: json['linkedFoodItemId'] as String?,
  linkedSupplyItemId: json['linkedSupplyItemId'] as String?,
);

Map<String, dynamic> _$$ShoppingItemUpdateImplToJson(
  _$ShoppingItemUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'quantity': _nullableNumToJson(instance.quantity),
  'unit': _nullablePantryUnitToJson(instance.unit),
  'status': _nullableShoppingItemStatusToJson(instance.status),
  'notes': instance.notes,
  'linkedFoodItemId': instance.linkedFoodItemId,
  'linkedSupplyItemId': instance.linkedSupplyItemId,
};

_$ShoppingItemOutImpl _$$ShoppingItemOutImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingItemOutImpl(
  id: json['id'] as String,
  listId: json['listId'] as String,
  name: json['name'] as String,
  quantity: _numFromJson(json['quantity']),
  unit: PantryUnit.fromJson(json['unit'] as String),
  status: ShoppingItemStatus.fromJson(json['status'] as String),
  notes: json['notes'] as String?,
  linkedFoodItemId: json['linkedFoodItemId'] as String?,
  linkedSupplyItemId: json['linkedSupplyItemId'] as String?,
  categoryId: json['categoryId'] as String?,
  aisleId: json['aisleId'] as String?,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$$ShoppingItemOutImplToJson(
  _$ShoppingItemOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'listId': instance.listId,
  'name': instance.name,
  'quantity': _numToJson(instance.quantity),
  'unit': _pantryUnitToJson(instance.unit),
  'status': _shoppingItemStatusToJson(instance.status),
  'notes': instance.notes,
  'linkedFoodItemId': instance.linkedFoodItemId,
  'linkedSupplyItemId': instance.linkedSupplyItemId,
  'categoryId': instance.categoryId,
  'aisleId': instance.aisleId,
  'createdAt': _nullableDateTimeToJson(instance.createdAt),
  'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
};

_$ShoppingTemplateCreateImpl _$$ShoppingTemplateCreateImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingTemplateCreateImpl(
  name: json['name'] as String,
  description: json['description'] as String?,
  storeId: json['storeId'] as String?,
);

Map<String, dynamic> _$$ShoppingTemplateCreateImplToJson(
  _$ShoppingTemplateCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'storeId': instance.storeId,
};

_$ShoppingTemplateUpdateImpl _$$ShoppingTemplateUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingTemplateUpdateImpl(
  name: json['name'] as String?,
  description: json['description'] as String?,
  storeId: json['storeId'] as String?,
);

Map<String, dynamic> _$$ShoppingTemplateUpdateImplToJson(
  _$ShoppingTemplateUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'storeId': instance.storeId,
};

_$ShoppingTemplateOutImpl _$$ShoppingTemplateOutImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingTemplateOutImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  storeId: json['storeId'] as String?,
  itemCount: (json['itemCount'] as num).toInt(),
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$$ShoppingTemplateOutImplToJson(
  _$ShoppingTemplateOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'storeId': instance.storeId,
  'itemCount': instance.itemCount,
  'createdAt': _nullableDateTimeToJson(instance.createdAt),
  'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
};

_$ShoppingTripItemImpl _$$ShoppingTripItemImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingTripItemImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  quantity: _numFromJson(json['quantity']),
  unit: PantryUnit.fromJson(json['unit'] as String),
  checked: json['checked'] as bool,
  aisleOrder: (json['aisleOrder'] as num).toInt(),
);

Map<String, dynamic> _$$ShoppingTripItemImplToJson(
  _$ShoppingTripItemImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'quantity': _numToJson(instance.quantity),
  'unit': _pantryUnitToJson(instance.unit),
  'checked': instance.checked,
  'aisleOrder': instance.aisleOrder,
};

_$ShoppingTripGroupImpl _$$ShoppingTripGroupImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingTripGroupImpl(
  aisleName: json['aisleName'] as String,
  aisleOrder: (json['aisleOrder'] as num).toInt(),
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => ShoppingTripItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ShoppingTripItem>[],
);

Map<String, dynamic> _$$ShoppingTripGroupImplToJson(
  _$ShoppingTripGroupImpl instance,
) => <String, dynamic>{
  'aisleName': instance.aisleName,
  'aisleOrder': instance.aisleOrder,
  'items': instance.items.map((e) => e.toJson()).toList(),
};

_$ShoppingTripOutImpl _$$ShoppingTripOutImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingTripOutImpl(
  groups:
      (json['groups'] as List<dynamic>?)
          ?.map((e) => ShoppingTripGroup.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ShoppingTripGroup>[],
);

Map<String, dynamic> _$$ShoppingTripOutImplToJson(
  _$ShoppingTripOutImpl instance,
) => <String, dynamic>{
  'groups': instance.groups.map((e) => e.toJson()).toList(),
};

_$SpendingByCategoryImpl _$$SpendingByCategoryImplFromJson(
  Map<String, dynamic> json,
) => _$SpendingByCategoryImpl(
  categoryId: json['categoryId'] as String,
  categoryName: json['categoryName'] as String,
  amount: _numFromJson(json['amount']),
);

Map<String, dynamic> _$$SpendingByCategoryImplToJson(
  _$SpendingByCategoryImpl instance,
) => <String, dynamic>{
  'categoryId': instance.categoryId,
  'categoryName': instance.categoryName,
  'amount': _numToJson(instance.amount),
};

_$SpendingByMonthImpl _$$SpendingByMonthImplFromJson(
  Map<String, dynamic> json,
) => _$SpendingByMonthImpl(
  month: json['month'] as String,
  amount: _numFromJson(json['amount']),
);

Map<String, dynamic> _$$SpendingByMonthImplToJson(
  _$SpendingByMonthImpl instance,
) => <String, dynamic>{
  'month': instance.month,
  'amount': _numToJson(instance.amount),
};

_$ShoppingSpendingAnalyticsImpl _$$ShoppingSpendingAnalyticsImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingSpendingAnalyticsImpl(
  totalSpent: _numFromJson(json['totalSpent']),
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
  'totalSpent': _numToJson(instance.totalSpent),
  'byCategory': instance.byCategory.map((e) => e.toJson()).toList(),
  'byMonth': instance.byMonth.map((e) => e.toJson()).toList(),
};

_$FrequentItemImpl _$$FrequentItemImplFromJson(Map<String, dynamic> json) =>
    _$FrequentItemImpl(
      itemName: json['itemName'] as String,
      purchaseCount: (json['purchaseCount'] as num).toInt(),
      avgIntervalDays: _nullableNumFromJson(json['avgIntervalDays']),
    );

Map<String, dynamic> _$$FrequentItemImplToJson(_$FrequentItemImpl instance) =>
    <String, dynamic>{
      'itemName': instance.itemName,
      'purchaseCount': instance.purchaseCount,
      'avgIntervalDays': _nullableNumToJson(instance.avgIntervalDays),
    };

_$ShoppingFrequencyAnalyticsImpl _$$ShoppingFrequencyAnalyticsImplFromJson(
  Map<String, dynamic> json,
) => _$ShoppingFrequencyAnalyticsImpl(
  mostPurchased:
      (json['mostPurchased'] as List<dynamic>?)
          ?.map((e) => FrequentItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <FrequentItem>[],
  avgReorderIntervalDays: _nullableNumFromJson(json['avgReorderIntervalDays']),
);

Map<String, dynamic> _$$ShoppingFrequencyAnalyticsImplToJson(
  _$ShoppingFrequencyAnalyticsImpl instance,
) => <String, dynamic>{
  'mostPurchased': instance.mostPurchased.map((e) => e.toJson()).toList(),
  'avgReorderIntervalDays': _nullableNumToJson(instance.avgReorderIntervalDays),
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
