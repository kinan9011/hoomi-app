// Wardrobe secondary workflow models (Phase 5) — Trips & packing, Wishlist,
// Resale lifecycle, and Duplicate & similarity detection (Dedup).
//
// Wire shapes are frozen by Phase 5 contract fixtures under
// `test/features/wardrobe/fixtures/contracts/{trips,wishlist,resale,dedup}.md`.
//
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/utils/calendar_days.dart';
import 'wardrobe_planning_models.dart';

export 'wardrobe_planning_models.dart' show WardrobeRuleFinding;

part 'wardrobe_secondary_models.freezed.dart';
part 'wardrobe_secondary_models.g.dart';

// ─── Private serialization helpers ───────────────────────────────────────────

DateTime? _nullableDateTimeFromJson(Object? value) {
  if (value == null) return null;
  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    return DateTime.tryParse(trimmed);
  }
  return null;
}

DateTime _dateTimeFromJson(Object? value) =>
    _nullableDateTimeFromJson(value) ?? DateTime.fromMillisecondsSinceEpoch(0);

String? _nullableDateTimeToJson(DateTime? dt) => dt?.toUtc().toIso8601String();

String _dateTimeToJson(DateTime dt) => dt.toUtc().toIso8601String();

// Trip dates are calendar days (WR46): the server returns `start_day` /
// `end_day` as `YYYY-MM-DD` next to the UTC-midnight `start_date` /
// `end_date`, and accepts `YYYY-MM-DD` on write. Read the day when present,
// and always hold it as a UTC-midnight value.
Object? _readStartDay(Map<dynamic, dynamic> json, String key) =>
    json['start_day'] ?? json[key];
Object? _readEndDay(Map<dynamic, dynamic> json, String key) =>
    json['end_day'] ?? json[key];

DateTime _tripDayFromJson(Object? value) =>
    calendarDate(_dateTimeFromJson(value));

String _tripDayToJson(DateTime value) {
  final day = calendarDate(value);
  String two(int n) => n.toString().padLeft(2, '0');
  return '${day.year.toString().padLeft(4, '0')}-${two(day.month)}-${two(day.day)}';
}

// ─── Trips & Packing ─────────────────────────────────────────────────────────

abstract final class WardrobeLuggageCapacity {
  static const String carryOn = 'carry_on';
  static const String small = 'small';
  static const String medium = 'medium';
  static const String large = 'large';

  static const List<String> values = [carryOn, small, medium, large];
}

abstract final class WardrobePackState {
  static const String planned = 'planned';
  static const String packed = 'packed';
  static const String missing = 'missing';
  static const String returned = 'returned';

  static const List<String> values = [planned, packed, missing, returned];
}

abstract final class WardrobePackSource {
  static const String manual = 'manual';
  static const String fromLook = 'from_look';

  static const List<String> values = [manual, fromLook];
}

@freezed
abstract class WardrobeTrip with _$WardrobeTrip {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeTrip({
    required String id,
    required String groupId,
    required String destination,
    @JsonKey(
      readValue: _readStartDay,
      fromJson: _tripDayFromJson,
      toJson: _tripDayToJson,
    )
    required DateTime startDate,
    @JsonKey(
      readValue: _readEndDay,
      fromJson: _tripDayFromJson,
      toJson: _tripDayToJson,
    )
    required DateTime endDate,
    String? weatherSnapshot,
    String? activitiesJson,
    @Default(WardrobeLuggageCapacity.carryOn) String luggageCapacity,
    @Default(false) bool laundryAvailable,
    String? notes,
    @Default(0) int packedCount,
    @Default(0) int missingCount,
    @Default(0) int returnedCount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime updatedAt,
    // WR36: time of the latest warnings run (clean runs included); null
    // until the first run.
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastEvaluatedAt,
  }) = _WardrobeTrip;

  factory WardrobeTrip.fromJson(Map<String, dynamic> json) =>
      _$WardrobeTripFromJson(json);
}

/// Body of `POST /trips` and `PUT /trips/{id}`. The PUT is a full replace
/// (both dates required, every other field overwritten), so updates send
/// this complete request too. Dates go out as `YYYY-MM-DD` calendar days.
@freezed
abstract class WardrobeTripWriteRequest with _$WardrobeTripWriteRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeTripWriteRequest({
    required String destination,
    @JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson)
    required DateTime startDate,
    @JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson)
    required DateTime endDate,
    String? weatherSnapshot,
    String? activitiesJson,
    @Default(WardrobeLuggageCapacity.carryOn) String luggageCapacity,
    @Default(false) bool laundryAvailable,
    String? notes,
  }) = _WardrobeTripWriteRequest;

  factory WardrobeTripWriteRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeTripWriteRequestFromJson(json);
}

@freezed
abstract class WardrobePackListItem with _$WardrobePackListItem {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePackListItem({
    required String id,
    required String tripId,
    String? itemId,
    @Default(WardrobePackSource.manual) String source,
    String? lookId,
    @Default(WardrobePackState.planned) String state,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? packedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? returnedAt,
    String? note,
    @Default(0) int position,
  }) = _WardrobePackListItem;

  factory WardrobePackListItem.fromJson(Map<String, dynamic> json) =>
      _$WardrobePackListItemFromJson(json);
}

@freezed
abstract class WardrobeAddPackItemRequest with _$WardrobeAddPackItemRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeAddPackItemRequest({
    String? itemId,
    @Default(WardrobePackSource.manual) String source,
    String? lookId,
    String? note,
    @Default(0) int position,
  }) = _WardrobeAddPackItemRequest;

  factory WardrobeAddPackItemRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeAddPackItemRequestFromJson(json);
}

@freezed
abstract class WardrobeUpdatePackItemStateRequest
    with _$WardrobeUpdatePackItemStateRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeUpdatePackItemStateRequest({required String state}) =
      _WardrobeUpdatePackItemStateRequest;

  factory WardrobeUpdatePackItemStateRequest.fromJson(
    Map<String, dynamic> json,
  ) => _$WardrobeUpdatePackItemStateRequestFromJson(json);
}

@freezed
abstract class WardrobeAddFromLookRequest with _$WardrobeAddFromLookRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeAddFromLookRequest({required String lookId}) =
      _WardrobeAddFromLookRequest;

  factory WardrobeAddFromLookRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeAddFromLookRequestFromJson(json);
}

@freezed
abstract class WardrobePackingFinding with _$WardrobePackingFinding {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePackingFinding({
    required String id,
    required String tripId,
    String? itemId,
    required String source,
    required String severity,
    required String subjectSummary,
    required String explanation,
    @Default(false) bool dismissed,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? dismissedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime evaluatedAt,
    // WR36/WR37: stable identity across runs (dismissals share it), the
    // machine-readable reason, and whether the row is a current warning
    // (latest run, not dismissed).
    String? key,
    String? code,
    @Default(<String, dynamic>{}) Map<String, dynamic> params,
    @Default(false) bool current,
  }) = _WardrobePackingFinding;

  factory WardrobePackingFinding.fromJson(Map<String, dynamic> json) =>
      _$WardrobePackingFindingFromJson(json);
}

@freezed
abstract class WardrobeTripDetailResponse with _$WardrobeTripDetailResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeTripDetailResponse({
    required WardrobeTrip trip,
    @Default(<WardrobePackListItem>[]) List<WardrobePackListItem> items,
    @Default(<WardrobePackingFinding>[]) List<WardrobePackingFinding> findings,
    // WR36: the latest run minus dismissed findings, computed server-side.
    @Default(<WardrobePackingFinding>[])
    List<WardrobePackingFinding> currentFindings,
  }) = _WardrobeTripDetailResponse;

  factory WardrobeTripDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeTripDetailResponseFromJson(json);
}

@freezed
abstract class WardrobeTripsListResponse with _$WardrobeTripsListResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeTripsListResponse({
    @Default(<WardrobeTrip>[]) List<WardrobeTrip> trips,
    // WR45: `GET /trips?limit=&offset=` pages; true when more rows follow.
    @Default(false) bool hasMore,
  }) = _WardrobeTripsListResponse;

  factory WardrobeTripsListResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeTripsListResponseFromJson(json);
}

@freezed
abstract class WardrobeTripDeleteResponse with _$WardrobeTripDeleteResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeTripDeleteResponse({
    required bool deleted,
    required String id,
  }) = _WardrobeTripDeleteResponse;

  factory WardrobeTripDeleteResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeTripDeleteResponseFromJson(json);
}

@freezed
abstract class WardrobePackItemDeleteResponse
    with _$WardrobePackItemDeleteResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePackItemDeleteResponse({
    required bool deleted,
    required String id,
  }) = _WardrobePackItemDeleteResponse;

  factory WardrobePackItemDeleteResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobePackItemDeleteResponseFromJson(json);
}

@freezed
abstract class WardrobeDismissFindingRequest
    with _$WardrobeDismissFindingRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeDismissFindingRequest({required String findingId}) =
      _WardrobeDismissFindingRequest;

  factory WardrobeDismissFindingRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeDismissFindingRequestFromJson(json);
}

@freezed
abstract class WardrobeDismissFindingResponse
    with _$WardrobeDismissFindingResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeDismissFindingResponse({
    @Default(true) bool dismissed,
  }) = _WardrobeDismissFindingResponse;

  factory WardrobeDismissFindingResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeDismissFindingResponseFromJson(json);
}

@freezed
abstract class WardrobeEvaluateTripResponse
    with _$WardrobeEvaluateTripResponse {
  @JsonSerializable(explicitToJson: true)
  const factory WardrobeEvaluateTripResponse({
    @JsonKey(name: 'findings')
    @Default(<WardrobeRuleFinding>[])
    List<WardrobeRuleFinding> findings,
  }) = _WardrobeEvaluateTripResponse;

  factory WardrobeEvaluateTripResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeEvaluateTripResponseFromJson(json);
}

// ─── Wishlist ─────────────────────────────────────────────────────────────────

abstract final class WardrobeWishlistPriority {
  static const String low = 'low';
  static const String medium = 'medium';
  static const String high = 'high';

  static const List<String> values = [low, medium, high];
}

abstract final class WardrobeWishlistAvailability {
  static const String inStock = 'in_stock';
  static const String backorder = 'backorder';
  static const String discontinued = 'discontinued';

  static const List<String> values = [inStock, backorder, discontinued];
}

@freezed
abstract class WardrobeWishlistItem with _$WardrobeWishlistItem {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeWishlistItem({
    required String id,
    required String groupId,
    required String product,
    String? url,
    String? desiredSize,
    String? desiredColour,
    String? fabricNote,
    @Default(0) int targetPriceMinor,
    @Default('EUR') String currency,
    @Default(WardrobeWishlistPriority.medium) String priority,
    String? reason,
    @Default(0) int expectedOutfitCount,
    @Default(WardrobeWishlistAvailability.inStock) String availability,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? purchaseDeadline,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? fulfilledAt,
    String? sourceFulfillmentItemId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime updatedAt,
  }) = _WardrobeWishlistItem;

  factory WardrobeWishlistItem.fromJson(Map<String, dynamic> json) =>
      _$WardrobeWishlistItemFromJson(json);
}

/// Body of `POST /wishlist` and `PUT /wishlist/{id}`. The PUT is a full
/// replace, so updates send this complete request too. Money is in integer
/// minor units (cents).
@freezed
abstract class WardrobeWishlistWriteRequest
    with _$WardrobeWishlistWriteRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeWishlistWriteRequest({
    required String product,
    String? url,
    String? desiredSize,
    String? desiredColour,
    String? fabricNote,
    @Default(0) int targetPriceMinor,
    @Default('EUR') String currency,
    @Default(WardrobeWishlistPriority.medium) String priority,
    String? reason,
    @Default(0) int expectedOutfitCount,
    @Default(WardrobeWishlistAvailability.inStock) String availability,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? purchaseDeadline,
  }) = _WardrobeWishlistWriteRequest;

  factory WardrobeWishlistWriteRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeWishlistWriteRequestFromJson(json);
}

@freezed
abstract class WardrobePriceEvent with _$WardrobePriceEvent {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePriceEvent({
    required String id,
    required String wishlistItemId,
    required int priceMinor,
    required String currency,
    required String source,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime observedAt,
  }) = _WardrobePriceEvent;

  factory WardrobePriceEvent.fromJson(Map<String, dynamic> json) =>
      _$WardrobePriceEventFromJson(json);
}

@freezed
abstract class WardrobeAddPriceEventRequest
    with _$WardrobeAddPriceEventRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeAddPriceEventRequest({
    required int priceMinor,
    required String currency,
    required String source,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? observedAt,
  }) = _WardrobeAddPriceEventRequest;

  factory WardrobeAddPriceEventRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeAddPriceEventRequestFromJson(json);
}

@freezed
abstract class WardrobeWishlistDetailResponse
    with _$WardrobeWishlistDetailResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeWishlistDetailResponse({
    required WardrobeWishlistItem item,
    @Default(<WardrobePriceEvent>[]) List<WardrobePriceEvent> priceLog,
    @Default(<WardrobeRuleFinding>[]) List<WardrobeRuleFinding> advice,
  }) = _WardrobeWishlistDetailResponse;

  factory WardrobeWishlistDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeWishlistDetailResponseFromJson(json);
}

@freezed
abstract class WardrobeWishlistListResponse
    with _$WardrobeWishlistListResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeWishlistListResponse({
    @Default(<WardrobeWishlistItem>[]) List<WardrobeWishlistItem> items,
    // WR45: `GET /wishlist?limit=&offset=` pages; true when more rows follow.
    @Default(false) bool hasMore,
  }) = _WardrobeWishlistListResponse;

  factory WardrobeWishlistListResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeWishlistListResponseFromJson(json);
}

@freezed
abstract class WardrobeWishlistDeleteResponse
    with _$WardrobeWishlistDeleteResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeWishlistDeleteResponse({
    required bool deleted,
    required String id,
  }) = _WardrobeWishlistDeleteResponse;

  factory WardrobeWishlistDeleteResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeWishlistDeleteResponseFromJson(json);
}

@freezed
abstract class WardrobeWishlistPriceEventsResponse
    with _$WardrobeWishlistPriceEventsResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeWishlistPriceEventsResponse({
    @Default(<WardrobePriceEvent>[]) List<WardrobePriceEvent> priceEvents,
  }) = _WardrobeWishlistPriceEventsResponse;

  factory WardrobeWishlistPriceEventsResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$WardrobeWishlistPriceEventsResponseFromJson(json);
}

@freezed
abstract class WardrobeWishlistAdviceResponse
    with _$WardrobeWishlistAdviceResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeWishlistAdviceResponse({
    @Default(<WardrobeRuleFinding>[]) List<WardrobeRuleFinding> advice,
  }) = _WardrobeWishlistAdviceResponse;

  factory WardrobeWishlistAdviceResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeWishlistAdviceResponseFromJson(json);
}

@freezed
abstract class WardrobeWishlistFulfillRequest
    with _$WardrobeWishlistFulfillRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeWishlistFulfillRequest({required String sourceItemId}) =
      _WardrobeWishlistFulfillRequest;

  factory WardrobeWishlistFulfillRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeWishlistFulfillRequestFromJson(json);
}

// ─── Resale ───────────────────────────────────────────────────────────────────

abstract final class WardrobeResaleStatus {
  static const String draft = 'draft';
  static const String listed = 'listed';
  static const String sold = 'sold';
  static const String delisted = 'delisted';

  static const List<String> values = [draft, listed, sold, delisted];
}

abstract final class WardrobeResaleShape {
  static const String kleinanzeigen = 'kleinanzeigen';
  static const String vinted = 'vinted';
  static const String ebay = 'ebay';

  static const List<String> values = [kleinanzeigen, vinted, ebay];
}

@freezed
abstract class WardrobeResaleListing with _$WardrobeResaleListing {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeResaleListing({
    required String id,
    required String itemId,
    required String groupId,
    @Default(WardrobeResaleStatus.draft) String status,
    String? title,
    String? description,
    String? customDescription,
    String? platform,
    String? listingUrl,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? listingDate,
    @Default(0) int initialAskingPriceMinor,
    @Default(0) int currentAskingPriceMinor,
    int? minPriceMinor,
    @Default('EUR') String currency,
    int? salePriceMinor,
    int? feesMinor,
    int? shippingMinor,
    int? netProceedsMinor,
    int? profitLossMinor,
    @Default(false) bool hasPurchase,
    int? originalPurchasePriceMinor,
    String? buyer,
    String? tracking,
    String? paymentStatus,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? soldAt,
    @Default(false) bool forced,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? delistedAt,
    // Seller-declared condition ("" / null = not stated) and the backend's
    // suggested asking price (null when no purchase price is recorded).
    String? condition,
    String? suggestedCondition,
    int? suggestedPriceMinor,
    String? suggestedCurrency,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime updatedAt,
  }) = _WardrobeResaleListing;

  factory WardrobeResaleListing.fromJson(Map<String, dynamic> json) =>
      _$WardrobeResaleListingFromJson(json);
}

@freezed
abstract class WardrobeResalePriceEvent with _$WardrobeResalePriceEvent {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeResalePriceEvent({
    required String id,
    required String listingId,
    required int askingPriceMinor,
    String? reason,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime changedAt,
  }) = _WardrobeResalePriceEvent;

  factory WardrobeResalePriceEvent.fromJson(Map<String, dynamic> json) =>
      _$WardrobeResalePriceEventFromJson(json);
}

@freezed
abstract class WardrobeResaleGetListingResponse
    with _$WardrobeResaleGetListingResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeResaleGetListingResponse({
    WardrobeResaleListing? listing,
    @Default(<WardrobeResalePriceEvent>[])
    List<WardrobeResalePriceEvent> priceHistory,
  }) = _WardrobeResaleGetListingResponse;

  factory WardrobeResaleGetListingResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$WardrobeResaleGetListingResponseFromJson(json);
}

@freezed
abstract class WardrobeResaleCreateListingRequest
    with _$WardrobeResaleCreateListingRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeResaleCreateListingRequest({
    String? itemId,
    required String title,
    @Default('') String description,
    @Default('') String customDescription,
    @Default('') String platform,
    @Default('') String listingUrl,
    required int initialAskingPriceMinor,
    int? minPriceMinor,
    String? condition,
  }) = _WardrobeResaleCreateListingRequest;

  factory WardrobeResaleCreateListingRequest.fromJson(
    Map<String, dynamic> json,
  ) => _$WardrobeResaleCreateListingRequestFromJson(json);
}

@freezed
abstract class WardrobeResaleUpdateListingRequest
    with _$WardrobeResaleUpdateListingRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeResaleUpdateListingRequest({
    String? title,
    String? description,
    String? customDescription,
    String? platform,
    String? listingUrl,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? listingDate,
    int? minPriceMinor,
    String? condition,

    /// Only `listed` is accepted: moves a draft or delisted listing to listed
    /// (WR19). A draft also becomes listed when [platform] is set.
    @JsonKey(includeIfNull: false) String? status,
  }) = _WardrobeResaleUpdateListingRequest;

  factory WardrobeResaleUpdateListingRequest.fromJson(
    Map<String, dynamic> json,
  ) => _$WardrobeResaleUpdateListingRequestFromJson(json);
}

@freezed
abstract class WardrobeResaleReducePriceRequest
    with _$WardrobeResaleReducePriceRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeResaleReducePriceRequest({
    required int newAskingPriceMinor,
    required String reason,
  }) = _WardrobeResaleReducePriceRequest;

  factory WardrobeResaleReducePriceRequest.fromJson(
    Map<String, dynamic> json,
  ) => _$WardrobeResaleReducePriceRequestFromJson(json);
}

@freezed
abstract class WardrobeResaleMarkSoldRequest
    with _$WardrobeResaleMarkSoldRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeResaleMarkSoldRequest({
    required int salePriceMinor,
    @Default(0) int feesMinor,
    @Default(0) int shippingMinor,
    @Default('') String buyer,
    @Default('') String tracking,
    @Default('') String paymentStatus,
    @Default(false) bool forceSell,
    String? actorId,
  }) = _WardrobeResaleMarkSoldRequest;

  factory WardrobeResaleMarkSoldRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeResaleMarkSoldRequestFromJson(json);
}

@freezed
abstract class WardrobeResaleWarning with _$WardrobeResaleWarning {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeResaleWarning({
    required String code,
    required String message,
    int? netMinor,
    int? minMinor,
  }) = _WardrobeResaleWarning;

  factory WardrobeResaleWarning.fromJson(Map<String, dynamic> json) =>
      _$WardrobeResaleWarningFromJson(json);
}

@freezed
abstract class WardrobeResaleMarkSoldResponse
    with _$WardrobeResaleMarkSoldResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeResaleMarkSoldResponse({
    WardrobeResaleListing? listing,
    @Default(<WardrobeResaleWarning>[]) List<WardrobeResaleWarning> warnings,
  }) = _WardrobeResaleMarkSoldResponse;

  factory WardrobeResaleMarkSoldResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeResaleMarkSoldResponseFromJson(json);
}

@freezed
abstract class WardrobeResaleAddPhotoRequest
    with _$WardrobeResaleAddPhotoRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeResaleAddPhotoRequest({required String photoMetaId}) =
      _WardrobeResaleAddPhotoRequest;

  factory WardrobeResaleAddPhotoRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeResaleAddPhotoRequestFromJson(json);
}

// ─── Dedup & Similarity Detection ─────────────────────────────────────────────

abstract final class WardrobeDedupSignalKind {
  static const String exact = 'exact';
  static const String perceptual = 'perceptual';

  static const List<String> values = [exact, perceptual];
}

@freezed
abstract class WardrobeDedupCompareRequest with _$WardrobeDedupCompareRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeDedupCompareRequest({
    required String itemId,
    @Default('') String url,
    @Default('') String productCode,
    @Default('') String barcode,
  }) = _WardrobeDedupCompareRequest;

  factory WardrobeDedupCompareRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeDedupCompareRequestFromJson(json);
}

@freezed
abstract class WardrobeDedupEvidence with _$WardrobeDedupEvidence {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeDedupEvidence({
    required String key,
    required String canonical,
    required String onSource,
    required String onMatch,
  }) = _WardrobeDedupEvidence;

  factory WardrobeDedupEvidence.fromJson(Map<String, dynamic> json) =>
      _$WardrobeDedupEvidenceFromJson(json);
}

@freezed
abstract class WardrobeDedupMatch with _$WardrobeDedupMatch {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeDedupMatch({
    @Default(WardrobeDedupSignalKind.exact) String signalKind,
    required String candidateId,
    required String candidateName,
    @Default(<WardrobeDedupEvidence>[]) List<WardrobeDedupEvidence> evidence,
    @Default(false) bool isDismissed,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? dismissedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime detectedAt,
  }) = _WardrobeDedupMatch;

  factory WardrobeDedupMatch.fromJson(Map<String, dynamic> json) =>
      _$WardrobeDedupMatchFromJson(json);
}

@freezed
abstract class WardrobeDedupDismissRequest with _$WardrobeDedupDismissRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeDedupDismissRequest({
    required String sourceItemId,
    required String candidateItemId,
    @Default(WardrobeDedupSignalKind.exact) String signalKind,
  }) = _WardrobeDedupDismissRequest;

  factory WardrobeDedupDismissRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeDedupDismissRequestFromJson(json);
}

@freezed
abstract class WardrobeDedupFlagStatus with _$WardrobeDedupFlagStatus {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeDedupFlagStatus({
    @Default(false) bool enabled,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastMeasuredAt,
    double? lastPrecision,
    double? lastRecall,
    int? lastCorpusSize,
    int? lastThreshold,
    @Default(false) bool qualifiesToEnable,
  }) = _WardrobeDedupFlagStatus;

  factory WardrobeDedupFlagStatus.fromJson(Map<String, dynamic> json) =>
      _$WardrobeDedupFlagStatusFromJson(json);
}

@freezed
abstract class WardrobeDedupFlagRequest with _$WardrobeDedupFlagRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeDedupFlagRequest({required bool enabled}) =
      _WardrobeDedupFlagRequest;

  factory WardrobeDedupFlagRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeDedupFlagRequestFromJson(json);
}

@freezed
abstract class WardrobeDedupLogPrecisionRequest
    with _$WardrobeDedupLogPrecisionRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeDedupLogPrecisionRequest({
    required int corpusSize,
    required int thresholdDhash,
    required double precision,
    required double recall,
    required int truePositive,
    required int falsePositive,
    required int trueNegative,
    required int falseNegative,
    required String corpusSource,
  }) = _WardrobeDedupLogPrecisionRequest;

  factory WardrobeDedupLogPrecisionRequest.fromJson(
    Map<String, dynamic> json,
  ) => _$WardrobeDedupLogPrecisionRequestFromJson(json);
}
