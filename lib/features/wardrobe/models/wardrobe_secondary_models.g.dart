// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wardrobe_secondary_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WardrobeTrip _$WardrobeTripFromJson(Map<String, dynamic> json) =>
    _WardrobeTrip(
      id: json['id'] as String,
      groupId: json['group_id'] as String,
      destination: json['destination'] as String,
      startDate: _tripDayFromJson(_readStartDay(json, 'start_date')),
      endDate: _tripDayFromJson(_readEndDay(json, 'end_date')),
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
      lastEvaluatedAt: _nullableDateTimeFromJson(json['last_evaluated_at']),
    );

Map<String, dynamic> _$WardrobeTripToJson(_WardrobeTrip instance) =>
    <String, dynamic>{
      'id': instance.id,
      'group_id': instance.groupId,
      'destination': instance.destination,
      'start_date': _tripDayToJson(instance.startDate),
      'end_date': _tripDayToJson(instance.endDate),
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
      'last_evaluated_at': _nullableDateTimeToJson(instance.lastEvaluatedAt),
    };

_WardrobeTripWriteRequest _$WardrobeTripWriteRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeTripWriteRequest(
  destination: json['destination'] as String,
  startDate: _tripDayFromJson(json['start_date']),
  endDate: _tripDayFromJson(json['end_date']),
  weatherSnapshot: json['weather_snapshot'] as String?,
  activitiesJson: json['activities_json'] as String?,
  luggageCapacity:
      json['luggage_capacity'] as String? ?? WardrobeLuggageCapacity.carryOn,
  laundryAvailable: json['laundry_available'] as bool? ?? false,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$WardrobeTripWriteRequestToJson(
  _WardrobeTripWriteRequest instance,
) => <String, dynamic>{
  'destination': instance.destination,
  'start_date': _tripDayToJson(instance.startDate),
  'end_date': _tripDayToJson(instance.endDate),
  'weather_snapshot': instance.weatherSnapshot,
  'activities_json': instance.activitiesJson,
  'luggage_capacity': instance.luggageCapacity,
  'laundry_available': instance.laundryAvailable,
  'notes': instance.notes,
};

_WardrobePackListItem _$WardrobePackListItemFromJson(
  Map<String, dynamic> json,
) => _WardrobePackListItem(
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

Map<String, dynamic> _$WardrobePackListItemToJson(
  _WardrobePackListItem instance,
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

_WardrobeAddPackItemRequest _$WardrobeAddPackItemRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeAddPackItemRequest(
  itemId: json['item_id'] as String?,
  source: json['source'] as String? ?? WardrobePackSource.manual,
  lookId: json['look_id'] as String?,
  note: json['note'] as String?,
  position: (json['position'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$WardrobeAddPackItemRequestToJson(
  _WardrobeAddPackItemRequest instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'source': instance.source,
  'look_id': instance.lookId,
  'note': instance.note,
  'position': instance.position,
};

_WardrobeUpdatePackItemStateRequest
_$WardrobeUpdatePackItemStateRequestFromJson(Map<String, dynamic> json) =>
    _WardrobeUpdatePackItemStateRequest(state: json['state'] as String);

Map<String, dynamic> _$WardrobeUpdatePackItemStateRequestToJson(
  _WardrobeUpdatePackItemStateRequest instance,
) => <String, dynamic>{'state': instance.state};

_WardrobeAddFromLookRequest _$WardrobeAddFromLookRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeAddFromLookRequest(lookId: json['look_id'] as String);

Map<String, dynamic> _$WardrobeAddFromLookRequestToJson(
  _WardrobeAddFromLookRequest instance,
) => <String, dynamic>{'look_id': instance.lookId};

_WardrobePackingFinding _$WardrobePackingFindingFromJson(
  Map<String, dynamic> json,
) => _WardrobePackingFinding(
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
  key: json['key'] as String?,
  code: json['code'] as String?,
  params: json['params'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  current: json['current'] as bool? ?? false,
);

Map<String, dynamic> _$WardrobePackingFindingToJson(
  _WardrobePackingFinding instance,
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
  'key': instance.key,
  'code': instance.code,
  'params': instance.params,
  'current': instance.current,
};

_WardrobeTripDetailResponse _$WardrobeTripDetailResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeTripDetailResponse(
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
  currentFindings:
      (json['current_findings'] as List<dynamic>?)
          ?.map(
            (e) => WardrobePackingFinding.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <WardrobePackingFinding>[],
);

Map<String, dynamic> _$WardrobeTripDetailResponseToJson(
  _WardrobeTripDetailResponse instance,
) => <String, dynamic>{
  'trip': instance.trip.toJson(),
  'items': instance.items.map((e) => e.toJson()).toList(),
  'findings': instance.findings.map((e) => e.toJson()).toList(),
  'current_findings': instance.currentFindings.map((e) => e.toJson()).toList(),
};

_WardrobeTripsListResponse _$WardrobeTripsListResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeTripsListResponse(
  trips:
      (json['trips'] as List<dynamic>?)
          ?.map((e) => WardrobeTrip.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeTrip>[],
  hasMore: json['has_more'] as bool? ?? false,
);

Map<String, dynamic> _$WardrobeTripsListResponseToJson(
  _WardrobeTripsListResponse instance,
) => <String, dynamic>{
  'trips': instance.trips.map((e) => e.toJson()).toList(),
  'has_more': instance.hasMore,
};

_WardrobeTripDeleteResponse _$WardrobeTripDeleteResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeTripDeleteResponse(
  deleted: json['deleted'] as bool,
  id: json['id'] as String,
);

Map<String, dynamic> _$WardrobeTripDeleteResponseToJson(
  _WardrobeTripDeleteResponse instance,
) => <String, dynamic>{'deleted': instance.deleted, 'id': instance.id};

_WardrobePackItemDeleteResponse _$WardrobePackItemDeleteResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobePackItemDeleteResponse(
  deleted: json['deleted'] as bool,
  id: json['id'] as String,
);

Map<String, dynamic> _$WardrobePackItemDeleteResponseToJson(
  _WardrobePackItemDeleteResponse instance,
) => <String, dynamic>{'deleted': instance.deleted, 'id': instance.id};

_WardrobeDismissFindingRequest _$WardrobeDismissFindingRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeDismissFindingRequest(findingId: json['finding_id'] as String);

Map<String, dynamic> _$WardrobeDismissFindingRequestToJson(
  _WardrobeDismissFindingRequest instance,
) => <String, dynamic>{'finding_id': instance.findingId};

_WardrobeDismissFindingResponse _$WardrobeDismissFindingResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeDismissFindingResponse(
  dismissed: json['dismissed'] as bool? ?? true,
);

Map<String, dynamic> _$WardrobeDismissFindingResponseToJson(
  _WardrobeDismissFindingResponse instance,
) => <String, dynamic>{'dismissed': instance.dismissed};

_WardrobeEvaluateTripResponse _$WardrobeEvaluateTripResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeEvaluateTripResponse(
  findings:
      (json['findings'] as List<dynamic>?)
          ?.map((e) => WardrobeRuleFinding.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeRuleFinding>[],
);

Map<String, dynamic> _$WardrobeEvaluateTripResponseToJson(
  _WardrobeEvaluateTripResponse instance,
) => <String, dynamic>{
  'findings': instance.findings.map((e) => e.toJson()).toList(),
};

_WardrobeWishlistItem _$WardrobeWishlistItemFromJson(
  Map<String, dynamic> json,
) => _WardrobeWishlistItem(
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

Map<String, dynamic> _$WardrobeWishlistItemToJson(
  _WardrobeWishlistItem instance,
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

_WardrobeWishlistWriteRequest _$WardrobeWishlistWriteRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeWishlistWriteRequest(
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

Map<String, dynamic> _$WardrobeWishlistWriteRequestToJson(
  _WardrobeWishlistWriteRequest instance,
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

_WardrobePriceEvent _$WardrobePriceEventFromJson(Map<String, dynamic> json) =>
    _WardrobePriceEvent(
      id: json['id'] as String,
      wishlistItemId: json['wishlist_item_id'] as String,
      priceMinor: (json['price_minor'] as num).toInt(),
      currency: json['currency'] as String,
      source: json['source'] as String,
      observedAt: _dateTimeFromJson(json['observed_at']),
    );

Map<String, dynamic> _$WardrobePriceEventToJson(_WardrobePriceEvent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'wishlist_item_id': instance.wishlistItemId,
      'price_minor': instance.priceMinor,
      'currency': instance.currency,
      'source': instance.source,
      'observed_at': _dateTimeToJson(instance.observedAt),
    };

_WardrobeAddPriceEventRequest _$WardrobeAddPriceEventRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeAddPriceEventRequest(
  priceMinor: (json['price_minor'] as num).toInt(),
  currency: json['currency'] as String,
  source: json['source'] as String,
  observedAt: _nullableDateTimeFromJson(json['observed_at']),
);

Map<String, dynamic> _$WardrobeAddPriceEventRequestToJson(
  _WardrobeAddPriceEventRequest instance,
) => <String, dynamic>{
  'price_minor': instance.priceMinor,
  'currency': instance.currency,
  'source': instance.source,
  'observed_at': _nullableDateTimeToJson(instance.observedAt),
};

_WardrobeWishlistDetailResponse _$WardrobeWishlistDetailResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeWishlistDetailResponse(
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

Map<String, dynamic> _$WardrobeWishlistDetailResponseToJson(
  _WardrobeWishlistDetailResponse instance,
) => <String, dynamic>{
  'item': instance.item.toJson(),
  'price_log': instance.priceLog.map((e) => e.toJson()).toList(),
  'advice': instance.advice.map((e) => e.toJson()).toList(),
};

_WardrobeWishlistListResponse _$WardrobeWishlistListResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeWishlistListResponse(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => WardrobeWishlistItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeWishlistItem>[],
  hasMore: json['has_more'] as bool? ?? false,
);

Map<String, dynamic> _$WardrobeWishlistListResponseToJson(
  _WardrobeWishlistListResponse instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'has_more': instance.hasMore,
};

_WardrobeWishlistDeleteResponse _$WardrobeWishlistDeleteResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeWishlistDeleteResponse(
  deleted: json['deleted'] as bool,
  id: json['id'] as String,
);

Map<String, dynamic> _$WardrobeWishlistDeleteResponseToJson(
  _WardrobeWishlistDeleteResponse instance,
) => <String, dynamic>{'deleted': instance.deleted, 'id': instance.id};

_WardrobeWishlistPriceEventsResponse
_$WardrobeWishlistPriceEventsResponseFromJson(Map<String, dynamic> json) =>
    _WardrobeWishlistPriceEventsResponse(
      priceEvents:
          (json['price_events'] as List<dynamic>?)
              ?.map(
                (e) => WardrobePriceEvent.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <WardrobePriceEvent>[],
    );

Map<String, dynamic> _$WardrobeWishlistPriceEventsResponseToJson(
  _WardrobeWishlistPriceEventsResponse instance,
) => <String, dynamic>{
  'price_events': instance.priceEvents.map((e) => e.toJson()).toList(),
};

_WardrobeWishlistAdviceResponse _$WardrobeWishlistAdviceResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeWishlistAdviceResponse(
  advice:
      (json['advice'] as List<dynamic>?)
          ?.map((e) => WardrobeRuleFinding.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeRuleFinding>[],
);

Map<String, dynamic> _$WardrobeWishlistAdviceResponseToJson(
  _WardrobeWishlistAdviceResponse instance,
) => <String, dynamic>{
  'advice': instance.advice.map((e) => e.toJson()).toList(),
};

_WardrobeWishlistFulfillRequest _$WardrobeWishlistFulfillRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeWishlistFulfillRequest(
  sourceItemId: json['source_item_id'] as String,
);

Map<String, dynamic> _$WardrobeWishlistFulfillRequestToJson(
  _WardrobeWishlistFulfillRequest instance,
) => <String, dynamic>{'source_item_id': instance.sourceItemId};

_WardrobeResaleListing _$WardrobeResaleListingFromJson(
  Map<String, dynamic> json,
) => _WardrobeResaleListing(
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
  condition: json['condition'] as String?,
  suggestedCondition: json['suggested_condition'] as String?,
  suggestedPriceMinor: (json['suggested_price_minor'] as num?)?.toInt(),
  suggestedCurrency: json['suggested_currency'] as String?,
  createdAt: _dateTimeFromJson(json['created_at']),
  updatedAt: _dateTimeFromJson(json['updated_at']),
);

Map<String, dynamic> _$WardrobeResaleListingToJson(
  _WardrobeResaleListing instance,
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
  'condition': instance.condition,
  'suggested_condition': instance.suggestedCondition,
  'suggested_price_minor': instance.suggestedPriceMinor,
  'suggested_currency': instance.suggestedCurrency,
  'created_at': _dateTimeToJson(instance.createdAt),
  'updated_at': _dateTimeToJson(instance.updatedAt),
};

_WardrobeResalePriceEvent _$WardrobeResalePriceEventFromJson(
  Map<String, dynamic> json,
) => _WardrobeResalePriceEvent(
  id: json['id'] as String,
  listingId: json['listing_id'] as String,
  askingPriceMinor: (json['asking_price_minor'] as num).toInt(),
  reason: json['reason'] as String?,
  changedAt: _dateTimeFromJson(json['changed_at']),
);

Map<String, dynamic> _$WardrobeResalePriceEventToJson(
  _WardrobeResalePriceEvent instance,
) => <String, dynamic>{
  'id': instance.id,
  'listing_id': instance.listingId,
  'asking_price_minor': instance.askingPriceMinor,
  'reason': instance.reason,
  'changed_at': _dateTimeToJson(instance.changedAt),
};

_WardrobeResaleGetListingResponse _$WardrobeResaleGetListingResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeResaleGetListingResponse(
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

Map<String, dynamic> _$WardrobeResaleGetListingResponseToJson(
  _WardrobeResaleGetListingResponse instance,
) => <String, dynamic>{
  'listing': instance.listing?.toJson(),
  'price_history': instance.priceHistory.map((e) => e.toJson()).toList(),
};

_WardrobeResaleCreateListingRequest
_$WardrobeResaleCreateListingRequestFromJson(Map<String, dynamic> json) =>
    _WardrobeResaleCreateListingRequest(
      itemId: json['item_id'] as String?,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      customDescription: json['custom_description'] as String? ?? '',
      platform: json['platform'] as String? ?? '',
      listingUrl: json['listing_url'] as String? ?? '',
      initialAskingPriceMinor: (json['initial_asking_price_minor'] as num)
          .toInt(),
      minPriceMinor: (json['min_price_minor'] as num?)?.toInt(),
      condition: json['condition'] as String?,
    );

Map<String, dynamic> _$WardrobeResaleCreateListingRequestToJson(
  _WardrobeResaleCreateListingRequest instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'title': instance.title,
  'description': instance.description,
  'custom_description': instance.customDescription,
  'platform': instance.platform,
  'listing_url': instance.listingUrl,
  'initial_asking_price_minor': instance.initialAskingPriceMinor,
  'min_price_minor': instance.minPriceMinor,
  'condition': instance.condition,
};

_WardrobeResaleUpdateListingRequest
_$WardrobeResaleUpdateListingRequestFromJson(Map<String, dynamic> json) =>
    _WardrobeResaleUpdateListingRequest(
      title: json['title'] as String?,
      description: json['description'] as String?,
      customDescription: json['custom_description'] as String?,
      platform: json['platform'] as String?,
      listingUrl: json['listing_url'] as String?,
      listingDate: _nullableDateTimeFromJson(json['listing_date']),
      minPriceMinor: (json['min_price_minor'] as num?)?.toInt(),
      condition: json['condition'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$WardrobeResaleUpdateListingRequestToJson(
  _WardrobeResaleUpdateListingRequest instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'custom_description': instance.customDescription,
  'platform': instance.platform,
  'listing_url': instance.listingUrl,
  'listing_date': _nullableDateTimeToJson(instance.listingDate),
  'min_price_minor': instance.minPriceMinor,
  'condition': instance.condition,
  'status': ?instance.status,
};

_WardrobeResaleReducePriceRequest _$WardrobeResaleReducePriceRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeResaleReducePriceRequest(
  newAskingPriceMinor: (json['new_asking_price_minor'] as num).toInt(),
  reason: json['reason'] as String,
);

Map<String, dynamic> _$WardrobeResaleReducePriceRequestToJson(
  _WardrobeResaleReducePriceRequest instance,
) => <String, dynamic>{
  'new_asking_price_minor': instance.newAskingPriceMinor,
  'reason': instance.reason,
};

_WardrobeResaleMarkSoldRequest _$WardrobeResaleMarkSoldRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeResaleMarkSoldRequest(
  salePriceMinor: (json['sale_price_minor'] as num).toInt(),
  feesMinor: (json['fees_minor'] as num?)?.toInt() ?? 0,
  shippingMinor: (json['shipping_minor'] as num?)?.toInt() ?? 0,
  buyer: json['buyer'] as String? ?? '',
  tracking: json['tracking'] as String? ?? '',
  paymentStatus: json['payment_status'] as String? ?? '',
  forceSell: json['force_sell'] as bool? ?? false,
  actorId: json['actor_id'] as String?,
);

Map<String, dynamic> _$WardrobeResaleMarkSoldRequestToJson(
  _WardrobeResaleMarkSoldRequest instance,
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

_WardrobeResaleWarning _$WardrobeResaleWarningFromJson(
  Map<String, dynamic> json,
) => _WardrobeResaleWarning(
  code: json['code'] as String,
  message: json['message'] as String,
  netMinor: (json['net_minor'] as num?)?.toInt(),
  minMinor: (json['min_minor'] as num?)?.toInt(),
);

Map<String, dynamic> _$WardrobeResaleWarningToJson(
  _WardrobeResaleWarning instance,
) => <String, dynamic>{
  'code': instance.code,
  'message': instance.message,
  'net_minor': instance.netMinor,
  'min_minor': instance.minMinor,
};

_WardrobeResaleMarkSoldResponse _$WardrobeResaleMarkSoldResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeResaleMarkSoldResponse(
  listing: json['listing'] == null
      ? null
      : WardrobeResaleListing.fromJson(json['listing'] as Map<String, dynamic>),
  warnings:
      (json['warnings'] as List<dynamic>?)
          ?.map(
            (e) => WardrobeResaleWarning.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <WardrobeResaleWarning>[],
);

Map<String, dynamic> _$WardrobeResaleMarkSoldResponseToJson(
  _WardrobeResaleMarkSoldResponse instance,
) => <String, dynamic>{
  'listing': instance.listing?.toJson(),
  'warnings': instance.warnings.map((e) => e.toJson()).toList(),
};

_WardrobeResaleAddPhotoRequest _$WardrobeResaleAddPhotoRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeResaleAddPhotoRequest(
  photoMetaId: json['photo_meta_id'] as String,
);

Map<String, dynamic> _$WardrobeResaleAddPhotoRequestToJson(
  _WardrobeResaleAddPhotoRequest instance,
) => <String, dynamic>{'photo_meta_id': instance.photoMetaId};

_WardrobeDedupCompareRequest _$WardrobeDedupCompareRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeDedupCompareRequest(
  itemId: json['item_id'] as String,
  url: json['url'] as String? ?? '',
  productCode: json['product_code'] as String? ?? '',
  barcode: json['barcode'] as String? ?? '',
);

Map<String, dynamic> _$WardrobeDedupCompareRequestToJson(
  _WardrobeDedupCompareRequest instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'url': instance.url,
  'product_code': instance.productCode,
  'barcode': instance.barcode,
};

_WardrobeDedupEvidence _$WardrobeDedupEvidenceFromJson(
  Map<String, dynamic> json,
) => _WardrobeDedupEvidence(
  key: json['key'] as String,
  canonical: json['canonical'] as String,
  onSource: json['on_source'] as String,
  onMatch: json['on_match'] as String,
);

Map<String, dynamic> _$WardrobeDedupEvidenceToJson(
  _WardrobeDedupEvidence instance,
) => <String, dynamic>{
  'key': instance.key,
  'canonical': instance.canonical,
  'on_source': instance.onSource,
  'on_match': instance.onMatch,
};

_WardrobeDedupMatch _$WardrobeDedupMatchFromJson(Map<String, dynamic> json) =>
    _WardrobeDedupMatch(
      signalKind:
          json['signal_kind'] as String? ?? WardrobeDedupSignalKind.exact,
      candidateId: json['candidate_id'] as String,
      candidateName: json['candidate_name'] as String,
      evidence:
          (json['evidence'] as List<dynamic>?)
              ?.map(
                (e) =>
                    WardrobeDedupEvidence.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <WardrobeDedupEvidence>[],
      isDismissed: json['is_dismissed'] as bool? ?? false,
      dismissedAt: _nullableDateTimeFromJson(json['dismissed_at']),
      detectedAt: _dateTimeFromJson(json['detected_at']),
    );

Map<String, dynamic> _$WardrobeDedupMatchToJson(_WardrobeDedupMatch instance) =>
    <String, dynamic>{
      'signal_kind': instance.signalKind,
      'candidate_id': instance.candidateId,
      'candidate_name': instance.candidateName,
      'evidence': instance.evidence.map((e) => e.toJson()).toList(),
      'is_dismissed': instance.isDismissed,
      'dismissed_at': _nullableDateTimeToJson(instance.dismissedAt),
      'detected_at': _dateTimeToJson(instance.detectedAt),
    };

_WardrobeDedupDismissRequest _$WardrobeDedupDismissRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeDedupDismissRequest(
  sourceItemId: json['source_item_id'] as String,
  candidateItemId: json['candidate_item_id'] as String,
  signalKind: json['signal_kind'] as String? ?? WardrobeDedupSignalKind.exact,
);

Map<String, dynamic> _$WardrobeDedupDismissRequestToJson(
  _WardrobeDedupDismissRequest instance,
) => <String, dynamic>{
  'source_item_id': instance.sourceItemId,
  'candidate_item_id': instance.candidateItemId,
  'signal_kind': instance.signalKind,
};

_WardrobeDedupFlagStatus _$WardrobeDedupFlagStatusFromJson(
  Map<String, dynamic> json,
) => _WardrobeDedupFlagStatus(
  enabled: json['enabled'] as bool? ?? false,
  lastMeasuredAt: _nullableDateTimeFromJson(json['last_measured_at']),
  lastPrecision: (json['last_precision'] as num?)?.toDouble(),
  lastRecall: (json['last_recall'] as num?)?.toDouble(),
  lastCorpusSize: (json['last_corpus_size'] as num?)?.toInt(),
  lastThreshold: (json['last_threshold'] as num?)?.toInt(),
  qualifiesToEnable: json['qualifies_to_enable'] as bool? ?? false,
);

Map<String, dynamic> _$WardrobeDedupFlagStatusToJson(
  _WardrobeDedupFlagStatus instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'last_measured_at': _nullableDateTimeToJson(instance.lastMeasuredAt),
  'last_precision': instance.lastPrecision,
  'last_recall': instance.lastRecall,
  'last_corpus_size': instance.lastCorpusSize,
  'last_threshold': instance.lastThreshold,
  'qualifies_to_enable': instance.qualifiesToEnable,
};

_WardrobeDedupFlagRequest _$WardrobeDedupFlagRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeDedupFlagRequest(enabled: json['enabled'] as bool);

Map<String, dynamic> _$WardrobeDedupFlagRequestToJson(
  _WardrobeDedupFlagRequest instance,
) => <String, dynamic>{'enabled': instance.enabled};

_WardrobeDedupLogPrecisionRequest _$WardrobeDedupLogPrecisionRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeDedupLogPrecisionRequest(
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

Map<String, dynamic> _$WardrobeDedupLogPrecisionRequestToJson(
  _WardrobeDedupLogPrecisionRequest instance,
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
