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
class WsEvent with _$WsEvent {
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

  factory WsEvent.fromJson(Map<String, dynamic> json) =>
      _$WsEventFromJson(json);
}
