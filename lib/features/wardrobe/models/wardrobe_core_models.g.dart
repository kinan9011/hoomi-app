// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wardrobe_core_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WardrobeItemAttributesImpl _$$WardrobeItemAttributesImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeItemAttributesImpl(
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

Map<String, dynamic> _$$WardrobeItemAttributesImplToJson(
  _$WardrobeItemAttributesImpl instance,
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

_$WardrobeItemAttributesInputImpl _$$WardrobeItemAttributesInputImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeItemAttributesInputImpl(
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

Map<String, dynamic> _$$WardrobeItemAttributesInputImplToJson(
  _$WardrobeItemAttributesInputImpl instance,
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

_$WardrobeItemPurchaseImpl _$$WardrobeItemPurchaseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeItemPurchaseImpl(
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

Map<String, dynamic> _$$WardrobeItemPurchaseImplToJson(
  _$WardrobeItemPurchaseImpl instance,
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

_$WardrobeItemPurchaseInputImpl _$$WardrobeItemPurchaseInputImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeItemPurchaseInputImpl(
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

Map<String, dynamic> _$$WardrobeItemPurchaseInputImplToJson(
  _$WardrobeItemPurchaseInputImpl instance,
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

_$WardrobeItemImpl _$$WardrobeItemImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeItemImpl(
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

Map<String, dynamic> _$$WardrobeItemImplToJson(_$WardrobeItemImpl instance) =>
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

_$WardrobeItemWriteRequestImpl _$$WardrobeItemWriteRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeItemWriteRequestImpl(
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

Map<String, dynamic> _$$WardrobeItemWriteRequestImplToJson(
  _$WardrobeItemWriteRequestImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'wardrobe_type': instance.wardrobeType,
  'attributes': instance.attributes?.toJson(),
  'long_tail': instance.longTail,
  'purchase': instance.purchase?.toJson(),
  if (instance.clearPurchase case final value?) 'clear_purchase': value,
};

_$WardrobePhotoImpl _$$WardrobePhotoImplFromJson(Map<String, dynamic> json) =>
    _$WardrobePhotoImpl(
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

Map<String, dynamic> _$$WardrobePhotoImplToJson(_$WardrobePhotoImpl instance) =>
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

_$WardrobePhotosResponseImpl _$$WardrobePhotosResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobePhotosResponseImpl(
  photos:
      (json['photos'] as List<dynamic>?)
          ?.map((e) => WardrobePhoto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobePhoto>[],
);

Map<String, dynamic> _$$WardrobePhotosResponseImplToJson(
  _$WardrobePhotosResponseImpl instance,
) => <String, dynamic>{
  'photos': instance.photos.map((e) => e.toJson()).toList(),
};

_$WardrobePhotoPatchRequestImpl _$$WardrobePhotoPatchRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobePhotoPatchRequestImpl(
  cover: json['cover'] as bool?,
  photoType: json['photo_type'] as String?,
  private: json['private'] as bool?,
  exportable: json['exportable'] as bool?,
  aiShareable: json['ai_shareable'] as bool?,
);

Map<String, dynamic> _$$WardrobePhotoPatchRequestImplToJson(
  _$WardrobePhotoPatchRequestImpl instance,
) => <String, dynamic>{
  'cover': instance.cover,
  'photo_type': instance.photoType,
  'private': instance.private,
  'exportable': instance.exportable,
  'ai_shareable': instance.aiShareable,
};

_$WardrobeLocationCurrentImpl _$$WardrobeLocationCurrentImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeLocationCurrentImpl(
  wardrobeProfileId: json['wardrobe_profile_id'] as String,
  placed: json['placed'] as bool? ?? true,
  locationId: json['location_id'] as String?,
  pseudoLocation: json['pseudo_location'] as String?,
  note: json['note'] as String?,
  movedAt: _nullableDateTimeFromJson(json['moved_at']),
);

Map<String, dynamic> _$$WardrobeLocationCurrentImplToJson(
  _$WardrobeLocationCurrentImpl instance,
) => <String, dynamic>{
  'wardrobe_profile_id': instance.wardrobeProfileId,
  'placed': instance.placed,
  'location_id': instance.locationId,
  'pseudo_location': instance.pseudoLocation,
  'note': instance.note,
  'moved_at': _nullableDateTimeToJson(instance.movedAt),
};

_$WardrobeMoveRequestImpl _$$WardrobeMoveRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeMoveRequestImpl(
  locationId: json['location_id'] as String?,
  pseudoLocation: json['pseudo_location'] as String,
  note: json['note'] as String?,
);

Map<String, dynamic> _$$WardrobeMoveRequestImplToJson(
  _$WardrobeMoveRequestImpl instance,
) => <String, dynamic>{
  'location_id': instance.locationId,
  'pseudo_location': instance.pseudoLocation,
  'note': instance.note,
};

_$WardrobeUnknownLocationItemImpl _$$WardrobeUnknownLocationItemImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeUnknownLocationItemImpl(
  itemId: json['item_id'] as String,
  profileId: json['profile_id'] as String?,
  name: json['name'] as String,
  wardrobeType: json['wardrobe_type'] as String?,
);

Map<String, dynamic> _$$WardrobeUnknownLocationItemImplToJson(
  _$WardrobeUnknownLocationItemImpl instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'profile_id': instance.profileId,
  'name': instance.name,
  'wardrobe_type': instance.wardrobeType,
};

_$WardrobeUnknownLocationsResponseImpl
_$$WardrobeUnknownLocationsResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeUnknownLocationsResponseImpl(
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

Map<String, dynamic> _$$WardrobeUnknownLocationsResponseImplToJson(
  _$WardrobeUnknownLocationsResponseImpl instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'item_ids': instance.itemIds,
  'profile_ids': instance.profileIds,
};

_$WardrobeBulkRequestImpl _$$WardrobeBulkRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeBulkRequestImpl(
  op: json['op'] as String,
  itemIds: (json['item_ids'] as List<dynamic>).map((e) => e as String).toList(),
  args: json['args'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$$WardrobeBulkRequestImplToJson(
  _$WardrobeBulkRequestImpl instance,
) => <String, dynamic>{
  'op': instance.op,
  'item_ids': instance.itemIds,
  'args': instance.args,
};

_$WardrobeBulkIssueImpl _$$WardrobeBulkIssueImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeBulkIssueImpl(
  itemId: json['item_id'] as String,
  reason: json['reason'] as String,
);

Map<String, dynamic> _$$WardrobeBulkIssueImplToJson(
  _$WardrobeBulkIssueImpl instance,
) => <String, dynamic>{'item_id': instance.itemId, 'reason': instance.reason};

_$WardrobeBulkResultImpl _$$WardrobeBulkResultImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeBulkResultImpl(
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

Map<String, dynamic> _$$WardrobeBulkResultImplToJson(
  _$WardrobeBulkResultImpl instance,
) => <String, dynamic>{
  'applied': instance.applied,
  'skipped': instance.skipped.map((e) => e.toJson()).toList(),
  'errors': instance.errors.map((e) => e.toJson()).toList(),
  'undo_id': instance.undoId,
  'undo_expires_at': _nullableDateTimeToJson(instance.undoExpiresAt),
};

_$WardrobeSearchFilterValueImpl _$$WardrobeSearchFilterValueImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeSearchFilterValueImpl(
  op: json['op'] as String,
  value: json['value'],
  values: json['values'] as List<dynamic>?,
);

Map<String, dynamic> _$$WardrobeSearchFilterValueImplToJson(
  _$WardrobeSearchFilterValueImpl instance,
) => <String, dynamic>{
  'op': instance.op,
  'value': instance.value,
  'values': instance.values,
};

_$WardrobeSearchSortImpl _$$WardrobeSearchSortImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeSearchSortImpl(
  field: json['field'] as String?,
  direction: json['direction'] as String?,
);

Map<String, dynamic> _$$WardrobeSearchSortImplToJson(
  _$WardrobeSearchSortImpl instance,
) => <String, dynamic>{
  'field': instance.field,
  'direction': instance.direction,
};

_$WardrobeSearchRequestImpl _$$WardrobeSearchRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeSearchRequestImpl(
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

Map<String, dynamic> _$$WardrobeSearchRequestImplToJson(
  _$WardrobeSearchRequestImpl instance,
) => <String, dynamic>{
  'query': instance.query,
  'filters': instance.filters?.map((k, e) => MapEntry(k, e.toJson())),
  'sort': instance.sort?.toJson(),
  'limit': instance.limit,
  'cursor': instance.cursor,
};

_$WardrobeSearchHitImpl _$$WardrobeSearchHitImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeSearchHitImpl(
  itemId: json['item_id'] as String,
  name: json['name'] as String,
  wardrobeType: json['wardrobe_type'] as String?,
  category: json['category'] as String?,
  primaryColor: json['primary_color'] as String?,
  score: (json['score'] as num?)?.toDouble() ?? 0,
  highlight: json['highlight'] as String?,
);

Map<String, dynamic> _$$WardrobeSearchHitImplToJson(
  _$WardrobeSearchHitImpl instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'name': instance.name,
  'wardrobe_type': instance.wardrobeType,
  'category': instance.category,
  'primary_color': instance.primaryColor,
  'score': instance.score,
  'highlight': instance.highlight,
};

_$WardrobeSearchResponseImpl _$$WardrobeSearchResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeSearchResponseImpl(
  hits:
      (json['hits'] as List<dynamic>?)
          ?.map((e) => WardrobeSearchHit.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeSearchHit>[],
  nextCursor: json['next_cursor'] as String?,
);

Map<String, dynamic> _$$WardrobeSearchResponseImplToJson(
  _$WardrobeSearchResponseImpl instance,
) => <String, dynamic>{
  'hits': instance.hits.map((e) => e.toJson()).toList(),
  'next_cursor': instance.nextCursor,
};

_$WardrobeSavedViewImpl _$$WardrobeSavedViewImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeSavedViewImpl(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  groupId: json['group_id'] as String,
  name: json['name'] as String,
  icon: json['icon'] as String?,
  position: (json['position'] as num?)?.toInt() ?? 0,
  pinned: json['pinned'] as bool? ?? false,
  filterSpec:
      json['filter_spec'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  isBuiltin: json['is_builtin'] as bool? ?? false,
);

Map<String, dynamic> _$$WardrobeSavedViewImplToJson(
  _$WardrobeSavedViewImpl instance,
) => <String, dynamic>{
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

_$WardrobeSavedViewCreateRequestImpl
_$$WardrobeSavedViewCreateRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeSavedViewCreateRequestImpl(
      name: json['name'] as String,
      icon: json['icon'] as String?,
      pinned: json['pinned'] as bool?,
      filterSpec: json['filter_spec'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$WardrobeSavedViewCreateRequestImplToJson(
  _$WardrobeSavedViewCreateRequestImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'icon': instance.icon,
  'pinned': instance.pinned,
  'filter_spec': instance.filterSpec,
};

_$WardrobeSavedViewUpdateRequestImpl
_$$WardrobeSavedViewUpdateRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeSavedViewUpdateRequestImpl(
      name: json['name'] as String?,
      icon: json['icon'] as String?,
      pinned: json['pinned'] as bool?,
      filterSpec: json['filter_spec'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$WardrobeSavedViewUpdateRequestImplToJson(
  _$WardrobeSavedViewUpdateRequestImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'icon': instance.icon,
  'pinned': instance.pinned,
  'filter_spec': instance.filterSpec,
};

_$WardrobeSavedViewReorderRequestImpl
_$$WardrobeSavedViewReorderRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeSavedViewReorderRequestImpl(
      ids:
          (json['ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
    );

Map<String, dynamic> _$$WardrobeSavedViewReorderRequestImplToJson(
  _$WardrobeSavedViewReorderRequestImpl instance,
) => <String, dynamic>{'ids': instance.ids};

_$WardrobeSavedViewPinRequestImpl _$$WardrobeSavedViewPinRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeSavedViewPinRequestImpl(pinned: json['pinned'] as bool);

Map<String, dynamic> _$$WardrobeSavedViewPinRequestImplToJson(
  _$WardrobeSavedViewPinRequestImpl instance,
) => <String, dynamic>{'pinned': instance.pinned};

_$WardrobeStatusEventImpl _$$WardrobeStatusEventImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeStatusEventImpl(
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

Map<String, dynamic> _$$WardrobeStatusEventImplToJson(
  _$WardrobeStatusEventImpl instance,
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

_$WardrobeTimelineImpl _$$WardrobeTimelineImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeTimelineImpl(
  events:
      (json['events'] as List<dynamic>?)
          ?.map((e) => WardrobeStatusEvent.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeStatusEvent>[],
  currentStatus: json['current_status'] as String,
  validNextStatuses:
      (json['valid_next_statuses'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$$WardrobeTimelineImplToJson(
  _$WardrobeTimelineImpl instance,
) => <String, dynamic>{
  'events': instance.events.map((e) => e.toJson()).toList(),
  'current_status': instance.currentStatus,
  'valid_next_statuses': instance.validNextStatuses,
};

_$WardrobeStatusChangeRequestImpl _$$WardrobeStatusChangeRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeStatusChangeRequestImpl(
  newStatus: json['new_status'] as String,
  reason: json['reason'] as String?,
);

Map<String, dynamic> _$$WardrobeStatusChangeRequestImplToJson(
  _$WardrobeStatusChangeRequestImpl instance,
) => <String, dynamic>{
  'new_status': instance.newStatus,
  'reason': instance.reason,
};

_$WardrobeStatusChangeResponseImpl _$$WardrobeStatusChangeResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeStatusChangeResponseImpl(
  event: WardrobeStatusEvent.fromJson(json['event'] as Map<String, dynamic>),
  previousStatus: json['previous_status'] as String?,
  timeline: WardrobeTimeline.fromJson(json['timeline'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$WardrobeStatusChangeResponseImplToJson(
  _$WardrobeStatusChangeResponseImpl instance,
) => <String, dynamic>{
  'event': instance.event.toJson(),
  'previous_status': instance.previousStatus,
  'timeline': instance.timeline.toJson(),
};

_$WardrobeWearItemRefImpl _$$WardrobeWearItemRefImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeWearItemRefImpl(
  itemId: json['item_id'] as String,
  itemName: json['item_name'] as String?,
  itemType: json['item_type'] as String?,
);

Map<String, dynamic> _$$WardrobeWearItemRefImplToJson(
  _$WardrobeWearItemRefImpl instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'item_name': instance.itemName,
  'item_type': instance.itemType,
};

_$WardrobeWearEventImpl _$$WardrobeWearEventImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeWearEventImpl(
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
          ?.map((e) => WardrobeWearItemRef.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeWearItemRef>[],
);

Map<String, dynamic> _$$WardrobeWearEventImplToJson(
  _$WardrobeWearEventImpl instance,
) => <String, dynamic>{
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

_$WardrobeWearRequestImpl _$$WardrobeWearRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeWearRequestImpl(
  wornOn: _nullableDateTimeFromJson(json['worn_on']),
  occasion: json['occasion'] as String?,
  location: json['location'] as String?,
  weather: json['weather'] as String?,
  notes: json['notes'] as String?,
  rating: (json['rating'] as num?)?.toInt(),
  laundryRequired: json['laundry_required'] as bool?,
);

Map<String, dynamic> _$$WardrobeWearRequestImplToJson(
  _$WardrobeWearRequestImpl instance,
) => <String, dynamic>{
  'worn_on': _nullableDateTimeToJson(instance.wornOn),
  'occasion': instance.occasion,
  'location': instance.location,
  'weather': instance.weather,
  'notes': instance.notes,
  'rating': instance.rating,
  'laundry_required': instance.laundryRequired,
};

_$WardrobeTodayCountResponseImpl _$$WardrobeTodayCountResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeTodayCountResponseImpl(count: (json['count'] as num).toInt());

Map<String, dynamic> _$$WardrobeTodayCountResponseImplToJson(
  _$WardrobeTodayCountResponseImpl instance,
) => <String, dynamic>{'count': instance.count};

_$WardrobeTodayItemImpl _$$WardrobeTodayItemImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeTodayItemImpl(
  profileId: json['profile_id'] as String,
  itemId: json['item_id'] as String,
  name: json['name'] as String,
  timesWorn: (json['times_worn'] as num?)?.toInt() ?? 0,
  lastWorn: _nullableDateTimeFromJson(json['last_worn']),
  wornTodayCount: (json['worn_today_count'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$WardrobeTodayItemImplToJson(
  _$WardrobeTodayItemImpl instance,
) => <String, dynamic>{
  'profile_id': instance.profileId,
  'item_id': instance.itemId,
  'name': instance.name,
  'times_worn': instance.timesWorn,
  'last_worn': _nullableDateTimeToJson(instance.lastWorn),
  'worn_today_count': instance.wornTodayCount,
};

_$WardrobeTodayResponseImpl _$$WardrobeTodayResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeTodayResponseImpl(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => WardrobeTodayItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeTodayItem>[],
  itemsTotal: (json['items_total'] as num?)?.toInt(),
  wornToday: (json['worn_today'] as num?)?.toInt(),
);

Map<String, dynamic> _$$WardrobeTodayResponseImplToJson(
  _$WardrobeTodayResponseImpl instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'items_total': instance.itemsTotal,
  'worn_today': instance.wornToday,
};

_$WardrobeProfileStatsImpl _$$WardrobeProfileStatsImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeProfileStatsImpl(
  profileId: json['profile_id'] as String,
  timesWorn: (json['times_worn'] as num?)?.toInt() ?? 0,
  lastWorn: _nullableDateTimeFromJson(json['last_worn']),
  costPerWearMinor: (json['cost_per_wear_minor'] as num?)?.toInt(),
);

Map<String, dynamic> _$$WardrobeProfileStatsImplToJson(
  _$WardrobeProfileStatsImpl instance,
) => <String, dynamic>{
  'profile_id': instance.profileId,
  'times_worn': instance.timesWorn,
  'last_worn': _nullableDateTimeToJson(instance.lastWorn),
  'cost_per_wear_minor': instance.costPerWearMinor,
};

_$WardrobeRebuildStatsResponseImpl _$$WardrobeRebuildStatsResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeRebuildStatsResponseImpl(
  stats:
      (json['stats'] as List<dynamic>?)
          ?.map((e) => WardrobeProfileStats.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeProfileStats>[],
);

Map<String, dynamic> _$$WardrobeRebuildStatsResponseImplToJson(
  _$WardrobeRebuildStatsResponseImpl instance,
) => <String, dynamic>{'stats': instance.stats.map((e) => e.toJson()).toList()};

_$WardrobeCoverageImpl _$$WardrobeCoverageImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeCoverageImpl(
  wornAtLeastOnce: (json['worn_at_least_once'] as num?)?.toInt() ?? 0,
  neverWorn: (json['never_worn'] as num?)?.toInt() ?? 0,
  daysSinceFirstLog: (json['days_since_first_log'] as num?)?.toInt() ?? 0,
  wearsLast30Days: (json['wears_last_30_days'] as num?)?.toInt() ?? 0,
  gapsInLast90: (json['gaps_in_last_90'] as num?)?.toInt() ?? 0,
  stale: json['stale'] as bool? ?? false,
  loggedFraction: (json['logged_fraction'] as num?)?.toDouble() ?? 0.0,
);

Map<String, dynamic> _$$WardrobeCoverageImplToJson(
  _$WardrobeCoverageImpl instance,
) => <String, dynamic>{
  'worn_at_least_once': instance.wornAtLeastOnce,
  'never_worn': instance.neverWorn,
  'days_since_first_log': instance.daysSinceFirstLog,
  'wears_last_30_days': instance.wearsLast30Days,
  'gaps_in_last_90': instance.gapsInLast90,
  'stale': instance.stale,
  'logged_fraction': instance.loggedFraction,
};

_$WardrobeCostPerWearHeadlineImpl _$$WardrobeCostPerWearHeadlineImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeCostPerWearHeadlineImpl(
  avgCostPerWearMinor: (json['avg_cost_per_wear_minor'] as num?)?.toInt(),
  totalItems: (json['total_items'] as num?)?.toInt() ?? 0,
  totalWears: (json['total_wears'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$WardrobeCostPerWearHeadlineImplToJson(
  _$WardrobeCostPerWearHeadlineImpl instance,
) => <String, dynamic>{
  'avg_cost_per_wear_minor': instance.avgCostPerWearMinor,
  'total_items': instance.totalItems,
  'total_wears': instance.totalWears,
};

_$WardrobeCostPerWearRowImpl _$$WardrobeCostPerWearRowImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeCostPerWearRowImpl(
  profileId: json['profile_id'] as String,
  itemId: json['item_id'] as String,
  name: json['name'] as String,
  priceMinor: (json['price_minor'] as num?)?.toInt(),
  currency: json['currency'] as String?,
  timesWorn: (json['times_worn'] as num?)?.toInt() ?? 0,
  lastWorn: _nullableDateTimeFromJson(json['last_worn']),
  costPerWearMinor: (json['cost_per_wear_minor'] as num?)?.toInt(),
);

Map<String, dynamic> _$$WardrobeCostPerWearRowImplToJson(
  _$WardrobeCostPerWearRowImpl instance,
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

_$WardrobeCostPerWearDashboardImpl _$$WardrobeCostPerWearDashboardImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeCostPerWearDashboardImpl(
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

Map<String, dynamic> _$$WardrobeCostPerWearDashboardImplToJson(
  _$WardrobeCostPerWearDashboardImpl instance,
) => <String, dynamic>{
  'headline': instance.headline.toJson(),
  'rows': instance.rows.map((e) => e.toJson()).toList(),
  'coverage': instance.coverage.toJson(),
};

_$WardrobeStyleProfileUnusedItemImpl
_$$WardrobeStyleProfileUnusedItemImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeStyleProfileUnusedItemImpl(
      itemId: json['item_id'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$$WardrobeStyleProfileUnusedItemImplToJson(
  _$WardrobeStyleProfileUnusedItemImpl instance,
) => <String, dynamic>{'item_id': instance.itemId, 'name': instance.name};

_$WardrobeStyleProfileDisplayImpl _$$WardrobeStyleProfileDisplayImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeStyleProfileDisplayImpl(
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

Map<String, dynamic> _$$WardrobeStyleProfileDisplayImplToJson(
  _$WardrobeStyleProfileDisplayImpl instance,
) => <String, dynamic>{
  'total_items': instance.totalItems,
  'unused_30d': instance.unused30d.map((e) => e.toJson()).toList(),
  'unused_90d': instance.unused90d.map((e) => e.toJson()).toList(),
};

_$WardrobeStyleProfileResponseImpl _$$WardrobeStyleProfileResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeStyleProfileResponseImpl(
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

Map<String, dynamic> _$$WardrobeStyleProfileResponseImplToJson(
  _$WardrobeStyleProfileResponseImpl instance,
) => <String, dynamic>{
  'profile': instance.profile,
  'schema_version': instance.schemaVersion,
  'empty': instance.empty,
  'display': instance.display?.toJson(),
};
