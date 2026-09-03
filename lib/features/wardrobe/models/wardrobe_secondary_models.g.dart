// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wardrobe_secondary_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WardrobeTripImpl _$$WardrobeTripImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeTripImpl(
      id: json['id'] as String,
      groupId: json['group_id'] as String,
      destination: json['destination'] as String,
      startDate: _dateTimeFromJson(json['start_date']),
      endDate: _dateTimeFromJson(json['end_date']),
      weatherSnapshot: json['weather_snapshot'] as String?,
      activitiesJson: json['activities_json'] as String?,
      luggageCapacity:
          json['luggage_capacity'] as String? ??
          WardrobeLuggageCapacity.carryOn,
      laundryAvailable: json['laundry_available'] as bool? ?? false,
      notes: json['notes'] as String?,
      packedCount: (json['packed_count'] as num?)?.toInt() ?? 0,
      missingCount: (json['missing_count'] as num?)?.toInt() ?? 0,
      returnedCount: (json['returned_count'] as num?)?.toInt() ?? 0,
      createdAt: _dateTimeFromJson(json['created_at']),
      updatedAt: _dateTimeFromJson(json['updated_at']),
    );

Map<String, dynamic> _$$WardrobeTripImplToJson(_$WardrobeTripImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'group_id': instance.groupId,
      'destination': instance.destination,
      'start_date': _dateTimeToJson(instance.startDate),
      'end_date': _dateTimeToJson(instance.endDate),
      'weather_snapshot': instance.weatherSnapshot,
      'activities_json': instance.activitiesJson,
      'luggage_capacity': instance.luggageCapacity,
      'laundry_available': instance.laundryAvailable,
      'notes': instance.notes,
      'packed_count': instance.packedCount,
      'missing_count': instance.missingCount,
      'returned_count': instance.returnedCount,
      'created_at': _dateTimeToJson(instance.createdAt),
      'updated_at': _dateTimeToJson(instance.updatedAt),
    };

_$WardrobeTripWriteRequestImpl _$$WardrobeTripWriteRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeTripWriteRequestImpl(
  destination: json['destination'] as String,
  startDate: _dateTimeFromJson(json['start_date']),
  endDate: _dateTimeFromJson(json['end_date']),
  weatherSnapshot: json['weather_snapshot'] as String?,
  activitiesJson: json['activities_json'] as String?,
  luggageCapacity:
      json['luggage_capacity'] as String? ?? WardrobeLuggageCapacity.carryOn,
  laundryAvailable: json['laundry_available'] as bool? ?? false,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$$WardrobeTripWriteRequestImplToJson(
  _$WardrobeTripWriteRequestImpl instance,
) => <String, dynamic>{
  'destination': instance.destination,
  'start_date': _dateTimeToJson(instance.startDate),
  'end_date': _dateTimeToJson(instance.endDate),
  'weather_snapshot': instance.weatherSnapshot,
  'activities_json': instance.activitiesJson,
  'luggage_capacity': instance.luggageCapacity,
  'laundry_available': instance.laundryAvailable,
  'notes': instance.notes,
};

_$WardrobeTripUpdateRequestImpl _$$WardrobeTripUpdateRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeTripUpdateRequestImpl(
  destination: json['destination'] as String?,
  startDate: _nullableDateTimeFromJson(json['start_date']),
  endDate: _nullableDateTimeFromJson(json['end_date']),
  weatherSnapshot: json['weather_snapshot'] as String?,
  activitiesJson: json['activities_json'] as String?,
  luggageCapacity: json['luggage_capacity'] as String?,
  laundryAvailable: json['laundry_available'] as bool?,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$$WardrobeTripUpdateRequestImplToJson(
  _$WardrobeTripUpdateRequestImpl instance,
) => <String, dynamic>{
  'destination': instance.destination,
  'start_date': _nullableDateTimeToJson(instance.startDate),
  'end_date': _nullableDateTimeToJson(instance.endDate),
  'weather_snapshot': instance.weatherSnapshot,
  'activities_json': instance.activitiesJson,
  'luggage_capacity': instance.luggageCapacity,
  'laundry_available': instance.laundryAvailable,
  'notes': instance.notes,
};

_$WardrobePackListItemImpl _$$WardrobePackListItemImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobePackListItemImpl(
  id: json['id'] as String,
  tripId: json['trip_id'] as String,
  itemId: json['item_id'] as String?,
  source: json['source'] as String? ?? WardrobePackSource.manual,
  lookId: json['look_id'] as String?,
  state: json['state'] as String? ?? WardrobePackState.planned,
  packedAt: _nullableDateTimeFromJson(json['packed_at']),
  returnedAt: _nullableDateTimeFromJson(json['returned_at']),
  note: json['note'] as String?,
  position: (json['position'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$WardrobePackListItemImplToJson(
  _$WardrobePackListItemImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'trip_id': instance.tripId,
  'item_id': instance.itemId,
  'source': instance.source,
  'look_id': instance.lookId,
  'state': instance.state,
  'packed_at': _nullableDateTimeToJson(instance.packedAt),
  'returned_at': _nullableDateTimeToJson(instance.returnedAt),
  'note': instance.note,
  'position': instance.position,
};

_$WardrobeAddPackItemRequestImpl _$$WardrobeAddPackItemRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeAddPackItemRequestImpl(
  itemId: json['item_id'] as String?,
  source: json['source'] as String? ?? WardrobePackSource.manual,
  lookId: json['look_id'] as String?,
  note: json['note'] as String?,
  position: (json['position'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$WardrobeAddPackItemRequestImplToJson(
  _$WardrobeAddPackItemRequestImpl instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'source': instance.source,
  'look_id': instance.lookId,
  'note': instance.note,
  'position': instance.position,
};

_$WardrobeUpdatePackItemStateRequestImpl
_$$WardrobeUpdatePackItemStateRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeUpdatePackItemStateRequestImpl(state: json['state'] as String);

Map<String, dynamic> _$$WardrobeUpdatePackItemStateRequestImplToJson(
  _$WardrobeUpdatePackItemStateRequestImpl instance,
) => <String, dynamic>{'state': instance.state};

_$WardrobeAddFromLookRequestImpl _$$WardrobeAddFromLookRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeAddFromLookRequestImpl(lookId: json['look_id'] as String);

Map<String, dynamic> _$$WardrobeAddFromLookRequestImplToJson(
  _$WardrobeAddFromLookRequestImpl instance,
) => <String, dynamic>{'look_id': instance.lookId};

_$WardrobePackingFindingImpl _$$WardrobePackingFindingImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobePackingFindingImpl(
  id: json['id'] as String,
  tripId: json['trip_id'] as String,
  itemId: json['item_id'] as String?,
  source: json['source'] as String,
  severity: json['severity'] as String,
  subjectSummary: json['subject_summary'] as String,
  explanation: json['explanation'] as String,
  dismissed: json['dismissed'] as bool? ?? false,
  dismissedAt: _nullableDateTimeFromJson(json['dismissed_at']),
  evaluatedAt: _dateTimeFromJson(json['evaluated_at']),
);

Map<String, dynamic> _$$WardrobePackingFindingImplToJson(
  _$WardrobePackingFindingImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'trip_id': instance.tripId,
  'item_id': instance.itemId,
  'source': instance.source,
  'severity': instance.severity,
  'subject_summary': instance.subjectSummary,
  'explanation': instance.explanation,
  'dismissed': instance.dismissed,
  'dismissed_at': _nullableDateTimeToJson(instance.dismissedAt),
  'evaluated_at': _dateTimeToJson(instance.evaluatedAt),
};

_$WardrobeTripDetailResponseImpl _$$WardrobeTripDetailResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeTripDetailResponseImpl(
  trip: WardrobeTrip.fromJson(json['trip'] as Map<String, dynamic>),
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => WardrobePackListItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobePackListItem>[],
  findings:
      (json['findings'] as List<dynamic>?)
          ?.map(
            (e) => WardrobePackingFinding.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <WardrobePackingFinding>[],
);

Map<String, dynamic> _$$WardrobeTripDetailResponseImplToJson(
  _$WardrobeTripDetailResponseImpl instance,
) => <String, dynamic>{
  'trip': instance.trip.toJson(),
  'items': instance.items.map((e) => e.toJson()).toList(),
  'findings': instance.findings.map((e) => e.toJson()).toList(),
};

_$WardrobeTripsListResponseImpl _$$WardrobeTripsListResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeTripsListResponseImpl(
  trips:
      (json['trips'] as List<dynamic>?)
          ?.map((e) => WardrobeTrip.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeTrip>[],
);

Map<String, dynamic> _$$WardrobeTripsListResponseImplToJson(
  _$WardrobeTripsListResponseImpl instance,
) => <String, dynamic>{'trips': instance.trips.map((e) => e.toJson()).toList()};

_$WardrobeTripDeleteResponseImpl _$$WardrobeTripDeleteResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeTripDeleteResponseImpl(
  deleted: json['deleted'] as bool,
  id: json['id'] as String,
);

Map<String, dynamic> _$$WardrobeTripDeleteResponseImplToJson(
  _$WardrobeTripDeleteResponseImpl instance,
) => <String, dynamic>{'deleted': instance.deleted, 'id': instance.id};

_$WardrobePackItemDeleteResponseImpl
_$$WardrobePackItemDeleteResponseImplFromJson(Map<String, dynamic> json) =>
    _$WardrobePackItemDeleteResponseImpl(
      deleted: json['deleted'] as bool,
      id: json['id'] as String,
    );

Map<String, dynamic> _$$WardrobePackItemDeleteResponseImplToJson(
  _$WardrobePackItemDeleteResponseImpl instance,
) => <String, dynamic>{'deleted': instance.deleted, 'id': instance.id};

_$WardrobeDismissFindingRequestImpl
_$$WardrobeDismissFindingRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeDismissFindingRequestImpl(
      findingId: json['finding_id'] as String,
    );

Map<String, dynamic> _$$WardrobeDismissFindingRequestImplToJson(
  _$WardrobeDismissFindingRequestImpl instance,
) => <String, dynamic>{'finding_id': instance.findingId};

_$WardrobeDismissFindingResponseImpl
_$$WardrobeDismissFindingResponseImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeDismissFindingResponseImpl(
      dismissed: json['dismissed'] as bool? ?? true,
    );

Map<String, dynamic> _$$WardrobeDismissFindingResponseImplToJson(
  _$WardrobeDismissFindingResponseImpl instance,
) => <String, dynamic>{'dismissed': instance.dismissed};

_$WardrobeEvaluateTripResponseImpl _$$WardrobeEvaluateTripResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeEvaluateTripResponseImpl(
  findings:
      (json['findings'] as List<dynamic>?)
          ?.map((e) => WardrobeRuleFinding.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeRuleFinding>[],
);

Map<String, dynamic> _$$WardrobeEvaluateTripResponseImplToJson(
  _$WardrobeEvaluateTripResponseImpl instance,
) => <String, dynamic>{
  'findings': instance.findings.map((e) => e.toJson()).toList(),
};

_$WardrobeWishlistItemImpl _$$WardrobeWishlistItemImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeWishlistItemImpl(
  id: json['id'] as String,
  groupId: json['group_id'] as String,
  product: json['product'] as String,
  url: json['url'] as String?,
  desiredSize: json['desired_size'] as String?,
  desiredColour: json['desired_colour'] as String?,
  fabricNote: json['fabric_note'] as String?,
  targetPriceMinor: (json['target_price_minor'] as num?)?.toInt() ?? 0,
  currency: json['currency'] as String? ?? 'EUR',
  priority: json['priority'] as String? ?? WardrobeWishlistPriority.medium,
  reason: json['reason'] as String?,
  expectedOutfitCount: (json['expected_outfit_count'] as num?)?.toInt() ?? 0,
  availability:
      json['availability'] as String? ?? WardrobeWishlistAvailability.inStock,
  purchaseDeadline: _nullableDateTimeFromJson(json['purchase_deadline']),
  fulfilledAt: _nullableDateTimeFromJson(json['fulfilled_at']),
  sourceFulfillmentItemId: json['source_fulfillment_item_id'] as String?,
  createdAt: _dateTimeFromJson(json['created_at']),
  updatedAt: _dateTimeFromJson(json['updated_at']),
);

Map<String, dynamic> _$$WardrobeWishlistItemImplToJson(
  _$WardrobeWishlistItemImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'group_id': instance.groupId,
  'product': instance.product,
  'url': instance.url,
  'desired_size': instance.desiredSize,
  'desired_colour': instance.desiredColour,
  'fabric_note': instance.fabricNote,
  'target_price_minor': instance.targetPriceMinor,
  'currency': instance.currency,
  'priority': instance.priority,
  'reason': instance.reason,
  'expected_outfit_count': instance.expectedOutfitCount,
  'availability': instance.availability,
  'purchase_deadline': _nullableDateTimeToJson(instance.purchaseDeadline),
  'fulfilled_at': _nullableDateTimeToJson(instance.fulfilledAt),
  'source_fulfillment_item_id': instance.sourceFulfillmentItemId,
  'created_at': _dateTimeToJson(instance.createdAt),
  'updated_at': _dateTimeToJson(instance.updatedAt),
};

_$WardrobeWishlistWriteRequestImpl _$$WardrobeWishlistWriteRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeWishlistWriteRequestImpl(
  product: json['product'] as String,
  url: json['url'] as String?,
  desiredSize: json['desired_size'] as String?,
  desiredColour: json['desired_colour'] as String?,
  fabricNote: json['fabric_note'] as String?,
  targetPriceMinor: (json['target_price_minor'] as num?)?.toInt() ?? 0,
  currency: json['currency'] as String? ?? 'EUR',
  priority: json['priority'] as String? ?? WardrobeWishlistPriority.medium,
  reason: json['reason'] as String?,
  expectedOutfitCount: (json['expected_outfit_count'] as num?)?.toInt() ?? 0,
  availability:
      json['availability'] as String? ?? WardrobeWishlistAvailability.inStock,
  purchaseDeadline: _nullableDateTimeFromJson(json['purchase_deadline']),
);

Map<String, dynamic> _$$WardrobeWishlistWriteRequestImplToJson(
  _$WardrobeWishlistWriteRequestImpl instance,
) => <String, dynamic>{
  'product': instance.product,
  'url': instance.url,
  'desired_size': instance.desiredSize,
  'desired_colour': instance.desiredColour,
  'fabric_note': instance.fabricNote,
  'target_price_minor': instance.targetPriceMinor,
  'currency': instance.currency,
  'priority': instance.priority,
  'reason': instance.reason,
  'expected_outfit_count': instance.expectedOutfitCount,
  'availability': instance.availability,
  'purchase_deadline': _nullableDateTimeToJson(instance.purchaseDeadline),
};

_$WardrobeWishlistUpdateRequestImpl
_$$WardrobeWishlistUpdateRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeWishlistUpdateRequestImpl(
      product: json['product'] as String?,
      url: json['url'] as String?,
      desiredSize: json['desired_size'] as String?,
      desiredColour: json['desired_colour'] as String?,
      fabricNote: json['fabric_note'] as String?,
      targetPriceMinor: (json['target_price_minor'] as num?)?.toInt(),
      currency: json['currency'] as String?,
      priority: json['priority'] as String?,
      reason: json['reason'] as String?,
      expectedOutfitCount: (json['expected_outfit_count'] as num?)?.toInt(),
      availability: json['availability'] as String?,
      purchaseDeadline: _nullableDateTimeFromJson(json['purchase_deadline']),
    );

Map<String, dynamic> _$$WardrobeWishlistUpdateRequestImplToJson(
  _$WardrobeWishlistUpdateRequestImpl instance,
) => <String, dynamic>{
  'product': instance.product,
  'url': instance.url,
  'desired_size': instance.desiredSize,
  'desired_colour': instance.desiredColour,
  'fabric_note': instance.fabricNote,
  'target_price_minor': instance.targetPriceMinor,
  'currency': instance.currency,
  'priority': instance.priority,
  'reason': instance.reason,
  'expected_outfit_count': instance.expectedOutfitCount,
  'availability': instance.availability,
  'purchase_deadline': _nullableDateTimeToJson(instance.purchaseDeadline),
};

_$WardrobePriceEventImpl _$$WardrobePriceEventImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobePriceEventImpl(
  id: json['id'] as String,
  wishlistItemId: json['wishlist_item_id'] as String,
  priceMinor: (json['price_minor'] as num).toInt(),
  currency: json['currency'] as String,
  source: json['source'] as String,
  observedAt: _dateTimeFromJson(json['observed_at']),
);

Map<String, dynamic> _$$WardrobePriceEventImplToJson(
  _$WardrobePriceEventImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'wishlist_item_id': instance.wishlistItemId,
  'price_minor': instance.priceMinor,
  'currency': instance.currency,
  'source': instance.source,
  'observed_at': _dateTimeToJson(instance.observedAt),
};

_$WardrobeAddPriceEventRequestImpl _$$WardrobeAddPriceEventRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeAddPriceEventRequestImpl(
  priceMinor: (json['price_minor'] as num).toInt(),
  currency: json['currency'] as String,
  source: json['source'] as String,
  observedAt: _nullableDateTimeFromJson(json['observed_at']),
);

Map<String, dynamic> _$$WardrobeAddPriceEventRequestImplToJson(
  _$WardrobeAddPriceEventRequestImpl instance,
) => <String, dynamic>{
  'price_minor': instance.priceMinor,
  'currency': instance.currency,
  'source': instance.source,
  'observed_at': _nullableDateTimeToJson(instance.observedAt),
};

_$WardrobeWishlistDetailResponseImpl
_$$WardrobeWishlistDetailResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeWishlistDetailResponseImpl(
  item: WardrobeWishlistItem.fromJson(json['item'] as Map<String, dynamic>),
  priceLog:
      (json['price_log'] as List<dynamic>?)
          ?.map((e) => WardrobePriceEvent.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobePriceEvent>[],
  advice:
      (json['advice'] as List<dynamic>?)
          ?.map((e) => WardrobeRuleFinding.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeRuleFinding>[],
);

Map<String, dynamic> _$$WardrobeWishlistDetailResponseImplToJson(
  _$WardrobeWishlistDetailResponseImpl instance,
) => <String, dynamic>{
  'item': instance.item.toJson(),
  'price_log': instance.priceLog.map((e) => e.toJson()).toList(),
  'advice': instance.advice.map((e) => e.toJson()).toList(),
};

_$WardrobeWishlistListResponseImpl _$$WardrobeWishlistListResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeWishlistListResponseImpl(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => WardrobeWishlistItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeWishlistItem>[],
);

Map<String, dynamic> _$$WardrobeWishlistListResponseImplToJson(
  _$WardrobeWishlistListResponseImpl instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

_$WardrobeWishlistDeleteResponseImpl
_$$WardrobeWishlistDeleteResponseImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeWishlistDeleteResponseImpl(
      deleted: json['deleted'] as bool,
      id: json['id'] as String,
    );

Map<String, dynamic> _$$WardrobeWishlistDeleteResponseImplToJson(
  _$WardrobeWishlistDeleteResponseImpl instance,
) => <String, dynamic>{'deleted': instance.deleted, 'id': instance.id};

_$WardrobeWishlistPriceEventsResponseImpl
_$$WardrobeWishlistPriceEventsResponseImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeWishlistPriceEventsResponseImpl(
      priceEvents:
          (json['price_events'] as List<dynamic>?)
              ?.map(
                (e) => WardrobePriceEvent.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <WardrobePriceEvent>[],
    );

Map<String, dynamic> _$$WardrobeWishlistPriceEventsResponseImplToJson(
  _$WardrobeWishlistPriceEventsResponseImpl instance,
) => <String, dynamic>{
  'price_events': instance.priceEvents.map((e) => e.toJson()).toList(),
};

_$WardrobeWishlistAdviceResponseImpl
_$$WardrobeWishlistAdviceResponseImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeWishlistAdviceResponseImpl(
      advice:
          (json['advice'] as List<dynamic>?)
              ?.map(
                (e) => WardrobeRuleFinding.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <WardrobeRuleFinding>[],
    );

Map<String, dynamic> _$$WardrobeWishlistAdviceResponseImplToJson(
  _$WardrobeWishlistAdviceResponseImpl instance,
) => <String, dynamic>{
  'advice': instance.advice.map((e) => e.toJson()).toList(),
};

_$WardrobeWishlistFulfillRequestImpl
_$$WardrobeWishlistFulfillRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeWishlistFulfillRequestImpl(
      sourceItemId: json['source_item_id'] as String,
    );

Map<String, dynamic> _$$WardrobeWishlistFulfillRequestImplToJson(
  _$WardrobeWishlistFulfillRequestImpl instance,
) => <String, dynamic>{'source_item_id': instance.sourceItemId};

_$WardrobeResaleListingImpl _$$WardrobeResaleListingImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeResaleListingImpl(
  id: json['id'] as String,
  itemId: json['item_id'] as String,
  groupId: json['group_id'] as String,
  status: json['status'] as String? ?? WardrobeResaleStatus.draft,
  title: json['title'] as String?,
  description: json['description'] as String?,
  customDescription: json['custom_description'] as String?,
  platform: json['platform'] as String?,
  listingUrl: json['listing_url'] as String?,
  listingDate: _nullableDateTimeFromJson(json['listing_date']),
  initialAskingPriceMinor:
      (json['initial_asking_price_minor'] as num?)?.toInt() ?? 0,
  currentAskingPriceMinor:
      (json['current_asking_price_minor'] as num?)?.toInt() ?? 0,
  minPriceMinor: (json['min_price_minor'] as num?)?.toInt(),
  currency: json['currency'] as String? ?? 'EUR',
  salePriceMinor: (json['sale_price_minor'] as num?)?.toInt(),
  feesMinor: (json['fees_minor'] as num?)?.toInt(),
  shippingMinor: (json['shipping_minor'] as num?)?.toInt(),
  netProceedsMinor: (json['net_proceeds_minor'] as num?)?.toInt(),
  profitLossMinor: (json['profit_loss_minor'] as num?)?.toInt(),
  hasPurchase: json['has_purchase'] as bool? ?? false,
  originalPurchasePriceMinor: (json['original_purchase_price_minor'] as num?)
      ?.toInt(),
  buyer: json['buyer'] as String?,
  tracking: json['tracking'] as String?,
  paymentStatus: json['payment_status'] as String?,
  soldAt: _nullableDateTimeFromJson(json['sold_at']),
  forced: json['forced'] as bool? ?? false,
  delistedAt: _nullableDateTimeFromJson(json['delisted_at']),
  createdAt: _dateTimeFromJson(json['created_at']),
  updatedAt: _dateTimeFromJson(json['updated_at']),
);

Map<String, dynamic> _$$WardrobeResaleListingImplToJson(
  _$WardrobeResaleListingImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'item_id': instance.itemId,
  'group_id': instance.groupId,
  'status': instance.status,
  'title': instance.title,
  'description': instance.description,
  'custom_description': instance.customDescription,
  'platform': instance.platform,
  'listing_url': instance.listingUrl,
  'listing_date': _nullableDateTimeToJson(instance.listingDate),
  'initial_asking_price_minor': instance.initialAskingPriceMinor,
  'current_asking_price_minor': instance.currentAskingPriceMinor,
  'min_price_minor': instance.minPriceMinor,
  'currency': instance.currency,
  'sale_price_minor': instance.salePriceMinor,
  'fees_minor': instance.feesMinor,
  'shipping_minor': instance.shippingMinor,
  'net_proceeds_minor': instance.netProceedsMinor,
  'profit_loss_minor': instance.profitLossMinor,
  'has_purchase': instance.hasPurchase,
  'original_purchase_price_minor': instance.originalPurchasePriceMinor,
  'buyer': instance.buyer,
  'tracking': instance.tracking,
  'payment_status': instance.paymentStatus,
  'sold_at': _nullableDateTimeToJson(instance.soldAt),
  'forced': instance.forced,
  'delisted_at': _nullableDateTimeToJson(instance.delistedAt),
  'created_at': _dateTimeToJson(instance.createdAt),
  'updated_at': _dateTimeToJson(instance.updatedAt),
};

_$WardrobeResalePriceEventImpl _$$WardrobeResalePriceEventImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeResalePriceEventImpl(
  id: json['id'] as String,
  listingId: json['listing_id'] as String,
  askingPriceMinor: (json['asking_price_minor'] as num).toInt(),
  reason: json['reason'] as String?,
  changedAt: _dateTimeFromJson(json['changed_at']),
);

Map<String, dynamic> _$$WardrobeResalePriceEventImplToJson(
  _$WardrobeResalePriceEventImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'listing_id': instance.listingId,
  'asking_price_minor': instance.askingPriceMinor,
  'reason': instance.reason,
  'changed_at': _dateTimeToJson(instance.changedAt),
};

_$WardrobeResaleGetListingResponseImpl
_$$WardrobeResaleGetListingResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeResaleGetListingResponseImpl(
  listing: json['listing'] == null
      ? null
      : WardrobeResaleListing.fromJson(json['listing'] as Map<String, dynamic>),
  priceHistory:
      (json['price_history'] as List<dynamic>?)
          ?.map(
            (e) => WardrobeResalePriceEvent.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <WardrobeResalePriceEvent>[],
);

Map<String, dynamic> _$$WardrobeResaleGetListingResponseImplToJson(
  _$WardrobeResaleGetListingResponseImpl instance,
) => <String, dynamic>{
  'listing': instance.listing?.toJson(),
  'price_history': instance.priceHistory.map((e) => e.toJson()).toList(),
};

_$WardrobeResaleCreateListingRequestImpl
_$$WardrobeResaleCreateListingRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeResaleCreateListingRequestImpl(
      itemId: json['item_id'] as String?,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      customDescription: json['custom_description'] as String? ?? '',
      platform: json['platform'] as String? ?? '',
      listingUrl: json['listing_url'] as String? ?? '',
      initialAskingPriceMinor: (json['initial_asking_price_minor'] as num)
          .toInt(),
      minPriceMinor: (json['min_price_minor'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$WardrobeResaleCreateListingRequestImplToJson(
  _$WardrobeResaleCreateListingRequestImpl instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'title': instance.title,
  'description': instance.description,
  'custom_description': instance.customDescription,
  'platform': instance.platform,
  'listing_url': instance.listingUrl,
  'initial_asking_price_minor': instance.initialAskingPriceMinor,
  'min_price_minor': instance.minPriceMinor,
};

_$WardrobeResaleUpdateListingRequestImpl
_$$WardrobeResaleUpdateListingRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeResaleUpdateListingRequestImpl(
      title: json['title'] as String?,
      description: json['description'] as String?,
      customDescription: json['custom_description'] as String?,
      platform: json['platform'] as String?,
      listingUrl: json['listing_url'] as String?,
      listingDate: _nullableDateTimeFromJson(json['listing_date']),
      minPriceMinor: (json['min_price_minor'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$WardrobeResaleUpdateListingRequestImplToJson(
  _$WardrobeResaleUpdateListingRequestImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'custom_description': instance.customDescription,
  'platform': instance.platform,
  'listing_url': instance.listingUrl,
  'listing_date': _nullableDateTimeToJson(instance.listingDate),
  'min_price_minor': instance.minPriceMinor,
};

_$WardrobeResaleReducePriceRequestImpl
_$$WardrobeResaleReducePriceRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeResaleReducePriceRequestImpl(
      newAskingPriceMinor: (json['new_asking_price_minor'] as num).toInt(),
      reason: json['reason'] as String,
    );

Map<String, dynamic> _$$WardrobeResaleReducePriceRequestImplToJson(
  _$WardrobeResaleReducePriceRequestImpl instance,
) => <String, dynamic>{
  'new_asking_price_minor': instance.newAskingPriceMinor,
  'reason': instance.reason,
};

_$WardrobeResaleMarkSoldRequestImpl
_$$WardrobeResaleMarkSoldRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeResaleMarkSoldRequestImpl(
      salePriceMinor: (json['sale_price_minor'] as num).toInt(),
      feesMinor: (json['fees_minor'] as num?)?.toInt() ?? 0,
      shippingMinor: (json['shipping_minor'] as num?)?.toInt() ?? 0,
      buyer: json['buyer'] as String? ?? '',
      tracking: json['tracking'] as String? ?? '',
      paymentStatus: json['payment_status'] as String? ?? '',
      forceSell: json['force_sell'] as bool? ?? false,
      actorId: json['actor_id'] as String?,
    );

Map<String, dynamic> _$$WardrobeResaleMarkSoldRequestImplToJson(
  _$WardrobeResaleMarkSoldRequestImpl instance,
) => <String, dynamic>{
  'sale_price_minor': instance.salePriceMinor,
  'fees_minor': instance.feesMinor,
  'shipping_minor': instance.shippingMinor,
  'buyer': instance.buyer,
  'tracking': instance.tracking,
  'payment_status': instance.paymentStatus,
  'force_sell': instance.forceSell,
  'actor_id': instance.actorId,
};

_$WardrobeResaleWarningImpl _$$WardrobeResaleWarningImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeResaleWarningImpl(
  code: json['code'] as String,
  message: json['message'] as String,
  netMinor: (json['net_minor'] as num?)?.toInt(),
  minMinor: (json['min_minor'] as num?)?.toInt(),
);

Map<String, dynamic> _$$WardrobeResaleWarningImplToJson(
  _$WardrobeResaleWarningImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'message': instance.message,
  'net_minor': instance.netMinor,
  'min_minor': instance.minMinor,
};

_$WardrobeResaleMarkSoldResponseImpl
_$$WardrobeResaleMarkSoldResponseImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeResaleMarkSoldResponseImpl(
      listing: json['listing'] == null
          ? null
          : WardrobeResaleListing.fromJson(
              json['listing'] as Map<String, dynamic>,
            ),
      warnings:
          (json['warnings'] as List<dynamic>?)
              ?.map(
                (e) =>
                    WardrobeResaleWarning.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <WardrobeResaleWarning>[],
    );

Map<String, dynamic> _$$WardrobeResaleMarkSoldResponseImplToJson(
  _$WardrobeResaleMarkSoldResponseImpl instance,
) => <String, dynamic>{
  'listing': instance.listing?.toJson(),
  'warnings': instance.warnings.map((e) => e.toJson()).toList(),
};

_$WardrobeResaleAddPhotoRequestImpl
_$$WardrobeResaleAddPhotoRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeResaleAddPhotoRequestImpl(
      photoMetaId: json['photo_meta_id'] as String,
    );

Map<String, dynamic> _$$WardrobeResaleAddPhotoRequestImplToJson(
  _$WardrobeResaleAddPhotoRequestImpl instance,
) => <String, dynamic>{'photo_meta_id': instance.photoMetaId};

_$WardrobeDedupCompareRequestImpl _$$WardrobeDedupCompareRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeDedupCompareRequestImpl(
  itemId: json['item_id'] as String,
  url: json['url'] as String? ?? '',
  productCode: json['product_code'] as String? ?? '',
  barcode: json['barcode'] as String? ?? '',
);

Map<String, dynamic> _$$WardrobeDedupCompareRequestImplToJson(
  _$WardrobeDedupCompareRequestImpl instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'url': instance.url,
  'product_code': instance.productCode,
  'barcode': instance.barcode,
};

_$WardrobeDedupEvidenceImpl _$$WardrobeDedupEvidenceImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeDedupEvidenceImpl(
  key: json['key'] as String,
  canonical: json['canonical'] as String,
  onSource: json['on_source'] as String,
  onMatch: json['on_match'] as String,
);

Map<String, dynamic> _$$WardrobeDedupEvidenceImplToJson(
  _$WardrobeDedupEvidenceImpl instance,
) => <String, dynamic>{
  'key': instance.key,
  'canonical': instance.canonical,
  'on_source': instance.onSource,
  'on_match': instance.onMatch,
};

_$WardrobeDedupMatchImpl _$$WardrobeDedupMatchImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeDedupMatchImpl(
  signalKind: json['signal_kind'] as String? ?? WardrobeDedupSignalKind.exact,
  candidateId: json['candidate_id'] as String,
  candidateName: json['candidate_name'] as String,
  evidence:
      (json['evidence'] as List<dynamic>?)
          ?.map(
            (e) => WardrobeDedupEvidence.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <WardrobeDedupEvidence>[],
  isDismissed: json['is_dismissed'] as bool? ?? false,
  dismissedAt: _nullableDateTimeFromJson(json['dismissed_at']),
  detectedAt: _dateTimeFromJson(json['detected_at']),
);

Map<String, dynamic> _$$WardrobeDedupMatchImplToJson(
  _$WardrobeDedupMatchImpl instance,
) => <String, dynamic>{
  'signal_kind': instance.signalKind,
  'candidate_id': instance.candidateId,
  'candidate_name': instance.candidateName,
  'evidence': instance.evidence.map((e) => e.toJson()).toList(),
  'is_dismissed': instance.isDismissed,
  'dismissed_at': _nullableDateTimeToJson(instance.dismissedAt),
  'detected_at': _dateTimeToJson(instance.detectedAt),
};

_$WardrobeDedupDismissRequestImpl _$$WardrobeDedupDismissRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeDedupDismissRequestImpl(
  sourceItemId: json['source_item_id'] as String,
  candidateItemId: json['candidate_item_id'] as String,
  signalKind: json['signal_kind'] as String? ?? WardrobeDedupSignalKind.exact,
);

Map<String, dynamic> _$$WardrobeDedupDismissRequestImplToJson(
  _$WardrobeDedupDismissRequestImpl instance,
) => <String, dynamic>{
  'source_item_id': instance.sourceItemId,
  'candidate_item_id': instance.candidateItemId,
  'signal_kind': instance.signalKind,
};

_$WardrobeDedupFlagStatusImpl _$$WardrobeDedupFlagStatusImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeDedupFlagStatusImpl(
  enabled: json['enabled'] as bool? ?? false,
  lastMeasuredAt: _nullableDateTimeFromJson(json['last_measured_at']),
  lastPrecision: (json['last_precision'] as num?)?.toDouble(),
  lastRecall: (json['last_recall'] as num?)?.toDouble(),
  lastCorpusSize: (json['last_corpus_size'] as num?)?.toInt(),
  lastThreshold: (json['last_threshold'] as num?)?.toInt(),
  qualifiesToEnable: json['qualifies_to_enable'] as bool? ?? false,
);

Map<String, dynamic> _$$WardrobeDedupFlagStatusImplToJson(
  _$WardrobeDedupFlagStatusImpl instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'last_measured_at': _nullableDateTimeToJson(instance.lastMeasuredAt),
  'last_precision': instance.lastPrecision,
  'last_recall': instance.lastRecall,
  'last_corpus_size': instance.lastCorpusSize,
  'last_threshold': instance.lastThreshold,
  'qualifies_to_enable': instance.qualifiesToEnable,
};

_$WardrobeDedupFlagRequestImpl _$$WardrobeDedupFlagRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeDedupFlagRequestImpl(enabled: json['enabled'] as bool);

Map<String, dynamic> _$$WardrobeDedupFlagRequestImplToJson(
  _$WardrobeDedupFlagRequestImpl instance,
) => <String, dynamic>{'enabled': instance.enabled};

_$WardrobeDedupLogPrecisionRequestImpl
_$$WardrobeDedupLogPrecisionRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeDedupLogPrecisionRequestImpl(
      corpusSize: (json['corpus_size'] as num).toInt(),
      thresholdDhash: (json['threshold_dhash'] as num).toInt(),
      precision: (json['precision'] as num).toDouble(),
      recall: (json['recall'] as num).toDouble(),
      truePositive: (json['true_positive'] as num).toInt(),
      falsePositive: (json['false_positive'] as num).toInt(),
      trueNegative: (json['true_negative'] as num).toInt(),
      falseNegative: (json['false_negative'] as num).toInt(),
      corpusSource: json['corpus_source'] as String,
    );

Map<String, dynamic> _$$WardrobeDedupLogPrecisionRequestImplToJson(
  _$WardrobeDedupLogPrecisionRequestImpl instance,
) => <String, dynamic>{
  'corpus_size': instance.corpusSize,
  'threshold_dhash': instance.thresholdDhash,
  'precision': instance.precision,
  'recall': instance.recall,
  'true_positive': instance.truePositive,
  'false_positive': instance.falsePositive,
  'true_negative': instance.trueNegative,
  'false_negative': instance.falseNegative,
  'corpus_source': instance.corpusSource,
};
