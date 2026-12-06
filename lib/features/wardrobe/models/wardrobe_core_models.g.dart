// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wardrobe_core_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WardrobeItemAttributes _$WardrobeItemAttributesFromJson(
  Map<String, dynamic> json,
) => _WardrobeItemAttributes(
  wardrobeType: json['wardrobe_type'] as String,
  category: json['category'] as String?,
  categoryOther: json['category_other'] as String?,
  primaryColor: json['primary_color'] as String?,
  secondaryColors:
      (json['secondary_colors'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  pattern: json['pattern'] as String?,
  patternOther: json['pattern_other'] as String?,
  materials:
      (json['materials'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  sizeLabel: json['size_label'] as String?,
  sizeSystem: json['size_system'] as String?,
  fit: json['fit'] as String?,
  fitOther: json['fit_other'] as String?,
  usageFrequency: json['usage_frequency'] as String?,
  usageFrequencyOther: json['usage_other'] as String?,
  seasons:
      (json['seasons'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  occasions:
      (json['occasions'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  styleTags:
      (json['style_tags'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$WardrobeItemAttributesToJson(
  _WardrobeItemAttributes instance,
) => <String, dynamic>{
  'wardrobe_type': instance.wardrobeType,
  'category': instance.category,
  'category_other': instance.categoryOther,
  'primary_color': instance.primaryColor,
  'secondary_colors': instance.secondaryColors,
  'pattern': instance.pattern,
  'pattern_other': instance.patternOther,
  'materials': instance.materials,
  'size_label': instance.sizeLabel,
  'size_system': instance.sizeSystem,
  'fit': instance.fit,
  'fit_other': instance.fitOther,
  'usage_frequency': instance.usageFrequency,
  'usage_other': instance.usageFrequencyOther,
  'seasons': instance.seasons,
  'occasions': instance.occasions,
  'style_tags': instance.styleTags,
};

_WardrobeItemAttributesInput _$WardrobeItemAttributesInputFromJson(
  Map<String, dynamic> json,
) => _WardrobeItemAttributesInput(
  category: json['category'] as String?,
  categoryOther: json['category_other'] as String?,
  primaryColor: json['primary_color'] as String?,
  secondaryColors: (json['secondary_colors'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  pattern: json['pattern'] as String?,
  patternOther: json['pattern_other'] as String?,
  materials: (json['materials'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  sizeLabel: json['size_label'] as String?,
  sizeSystem: json['size_system'] as String?,
  fit: json['fit'] as String?,
  fitOther: json['fit_other'] as String?,
  usageFrequency: json['usage_frequency'] as String?,
  usageFrequencyOther: json['usage_other'] as String?,
  seasons: (json['seasons'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  occasions: (json['occasions'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  styleTags: (json['style_tags'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$WardrobeItemAttributesInputToJson(
  _WardrobeItemAttributesInput instance,
) => <String, dynamic>{
  'category': instance.category,
  'category_other': instance.categoryOther,
  'primary_color': instance.primaryColor,
  'secondary_colors': instance.secondaryColors,
  'pattern': instance.pattern,
  'pattern_other': instance.patternOther,
  'materials': instance.materials,
  'size_label': instance.sizeLabel,
  'size_system': instance.sizeSystem,
  'fit': instance.fit,
  'fit_other': instance.fitOther,
  'usage_frequency': instance.usageFrequency,
  'usage_other': instance.usageFrequencyOther,
  'seasons': instance.seasons,
  'occasions': instance.occasions,
  'style_tags': instance.styleTags,
};

_WardrobeItemPurchase _$WardrobeItemPurchaseFromJson(
  Map<String, dynamic> json,
) => _WardrobeItemPurchase(
  purchaseDate: _nullableDateOnlyFromJson(json['purchase_date']),
  priceMinor: (json['price_minor'] as num?)?.toInt(),
  currency: json['currency'] as String,
  discountMinor: (json['discount_minor'] as num?)?.toInt(),
  taxMinor: (json['tax_minor'] as num?)?.toInt(),
  shippingMinor: (json['shipping_minor'] as num?)?.toInt(),
  store: json['store'] as String?,
  paymentMethod: json['payment_method'] as String?,
  orderNumber: json['order_number'] as String?,
  returnDeadline: _nullableDateOnlyFromJson(json['return_deadline']),
  warrantyExpires: _nullableDateOnlyFromJson(json['warranty_expires']),
  returnStatus: json['return_status'] as String,
  refundMinor: (json['refund_minor'] as num?)?.toInt(),
);

Map<String, dynamic> _$WardrobeItemPurchaseToJson(
  _WardrobeItemPurchase instance,
) => <String, dynamic>{
  'purchase_date': _dateOnlyToJson(instance.purchaseDate),
  'price_minor': instance.priceMinor,
  'currency': instance.currency,
  'discount_minor': instance.discountMinor,
  'tax_minor': instance.taxMinor,
  'shipping_minor': instance.shippingMinor,
  'store': instance.store,
  'payment_method': instance.paymentMethod,
  'order_number': instance.orderNumber,
  'return_deadline': _dateOnlyToJson(instance.returnDeadline),
  'warranty_expires': _dateOnlyToJson(instance.warrantyExpires),
  'return_status': instance.returnStatus,
  'refund_minor': instance.refundMinor,
};

_WardrobeItemPurchaseInput _$WardrobeItemPurchaseInputFromJson(
  Map<String, dynamic> json,
) => _WardrobeItemPurchaseInput(
  purchaseDate: _nullableDateOnlyFromJson(json['purchase_date']),
  priceMinor: (json['price_minor'] as num?)?.toInt(),
  currency: json['currency'] as String?,
  discountMinor: (json['discount_minor'] as num?)?.toInt(),
  taxMinor: (json['tax_minor'] as num?)?.toInt(),
  shippingMinor: (json['shipping_minor'] as num?)?.toInt(),
  store: json['store'] as String?,
  paymentMethod: json['payment_method'] as String?,
  orderNumber: json['order_number'] as String?,
  returnDeadline: _nullableDateOnlyFromJson(json['return_deadline']),
  warrantyExpires: _nullableDateOnlyFromJson(json['warranty_expires']),
  returnStatus: json['return_status'] as String?,
  refundMinor: (json['refund_minor'] as num?)?.toInt(),
);

Map<String, dynamic> _$WardrobeItemPurchaseInputToJson(
  _WardrobeItemPurchaseInput instance,
) => <String, dynamic>{
  'purchase_date': _dateOnlyToJson(instance.purchaseDate),
  'price_minor': instance.priceMinor,
  'currency': instance.currency,
  'discount_minor': instance.discountMinor,
  'tax_minor': instance.taxMinor,
  'shipping_minor': instance.shippingMinor,
  'store': instance.store,
  'payment_method': instance.paymentMethod,
  'order_number': instance.orderNumber,
  'return_deadline': _dateOnlyToJson(instance.returnDeadline),
  'warranty_expires': _dateOnlyToJson(instance.warrantyExpires),
  'return_status': instance.returnStatus,
  'refund_minor': instance.refundMinor,
};

_WardrobeItem _$WardrobeItemFromJson(
  Map<String, dynamic> json,
) => _WardrobeItem(
  id: json['id'] as String,
  groupId: json['group_id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  brand: json['brand'] as String?,
  attributes: WardrobeItemAttributes.fromJson(
    json['attributes'] as Map<String, dynamic>,
  ),
  longTail:
      json['long_tail'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  purchase: json['purchase'] == null
      ? null
      : WardrobeItemPurchase.fromJson(json['purchase'] as Map<String, dynamic>),
  createdAt: _nullableDateTimeFromJson(json['created_at']),
  updatedAt: _nullableDateTimeFromJson(json['updated_at']),
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$WardrobeItemToJson(_WardrobeItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'group_id': instance.groupId,
      'name': instance.name,
      'description': instance.description,
      'brand': instance.brand,
      'attributes': instance.attributes.toJson(),
      'long_tail': instance.longTail,
      'purchase': instance.purchase?.toJson(),
      'created_at': _nullableDateTimeToJson(instance.createdAt),
      'updated_at': _nullableDateTimeToJson(instance.updatedAt),
      'version': instance.version,
    };

_WardrobeItemWriteRequest _$WardrobeItemWriteRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeItemWriteRequest(
  name: json['name'] as String,
  description: json['description'] as String?,
  wardrobeType: json['wardrobe_type'] as String,
  attributes: json['attributes'] == null
      ? null
      : WardrobeItemAttributesInput.fromJson(
          json['attributes'] as Map<String, dynamic>,
        ),
  longTail: json['long_tail'] as Map<String, dynamic>?,
  purchase: json['purchase'] == null
      ? null
      : WardrobeItemPurchaseInput.fromJson(
          json['purchase'] as Map<String, dynamic>,
        ),
  clearPurchase: json['clear_purchase'] as bool?,
);

Map<String, dynamic> _$WardrobeItemWriteRequestToJson(
  _WardrobeItemWriteRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'wardrobe_type': instance.wardrobeType,
  'attributes': instance.attributes?.toJson(),
  'long_tail': instance.longTail,
  'purchase': instance.purchase?.toJson(),
  'clear_purchase': ?instance.clearPurchase,
};

_WardrobePhoto _$WardrobePhotoFromJson(Map<String, dynamic> json) =>
    _WardrobePhoto(
      id: json['id'] as String,
      attachmentId: json['attachment_id'] as String,
      photoType: json['photo_type'] as String,
      aiShareable: json['ai_shareable'] as bool? ?? false,
      private: json['private'] as bool? ?? false,
      exportable: json['exportable'] as bool? ?? true,
      isCover: json['is_cover'] as bool? ?? false,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
      hasCutout: json['has_cutout'] as bool? ?? false,
      cutoutDiscarded: json['cutout_discarded'] as bool? ?? false,
    );

Map<String, dynamic> _$WardrobePhotoToJson(_WardrobePhoto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'attachment_id': instance.attachmentId,
      'photo_type': instance.photoType,
      'ai_shareable': instance.aiShareable,
      'private': instance.private,
      'exportable': instance.exportable,
      'is_cover': instance.isCover,
      'sort_order': instance.sortOrder,
      'has_cutout': instance.hasCutout,
      'cutout_discarded': instance.cutoutDiscarded,
    };

_WardrobePhotosResponse _$WardrobePhotosResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobePhotosResponse(
  photos:
      (json['photos'] as List<dynamic>?)
          ?.map((e) => WardrobePhoto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobePhoto>[],
);

Map<String, dynamic> _$WardrobePhotosResponseToJson(
  _WardrobePhotosResponse instance,
) => <String, dynamic>{
  'photos': instance.photos.map((e) => e.toJson()).toList(),
};

_WardrobePhotoPatchRequest _$WardrobePhotoPatchRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobePhotoPatchRequest(
  cover: json['cover'] as bool?,
  photoType: json['photo_type'] as String?,
  private: json['private'] as bool?,
  exportable: json['exportable'] as bool?,
  aiShareable: json['ai_shareable'] as bool?,
);

Map<String, dynamic> _$WardrobePhotoPatchRequestToJson(
  _WardrobePhotoPatchRequest instance,
) => <String, dynamic>{
  'cover': instance.cover,
  'photo_type': instance.photoType,
  'private': instance.private,
  'exportable': instance.exportable,
  'ai_shareable': instance.aiShareable,
};

_WardrobeLocationCurrent _$WardrobeLocationCurrentFromJson(
  Map<String, dynamic> json,
) => _WardrobeLocationCurrent(
  wardrobeProfileId: json['wardrobe_profile_id'] as String,
  placed: json['placed'] as bool? ?? true,
  locationId: json['location_id'] as String?,
  pseudoLocation: json['pseudo_location'] as String?,
  note: json['note'] as String?,
  movedAt: _nullableDateTimeFromJson(json['moved_at']),
);

Map<String, dynamic> _$WardrobeLocationCurrentToJson(
  _WardrobeLocationCurrent instance,
) => <String, dynamic>{
  'wardrobe_profile_id': instance.wardrobeProfileId,
  'placed': instance.placed,
  'location_id': instance.locationId,
  'pseudo_location': instance.pseudoLocation,
  'note': instance.note,
  'moved_at': _nullableDateTimeToJson(instance.movedAt),
};

_WardrobeMoveRequest _$WardrobeMoveRequestFromJson(Map<String, dynamic> json) =>
    _WardrobeMoveRequest(
      locationId: json['location_id'] as String?,
      pseudoLocation: json['pseudo_location'] as String,
      note: json['note'] as String?,
    );

Map<String, dynamic> _$WardrobeMoveRequestToJson(
  _WardrobeMoveRequest instance,
) => <String, dynamic>{
  'location_id': instance.locationId,
  'pseudo_location': instance.pseudoLocation,
  'note': instance.note,
};

_WardrobeUnknownLocationItem _$WardrobeUnknownLocationItemFromJson(
  Map<String, dynamic> json,
) => _WardrobeUnknownLocationItem(
  itemId: json['item_id'] as String,
  profileId: json['profile_id'] as String?,
  name: json['name'] as String,
  wardrobeType: json['wardrobe_type'] as String?,
);

Map<String, dynamic> _$WardrobeUnknownLocationItemToJson(
  _WardrobeUnknownLocationItem instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'profile_id': instance.profileId,
  'name': instance.name,
  'wardrobe_type': instance.wardrobeType,
};

_WardrobeUnknownLocationsResponse _$WardrobeUnknownLocationsResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeUnknownLocationsResponse(
  items:
      (json['items'] as List<dynamic>?)
          ?.map(
            (e) =>
                WardrobeUnknownLocationItem.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <WardrobeUnknownLocationItem>[],
  itemIds:
      (json['item_ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  profileIds:
      (json['profile_ids'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$WardrobeUnknownLocationsResponseToJson(
  _WardrobeUnknownLocationsResponse instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'item_ids': instance.itemIds,
  'profile_ids': instance.profileIds,
};

_WardrobeBulkRequest _$WardrobeBulkRequestFromJson(Map<String, dynamic> json) =>
    _WardrobeBulkRequest(
      op: json['op'] as String,
      itemIds: (json['item_ids'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      args: json['args'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$WardrobeBulkRequestToJson(
  _WardrobeBulkRequest instance,
) => <String, dynamic>{
  'op': instance.op,
  'item_ids': instance.itemIds,
  'args': instance.args,
};

_WardrobeBulkIssue _$WardrobeBulkIssueFromJson(Map<String, dynamic> json) =>
    _WardrobeBulkIssue(
      itemId: json['item_id'] as String,
      reason: json['reason'] as String,
    );

Map<String, dynamic> _$WardrobeBulkIssueToJson(_WardrobeBulkIssue instance) =>
    <String, dynamic>{'item_id': instance.itemId, 'reason': instance.reason};

_WardrobeBulkResult _$WardrobeBulkResultFromJson(
  Map<String, dynamic> json,
) => _WardrobeBulkResult(
  applied:
      (json['applied'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  skipped:
      (json['skipped'] as List<dynamic>?)
          ?.map((e) => WardrobeBulkIssue.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeBulkIssue>[],
  errors:
      (json['errors'] as List<dynamic>?)
          ?.map((e) => WardrobeBulkIssue.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeBulkIssue>[],
  undoId: json['undo_id'] as String?,
  undoExpiresAt: _nullableDateTimeFromJson(json['undo_expires_at']),
);

Map<String, dynamic> _$WardrobeBulkResultToJson(_WardrobeBulkResult instance) =>
    <String, dynamic>{
      'applied': instance.applied,
      'skipped': instance.skipped.map((e) => e.toJson()).toList(),
      'errors': instance.errors.map((e) => e.toJson()).toList(),
      'undo_id': instance.undoId,
      'undo_expires_at': _nullableDateTimeToJson(instance.undoExpiresAt),
    };

_WardrobeSearchFilterValue _$WardrobeSearchFilterValueFromJson(
  Map<String, dynamic> json,
) => _WardrobeSearchFilterValue(
  op: json['op'] as String,
  value: json['value'],
  values: json['values'] as List<dynamic>?,
);

Map<String, dynamic> _$WardrobeSearchFilterValueToJson(
  _WardrobeSearchFilterValue instance,
) => <String, dynamic>{
  'op': instance.op,
  'value': instance.value,
  'values': instance.values,
};

_WardrobeSearchSort _$WardrobeSearchSortFromJson(Map<String, dynamic> json) =>
    _WardrobeSearchSort(
      field: json['field'] as String?,
      direction: json['direction'] as String?,
    );

Map<String, dynamic> _$WardrobeSearchSortToJson(_WardrobeSearchSort instance) =>
    <String, dynamic>{'field': instance.field, 'direction': instance.direction};

_WardrobeSearchRequest _$WardrobeSearchRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeSearchRequest(
  query: json['query'] as String?,
  filters: (json['filters'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(
      k,
      WardrobeSearchFilterValue.fromJson(e as Map<String, dynamic>),
    ),
  ),
  sort: json['sort'] == null
      ? null
      : WardrobeSearchSort.fromJson(json['sort'] as Map<String, dynamic>),
  limit: (json['limit'] as num?)?.toInt(),
  cursor: json['cursor'] as String?,
);

Map<String, dynamic> _$WardrobeSearchRequestToJson(
  _WardrobeSearchRequest instance,
) => <String, dynamic>{
  'query': instance.query,
  'filters': instance.filters?.map((k, e) => MapEntry(k, e.toJson())),
  'sort': instance.sort?.toJson(),
  'limit': instance.limit,
  'cursor': instance.cursor,
};

_WardrobeSearchHit _$WardrobeSearchHitFromJson(Map<String, dynamic> json) =>
    _WardrobeSearchHit(
      itemId: json['item_id'] as String,
      name: json['name'] as String,
      wardrobeType: json['wardrobe_type'] as String?,
      category: json['category'] as String?,
      primaryColor: json['primary_color'] as String?,
      score: (json['score'] as num?)?.toDouble() ?? 0,
      highlight: json['highlight'] as String?,
    );

Map<String, dynamic> _$WardrobeSearchHitToJson(_WardrobeSearchHit instance) =>
    <String, dynamic>{
      'item_id': instance.itemId,
      'name': instance.name,
      'wardrobe_type': instance.wardrobeType,
      'category': instance.category,
      'primary_color': instance.primaryColor,
      'score': instance.score,
      'highlight': instance.highlight,
    };

_WardrobeSearchResponse _$WardrobeSearchResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeSearchResponse(
  hits:
      (json['hits'] as List<dynamic>?)
          ?.map((e) => WardrobeSearchHit.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeSearchHit>[],
  nextCursor: json['next_cursor'] as String?,
);

Map<String, dynamic> _$WardrobeSearchResponseToJson(
  _WardrobeSearchResponse instance,
) => <String, dynamic>{
  'hits': instance.hits.map((e) => e.toJson()).toList(),
  'next_cursor': instance.nextCursor,
};

_WardrobeSavedView _$WardrobeSavedViewFromJson(Map<String, dynamic> json) =>
    _WardrobeSavedView(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      groupId: json['group_id'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String?,
      position: (json['position'] as num?)?.toInt() ?? 0,
      pinned: json['pinned'] as bool? ?? false,
      filterSpec:
          json['filter_spec'] as Map<String, dynamic>? ??
          const <String, dynamic>{},
      isBuiltin: json['is_builtin'] as bool? ?? false,
    );

Map<String, dynamic> _$WardrobeSavedViewToJson(_WardrobeSavedView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'group_id': instance.groupId,
      'name': instance.name,
      'icon': instance.icon,
      'position': instance.position,
      'pinned': instance.pinned,
      'filter_spec': instance.filterSpec,
      'is_builtin': instance.isBuiltin,
    };

_WardrobeSavedViewCreateRequest _$WardrobeSavedViewCreateRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeSavedViewCreateRequest(
  name: json['name'] as String,
  icon: json['icon'] as String?,
  pinned: json['pinned'] as bool?,
  filterSpec: json['filter_spec'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$WardrobeSavedViewCreateRequestToJson(
  _WardrobeSavedViewCreateRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'icon': instance.icon,
  'pinned': instance.pinned,
  'filter_spec': instance.filterSpec,
};

_WardrobeSavedViewUpdateRequest _$WardrobeSavedViewUpdateRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeSavedViewUpdateRequest(
  name: json['name'] as String?,
  icon: json['icon'] as String?,
  pinned: json['pinned'] as bool?,
  filterSpec: json['filter_spec'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$WardrobeSavedViewUpdateRequestToJson(
  _WardrobeSavedViewUpdateRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'icon': instance.icon,
  'pinned': instance.pinned,
  'filter_spec': instance.filterSpec,
};

_WardrobeSavedViewReorderRequest _$WardrobeSavedViewReorderRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeSavedViewReorderRequest(
  ids:
      (json['ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$WardrobeSavedViewReorderRequestToJson(
  _WardrobeSavedViewReorderRequest instance,
) => <String, dynamic>{'ids': instance.ids};

_WardrobeSavedViewPinRequest _$WardrobeSavedViewPinRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeSavedViewPinRequest(pinned: json['pinned'] as bool);

Map<String, dynamic> _$WardrobeSavedViewPinRequestToJson(
  _WardrobeSavedViewPinRequest instance,
) => <String, dynamic>{'pinned': instance.pinned};

_WardrobeStatusEvent _$WardrobeStatusEventFromJson(Map<String, dynamic> json) =>
    _WardrobeStatusEvent(
      id: json['id'] as String,
      groupId: json['group_id'] as String,
      itemId: json['item_id'] as String,
      wardrobeProfileId: json['wardrobe_profile_id'] as String,
      status: json['status'] as String,
      previousStatus: json['previous_status'] as String?,
      source: json['source'] as String,
      reason: json['reason'] as String?,
      actorId: json['actor_id'] as String?,
      transitionedAt: _dateTimeFromJson(json['transitioned_at']),
    );

Map<String, dynamic> _$WardrobeStatusEventToJson(
  _WardrobeStatusEvent instance,
) => <String, dynamic>{
  'id': instance.id,
  'group_id': instance.groupId,
  'item_id': instance.itemId,
  'wardrobe_profile_id': instance.wardrobeProfileId,
  'status': instance.status,
  'previous_status': instance.previousStatus,
  'source': instance.source,
  'reason': instance.reason,
  'actor_id': instance.actorId,
  'transitioned_at': _dateTimeToJson(instance.transitionedAt),
};

_WardrobeTimeline _$WardrobeTimelineFromJson(Map<String, dynamic> json) =>
    _WardrobeTimeline(
      events:
          (json['events'] as List<dynamic>?)
              ?.map(
                (e) => WardrobeStatusEvent.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <WardrobeStatusEvent>[],
      currentStatus: json['current_status'] as String,
      validNextStatuses:
          (json['valid_next_statuses'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$WardrobeTimelineToJson(_WardrobeTimeline instance) =>
    <String, dynamic>{
      'events': instance.events.map((e) => e.toJson()).toList(),
      'current_status': instance.currentStatus,
      'valid_next_statuses': instance.validNextStatuses,
    };

_WardrobeStatusChangeRequest _$WardrobeStatusChangeRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeStatusChangeRequest(
  newStatus: json['new_status'] as String,
  reason: json['reason'] as String?,
);

Map<String, dynamic> _$WardrobeStatusChangeRequestToJson(
  _WardrobeStatusChangeRequest instance,
) => <String, dynamic>{
  'new_status': instance.newStatus,
  'reason': instance.reason,
};

_WardrobeStatusChangeResponse _$WardrobeStatusChangeResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeStatusChangeResponse(
  event: WardrobeStatusEvent.fromJson(json['event'] as Map<String, dynamic>),
  previousStatus: json['previous_status'] as String?,
  timeline: WardrobeTimeline.fromJson(json['timeline'] as Map<String, dynamic>),
);

Map<String, dynamic> _$WardrobeStatusChangeResponseToJson(
  _WardrobeStatusChangeResponse instance,
) => <String, dynamic>{
  'event': instance.event.toJson(),
  'previous_status': instance.previousStatus,
  'timeline': instance.timeline.toJson(),
};

_WardrobeWearItemRef _$WardrobeWearItemRefFromJson(Map<String, dynamic> json) =>
    _WardrobeWearItemRef(
      itemId: json['item_id'] as String,
      itemName: json['item_name'] as String?,
      itemType: json['item_type'] as String?,
    );

Map<String, dynamic> _$WardrobeWearItemRefToJson(
  _WardrobeWearItemRef instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'item_name': instance.itemName,
  'item_type': instance.itemType,
};

_WardrobeWearEvent _$WardrobeWearEventFromJson(Map<String, dynamic> json) =>
    _WardrobeWearEvent(
      id: json['id'] as String,
      wardrobeProfileId: json['wardrobe_profile_id'] as String,
      wornOn: _dateTimeFromJson(json['worn_on']),
      occasion: json['occasion'] as String?,
      location: json['location'] as String?,
      weather: json['weather'] as String?,
      rating: (json['rating'] as num?)?.toInt(),
      notes: json['notes'] as String?,
      laundryRequired: json['laundry_required'] as bool?,
      kind: json['kind'] as String,
      items:
          (json['items'] as List<dynamic>?)
              ?.map(
                (e) => WardrobeWearItemRef.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <WardrobeWearItemRef>[],
    );

Map<String, dynamic> _$WardrobeWearEventToJson(_WardrobeWearEvent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'wardrobe_profile_id': instance.wardrobeProfileId,
      'worn_on': _dateTimeToJson(instance.wornOn),
      'occasion': instance.occasion,
      'location': instance.location,
      'weather': instance.weather,
      'rating': instance.rating,
      'notes': instance.notes,
      'laundry_required': instance.laundryRequired,
      'kind': instance.kind,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

_WardrobeWearRequest _$WardrobeWearRequestFromJson(Map<String, dynamic> json) =>
    _WardrobeWearRequest(
      wornOn: _nullableDateTimeFromJson(json['worn_on']),
      occasion: json['occasion'] as String?,
      location: json['location'] as String?,
      weather: json['weather'] as String?,
      notes: json['notes'] as String?,
      rating: (json['rating'] as num?)?.toInt(),
      laundryRequired: json['laundry_required'] as bool?,
    );

Map<String, dynamic> _$WardrobeWearRequestToJson(
  _WardrobeWearRequest instance,
) => <String, dynamic>{
  'worn_on': _nullableDateTimeToJson(instance.wornOn),
  'occasion': instance.occasion,
  'location': instance.location,
  'weather': instance.weather,
  'notes': instance.notes,
  'rating': instance.rating,
  'laundry_required': instance.laundryRequired,
};

_WardrobeTodayCountResponse _$WardrobeTodayCountResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeTodayCountResponse(count: (json['count'] as num).toInt());

Map<String, dynamic> _$WardrobeTodayCountResponseToJson(
  _WardrobeTodayCountResponse instance,
) => <String, dynamic>{'count': instance.count};

_WardrobeTodayItem _$WardrobeTodayItemFromJson(Map<String, dynamic> json) =>
    _WardrobeTodayItem(
      profileId: json['profile_id'] as String,
      itemId: json['item_id'] as String,
      name: json['name'] as String,
      timesWorn: (json['times_worn'] as num?)?.toInt() ?? 0,
      lastWorn: _nullableDateTimeFromJson(json['last_worn']),
      wornTodayCount: (json['worn_today_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$WardrobeTodayItemToJson(_WardrobeTodayItem instance) =>
    <String, dynamic>{
      'profile_id': instance.profileId,
      'item_id': instance.itemId,
      'name': instance.name,
      'times_worn': instance.timesWorn,
      'last_worn': _nullableDateTimeToJson(instance.lastWorn),
      'worn_today_count': instance.wornTodayCount,
    };

_WardrobeTodayResponse _$WardrobeTodayResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeTodayResponse(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => WardrobeTodayItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeTodayItem>[],
  itemsTotal: (json['items_total'] as num?)?.toInt(),
  wornToday: (json['worn_today'] as num?)?.toInt(),
);

Map<String, dynamic> _$WardrobeTodayResponseToJson(
  _WardrobeTodayResponse instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'items_total': instance.itemsTotal,
  'worn_today': instance.wornToday,
};

_WardrobeProfileStats _$WardrobeProfileStatsFromJson(
  Map<String, dynamic> json,
) => _WardrobeProfileStats(
  profileId: json['profile_id'] as String,
  timesWorn: (json['times_worn'] as num?)?.toInt() ?? 0,
  lastWorn: _nullableDateTimeFromJson(json['last_worn']),
  costPerWearMinor: (json['cost_per_wear_minor'] as num?)?.toInt(),
);

Map<String, dynamic> _$WardrobeProfileStatsToJson(
  _WardrobeProfileStats instance,
) => <String, dynamic>{
  'profile_id': instance.profileId,
  'times_worn': instance.timesWorn,
  'last_worn': _nullableDateTimeToJson(instance.lastWorn),
  'cost_per_wear_minor': instance.costPerWearMinor,
};

_WardrobeRebuildStatsResponse _$WardrobeRebuildStatsResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeRebuildStatsResponse(
  stats:
      (json['stats'] as List<dynamic>?)
          ?.map((e) => WardrobeProfileStats.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeProfileStats>[],
);

Map<String, dynamic> _$WardrobeRebuildStatsResponseToJson(
  _WardrobeRebuildStatsResponse instance,
) => <String, dynamic>{'stats': instance.stats.map((e) => e.toJson()).toList()};

_WardrobeCoverage _$WardrobeCoverageFromJson(Map<String, dynamic> json) =>
    _WardrobeCoverage(
      wornAtLeastOnce: (json['worn_at_least_once'] as num?)?.toInt() ?? 0,
      neverWorn: (json['never_worn'] as num?)?.toInt() ?? 0,
      daysSinceFirstLog: (json['days_since_first_log'] as num?)?.toInt() ?? 0,
      wearsLast30Days: (json['wears_last_30_days'] as num?)?.toInt() ?? 0,
      gapsInLast90: (json['gaps_in_last_90'] as num?)?.toInt() ?? 0,
      stale: json['stale'] as bool? ?? false,
      loggedFraction: (json['logged_fraction'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$WardrobeCoverageToJson(_WardrobeCoverage instance) =>
    <String, dynamic>{
      'worn_at_least_once': instance.wornAtLeastOnce,
      'never_worn': instance.neverWorn,
      'days_since_first_log': instance.daysSinceFirstLog,
      'wears_last_30_days': instance.wearsLast30Days,
      'gaps_in_last_90': instance.gapsInLast90,
      'stale': instance.stale,
      'logged_fraction': instance.loggedFraction,
    };

_WardrobeCostPerWearHeadline _$WardrobeCostPerWearHeadlineFromJson(
  Map<String, dynamic> json,
) => _WardrobeCostPerWearHeadline(
  avgCostPerWearMinor: (json['avg_cost_per_wear_minor'] as num?)?.toInt(),
  totalItems: (json['total_items'] as num?)?.toInt() ?? 0,
  totalWears: (json['total_wears'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$WardrobeCostPerWearHeadlineToJson(
  _WardrobeCostPerWearHeadline instance,
) => <String, dynamic>{
  'avg_cost_per_wear_minor': instance.avgCostPerWearMinor,
  'total_items': instance.totalItems,
  'total_wears': instance.totalWears,
};

_WardrobeCostPerWearRow _$WardrobeCostPerWearRowFromJson(
  Map<String, dynamic> json,
) => _WardrobeCostPerWearRow(
  profileId: json['profile_id'] as String,
  itemId: json['item_id'] as String,
  name: json['name'] as String,
  priceMinor: (json['price_minor'] as num?)?.toInt(),
  currency: json['currency'] as String?,
  timesWorn: (json['times_worn'] as num?)?.toInt() ?? 0,
  lastWorn: _nullableDateTimeFromJson(json['last_worn']),
  costPerWearMinor: (json['cost_per_wear_minor'] as num?)?.toInt(),
);

Map<String, dynamic> _$WardrobeCostPerWearRowToJson(
  _WardrobeCostPerWearRow instance,
) => <String, dynamic>{
  'profile_id': instance.profileId,
  'item_id': instance.itemId,
  'name': instance.name,
  'price_minor': instance.priceMinor,
  'currency': instance.currency,
  'times_worn': instance.timesWorn,
  'last_worn': _nullableDateTimeToJson(instance.lastWorn),
  'cost_per_wear_minor': instance.costPerWearMinor,
};

_WardrobeCostPerWearDashboard _$WardrobeCostPerWearDashboardFromJson(
  Map<String, dynamic> json,
) => _WardrobeCostPerWearDashboard(
  headline: WardrobeCostPerWearHeadline.fromJson(
    json['headline'] as Map<String, dynamic>,
  ),
  rows:
      (json['rows'] as List<dynamic>?)
          ?.map(
            (e) => WardrobeCostPerWearRow.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <WardrobeCostPerWearRow>[],
  coverage: WardrobeCoverage.fromJson(json['coverage'] as Map<String, dynamic>),
);

Map<String, dynamic> _$WardrobeCostPerWearDashboardToJson(
  _WardrobeCostPerWearDashboard instance,
) => <String, dynamic>{
  'headline': instance.headline.toJson(),
  'rows': instance.rows.map((e) => e.toJson()).toList(),
  'coverage': instance.coverage.toJson(),
};

_WardrobeStyleProfileUnusedItem _$WardrobeStyleProfileUnusedItemFromJson(
  Map<String, dynamic> json,
) => _WardrobeStyleProfileUnusedItem(
  itemId: json['item_id'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$WardrobeStyleProfileUnusedItemToJson(
  _WardrobeStyleProfileUnusedItem instance,
) => <String, dynamic>{'item_id': instance.itemId, 'name': instance.name};

_WardrobeStyleProfileDisplay _$WardrobeStyleProfileDisplayFromJson(
  Map<String, dynamic> json,
) => _WardrobeStyleProfileDisplay(
  totalItems: (json['total_items'] as num?)?.toInt() ?? 0,
  unused30d:
      (json['unused_30d'] as List<dynamic>?)
          ?.map(
            (e) => WardrobeStyleProfileUnusedItem.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      const <WardrobeStyleProfileUnusedItem>[],
  unused90d:
      (json['unused_90d'] as List<dynamic>?)
          ?.map(
            (e) => WardrobeStyleProfileUnusedItem.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      const <WardrobeStyleProfileUnusedItem>[],
);

Map<String, dynamic> _$WardrobeStyleProfileDisplayToJson(
  _WardrobeStyleProfileDisplay instance,
) => <String, dynamic>{
  'total_items': instance.totalItems,
  'unused_30d': instance.unused30d.map((e) => e.toJson()).toList(),
  'unused_90d': instance.unused90d.map((e) => e.toJson()).toList(),
};

_WardrobeStyleProfileResponse _$WardrobeStyleProfileResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeStyleProfileResponse(
  profile:
      json['profile'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  schemaVersion: json['schema_version'] as String?,
  empty: json['empty'] as bool? ?? false,
  display: json['display'] == null
      ? null
      : WardrobeStyleProfileDisplay.fromJson(
          json['display'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$WardrobeStyleProfileResponseToJson(
  _WardrobeStyleProfileResponse instance,
) => <String, dynamic>{
  'profile': instance.profile,
  'schema_version': instance.schemaVersion,
  'empty': instance.empty,
  'display': instance.display?.toJson(),
};
