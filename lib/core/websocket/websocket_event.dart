// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'websocket_event.freezed.dart';
part 'websocket_event.g.dart';

/// Typed WebSocket event union received from the Hoomi backend.
///
/// Each variant maps to a distinct server-pushed event. The [fromJson]
/// factory uses the freezed-generated discriminator to pick the right
/// constructor automatically.
@freezed
sealed class WsEvent with _$WsEvent {
  /// An item was created in the current collection.
  const factory WsEvent.itemCreated({required String itemId}) =
      WsEventItemCreated;

  /// An existing item was updated.
  const factory WsEvent.itemUpdated({required String itemId}) =
      WsEventItemUpdated;

  /// An item was deleted.
  const factory WsEvent.itemDeleted({required String itemId}) =
      WsEventItemDeleted;

  /// A location was created, updated, or deleted.
  const factory WsEvent.locationMutated() = WsEventLocationMutated;

  /// A tag was created, updated, or deleted.
  const factory WsEvent.tagMutated() = WsEventTagMutated;

  /// A maintenance record was created, updated, or deleted.
  const factory WsEvent.maintenanceMutated() = WsEventMaintenanceMutated;

  /// A new notification was received.
  const factory WsEvent.notificationReceived() = WsEventNotificationReceived;

  /// A food item or batch was created, updated, or deleted.
  const factory WsEvent.foodMutated() = WsEventFoodMutated;

  /// A supplies item or batch was created, updated, or deleted.
  const factory WsEvent.suppliesMutated() = WsEventSuppliesMutated;

  /// A shopping list or its items were created, updated, deleted, or completed.
  const factory WsEvent.shoppingMutated() = WsEventShoppingMutated;

  /// A recipe, ingredient, step, or meal plan entry was created, updated, or deleted.
  const factory WsEvent.recipeMutated() = WsEventRecipeMutated;

  /// An item template was created, updated, duplicated, or deleted
  /// (server topic `template.mutation`, no payload).
  const factory WsEvent.templateMutated() = WsEventTemplateMutated;

  // Payload topics below: the variant name is derived from the topic
  // (`subscriptions.mutation` → `subscriptionsMutation`), so the payload's
  // fields decode as-is. Every field is optional — bulk writes omit `id`, and
  // a reconnect resync emits the variant with no fields at all.

  /// A tracked subscription was written (server topic
  /// `subscriptions.mutation`, payload `{id?, action}`).
  const factory WsEvent.subscriptionsMutation({String? id, String? action}) =
      WsEventSubscriptionsMutation;

  /// Any wardrobe write (server topic `wardrobe.mutation`, payload
  /// `{entity, action, id?}`). Item writes also send `item.mutation`.
  const factory WsEvent.wardrobeMutation({
    String? entity,
    String? action,
    String? id,
  }) = WsEventWardrobeMutation;

  /// An outfit plan was written (server topic `wardrobe.plan.mutation`).
  const factory WsEvent.wardrobePlanMutation({
    String? entity,
    String? action,
    String? id,
  }) = WsEventWardrobePlanMutation;

  /// A trip, its pack list or its warnings were written (server topic
  /// `wardrobe.trip.mutation`; `id` is the trip id).
  const factory WsEvent.wardrobeTripMutation({
    String? entity,
    String? action,
    String? id,
  }) = WsEventWardrobeTripMutation;

  /// A wishlist entry was written (server topic `wardrobe.wishlist.mutation`).
  const factory WsEvent.wardrobeWishlistMutation({
    String? entity,
    String? action,
    String? id,
  }) = WsEventWardrobeWishlistMutation;

  /// A printing spool crossed below the group's low-stock threshold
  /// (server topic `printing.spool.low`).
  const factory WsEvent.printingSpoolLow({
    required String spoolId,
    required String filamentName,
    @Default(0.0) double percentRemaining,
    @Default(0.0) double weightRemaining,
  }) = WsEventPrintingSpoolLow;

  /// A printing spool reached 0% remaining (server topic
  /// `printing.spool.empty`).
  const factory WsEvent.printingSpoolEmpty({
    required String spoolId,
    required String filamentName,
  }) = WsEventPrintingSpoolEmpty;

  /// A printing spool was updated (server topic `printing.spool.updated`).
  /// Phase 151: clients use the previous/current autoArchived flags plus
  /// the group's `autoArchiveEmpty` setting to decide whether to surface
  /// an "auto-archived" snackbar.
  const factory WsEvent.printingSpoolUpdated({
    required String spoolId,
    required String filamentName,
    @Default(false) bool previousAutoArchived,
    @Default(false) bool autoArchived,
    @Default(true) bool autoArchiveEmpty,
  }) = WsEventPrintingSpoolUpdated;

  // ─── Phase 154: 16 new durable WS topics from backend v1.3 § DOC-02 ───────
  // The runtimeType discriminator is the camelCase Dart factory name. The
  // backend emits the same strings as JSON `runtimeType`. Wire payload
  // fields are emitted by the generated `.g.dart` using the Dart field
  // names verbatim (no snake_case transform unless `@JsonKey(name: ...)`
  // is used) — the existing variants and DOC-02 payloads already agree on
  // camelCase.

  const factory WsEvent.printingFilamentCreated({
    required String id,
    required String name,
    required String material,
    String? manufacturerId,
  }) = WsEventPrintingFilamentCreated;

  const factory WsEvent.printingFilamentUpdated({required String id}) =
      WsEventPrintingFilamentUpdated;

  const factory WsEvent.printingFilamentDeleted({required String id}) =
      WsEventPrintingFilamentDeleted;

  const factory WsEvent.printingManufacturerCreated({
    required String id,
    required String name,
  }) = WsEventPrintingManufacturerCreated;

  const factory WsEvent.printingManufacturerUpdated({required String id}) =
      WsEventPrintingManufacturerUpdated;

  const factory WsEvent.printingManufacturerDeleted({required String id}) =
      WsEventPrintingManufacturerDeleted;

  const factory WsEvent.printingSpoolCreated({
    required String id,
    required String filamentId,
    required double weightTotal,
  }) = WsEventPrintingSpoolCreated;

  const factory WsEvent.printingSpoolDeleted({required String id}) =
      WsEventPrintingSpoolDeleted;

  /// Aggregate event covering N spool ids with a single `action`. Phase 154
  /// triggers one list invalidation + N detail-family invalidations
  /// regardless of action — action-aware patching would require re-fetching
  /// the affected rows and diffing the local cache; a full refetch is
  /// simpler and the list provider's auto-load covers it.
  const factory WsEvent.printingSpoolBatch({
    required String action,
    required List<String> ids,
  }) = WsEventPrintingSpoolBatch;

  const factory WsEvent.printingPrinterCreated({
    required String id,
    required String name,
    String? moonrakerUrl,
  }) = WsEventPrintingPrinterCreated;

  /// Auto-tracked print usage needs the user (server topic
  /// `printing.usage.review`). [kind] is `pending` (queued, no spool) or
  /// `review` (charged but flagged). [reason] is free text: display only.
  const factory WsEvent.printingUsageReview({
    @Default('') String kind,
    @Default('') String printerId,
    @Default('') String printerName,
    @Default('') String jobName,
    @Default('') String reason,
  }) = WsEventPrintingUsageReview;

  const factory WsEvent.printingPrinterUpdated({required String id}) =
      WsEventPrintingPrinterUpdated;

  const factory WsEvent.printingPrinterDeleted({required String id}) =
      WsEventPrintingPrinterDeleted;

  const factory WsEvent.printingSettingsUpdated({required String groupId}) =
      WsEventPrintingSettingsUpdated;

  const factory WsEvent.printingLabelPresetCreated({
    required String id,
    required String name,
  }) = WsEventPrintingLabelPresetCreated;

  const factory WsEvent.printingLabelPresetUpdated({required String id}) =
      WsEventPrintingLabelPresetUpdated;

  const factory WsEvent.printingLabelPresetDeleted({required String id}) =
      WsEventPrintingLabelPresetDeleted;

  factory WsEvent.fromJson(Map<String, dynamic> json) =>
      _$WsEventFromJson(json);
}
