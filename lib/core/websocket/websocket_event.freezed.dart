// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'websocket_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
WsEvent _$WsEventFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'itemCreated':
          return WsEventItemCreated.fromJson(
            json
          );
                case 'itemUpdated':
          return WsEventItemUpdated.fromJson(
            json
          );
                case 'itemDeleted':
          return WsEventItemDeleted.fromJson(
            json
          );
                case 'locationMutated':
          return WsEventLocationMutated.fromJson(
            json
          );
                case 'tagMutated':
          return WsEventTagMutated.fromJson(
            json
          );
                case 'maintenanceMutated':
          return WsEventMaintenanceMutated.fromJson(
            json
          );
                case 'notificationReceived':
          return WsEventNotificationReceived.fromJson(
            json
          );
                case 'foodMutated':
          return WsEventFoodMutated.fromJson(
            json
          );
                case 'suppliesMutated':
          return WsEventSuppliesMutated.fromJson(
            json
          );
                case 'shoppingMutated':
          return WsEventShoppingMutated.fromJson(
            json
          );
                case 'recipeMutated':
          return WsEventRecipeMutated.fromJson(
            json
          );
                case 'templateMutated':
          return WsEventTemplateMutated.fromJson(
            json
          );
                case 'subscriptionsMutation':
          return WsEventSubscriptionsMutation.fromJson(
            json
          );
                case 'wardrobeMutation':
          return WsEventWardrobeMutation.fromJson(
            json
          );
                case 'wardrobePlanMutation':
          return WsEventWardrobePlanMutation.fromJson(
            json
          );
                case 'wardrobeTripMutation':
          return WsEventWardrobeTripMutation.fromJson(
            json
          );
                case 'wardrobeWishlistMutation':
          return WsEventWardrobeWishlistMutation.fromJson(
            json
          );
                case 'printingSpoolLow':
          return WsEventPrintingSpoolLow.fromJson(
            json
          );
                case 'printingSpoolEmpty':
          return WsEventPrintingSpoolEmpty.fromJson(
            json
          );
                case 'printingSpoolUpdated':
          return WsEventPrintingSpoolUpdated.fromJson(
            json
          );
                case 'printingFilamentCreated':
          return WsEventPrintingFilamentCreated.fromJson(
            json
          );
                case 'printingFilamentUpdated':
          return WsEventPrintingFilamentUpdated.fromJson(
            json
          );
                case 'printingFilamentDeleted':
          return WsEventPrintingFilamentDeleted.fromJson(
            json
          );
                case 'printingManufacturerCreated':
          return WsEventPrintingManufacturerCreated.fromJson(
            json
          );
                case 'printingManufacturerUpdated':
          return WsEventPrintingManufacturerUpdated.fromJson(
            json
          );
                case 'printingManufacturerDeleted':
          return WsEventPrintingManufacturerDeleted.fromJson(
            json
          );
                case 'printingSpoolCreated':
          return WsEventPrintingSpoolCreated.fromJson(
            json
          );
                case 'printingSpoolDeleted':
          return WsEventPrintingSpoolDeleted.fromJson(
            json
          );
                case 'printingSpoolBatch':
          return WsEventPrintingSpoolBatch.fromJson(
            json
          );
                case 'printingPrinterCreated':
          return WsEventPrintingPrinterCreated.fromJson(
            json
          );
                case 'printingUsageReview':
          return WsEventPrintingUsageReview.fromJson(
            json
          );
                case 'printingPrinterUpdated':
          return WsEventPrintingPrinterUpdated.fromJson(
            json
          );
                case 'printingPrinterDeleted':
          return WsEventPrintingPrinterDeleted.fromJson(
            json
          );
                case 'printingSettingsUpdated':
          return WsEventPrintingSettingsUpdated.fromJson(
            json
          );
                case 'printingLabelPresetCreated':
          return WsEventPrintingLabelPresetCreated.fromJson(
            json
          );
                case 'printingLabelPresetUpdated':
          return WsEventPrintingLabelPresetUpdated.fromJson(
            json
          );
                case 'printingLabelPresetDeleted':
          return WsEventPrintingLabelPresetDeleted.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'WsEvent',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$WsEvent {



  /// Serializes this WsEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEvent);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WsEvent()';
}


}

/// @nodoc
class $WsEventCopyWith<$Res>  {
$WsEventCopyWith(WsEvent _, $Res Function(WsEvent) __);
}


/// Adds pattern-matching-related methods to [WsEvent].
extension WsEventPatterns on WsEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( WsEventItemCreated value)?  itemCreated,TResult Function( WsEventItemUpdated value)?  itemUpdated,TResult Function( WsEventItemDeleted value)?  itemDeleted,TResult Function( WsEventLocationMutated value)?  locationMutated,TResult Function( WsEventTagMutated value)?  tagMutated,TResult Function( WsEventMaintenanceMutated value)?  maintenanceMutated,TResult Function( WsEventNotificationReceived value)?  notificationReceived,TResult Function( WsEventFoodMutated value)?  foodMutated,TResult Function( WsEventSuppliesMutated value)?  suppliesMutated,TResult Function( WsEventShoppingMutated value)?  shoppingMutated,TResult Function( WsEventRecipeMutated value)?  recipeMutated,TResult Function( WsEventTemplateMutated value)?  templateMutated,TResult Function( WsEventSubscriptionsMutation value)?  subscriptionsMutation,TResult Function( WsEventWardrobeMutation value)?  wardrobeMutation,TResult Function( WsEventWardrobePlanMutation value)?  wardrobePlanMutation,TResult Function( WsEventWardrobeTripMutation value)?  wardrobeTripMutation,TResult Function( WsEventWardrobeWishlistMutation value)?  wardrobeWishlistMutation,TResult Function( WsEventPrintingSpoolLow value)?  printingSpoolLow,TResult Function( WsEventPrintingSpoolEmpty value)?  printingSpoolEmpty,TResult Function( WsEventPrintingSpoolUpdated value)?  printingSpoolUpdated,TResult Function( WsEventPrintingFilamentCreated value)?  printingFilamentCreated,TResult Function( WsEventPrintingFilamentUpdated value)?  printingFilamentUpdated,TResult Function( WsEventPrintingFilamentDeleted value)?  printingFilamentDeleted,TResult Function( WsEventPrintingManufacturerCreated value)?  printingManufacturerCreated,TResult Function( WsEventPrintingManufacturerUpdated value)?  printingManufacturerUpdated,TResult Function( WsEventPrintingManufacturerDeleted value)?  printingManufacturerDeleted,TResult Function( WsEventPrintingSpoolCreated value)?  printingSpoolCreated,TResult Function( WsEventPrintingSpoolDeleted value)?  printingSpoolDeleted,TResult Function( WsEventPrintingSpoolBatch value)?  printingSpoolBatch,TResult Function( WsEventPrintingPrinterCreated value)?  printingPrinterCreated,TResult Function( WsEventPrintingUsageReview value)?  printingUsageReview,TResult Function( WsEventPrintingPrinterUpdated value)?  printingPrinterUpdated,TResult Function( WsEventPrintingPrinterDeleted value)?  printingPrinterDeleted,TResult Function( WsEventPrintingSettingsUpdated value)?  printingSettingsUpdated,TResult Function( WsEventPrintingLabelPresetCreated value)?  printingLabelPresetCreated,TResult Function( WsEventPrintingLabelPresetUpdated value)?  printingLabelPresetUpdated,TResult Function( WsEventPrintingLabelPresetDeleted value)?  printingLabelPresetDeleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case WsEventItemCreated() when itemCreated != null:
return itemCreated(_that);case WsEventItemUpdated() when itemUpdated != null:
return itemUpdated(_that);case WsEventItemDeleted() when itemDeleted != null:
return itemDeleted(_that);case WsEventLocationMutated() when locationMutated != null:
return locationMutated(_that);case WsEventTagMutated() when tagMutated != null:
return tagMutated(_that);case WsEventMaintenanceMutated() when maintenanceMutated != null:
return maintenanceMutated(_that);case WsEventNotificationReceived() when notificationReceived != null:
return notificationReceived(_that);case WsEventFoodMutated() when foodMutated != null:
return foodMutated(_that);case WsEventSuppliesMutated() when suppliesMutated != null:
return suppliesMutated(_that);case WsEventShoppingMutated() when shoppingMutated != null:
return shoppingMutated(_that);case WsEventRecipeMutated() when recipeMutated != null:
return recipeMutated(_that);case WsEventTemplateMutated() when templateMutated != null:
return templateMutated(_that);case WsEventSubscriptionsMutation() when subscriptionsMutation != null:
return subscriptionsMutation(_that);case WsEventWardrobeMutation() when wardrobeMutation != null:
return wardrobeMutation(_that);case WsEventWardrobePlanMutation() when wardrobePlanMutation != null:
return wardrobePlanMutation(_that);case WsEventWardrobeTripMutation() when wardrobeTripMutation != null:
return wardrobeTripMutation(_that);case WsEventWardrobeWishlistMutation() when wardrobeWishlistMutation != null:
return wardrobeWishlistMutation(_that);case WsEventPrintingSpoolLow() when printingSpoolLow != null:
return printingSpoolLow(_that);case WsEventPrintingSpoolEmpty() when printingSpoolEmpty != null:
return printingSpoolEmpty(_that);case WsEventPrintingSpoolUpdated() when printingSpoolUpdated != null:
return printingSpoolUpdated(_that);case WsEventPrintingFilamentCreated() when printingFilamentCreated != null:
return printingFilamentCreated(_that);case WsEventPrintingFilamentUpdated() when printingFilamentUpdated != null:
return printingFilamentUpdated(_that);case WsEventPrintingFilamentDeleted() when printingFilamentDeleted != null:
return printingFilamentDeleted(_that);case WsEventPrintingManufacturerCreated() when printingManufacturerCreated != null:
return printingManufacturerCreated(_that);case WsEventPrintingManufacturerUpdated() when printingManufacturerUpdated != null:
return printingManufacturerUpdated(_that);case WsEventPrintingManufacturerDeleted() when printingManufacturerDeleted != null:
return printingManufacturerDeleted(_that);case WsEventPrintingSpoolCreated() when printingSpoolCreated != null:
return printingSpoolCreated(_that);case WsEventPrintingSpoolDeleted() when printingSpoolDeleted != null:
return printingSpoolDeleted(_that);case WsEventPrintingSpoolBatch() when printingSpoolBatch != null:
return printingSpoolBatch(_that);case WsEventPrintingPrinterCreated() when printingPrinterCreated != null:
return printingPrinterCreated(_that);case WsEventPrintingUsageReview() when printingUsageReview != null:
return printingUsageReview(_that);case WsEventPrintingPrinterUpdated() when printingPrinterUpdated != null:
return printingPrinterUpdated(_that);case WsEventPrintingPrinterDeleted() when printingPrinterDeleted != null:
return printingPrinterDeleted(_that);case WsEventPrintingSettingsUpdated() when printingSettingsUpdated != null:
return printingSettingsUpdated(_that);case WsEventPrintingLabelPresetCreated() when printingLabelPresetCreated != null:
return printingLabelPresetCreated(_that);case WsEventPrintingLabelPresetUpdated() when printingLabelPresetUpdated != null:
return printingLabelPresetUpdated(_that);case WsEventPrintingLabelPresetDeleted() when printingLabelPresetDeleted != null:
return printingLabelPresetDeleted(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( WsEventItemCreated value)  itemCreated,required TResult Function( WsEventItemUpdated value)  itemUpdated,required TResult Function( WsEventItemDeleted value)  itemDeleted,required TResult Function( WsEventLocationMutated value)  locationMutated,required TResult Function( WsEventTagMutated value)  tagMutated,required TResult Function( WsEventMaintenanceMutated value)  maintenanceMutated,required TResult Function( WsEventNotificationReceived value)  notificationReceived,required TResult Function( WsEventFoodMutated value)  foodMutated,required TResult Function( WsEventSuppliesMutated value)  suppliesMutated,required TResult Function( WsEventShoppingMutated value)  shoppingMutated,required TResult Function( WsEventRecipeMutated value)  recipeMutated,required TResult Function( WsEventTemplateMutated value)  templateMutated,required TResult Function( WsEventSubscriptionsMutation value)  subscriptionsMutation,required TResult Function( WsEventWardrobeMutation value)  wardrobeMutation,required TResult Function( WsEventWardrobePlanMutation value)  wardrobePlanMutation,required TResult Function( WsEventWardrobeTripMutation value)  wardrobeTripMutation,required TResult Function( WsEventWardrobeWishlistMutation value)  wardrobeWishlistMutation,required TResult Function( WsEventPrintingSpoolLow value)  printingSpoolLow,required TResult Function( WsEventPrintingSpoolEmpty value)  printingSpoolEmpty,required TResult Function( WsEventPrintingSpoolUpdated value)  printingSpoolUpdated,required TResult Function( WsEventPrintingFilamentCreated value)  printingFilamentCreated,required TResult Function( WsEventPrintingFilamentUpdated value)  printingFilamentUpdated,required TResult Function( WsEventPrintingFilamentDeleted value)  printingFilamentDeleted,required TResult Function( WsEventPrintingManufacturerCreated value)  printingManufacturerCreated,required TResult Function( WsEventPrintingManufacturerUpdated value)  printingManufacturerUpdated,required TResult Function( WsEventPrintingManufacturerDeleted value)  printingManufacturerDeleted,required TResult Function( WsEventPrintingSpoolCreated value)  printingSpoolCreated,required TResult Function( WsEventPrintingSpoolDeleted value)  printingSpoolDeleted,required TResult Function( WsEventPrintingSpoolBatch value)  printingSpoolBatch,required TResult Function( WsEventPrintingPrinterCreated value)  printingPrinterCreated,required TResult Function( WsEventPrintingUsageReview value)  printingUsageReview,required TResult Function( WsEventPrintingPrinterUpdated value)  printingPrinterUpdated,required TResult Function( WsEventPrintingPrinterDeleted value)  printingPrinterDeleted,required TResult Function( WsEventPrintingSettingsUpdated value)  printingSettingsUpdated,required TResult Function( WsEventPrintingLabelPresetCreated value)  printingLabelPresetCreated,required TResult Function( WsEventPrintingLabelPresetUpdated value)  printingLabelPresetUpdated,required TResult Function( WsEventPrintingLabelPresetDeleted value)  printingLabelPresetDeleted,}){
final _that = this;
switch (_that) {
case WsEventItemCreated():
return itemCreated(_that);case WsEventItemUpdated():
return itemUpdated(_that);case WsEventItemDeleted():
return itemDeleted(_that);case WsEventLocationMutated():
return locationMutated(_that);case WsEventTagMutated():
return tagMutated(_that);case WsEventMaintenanceMutated():
return maintenanceMutated(_that);case WsEventNotificationReceived():
return notificationReceived(_that);case WsEventFoodMutated():
return foodMutated(_that);case WsEventSuppliesMutated():
return suppliesMutated(_that);case WsEventShoppingMutated():
return shoppingMutated(_that);case WsEventRecipeMutated():
return recipeMutated(_that);case WsEventTemplateMutated():
return templateMutated(_that);case WsEventSubscriptionsMutation():
return subscriptionsMutation(_that);case WsEventWardrobeMutation():
return wardrobeMutation(_that);case WsEventWardrobePlanMutation():
return wardrobePlanMutation(_that);case WsEventWardrobeTripMutation():
return wardrobeTripMutation(_that);case WsEventWardrobeWishlistMutation():
return wardrobeWishlistMutation(_that);case WsEventPrintingSpoolLow():
return printingSpoolLow(_that);case WsEventPrintingSpoolEmpty():
return printingSpoolEmpty(_that);case WsEventPrintingSpoolUpdated():
return printingSpoolUpdated(_that);case WsEventPrintingFilamentCreated():
return printingFilamentCreated(_that);case WsEventPrintingFilamentUpdated():
return printingFilamentUpdated(_that);case WsEventPrintingFilamentDeleted():
return printingFilamentDeleted(_that);case WsEventPrintingManufacturerCreated():
return printingManufacturerCreated(_that);case WsEventPrintingManufacturerUpdated():
return printingManufacturerUpdated(_that);case WsEventPrintingManufacturerDeleted():
return printingManufacturerDeleted(_that);case WsEventPrintingSpoolCreated():
return printingSpoolCreated(_that);case WsEventPrintingSpoolDeleted():
return printingSpoolDeleted(_that);case WsEventPrintingSpoolBatch():
return printingSpoolBatch(_that);case WsEventPrintingPrinterCreated():
return printingPrinterCreated(_that);case WsEventPrintingUsageReview():
return printingUsageReview(_that);case WsEventPrintingPrinterUpdated():
return printingPrinterUpdated(_that);case WsEventPrintingPrinterDeleted():
return printingPrinterDeleted(_that);case WsEventPrintingSettingsUpdated():
return printingSettingsUpdated(_that);case WsEventPrintingLabelPresetCreated():
return printingLabelPresetCreated(_that);case WsEventPrintingLabelPresetUpdated():
return printingLabelPresetUpdated(_that);case WsEventPrintingLabelPresetDeleted():
return printingLabelPresetDeleted(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( WsEventItemCreated value)?  itemCreated,TResult? Function( WsEventItemUpdated value)?  itemUpdated,TResult? Function( WsEventItemDeleted value)?  itemDeleted,TResult? Function( WsEventLocationMutated value)?  locationMutated,TResult? Function( WsEventTagMutated value)?  tagMutated,TResult? Function( WsEventMaintenanceMutated value)?  maintenanceMutated,TResult? Function( WsEventNotificationReceived value)?  notificationReceived,TResult? Function( WsEventFoodMutated value)?  foodMutated,TResult? Function( WsEventSuppliesMutated value)?  suppliesMutated,TResult? Function( WsEventShoppingMutated value)?  shoppingMutated,TResult? Function( WsEventRecipeMutated value)?  recipeMutated,TResult? Function( WsEventTemplateMutated value)?  templateMutated,TResult? Function( WsEventSubscriptionsMutation value)?  subscriptionsMutation,TResult? Function( WsEventWardrobeMutation value)?  wardrobeMutation,TResult? Function( WsEventWardrobePlanMutation value)?  wardrobePlanMutation,TResult? Function( WsEventWardrobeTripMutation value)?  wardrobeTripMutation,TResult? Function( WsEventWardrobeWishlistMutation value)?  wardrobeWishlistMutation,TResult? Function( WsEventPrintingSpoolLow value)?  printingSpoolLow,TResult? Function( WsEventPrintingSpoolEmpty value)?  printingSpoolEmpty,TResult? Function( WsEventPrintingSpoolUpdated value)?  printingSpoolUpdated,TResult? Function( WsEventPrintingFilamentCreated value)?  printingFilamentCreated,TResult? Function( WsEventPrintingFilamentUpdated value)?  printingFilamentUpdated,TResult? Function( WsEventPrintingFilamentDeleted value)?  printingFilamentDeleted,TResult? Function( WsEventPrintingManufacturerCreated value)?  printingManufacturerCreated,TResult? Function( WsEventPrintingManufacturerUpdated value)?  printingManufacturerUpdated,TResult? Function( WsEventPrintingManufacturerDeleted value)?  printingManufacturerDeleted,TResult? Function( WsEventPrintingSpoolCreated value)?  printingSpoolCreated,TResult? Function( WsEventPrintingSpoolDeleted value)?  printingSpoolDeleted,TResult? Function( WsEventPrintingSpoolBatch value)?  printingSpoolBatch,TResult? Function( WsEventPrintingPrinterCreated value)?  printingPrinterCreated,TResult? Function( WsEventPrintingUsageReview value)?  printingUsageReview,TResult? Function( WsEventPrintingPrinterUpdated value)?  printingPrinterUpdated,TResult? Function( WsEventPrintingPrinterDeleted value)?  printingPrinterDeleted,TResult? Function( WsEventPrintingSettingsUpdated value)?  printingSettingsUpdated,TResult? Function( WsEventPrintingLabelPresetCreated value)?  printingLabelPresetCreated,TResult? Function( WsEventPrintingLabelPresetUpdated value)?  printingLabelPresetUpdated,TResult? Function( WsEventPrintingLabelPresetDeleted value)?  printingLabelPresetDeleted,}){
final _that = this;
switch (_that) {
case WsEventItemCreated() when itemCreated != null:
return itemCreated(_that);case WsEventItemUpdated() when itemUpdated != null:
return itemUpdated(_that);case WsEventItemDeleted() when itemDeleted != null:
return itemDeleted(_that);case WsEventLocationMutated() when locationMutated != null:
return locationMutated(_that);case WsEventTagMutated() when tagMutated != null:
return tagMutated(_that);case WsEventMaintenanceMutated() when maintenanceMutated != null:
return maintenanceMutated(_that);case WsEventNotificationReceived() when notificationReceived != null:
return notificationReceived(_that);case WsEventFoodMutated() when foodMutated != null:
return foodMutated(_that);case WsEventSuppliesMutated() when suppliesMutated != null:
return suppliesMutated(_that);case WsEventShoppingMutated() when shoppingMutated != null:
return shoppingMutated(_that);case WsEventRecipeMutated() when recipeMutated != null:
return recipeMutated(_that);case WsEventTemplateMutated() when templateMutated != null:
return templateMutated(_that);case WsEventSubscriptionsMutation() when subscriptionsMutation != null:
return subscriptionsMutation(_that);case WsEventWardrobeMutation() when wardrobeMutation != null:
return wardrobeMutation(_that);case WsEventWardrobePlanMutation() when wardrobePlanMutation != null:
return wardrobePlanMutation(_that);case WsEventWardrobeTripMutation() when wardrobeTripMutation != null:
return wardrobeTripMutation(_that);case WsEventWardrobeWishlistMutation() when wardrobeWishlistMutation != null:
return wardrobeWishlistMutation(_that);case WsEventPrintingSpoolLow() when printingSpoolLow != null:
return printingSpoolLow(_that);case WsEventPrintingSpoolEmpty() when printingSpoolEmpty != null:
return printingSpoolEmpty(_that);case WsEventPrintingSpoolUpdated() when printingSpoolUpdated != null:
return printingSpoolUpdated(_that);case WsEventPrintingFilamentCreated() when printingFilamentCreated != null:
return printingFilamentCreated(_that);case WsEventPrintingFilamentUpdated() when printingFilamentUpdated != null:
return printingFilamentUpdated(_that);case WsEventPrintingFilamentDeleted() when printingFilamentDeleted != null:
return printingFilamentDeleted(_that);case WsEventPrintingManufacturerCreated() when printingManufacturerCreated != null:
return printingManufacturerCreated(_that);case WsEventPrintingManufacturerUpdated() when printingManufacturerUpdated != null:
return printingManufacturerUpdated(_that);case WsEventPrintingManufacturerDeleted() when printingManufacturerDeleted != null:
return printingManufacturerDeleted(_that);case WsEventPrintingSpoolCreated() when printingSpoolCreated != null:
return printingSpoolCreated(_that);case WsEventPrintingSpoolDeleted() when printingSpoolDeleted != null:
return printingSpoolDeleted(_that);case WsEventPrintingSpoolBatch() when printingSpoolBatch != null:
return printingSpoolBatch(_that);case WsEventPrintingPrinterCreated() when printingPrinterCreated != null:
return printingPrinterCreated(_that);case WsEventPrintingUsageReview() when printingUsageReview != null:
return printingUsageReview(_that);case WsEventPrintingPrinterUpdated() when printingPrinterUpdated != null:
return printingPrinterUpdated(_that);case WsEventPrintingPrinterDeleted() when printingPrinterDeleted != null:
return printingPrinterDeleted(_that);case WsEventPrintingSettingsUpdated() when printingSettingsUpdated != null:
return printingSettingsUpdated(_that);case WsEventPrintingLabelPresetCreated() when printingLabelPresetCreated != null:
return printingLabelPresetCreated(_that);case WsEventPrintingLabelPresetUpdated() when printingLabelPresetUpdated != null:
return printingLabelPresetUpdated(_that);case WsEventPrintingLabelPresetDeleted() when printingLabelPresetDeleted != null:
return printingLabelPresetDeleted(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String itemId)?  itemCreated,TResult Function( String itemId)?  itemUpdated,TResult Function( String itemId)?  itemDeleted,TResult Function()?  locationMutated,TResult Function()?  tagMutated,TResult Function()?  maintenanceMutated,TResult Function()?  notificationReceived,TResult Function()?  foodMutated,TResult Function()?  suppliesMutated,TResult Function()?  shoppingMutated,TResult Function()?  recipeMutated,TResult Function()?  templateMutated,TResult Function( String? id,  String? action)?  subscriptionsMutation,TResult Function( String? entity,  String? action,  String? id)?  wardrobeMutation,TResult Function( String? entity,  String? action,  String? id)?  wardrobePlanMutation,TResult Function( String? entity,  String? action,  String? id)?  wardrobeTripMutation,TResult Function( String? entity,  String? action,  String? id)?  wardrobeWishlistMutation,TResult Function( String spoolId,  String filamentName,  double percentRemaining,  double weightRemaining)?  printingSpoolLow,TResult Function( String spoolId,  String filamentName)?  printingSpoolEmpty,TResult Function( String spoolId,  String filamentName,  bool previousAutoArchived,  bool autoArchived,  bool autoArchiveEmpty)?  printingSpoolUpdated,TResult Function( String id,  String name,  String material,  String? manufacturerId)?  printingFilamentCreated,TResult Function( String id)?  printingFilamentUpdated,TResult Function( String id)?  printingFilamentDeleted,TResult Function( String id,  String name)?  printingManufacturerCreated,TResult Function( String id)?  printingManufacturerUpdated,TResult Function( String id)?  printingManufacturerDeleted,TResult Function( String id,  String filamentId,  double weightTotal)?  printingSpoolCreated,TResult Function( String id)?  printingSpoolDeleted,TResult Function( String action,  List<String> ids)?  printingSpoolBatch,TResult Function( String id,  String name,  String? moonrakerUrl)?  printingPrinterCreated,TResult Function( String kind,  String printerId,  String printerName,  String jobName,  String reason)?  printingUsageReview,TResult Function( String id)?  printingPrinterUpdated,TResult Function( String id)?  printingPrinterDeleted,TResult Function( String groupId)?  printingSettingsUpdated,TResult Function( String id,  String name)?  printingLabelPresetCreated,TResult Function( String id)?  printingLabelPresetUpdated,TResult Function( String id)?  printingLabelPresetDeleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case WsEventItemCreated() when itemCreated != null:
return itemCreated(_that.itemId);case WsEventItemUpdated() when itemUpdated != null:
return itemUpdated(_that.itemId);case WsEventItemDeleted() when itemDeleted != null:
return itemDeleted(_that.itemId);case WsEventLocationMutated() when locationMutated != null:
return locationMutated();case WsEventTagMutated() when tagMutated != null:
return tagMutated();case WsEventMaintenanceMutated() when maintenanceMutated != null:
return maintenanceMutated();case WsEventNotificationReceived() when notificationReceived != null:
return notificationReceived();case WsEventFoodMutated() when foodMutated != null:
return foodMutated();case WsEventSuppliesMutated() when suppliesMutated != null:
return suppliesMutated();case WsEventShoppingMutated() when shoppingMutated != null:
return shoppingMutated();case WsEventRecipeMutated() when recipeMutated != null:
return recipeMutated();case WsEventTemplateMutated() when templateMutated != null:
return templateMutated();case WsEventSubscriptionsMutation() when subscriptionsMutation != null:
return subscriptionsMutation(_that.id,_that.action);case WsEventWardrobeMutation() when wardrobeMutation != null:
return wardrobeMutation(_that.entity,_that.action,_that.id);case WsEventWardrobePlanMutation() when wardrobePlanMutation != null:
return wardrobePlanMutation(_that.entity,_that.action,_that.id);case WsEventWardrobeTripMutation() when wardrobeTripMutation != null:
return wardrobeTripMutation(_that.entity,_that.action,_that.id);case WsEventWardrobeWishlistMutation() when wardrobeWishlistMutation != null:
return wardrobeWishlistMutation(_that.entity,_that.action,_that.id);case WsEventPrintingSpoolLow() when printingSpoolLow != null:
return printingSpoolLow(_that.spoolId,_that.filamentName,_that.percentRemaining,_that.weightRemaining);case WsEventPrintingSpoolEmpty() when printingSpoolEmpty != null:
return printingSpoolEmpty(_that.spoolId,_that.filamentName);case WsEventPrintingSpoolUpdated() when printingSpoolUpdated != null:
return printingSpoolUpdated(_that.spoolId,_that.filamentName,_that.previousAutoArchived,_that.autoArchived,_that.autoArchiveEmpty);case WsEventPrintingFilamentCreated() when printingFilamentCreated != null:
return printingFilamentCreated(_that.id,_that.name,_that.material,_that.manufacturerId);case WsEventPrintingFilamentUpdated() when printingFilamentUpdated != null:
return printingFilamentUpdated(_that.id);case WsEventPrintingFilamentDeleted() when printingFilamentDeleted != null:
return printingFilamentDeleted(_that.id);case WsEventPrintingManufacturerCreated() when printingManufacturerCreated != null:
return printingManufacturerCreated(_that.id,_that.name);case WsEventPrintingManufacturerUpdated() when printingManufacturerUpdated != null:
return printingManufacturerUpdated(_that.id);case WsEventPrintingManufacturerDeleted() when printingManufacturerDeleted != null:
return printingManufacturerDeleted(_that.id);case WsEventPrintingSpoolCreated() when printingSpoolCreated != null:
return printingSpoolCreated(_that.id,_that.filamentId,_that.weightTotal);case WsEventPrintingSpoolDeleted() when printingSpoolDeleted != null:
return printingSpoolDeleted(_that.id);case WsEventPrintingSpoolBatch() when printingSpoolBatch != null:
return printingSpoolBatch(_that.action,_that.ids);case WsEventPrintingPrinterCreated() when printingPrinterCreated != null:
return printingPrinterCreated(_that.id,_that.name,_that.moonrakerUrl);case WsEventPrintingUsageReview() when printingUsageReview != null:
return printingUsageReview(_that.kind,_that.printerId,_that.printerName,_that.jobName,_that.reason);case WsEventPrintingPrinterUpdated() when printingPrinterUpdated != null:
return printingPrinterUpdated(_that.id);case WsEventPrintingPrinterDeleted() when printingPrinterDeleted != null:
return printingPrinterDeleted(_that.id);case WsEventPrintingSettingsUpdated() when printingSettingsUpdated != null:
return printingSettingsUpdated(_that.groupId);case WsEventPrintingLabelPresetCreated() when printingLabelPresetCreated != null:
return printingLabelPresetCreated(_that.id,_that.name);case WsEventPrintingLabelPresetUpdated() when printingLabelPresetUpdated != null:
return printingLabelPresetUpdated(_that.id);case WsEventPrintingLabelPresetDeleted() when printingLabelPresetDeleted != null:
return printingLabelPresetDeleted(_that.id);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String itemId)  itemCreated,required TResult Function( String itemId)  itemUpdated,required TResult Function( String itemId)  itemDeleted,required TResult Function()  locationMutated,required TResult Function()  tagMutated,required TResult Function()  maintenanceMutated,required TResult Function()  notificationReceived,required TResult Function()  foodMutated,required TResult Function()  suppliesMutated,required TResult Function()  shoppingMutated,required TResult Function()  recipeMutated,required TResult Function()  templateMutated,required TResult Function( String? id,  String? action)  subscriptionsMutation,required TResult Function( String? entity,  String? action,  String? id)  wardrobeMutation,required TResult Function( String? entity,  String? action,  String? id)  wardrobePlanMutation,required TResult Function( String? entity,  String? action,  String? id)  wardrobeTripMutation,required TResult Function( String? entity,  String? action,  String? id)  wardrobeWishlistMutation,required TResult Function( String spoolId,  String filamentName,  double percentRemaining,  double weightRemaining)  printingSpoolLow,required TResult Function( String spoolId,  String filamentName)  printingSpoolEmpty,required TResult Function( String spoolId,  String filamentName,  bool previousAutoArchived,  bool autoArchived,  bool autoArchiveEmpty)  printingSpoolUpdated,required TResult Function( String id,  String name,  String material,  String? manufacturerId)  printingFilamentCreated,required TResult Function( String id)  printingFilamentUpdated,required TResult Function( String id)  printingFilamentDeleted,required TResult Function( String id,  String name)  printingManufacturerCreated,required TResult Function( String id)  printingManufacturerUpdated,required TResult Function( String id)  printingManufacturerDeleted,required TResult Function( String id,  String filamentId,  double weightTotal)  printingSpoolCreated,required TResult Function( String id)  printingSpoolDeleted,required TResult Function( String action,  List<String> ids)  printingSpoolBatch,required TResult Function( String id,  String name,  String? moonrakerUrl)  printingPrinterCreated,required TResult Function( String kind,  String printerId,  String printerName,  String jobName,  String reason)  printingUsageReview,required TResult Function( String id)  printingPrinterUpdated,required TResult Function( String id)  printingPrinterDeleted,required TResult Function( String groupId)  printingSettingsUpdated,required TResult Function( String id,  String name)  printingLabelPresetCreated,required TResult Function( String id)  printingLabelPresetUpdated,required TResult Function( String id)  printingLabelPresetDeleted,}) {final _that = this;
switch (_that) {
case WsEventItemCreated():
return itemCreated(_that.itemId);case WsEventItemUpdated():
return itemUpdated(_that.itemId);case WsEventItemDeleted():
return itemDeleted(_that.itemId);case WsEventLocationMutated():
return locationMutated();case WsEventTagMutated():
return tagMutated();case WsEventMaintenanceMutated():
return maintenanceMutated();case WsEventNotificationReceived():
return notificationReceived();case WsEventFoodMutated():
return foodMutated();case WsEventSuppliesMutated():
return suppliesMutated();case WsEventShoppingMutated():
return shoppingMutated();case WsEventRecipeMutated():
return recipeMutated();case WsEventTemplateMutated():
return templateMutated();case WsEventSubscriptionsMutation():
return subscriptionsMutation(_that.id,_that.action);case WsEventWardrobeMutation():
return wardrobeMutation(_that.entity,_that.action,_that.id);case WsEventWardrobePlanMutation():
return wardrobePlanMutation(_that.entity,_that.action,_that.id);case WsEventWardrobeTripMutation():
return wardrobeTripMutation(_that.entity,_that.action,_that.id);case WsEventWardrobeWishlistMutation():
return wardrobeWishlistMutation(_that.entity,_that.action,_that.id);case WsEventPrintingSpoolLow():
return printingSpoolLow(_that.spoolId,_that.filamentName,_that.percentRemaining,_that.weightRemaining);case WsEventPrintingSpoolEmpty():
return printingSpoolEmpty(_that.spoolId,_that.filamentName);case WsEventPrintingSpoolUpdated():
return printingSpoolUpdated(_that.spoolId,_that.filamentName,_that.previousAutoArchived,_that.autoArchived,_that.autoArchiveEmpty);case WsEventPrintingFilamentCreated():
return printingFilamentCreated(_that.id,_that.name,_that.material,_that.manufacturerId);case WsEventPrintingFilamentUpdated():
return printingFilamentUpdated(_that.id);case WsEventPrintingFilamentDeleted():
return printingFilamentDeleted(_that.id);case WsEventPrintingManufacturerCreated():
return printingManufacturerCreated(_that.id,_that.name);case WsEventPrintingManufacturerUpdated():
return printingManufacturerUpdated(_that.id);case WsEventPrintingManufacturerDeleted():
return printingManufacturerDeleted(_that.id);case WsEventPrintingSpoolCreated():
return printingSpoolCreated(_that.id,_that.filamentId,_that.weightTotal);case WsEventPrintingSpoolDeleted():
return printingSpoolDeleted(_that.id);case WsEventPrintingSpoolBatch():
return printingSpoolBatch(_that.action,_that.ids);case WsEventPrintingPrinterCreated():
return printingPrinterCreated(_that.id,_that.name,_that.moonrakerUrl);case WsEventPrintingUsageReview():
return printingUsageReview(_that.kind,_that.printerId,_that.printerName,_that.jobName,_that.reason);case WsEventPrintingPrinterUpdated():
return printingPrinterUpdated(_that.id);case WsEventPrintingPrinterDeleted():
return printingPrinterDeleted(_that.id);case WsEventPrintingSettingsUpdated():
return printingSettingsUpdated(_that.groupId);case WsEventPrintingLabelPresetCreated():
return printingLabelPresetCreated(_that.id,_that.name);case WsEventPrintingLabelPresetUpdated():
return printingLabelPresetUpdated(_that.id);case WsEventPrintingLabelPresetDeleted():
return printingLabelPresetDeleted(_that.id);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String itemId)?  itemCreated,TResult? Function( String itemId)?  itemUpdated,TResult? Function( String itemId)?  itemDeleted,TResult? Function()?  locationMutated,TResult? Function()?  tagMutated,TResult? Function()?  maintenanceMutated,TResult? Function()?  notificationReceived,TResult? Function()?  foodMutated,TResult? Function()?  suppliesMutated,TResult? Function()?  shoppingMutated,TResult? Function()?  recipeMutated,TResult? Function()?  templateMutated,TResult? Function( String? id,  String? action)?  subscriptionsMutation,TResult? Function( String? entity,  String? action,  String? id)?  wardrobeMutation,TResult? Function( String? entity,  String? action,  String? id)?  wardrobePlanMutation,TResult? Function( String? entity,  String? action,  String? id)?  wardrobeTripMutation,TResult? Function( String? entity,  String? action,  String? id)?  wardrobeWishlistMutation,TResult? Function( String spoolId,  String filamentName,  double percentRemaining,  double weightRemaining)?  printingSpoolLow,TResult? Function( String spoolId,  String filamentName)?  printingSpoolEmpty,TResult? Function( String spoolId,  String filamentName,  bool previousAutoArchived,  bool autoArchived,  bool autoArchiveEmpty)?  printingSpoolUpdated,TResult? Function( String id,  String name,  String material,  String? manufacturerId)?  printingFilamentCreated,TResult? Function( String id)?  printingFilamentUpdated,TResult? Function( String id)?  printingFilamentDeleted,TResult? Function( String id,  String name)?  printingManufacturerCreated,TResult? Function( String id)?  printingManufacturerUpdated,TResult? Function( String id)?  printingManufacturerDeleted,TResult? Function( String id,  String filamentId,  double weightTotal)?  printingSpoolCreated,TResult? Function( String id)?  printingSpoolDeleted,TResult? Function( String action,  List<String> ids)?  printingSpoolBatch,TResult? Function( String id,  String name,  String? moonrakerUrl)?  printingPrinterCreated,TResult? Function( String kind,  String printerId,  String printerName,  String jobName,  String reason)?  printingUsageReview,TResult? Function( String id)?  printingPrinterUpdated,TResult? Function( String id)?  printingPrinterDeleted,TResult? Function( String groupId)?  printingSettingsUpdated,TResult? Function( String id,  String name)?  printingLabelPresetCreated,TResult? Function( String id)?  printingLabelPresetUpdated,TResult? Function( String id)?  printingLabelPresetDeleted,}) {final _that = this;
switch (_that) {
case WsEventItemCreated() when itemCreated != null:
return itemCreated(_that.itemId);case WsEventItemUpdated() when itemUpdated != null:
return itemUpdated(_that.itemId);case WsEventItemDeleted() when itemDeleted != null:
return itemDeleted(_that.itemId);case WsEventLocationMutated() when locationMutated != null:
return locationMutated();case WsEventTagMutated() when tagMutated != null:
return tagMutated();case WsEventMaintenanceMutated() when maintenanceMutated != null:
return maintenanceMutated();case WsEventNotificationReceived() when notificationReceived != null:
return notificationReceived();case WsEventFoodMutated() when foodMutated != null:
return foodMutated();case WsEventSuppliesMutated() when suppliesMutated != null:
return suppliesMutated();case WsEventShoppingMutated() when shoppingMutated != null:
return shoppingMutated();case WsEventRecipeMutated() when recipeMutated != null:
return recipeMutated();case WsEventTemplateMutated() when templateMutated != null:
return templateMutated();case WsEventSubscriptionsMutation() when subscriptionsMutation != null:
return subscriptionsMutation(_that.id,_that.action);case WsEventWardrobeMutation() when wardrobeMutation != null:
return wardrobeMutation(_that.entity,_that.action,_that.id);case WsEventWardrobePlanMutation() when wardrobePlanMutation != null:
return wardrobePlanMutation(_that.entity,_that.action,_that.id);case WsEventWardrobeTripMutation() when wardrobeTripMutation != null:
return wardrobeTripMutation(_that.entity,_that.action,_that.id);case WsEventWardrobeWishlistMutation() when wardrobeWishlistMutation != null:
return wardrobeWishlistMutation(_that.entity,_that.action,_that.id);case WsEventPrintingSpoolLow() when printingSpoolLow != null:
return printingSpoolLow(_that.spoolId,_that.filamentName,_that.percentRemaining,_that.weightRemaining);case WsEventPrintingSpoolEmpty() when printingSpoolEmpty != null:
return printingSpoolEmpty(_that.spoolId,_that.filamentName);case WsEventPrintingSpoolUpdated() when printingSpoolUpdated != null:
return printingSpoolUpdated(_that.spoolId,_that.filamentName,_that.previousAutoArchived,_that.autoArchived,_that.autoArchiveEmpty);case WsEventPrintingFilamentCreated() when printingFilamentCreated != null:
return printingFilamentCreated(_that.id,_that.name,_that.material,_that.manufacturerId);case WsEventPrintingFilamentUpdated() when printingFilamentUpdated != null:
return printingFilamentUpdated(_that.id);case WsEventPrintingFilamentDeleted() when printingFilamentDeleted != null:
return printingFilamentDeleted(_that.id);case WsEventPrintingManufacturerCreated() when printingManufacturerCreated != null:
return printingManufacturerCreated(_that.id,_that.name);case WsEventPrintingManufacturerUpdated() when printingManufacturerUpdated != null:
return printingManufacturerUpdated(_that.id);case WsEventPrintingManufacturerDeleted() when printingManufacturerDeleted != null:
return printingManufacturerDeleted(_that.id);case WsEventPrintingSpoolCreated() when printingSpoolCreated != null:
return printingSpoolCreated(_that.id,_that.filamentId,_that.weightTotal);case WsEventPrintingSpoolDeleted() when printingSpoolDeleted != null:
return printingSpoolDeleted(_that.id);case WsEventPrintingSpoolBatch() when printingSpoolBatch != null:
return printingSpoolBatch(_that.action,_that.ids);case WsEventPrintingPrinterCreated() when printingPrinterCreated != null:
return printingPrinterCreated(_that.id,_that.name,_that.moonrakerUrl);case WsEventPrintingUsageReview() when printingUsageReview != null:
return printingUsageReview(_that.kind,_that.printerId,_that.printerName,_that.jobName,_that.reason);case WsEventPrintingPrinterUpdated() when printingPrinterUpdated != null:
return printingPrinterUpdated(_that.id);case WsEventPrintingPrinterDeleted() when printingPrinterDeleted != null:
return printingPrinterDeleted(_that.id);case WsEventPrintingSettingsUpdated() when printingSettingsUpdated != null:
return printingSettingsUpdated(_that.groupId);case WsEventPrintingLabelPresetCreated() when printingLabelPresetCreated != null:
return printingLabelPresetCreated(_that.id,_that.name);case WsEventPrintingLabelPresetUpdated() when printingLabelPresetUpdated != null:
return printingLabelPresetUpdated(_that.id);case WsEventPrintingLabelPresetDeleted() when printingLabelPresetDeleted != null:
return printingLabelPresetDeleted(_that.id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class WsEventItemCreated implements WsEvent {
  const WsEventItemCreated({required this.itemId,  String? $type}): $type = $type ?? 'itemCreated';
  factory WsEventItemCreated.fromJson(Map<String, dynamic> json) => _$WsEventItemCreatedFromJson(json);

 final  String itemId;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventItemCreatedCopyWith<WsEventItemCreated> get copyWith => _$WsEventItemCreatedCopyWithImpl<WsEventItemCreated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventItemCreatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventItemCreated&&(identical(other.itemId, itemId) || other.itemId == itemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId);
}

@override
String toString() {
    return 'WsEvent.itemCreated(itemId: $itemId)';
}


}

/// @nodoc
abstract mixin class $WsEventItemCreatedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventItemCreatedCopyWith(WsEventItemCreated value, $Res Function(WsEventItemCreated) _then) = _$WsEventItemCreatedCopyWithImpl;
@useResult
$Res call({
 String itemId
});




}
/// @nodoc
class _$WsEventItemCreatedCopyWithImpl<$Res>
    implements $WsEventItemCreatedCopyWith<$Res> {
  _$WsEventItemCreatedCopyWithImpl(this._self, this._then);

  final WsEventItemCreated _self;
  final $Res Function(WsEventItemCreated) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? itemId = null,}) {
  return _then(WsEventItemCreated(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventItemUpdated implements WsEvent {
  const WsEventItemUpdated({required this.itemId,  String? $type}): $type = $type ?? 'itemUpdated';
  factory WsEventItemUpdated.fromJson(Map<String, dynamic> json) => _$WsEventItemUpdatedFromJson(json);

 final  String itemId;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventItemUpdatedCopyWith<WsEventItemUpdated> get copyWith => _$WsEventItemUpdatedCopyWithImpl<WsEventItemUpdated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventItemUpdatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventItemUpdated&&(identical(other.itemId, itemId) || other.itemId == itemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId);
}

@override
String toString() {
    return 'WsEvent.itemUpdated(itemId: $itemId)';
}


}

/// @nodoc
abstract mixin class $WsEventItemUpdatedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventItemUpdatedCopyWith(WsEventItemUpdated value, $Res Function(WsEventItemUpdated) _then) = _$WsEventItemUpdatedCopyWithImpl;
@useResult
$Res call({
 String itemId
});




}
/// @nodoc
class _$WsEventItemUpdatedCopyWithImpl<$Res>
    implements $WsEventItemUpdatedCopyWith<$Res> {
  _$WsEventItemUpdatedCopyWithImpl(this._self, this._then);

  final WsEventItemUpdated _self;
  final $Res Function(WsEventItemUpdated) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? itemId = null,}) {
  return _then(WsEventItemUpdated(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventItemDeleted implements WsEvent {
  const WsEventItemDeleted({required this.itemId,  String? $type}): $type = $type ?? 'itemDeleted';
  factory WsEventItemDeleted.fromJson(Map<String, dynamic> json) => _$WsEventItemDeletedFromJson(json);

 final  String itemId;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventItemDeletedCopyWith<WsEventItemDeleted> get copyWith => _$WsEventItemDeletedCopyWithImpl<WsEventItemDeleted>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventItemDeletedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventItemDeleted&&(identical(other.itemId, itemId) || other.itemId == itemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId);
}

@override
String toString() {
    return 'WsEvent.itemDeleted(itemId: $itemId)';
}


}

/// @nodoc
abstract mixin class $WsEventItemDeletedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventItemDeletedCopyWith(WsEventItemDeleted value, $Res Function(WsEventItemDeleted) _then) = _$WsEventItemDeletedCopyWithImpl;
@useResult
$Res call({
 String itemId
});




}
/// @nodoc
class _$WsEventItemDeletedCopyWithImpl<$Res>
    implements $WsEventItemDeletedCopyWith<$Res> {
  _$WsEventItemDeletedCopyWithImpl(this._self, this._then);

  final WsEventItemDeleted _self;
  final $Res Function(WsEventItemDeleted) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? itemId = null,}) {
  return _then(WsEventItemDeleted(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventLocationMutated implements WsEvent {
  const WsEventLocationMutated({ String? $type}): $type = $type ?? 'locationMutated';
  factory WsEventLocationMutated.fromJson(Map<String, dynamic> json) => _$WsEventLocationMutatedFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$WsEventLocationMutatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventLocationMutated);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WsEvent.locationMutated()';
}


}




/// @nodoc
@JsonSerializable()

class WsEventTagMutated implements WsEvent {
  const WsEventTagMutated({ String? $type}): $type = $type ?? 'tagMutated';
  factory WsEventTagMutated.fromJson(Map<String, dynamic> json) => _$WsEventTagMutatedFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$WsEventTagMutatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventTagMutated);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WsEvent.tagMutated()';
}


}




/// @nodoc
@JsonSerializable()

class WsEventMaintenanceMutated implements WsEvent {
  const WsEventMaintenanceMutated({ String? $type}): $type = $type ?? 'maintenanceMutated';
  factory WsEventMaintenanceMutated.fromJson(Map<String, dynamic> json) => _$WsEventMaintenanceMutatedFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$WsEventMaintenanceMutatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventMaintenanceMutated);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WsEvent.maintenanceMutated()';
}


}




/// @nodoc
@JsonSerializable()

class WsEventNotificationReceived implements WsEvent {
  const WsEventNotificationReceived({ String? $type}): $type = $type ?? 'notificationReceived';
  factory WsEventNotificationReceived.fromJson(Map<String, dynamic> json) => _$WsEventNotificationReceivedFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$WsEventNotificationReceivedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventNotificationReceived);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WsEvent.notificationReceived()';
}


}




/// @nodoc
@JsonSerializable()

class WsEventFoodMutated implements WsEvent {
  const WsEventFoodMutated({ String? $type}): $type = $type ?? 'foodMutated';
  factory WsEventFoodMutated.fromJson(Map<String, dynamic> json) => _$WsEventFoodMutatedFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$WsEventFoodMutatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventFoodMutated);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WsEvent.foodMutated()';
}


}




/// @nodoc
@JsonSerializable()

class WsEventSuppliesMutated implements WsEvent {
  const WsEventSuppliesMutated({ String? $type}): $type = $type ?? 'suppliesMutated';
  factory WsEventSuppliesMutated.fromJson(Map<String, dynamic> json) => _$WsEventSuppliesMutatedFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$WsEventSuppliesMutatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventSuppliesMutated);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WsEvent.suppliesMutated()';
}


}




/// @nodoc
@JsonSerializable()

class WsEventShoppingMutated implements WsEvent {
  const WsEventShoppingMutated({ String? $type}): $type = $type ?? 'shoppingMutated';
  factory WsEventShoppingMutated.fromJson(Map<String, dynamic> json) => _$WsEventShoppingMutatedFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$WsEventShoppingMutatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventShoppingMutated);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WsEvent.shoppingMutated()';
}


}




/// @nodoc
@JsonSerializable()

class WsEventRecipeMutated implements WsEvent {
  const WsEventRecipeMutated({ String? $type}): $type = $type ?? 'recipeMutated';
  factory WsEventRecipeMutated.fromJson(Map<String, dynamic> json) => _$WsEventRecipeMutatedFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$WsEventRecipeMutatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventRecipeMutated);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WsEvent.recipeMutated()';
}


}




/// @nodoc
@JsonSerializable()

class WsEventTemplateMutated implements WsEvent {
  const WsEventTemplateMutated({ String? $type}): $type = $type ?? 'templateMutated';
  factory WsEventTemplateMutated.fromJson(Map<String, dynamic> json) => _$WsEventTemplateMutatedFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$WsEventTemplateMutatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventTemplateMutated);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WsEvent.templateMutated()';
}


}




/// @nodoc
@JsonSerializable()

class WsEventSubscriptionsMutation implements WsEvent {
  const WsEventSubscriptionsMutation({this.id, this.action,  String? $type}): $type = $type ?? 'subscriptionsMutation';
  factory WsEventSubscriptionsMutation.fromJson(Map<String, dynamic> json) => _$WsEventSubscriptionsMutationFromJson(json);

 final  String? id;
 final  String? action;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventSubscriptionsMutationCopyWith<WsEventSubscriptionsMutation> get copyWith => _$WsEventSubscriptionsMutationCopyWithImpl<WsEventSubscriptionsMutation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventSubscriptionsMutationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventSubscriptionsMutation&&(identical(other.id, id) || other.id == id)&&(identical(other.action, action) || other.action == action));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,action);
}

@override
String toString() {
    return 'WsEvent.subscriptionsMutation(id: $id, action: $action)';
}


}

/// @nodoc
abstract mixin class $WsEventSubscriptionsMutationCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventSubscriptionsMutationCopyWith(WsEventSubscriptionsMutation value, $Res Function(WsEventSubscriptionsMutation) _then) = _$WsEventSubscriptionsMutationCopyWithImpl;
@useResult
$Res call({
 String? id, String? action
});




}
/// @nodoc
class _$WsEventSubscriptionsMutationCopyWithImpl<$Res>
    implements $WsEventSubscriptionsMutationCopyWith<$Res> {
  _$WsEventSubscriptionsMutationCopyWithImpl(this._self, this._then);

  final WsEventSubscriptionsMutation _self;
  final $Res Function(WsEventSubscriptionsMutation) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? action = freezed,}) {
  return _then(WsEventSubscriptionsMutation(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventWardrobeMutation implements WsEvent {
  const WsEventWardrobeMutation({this.entity, this.action, this.id,  String? $type}): $type = $type ?? 'wardrobeMutation';
  factory WsEventWardrobeMutation.fromJson(Map<String, dynamic> json) => _$WsEventWardrobeMutationFromJson(json);

 final  String? entity;
 final  String? action;
 final  String? id;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventWardrobeMutationCopyWith<WsEventWardrobeMutation> get copyWith => _$WsEventWardrobeMutationCopyWithImpl<WsEventWardrobeMutation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventWardrobeMutationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventWardrobeMutation&&(identical(other.entity, entity) || other.entity == entity)&&(identical(other.action, action) || other.action == action)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,entity,action,id);
}

@override
String toString() {
    return 'WsEvent.wardrobeMutation(entity: $entity, action: $action, id: $id)';
}


}

/// @nodoc
abstract mixin class $WsEventWardrobeMutationCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventWardrobeMutationCopyWith(WsEventWardrobeMutation value, $Res Function(WsEventWardrobeMutation) _then) = _$WsEventWardrobeMutationCopyWithImpl;
@useResult
$Res call({
 String? entity, String? action, String? id
});




}
/// @nodoc
class _$WsEventWardrobeMutationCopyWithImpl<$Res>
    implements $WsEventWardrobeMutationCopyWith<$Res> {
  _$WsEventWardrobeMutationCopyWithImpl(this._self, this._then);

  final WsEventWardrobeMutation _self;
  final $Res Function(WsEventWardrobeMutation) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entity = freezed,Object? action = freezed,Object? id = freezed,}) {
  return _then(WsEventWardrobeMutation(
entity: freezed == entity ? _self.entity : entity // ignore: cast_nullable_to_non_nullable
as String?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventWardrobePlanMutation implements WsEvent {
  const WsEventWardrobePlanMutation({this.entity, this.action, this.id,  String? $type}): $type = $type ?? 'wardrobePlanMutation';
  factory WsEventWardrobePlanMutation.fromJson(Map<String, dynamic> json) => _$WsEventWardrobePlanMutationFromJson(json);

 final  String? entity;
 final  String? action;
 final  String? id;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventWardrobePlanMutationCopyWith<WsEventWardrobePlanMutation> get copyWith => _$WsEventWardrobePlanMutationCopyWithImpl<WsEventWardrobePlanMutation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventWardrobePlanMutationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventWardrobePlanMutation&&(identical(other.entity, entity) || other.entity == entity)&&(identical(other.action, action) || other.action == action)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,entity,action,id);
}

@override
String toString() {
    return 'WsEvent.wardrobePlanMutation(entity: $entity, action: $action, id: $id)';
}


}

/// @nodoc
abstract mixin class $WsEventWardrobePlanMutationCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventWardrobePlanMutationCopyWith(WsEventWardrobePlanMutation value, $Res Function(WsEventWardrobePlanMutation) _then) = _$WsEventWardrobePlanMutationCopyWithImpl;
@useResult
$Res call({
 String? entity, String? action, String? id
});




}
/// @nodoc
class _$WsEventWardrobePlanMutationCopyWithImpl<$Res>
    implements $WsEventWardrobePlanMutationCopyWith<$Res> {
  _$WsEventWardrobePlanMutationCopyWithImpl(this._self, this._then);

  final WsEventWardrobePlanMutation _self;
  final $Res Function(WsEventWardrobePlanMutation) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entity = freezed,Object? action = freezed,Object? id = freezed,}) {
  return _then(WsEventWardrobePlanMutation(
entity: freezed == entity ? _self.entity : entity // ignore: cast_nullable_to_non_nullable
as String?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventWardrobeTripMutation implements WsEvent {
  const WsEventWardrobeTripMutation({this.entity, this.action, this.id,  String? $type}): $type = $type ?? 'wardrobeTripMutation';
  factory WsEventWardrobeTripMutation.fromJson(Map<String, dynamic> json) => _$WsEventWardrobeTripMutationFromJson(json);

 final  String? entity;
 final  String? action;
 final  String? id;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventWardrobeTripMutationCopyWith<WsEventWardrobeTripMutation> get copyWith => _$WsEventWardrobeTripMutationCopyWithImpl<WsEventWardrobeTripMutation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventWardrobeTripMutationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventWardrobeTripMutation&&(identical(other.entity, entity) || other.entity == entity)&&(identical(other.action, action) || other.action == action)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,entity,action,id);
}

@override
String toString() {
    return 'WsEvent.wardrobeTripMutation(entity: $entity, action: $action, id: $id)';
}


}

/// @nodoc
abstract mixin class $WsEventWardrobeTripMutationCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventWardrobeTripMutationCopyWith(WsEventWardrobeTripMutation value, $Res Function(WsEventWardrobeTripMutation) _then) = _$WsEventWardrobeTripMutationCopyWithImpl;
@useResult
$Res call({
 String? entity, String? action, String? id
});




}
/// @nodoc
class _$WsEventWardrobeTripMutationCopyWithImpl<$Res>
    implements $WsEventWardrobeTripMutationCopyWith<$Res> {
  _$WsEventWardrobeTripMutationCopyWithImpl(this._self, this._then);

  final WsEventWardrobeTripMutation _self;
  final $Res Function(WsEventWardrobeTripMutation) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entity = freezed,Object? action = freezed,Object? id = freezed,}) {
  return _then(WsEventWardrobeTripMutation(
entity: freezed == entity ? _self.entity : entity // ignore: cast_nullable_to_non_nullable
as String?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventWardrobeWishlistMutation implements WsEvent {
  const WsEventWardrobeWishlistMutation({this.entity, this.action, this.id,  String? $type}): $type = $type ?? 'wardrobeWishlistMutation';
  factory WsEventWardrobeWishlistMutation.fromJson(Map<String, dynamic> json) => _$WsEventWardrobeWishlistMutationFromJson(json);

 final  String? entity;
 final  String? action;
 final  String? id;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventWardrobeWishlistMutationCopyWith<WsEventWardrobeWishlistMutation> get copyWith => _$WsEventWardrobeWishlistMutationCopyWithImpl<WsEventWardrobeWishlistMutation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventWardrobeWishlistMutationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventWardrobeWishlistMutation&&(identical(other.entity, entity) || other.entity == entity)&&(identical(other.action, action) || other.action == action)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,entity,action,id);
}

@override
String toString() {
    return 'WsEvent.wardrobeWishlistMutation(entity: $entity, action: $action, id: $id)';
}


}

/// @nodoc
abstract mixin class $WsEventWardrobeWishlistMutationCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventWardrobeWishlistMutationCopyWith(WsEventWardrobeWishlistMutation value, $Res Function(WsEventWardrobeWishlistMutation) _then) = _$WsEventWardrobeWishlistMutationCopyWithImpl;
@useResult
$Res call({
 String? entity, String? action, String? id
});




}
/// @nodoc
class _$WsEventWardrobeWishlistMutationCopyWithImpl<$Res>
    implements $WsEventWardrobeWishlistMutationCopyWith<$Res> {
  _$WsEventWardrobeWishlistMutationCopyWithImpl(this._self, this._then);

  final WsEventWardrobeWishlistMutation _self;
  final $Res Function(WsEventWardrobeWishlistMutation) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entity = freezed,Object? action = freezed,Object? id = freezed,}) {
  return _then(WsEventWardrobeWishlistMutation(
entity: freezed == entity ? _self.entity : entity // ignore: cast_nullable_to_non_nullable
as String?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingSpoolLow implements WsEvent {
  const WsEventPrintingSpoolLow({required this.spoolId, required this.filamentName, this.percentRemaining = 0.0, this.weightRemaining = 0.0,  String? $type}): $type = $type ?? 'printingSpoolLow';
  factory WsEventPrintingSpoolLow.fromJson(Map<String, dynamic> json) => _$WsEventPrintingSpoolLowFromJson(json);

 final  String spoolId;
 final  String filamentName;
@JsonKey() final  double percentRemaining;
@JsonKey() final  double weightRemaining;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingSpoolLowCopyWith<WsEventPrintingSpoolLow> get copyWith => _$WsEventPrintingSpoolLowCopyWithImpl<WsEventPrintingSpoolLow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingSpoolLowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingSpoolLow&&(identical(other.spoolId, spoolId) || other.spoolId == spoolId)&&(identical(other.filamentName, filamentName) || other.filamentName == filamentName)&&(identical(other.percentRemaining, percentRemaining) || other.percentRemaining == percentRemaining)&&(identical(other.weightRemaining, weightRemaining) || other.weightRemaining == weightRemaining));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,spoolId,filamentName,percentRemaining,weightRemaining);
}

@override
String toString() {
    return 'WsEvent.printingSpoolLow(spoolId: $spoolId, filamentName: $filamentName, percentRemaining: $percentRemaining, weightRemaining: $weightRemaining)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingSpoolLowCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingSpoolLowCopyWith(WsEventPrintingSpoolLow value, $Res Function(WsEventPrintingSpoolLow) _then) = _$WsEventPrintingSpoolLowCopyWithImpl;
@useResult
$Res call({
 String spoolId, String filamentName, double percentRemaining, double weightRemaining
});




}
/// @nodoc
class _$WsEventPrintingSpoolLowCopyWithImpl<$Res>
    implements $WsEventPrintingSpoolLowCopyWith<$Res> {
  _$WsEventPrintingSpoolLowCopyWithImpl(this._self, this._then);

  final WsEventPrintingSpoolLow _self;
  final $Res Function(WsEventPrintingSpoolLow) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? spoolId = null,Object? filamentName = null,Object? percentRemaining = null,Object? weightRemaining = null,}) {
  return _then(WsEventPrintingSpoolLow(
spoolId: null == spoolId ? _self.spoolId : spoolId // ignore: cast_nullable_to_non_nullable
as String,filamentName: null == filamentName ? _self.filamentName : filamentName // ignore: cast_nullable_to_non_nullable
as String,percentRemaining: null == percentRemaining ? _self.percentRemaining : percentRemaining // ignore: cast_nullable_to_non_nullable
as double,weightRemaining: null == weightRemaining ? _self.weightRemaining : weightRemaining // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingSpoolEmpty implements WsEvent {
  const WsEventPrintingSpoolEmpty({required this.spoolId, required this.filamentName,  String? $type}): $type = $type ?? 'printingSpoolEmpty';
  factory WsEventPrintingSpoolEmpty.fromJson(Map<String, dynamic> json) => _$WsEventPrintingSpoolEmptyFromJson(json);

 final  String spoolId;
 final  String filamentName;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingSpoolEmptyCopyWith<WsEventPrintingSpoolEmpty> get copyWith => _$WsEventPrintingSpoolEmptyCopyWithImpl<WsEventPrintingSpoolEmpty>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingSpoolEmptyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingSpoolEmpty&&(identical(other.spoolId, spoolId) || other.spoolId == spoolId)&&(identical(other.filamentName, filamentName) || other.filamentName == filamentName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,spoolId,filamentName);
}

@override
String toString() {
    return 'WsEvent.printingSpoolEmpty(spoolId: $spoolId, filamentName: $filamentName)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingSpoolEmptyCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingSpoolEmptyCopyWith(WsEventPrintingSpoolEmpty value, $Res Function(WsEventPrintingSpoolEmpty) _then) = _$WsEventPrintingSpoolEmptyCopyWithImpl;
@useResult
$Res call({
 String spoolId, String filamentName
});




}
/// @nodoc
class _$WsEventPrintingSpoolEmptyCopyWithImpl<$Res>
    implements $WsEventPrintingSpoolEmptyCopyWith<$Res> {
  _$WsEventPrintingSpoolEmptyCopyWithImpl(this._self, this._then);

  final WsEventPrintingSpoolEmpty _self;
  final $Res Function(WsEventPrintingSpoolEmpty) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? spoolId = null,Object? filamentName = null,}) {
  return _then(WsEventPrintingSpoolEmpty(
spoolId: null == spoolId ? _self.spoolId : spoolId // ignore: cast_nullable_to_non_nullable
as String,filamentName: null == filamentName ? _self.filamentName : filamentName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingSpoolUpdated implements WsEvent {
  const WsEventPrintingSpoolUpdated({required this.spoolId, required this.filamentName, this.previousAutoArchived = false, this.autoArchived = false, this.autoArchiveEmpty = true,  String? $type}): $type = $type ?? 'printingSpoolUpdated';
  factory WsEventPrintingSpoolUpdated.fromJson(Map<String, dynamic> json) => _$WsEventPrintingSpoolUpdatedFromJson(json);

 final  String spoolId;
 final  String filamentName;
@JsonKey() final  bool previousAutoArchived;
@JsonKey() final  bool autoArchived;
@JsonKey() final  bool autoArchiveEmpty;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingSpoolUpdatedCopyWith<WsEventPrintingSpoolUpdated> get copyWith => _$WsEventPrintingSpoolUpdatedCopyWithImpl<WsEventPrintingSpoolUpdated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingSpoolUpdatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingSpoolUpdated&&(identical(other.spoolId, spoolId) || other.spoolId == spoolId)&&(identical(other.filamentName, filamentName) || other.filamentName == filamentName)&&(identical(other.previousAutoArchived, previousAutoArchived) || other.previousAutoArchived == previousAutoArchived)&&(identical(other.autoArchived, autoArchived) || other.autoArchived == autoArchived)&&(identical(other.autoArchiveEmpty, autoArchiveEmpty) || other.autoArchiveEmpty == autoArchiveEmpty));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,spoolId,filamentName,previousAutoArchived,autoArchived,autoArchiveEmpty);
}

@override
String toString() {
    return 'WsEvent.printingSpoolUpdated(spoolId: $spoolId, filamentName: $filamentName, previousAutoArchived: $previousAutoArchived, autoArchived: $autoArchived, autoArchiveEmpty: $autoArchiveEmpty)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingSpoolUpdatedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingSpoolUpdatedCopyWith(WsEventPrintingSpoolUpdated value, $Res Function(WsEventPrintingSpoolUpdated) _then) = _$WsEventPrintingSpoolUpdatedCopyWithImpl;
@useResult
$Res call({
 String spoolId, String filamentName, bool previousAutoArchived, bool autoArchived, bool autoArchiveEmpty
});




}
/// @nodoc
class _$WsEventPrintingSpoolUpdatedCopyWithImpl<$Res>
    implements $WsEventPrintingSpoolUpdatedCopyWith<$Res> {
  _$WsEventPrintingSpoolUpdatedCopyWithImpl(this._self, this._then);

  final WsEventPrintingSpoolUpdated _self;
  final $Res Function(WsEventPrintingSpoolUpdated) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? spoolId = null,Object? filamentName = null,Object? previousAutoArchived = null,Object? autoArchived = null,Object? autoArchiveEmpty = null,}) {
  return _then(WsEventPrintingSpoolUpdated(
spoolId: null == spoolId ? _self.spoolId : spoolId // ignore: cast_nullable_to_non_nullable
as String,filamentName: null == filamentName ? _self.filamentName : filamentName // ignore: cast_nullable_to_non_nullable
as String,previousAutoArchived: null == previousAutoArchived ? _self.previousAutoArchived : previousAutoArchived // ignore: cast_nullable_to_non_nullable
as bool,autoArchived: null == autoArchived ? _self.autoArchived : autoArchived // ignore: cast_nullable_to_non_nullable
as bool,autoArchiveEmpty: null == autoArchiveEmpty ? _self.autoArchiveEmpty : autoArchiveEmpty // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingFilamentCreated implements WsEvent {
  const WsEventPrintingFilamentCreated({required this.id, required this.name, required this.material, this.manufacturerId,  String? $type}): $type = $type ?? 'printingFilamentCreated';
  factory WsEventPrintingFilamentCreated.fromJson(Map<String, dynamic> json) => _$WsEventPrintingFilamentCreatedFromJson(json);

 final  String id;
 final  String name;
 final  String material;
 final  String? manufacturerId;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingFilamentCreatedCopyWith<WsEventPrintingFilamentCreated> get copyWith => _$WsEventPrintingFilamentCreatedCopyWithImpl<WsEventPrintingFilamentCreated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingFilamentCreatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingFilamentCreated&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.material, material) || other.material == material)&&(identical(other.manufacturerId, manufacturerId) || other.manufacturerId == manufacturerId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,material,manufacturerId);
}

@override
String toString() {
    return 'WsEvent.printingFilamentCreated(id: $id, name: $name, material: $material, manufacturerId: $manufacturerId)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingFilamentCreatedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingFilamentCreatedCopyWith(WsEventPrintingFilamentCreated value, $Res Function(WsEventPrintingFilamentCreated) _then) = _$WsEventPrintingFilamentCreatedCopyWithImpl;
@useResult
$Res call({
 String id, String name, String material, String? manufacturerId
});




}
/// @nodoc
class _$WsEventPrintingFilamentCreatedCopyWithImpl<$Res>
    implements $WsEventPrintingFilamentCreatedCopyWith<$Res> {
  _$WsEventPrintingFilamentCreatedCopyWithImpl(this._self, this._then);

  final WsEventPrintingFilamentCreated _self;
  final $Res Function(WsEventPrintingFilamentCreated) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? material = null,Object? manufacturerId = freezed,}) {
  return _then(WsEventPrintingFilamentCreated(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,manufacturerId: freezed == manufacturerId ? _self.manufacturerId : manufacturerId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingFilamentUpdated implements WsEvent {
  const WsEventPrintingFilamentUpdated({required this.id,  String? $type}): $type = $type ?? 'printingFilamentUpdated';
  factory WsEventPrintingFilamentUpdated.fromJson(Map<String, dynamic> json) => _$WsEventPrintingFilamentUpdatedFromJson(json);

 final  String id;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingFilamentUpdatedCopyWith<WsEventPrintingFilamentUpdated> get copyWith => _$WsEventPrintingFilamentUpdatedCopyWithImpl<WsEventPrintingFilamentUpdated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingFilamentUpdatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingFilamentUpdated&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'WsEvent.printingFilamentUpdated(id: $id)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingFilamentUpdatedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingFilamentUpdatedCopyWith(WsEventPrintingFilamentUpdated value, $Res Function(WsEventPrintingFilamentUpdated) _then) = _$WsEventPrintingFilamentUpdatedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$WsEventPrintingFilamentUpdatedCopyWithImpl<$Res>
    implements $WsEventPrintingFilamentUpdatedCopyWith<$Res> {
  _$WsEventPrintingFilamentUpdatedCopyWithImpl(this._self, this._then);

  final WsEventPrintingFilamentUpdated _self;
  final $Res Function(WsEventPrintingFilamentUpdated) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(WsEventPrintingFilamentUpdated(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingFilamentDeleted implements WsEvent {
  const WsEventPrintingFilamentDeleted({required this.id,  String? $type}): $type = $type ?? 'printingFilamentDeleted';
  factory WsEventPrintingFilamentDeleted.fromJson(Map<String, dynamic> json) => _$WsEventPrintingFilamentDeletedFromJson(json);

 final  String id;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingFilamentDeletedCopyWith<WsEventPrintingFilamentDeleted> get copyWith => _$WsEventPrintingFilamentDeletedCopyWithImpl<WsEventPrintingFilamentDeleted>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingFilamentDeletedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingFilamentDeleted&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'WsEvent.printingFilamentDeleted(id: $id)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingFilamentDeletedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingFilamentDeletedCopyWith(WsEventPrintingFilamentDeleted value, $Res Function(WsEventPrintingFilamentDeleted) _then) = _$WsEventPrintingFilamentDeletedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$WsEventPrintingFilamentDeletedCopyWithImpl<$Res>
    implements $WsEventPrintingFilamentDeletedCopyWith<$Res> {
  _$WsEventPrintingFilamentDeletedCopyWithImpl(this._self, this._then);

  final WsEventPrintingFilamentDeleted _self;
  final $Res Function(WsEventPrintingFilamentDeleted) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(WsEventPrintingFilamentDeleted(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingManufacturerCreated implements WsEvent {
  const WsEventPrintingManufacturerCreated({required this.id, required this.name,  String? $type}): $type = $type ?? 'printingManufacturerCreated';
  factory WsEventPrintingManufacturerCreated.fromJson(Map<String, dynamic> json) => _$WsEventPrintingManufacturerCreatedFromJson(json);

 final  String id;
 final  String name;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingManufacturerCreatedCopyWith<WsEventPrintingManufacturerCreated> get copyWith => _$WsEventPrintingManufacturerCreatedCopyWithImpl<WsEventPrintingManufacturerCreated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingManufacturerCreatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingManufacturerCreated&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'WsEvent.printingManufacturerCreated(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingManufacturerCreatedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingManufacturerCreatedCopyWith(WsEventPrintingManufacturerCreated value, $Res Function(WsEventPrintingManufacturerCreated) _then) = _$WsEventPrintingManufacturerCreatedCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$WsEventPrintingManufacturerCreatedCopyWithImpl<$Res>
    implements $WsEventPrintingManufacturerCreatedCopyWith<$Res> {
  _$WsEventPrintingManufacturerCreatedCopyWithImpl(this._self, this._then);

  final WsEventPrintingManufacturerCreated _self;
  final $Res Function(WsEventPrintingManufacturerCreated) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(WsEventPrintingManufacturerCreated(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingManufacturerUpdated implements WsEvent {
  const WsEventPrintingManufacturerUpdated({required this.id,  String? $type}): $type = $type ?? 'printingManufacturerUpdated';
  factory WsEventPrintingManufacturerUpdated.fromJson(Map<String, dynamic> json) => _$WsEventPrintingManufacturerUpdatedFromJson(json);

 final  String id;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingManufacturerUpdatedCopyWith<WsEventPrintingManufacturerUpdated> get copyWith => _$WsEventPrintingManufacturerUpdatedCopyWithImpl<WsEventPrintingManufacturerUpdated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingManufacturerUpdatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingManufacturerUpdated&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'WsEvent.printingManufacturerUpdated(id: $id)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingManufacturerUpdatedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingManufacturerUpdatedCopyWith(WsEventPrintingManufacturerUpdated value, $Res Function(WsEventPrintingManufacturerUpdated) _then) = _$WsEventPrintingManufacturerUpdatedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$WsEventPrintingManufacturerUpdatedCopyWithImpl<$Res>
    implements $WsEventPrintingManufacturerUpdatedCopyWith<$Res> {
  _$WsEventPrintingManufacturerUpdatedCopyWithImpl(this._self, this._then);

  final WsEventPrintingManufacturerUpdated _self;
  final $Res Function(WsEventPrintingManufacturerUpdated) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(WsEventPrintingManufacturerUpdated(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingManufacturerDeleted implements WsEvent {
  const WsEventPrintingManufacturerDeleted({required this.id,  String? $type}): $type = $type ?? 'printingManufacturerDeleted';
  factory WsEventPrintingManufacturerDeleted.fromJson(Map<String, dynamic> json) => _$WsEventPrintingManufacturerDeletedFromJson(json);

 final  String id;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingManufacturerDeletedCopyWith<WsEventPrintingManufacturerDeleted> get copyWith => _$WsEventPrintingManufacturerDeletedCopyWithImpl<WsEventPrintingManufacturerDeleted>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingManufacturerDeletedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingManufacturerDeleted&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'WsEvent.printingManufacturerDeleted(id: $id)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingManufacturerDeletedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingManufacturerDeletedCopyWith(WsEventPrintingManufacturerDeleted value, $Res Function(WsEventPrintingManufacturerDeleted) _then) = _$WsEventPrintingManufacturerDeletedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$WsEventPrintingManufacturerDeletedCopyWithImpl<$Res>
    implements $WsEventPrintingManufacturerDeletedCopyWith<$Res> {
  _$WsEventPrintingManufacturerDeletedCopyWithImpl(this._self, this._then);

  final WsEventPrintingManufacturerDeleted _self;
  final $Res Function(WsEventPrintingManufacturerDeleted) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(WsEventPrintingManufacturerDeleted(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingSpoolCreated implements WsEvent {
  const WsEventPrintingSpoolCreated({required this.id, required this.filamentId, required this.weightTotal,  String? $type}): $type = $type ?? 'printingSpoolCreated';
  factory WsEventPrintingSpoolCreated.fromJson(Map<String, dynamic> json) => _$WsEventPrintingSpoolCreatedFromJson(json);

 final  String id;
 final  String filamentId;
 final  double weightTotal;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingSpoolCreatedCopyWith<WsEventPrintingSpoolCreated> get copyWith => _$WsEventPrintingSpoolCreatedCopyWithImpl<WsEventPrintingSpoolCreated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingSpoolCreatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingSpoolCreated&&(identical(other.id, id) || other.id == id)&&(identical(other.filamentId, filamentId) || other.filamentId == filamentId)&&(identical(other.weightTotal, weightTotal) || other.weightTotal == weightTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,filamentId,weightTotal);
}

@override
String toString() {
    return 'WsEvent.printingSpoolCreated(id: $id, filamentId: $filamentId, weightTotal: $weightTotal)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingSpoolCreatedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingSpoolCreatedCopyWith(WsEventPrintingSpoolCreated value, $Res Function(WsEventPrintingSpoolCreated) _then) = _$WsEventPrintingSpoolCreatedCopyWithImpl;
@useResult
$Res call({
 String id, String filamentId, double weightTotal
});




}
/// @nodoc
class _$WsEventPrintingSpoolCreatedCopyWithImpl<$Res>
    implements $WsEventPrintingSpoolCreatedCopyWith<$Res> {
  _$WsEventPrintingSpoolCreatedCopyWithImpl(this._self, this._then);

  final WsEventPrintingSpoolCreated _self;
  final $Res Function(WsEventPrintingSpoolCreated) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? filamentId = null,Object? weightTotal = null,}) {
  return _then(WsEventPrintingSpoolCreated(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,filamentId: null == filamentId ? _self.filamentId : filamentId // ignore: cast_nullable_to_non_nullable
as String,weightTotal: null == weightTotal ? _self.weightTotal : weightTotal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingSpoolDeleted implements WsEvent {
  const WsEventPrintingSpoolDeleted({required this.id,  String? $type}): $type = $type ?? 'printingSpoolDeleted';
  factory WsEventPrintingSpoolDeleted.fromJson(Map<String, dynamic> json) => _$WsEventPrintingSpoolDeletedFromJson(json);

 final  String id;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingSpoolDeletedCopyWith<WsEventPrintingSpoolDeleted> get copyWith => _$WsEventPrintingSpoolDeletedCopyWithImpl<WsEventPrintingSpoolDeleted>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingSpoolDeletedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingSpoolDeleted&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'WsEvent.printingSpoolDeleted(id: $id)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingSpoolDeletedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingSpoolDeletedCopyWith(WsEventPrintingSpoolDeleted value, $Res Function(WsEventPrintingSpoolDeleted) _then) = _$WsEventPrintingSpoolDeletedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$WsEventPrintingSpoolDeletedCopyWithImpl<$Res>
    implements $WsEventPrintingSpoolDeletedCopyWith<$Res> {
  _$WsEventPrintingSpoolDeletedCopyWithImpl(this._self, this._then);

  final WsEventPrintingSpoolDeleted _self;
  final $Res Function(WsEventPrintingSpoolDeleted) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(WsEventPrintingSpoolDeleted(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingSpoolBatch implements WsEvent {
  const WsEventPrintingSpoolBatch({required this.action, required  List<String> ids,  String? $type}): _ids = ids,$type = $type ?? 'printingSpoolBatch';
  factory WsEventPrintingSpoolBatch.fromJson(Map<String, dynamic> json) => _$WsEventPrintingSpoolBatchFromJson(json);

 final  String action;
 final  List<String> _ids;
 List<String> get ids {
  if (_ids is EqualUnmodifiableListView) return _ids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ids);
}


@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingSpoolBatchCopyWith<WsEventPrintingSpoolBatch> get copyWith => _$WsEventPrintingSpoolBatchCopyWithImpl<WsEventPrintingSpoolBatch>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingSpoolBatchToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingSpoolBatch&&(identical(other.action, action) || other.action == action)&&const DeepCollectionEquality().equals(other.ids, _ids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,action,const DeepCollectionEquality().hash(_ids));
}

@override
String toString() {
    return 'WsEvent.printingSpoolBatch(action: $action, ids: $ids)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingSpoolBatchCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingSpoolBatchCopyWith(WsEventPrintingSpoolBatch value, $Res Function(WsEventPrintingSpoolBatch) _then) = _$WsEventPrintingSpoolBatchCopyWithImpl;
@useResult
$Res call({
 String action, List<String> ids
});




}
/// @nodoc
class _$WsEventPrintingSpoolBatchCopyWithImpl<$Res>
    implements $WsEventPrintingSpoolBatchCopyWith<$Res> {
  _$WsEventPrintingSpoolBatchCopyWithImpl(this._self, this._then);

  final WsEventPrintingSpoolBatch _self;
  final $Res Function(WsEventPrintingSpoolBatch) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? action = null,Object? ids = null,}) {
  return _then(WsEventPrintingSpoolBatch(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,ids: null == ids ? _self._ids : ids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingPrinterCreated implements WsEvent {
  const WsEventPrintingPrinterCreated({required this.id, required this.name, this.moonrakerUrl,  String? $type}): $type = $type ?? 'printingPrinterCreated';
  factory WsEventPrintingPrinterCreated.fromJson(Map<String, dynamic> json) => _$WsEventPrintingPrinterCreatedFromJson(json);

 final  String id;
 final  String name;
 final  String? moonrakerUrl;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingPrinterCreatedCopyWith<WsEventPrintingPrinterCreated> get copyWith => _$WsEventPrintingPrinterCreatedCopyWithImpl<WsEventPrintingPrinterCreated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingPrinterCreatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingPrinterCreated&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.moonrakerUrl, moonrakerUrl) || other.moonrakerUrl == moonrakerUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,moonrakerUrl);
}

@override
String toString() {
    return 'WsEvent.printingPrinterCreated(id: $id, name: $name, moonrakerUrl: $moonrakerUrl)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingPrinterCreatedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingPrinterCreatedCopyWith(WsEventPrintingPrinterCreated value, $Res Function(WsEventPrintingPrinterCreated) _then) = _$WsEventPrintingPrinterCreatedCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? moonrakerUrl
});




}
/// @nodoc
class _$WsEventPrintingPrinterCreatedCopyWithImpl<$Res>
    implements $WsEventPrintingPrinterCreatedCopyWith<$Res> {
  _$WsEventPrintingPrinterCreatedCopyWithImpl(this._self, this._then);

  final WsEventPrintingPrinterCreated _self;
  final $Res Function(WsEventPrintingPrinterCreated) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? moonrakerUrl = freezed,}) {
  return _then(WsEventPrintingPrinterCreated(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,moonrakerUrl: freezed == moonrakerUrl ? _self.moonrakerUrl : moonrakerUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingUsageReview implements WsEvent {
  const WsEventPrintingUsageReview({this.kind = '', this.printerId = '', this.printerName = '', this.jobName = '', this.reason = '',  String? $type}): $type = $type ?? 'printingUsageReview';
  factory WsEventPrintingUsageReview.fromJson(Map<String, dynamic> json) => _$WsEventPrintingUsageReviewFromJson(json);

@JsonKey() final  String kind;
@JsonKey() final  String printerId;
@JsonKey() final  String printerName;
@JsonKey() final  String jobName;
@JsonKey() final  String reason;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingUsageReviewCopyWith<WsEventPrintingUsageReview> get copyWith => _$WsEventPrintingUsageReviewCopyWithImpl<WsEventPrintingUsageReview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingUsageReviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingUsageReview&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.printerId, printerId) || other.printerId == printerId)&&(identical(other.printerName, printerName) || other.printerName == printerName)&&(identical(other.jobName, jobName) || other.jobName == jobName)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,printerId,printerName,jobName,reason);
}

@override
String toString() {
    return 'WsEvent.printingUsageReview(kind: $kind, printerId: $printerId, printerName: $printerName, jobName: $jobName, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingUsageReviewCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingUsageReviewCopyWith(WsEventPrintingUsageReview value, $Res Function(WsEventPrintingUsageReview) _then) = _$WsEventPrintingUsageReviewCopyWithImpl;
@useResult
$Res call({
 String kind, String printerId, String printerName, String jobName, String reason
});




}
/// @nodoc
class _$WsEventPrintingUsageReviewCopyWithImpl<$Res>
    implements $WsEventPrintingUsageReviewCopyWith<$Res> {
  _$WsEventPrintingUsageReviewCopyWithImpl(this._self, this._then);

  final WsEventPrintingUsageReview _self;
  final $Res Function(WsEventPrintingUsageReview) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? printerId = null,Object? printerName = null,Object? jobName = null,Object? reason = null,}) {
  return _then(WsEventPrintingUsageReview(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,printerId: null == printerId ? _self.printerId : printerId // ignore: cast_nullable_to_non_nullable
as String,printerName: null == printerName ? _self.printerName : printerName // ignore: cast_nullable_to_non_nullable
as String,jobName: null == jobName ? _self.jobName : jobName // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingPrinterUpdated implements WsEvent {
  const WsEventPrintingPrinterUpdated({required this.id,  String? $type}): $type = $type ?? 'printingPrinterUpdated';
  factory WsEventPrintingPrinterUpdated.fromJson(Map<String, dynamic> json) => _$WsEventPrintingPrinterUpdatedFromJson(json);

 final  String id;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingPrinterUpdatedCopyWith<WsEventPrintingPrinterUpdated> get copyWith => _$WsEventPrintingPrinterUpdatedCopyWithImpl<WsEventPrintingPrinterUpdated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingPrinterUpdatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingPrinterUpdated&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'WsEvent.printingPrinterUpdated(id: $id)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingPrinterUpdatedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingPrinterUpdatedCopyWith(WsEventPrintingPrinterUpdated value, $Res Function(WsEventPrintingPrinterUpdated) _then) = _$WsEventPrintingPrinterUpdatedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$WsEventPrintingPrinterUpdatedCopyWithImpl<$Res>
    implements $WsEventPrintingPrinterUpdatedCopyWith<$Res> {
  _$WsEventPrintingPrinterUpdatedCopyWithImpl(this._self, this._then);

  final WsEventPrintingPrinterUpdated _self;
  final $Res Function(WsEventPrintingPrinterUpdated) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(WsEventPrintingPrinterUpdated(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingPrinterDeleted implements WsEvent {
  const WsEventPrintingPrinterDeleted({required this.id,  String? $type}): $type = $type ?? 'printingPrinterDeleted';
  factory WsEventPrintingPrinterDeleted.fromJson(Map<String, dynamic> json) => _$WsEventPrintingPrinterDeletedFromJson(json);

 final  String id;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingPrinterDeletedCopyWith<WsEventPrintingPrinterDeleted> get copyWith => _$WsEventPrintingPrinterDeletedCopyWithImpl<WsEventPrintingPrinterDeleted>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingPrinterDeletedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingPrinterDeleted&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'WsEvent.printingPrinterDeleted(id: $id)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingPrinterDeletedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingPrinterDeletedCopyWith(WsEventPrintingPrinterDeleted value, $Res Function(WsEventPrintingPrinterDeleted) _then) = _$WsEventPrintingPrinterDeletedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$WsEventPrintingPrinterDeletedCopyWithImpl<$Res>
    implements $WsEventPrintingPrinterDeletedCopyWith<$Res> {
  _$WsEventPrintingPrinterDeletedCopyWithImpl(this._self, this._then);

  final WsEventPrintingPrinterDeleted _self;
  final $Res Function(WsEventPrintingPrinterDeleted) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(WsEventPrintingPrinterDeleted(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingSettingsUpdated implements WsEvent {
  const WsEventPrintingSettingsUpdated({required this.groupId,  String? $type}): $type = $type ?? 'printingSettingsUpdated';
  factory WsEventPrintingSettingsUpdated.fromJson(Map<String, dynamic> json) => _$WsEventPrintingSettingsUpdatedFromJson(json);

 final  String groupId;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingSettingsUpdatedCopyWith<WsEventPrintingSettingsUpdated> get copyWith => _$WsEventPrintingSettingsUpdatedCopyWithImpl<WsEventPrintingSettingsUpdated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingSettingsUpdatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingSettingsUpdated&&(identical(other.groupId, groupId) || other.groupId == groupId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,groupId);
}

@override
String toString() {
    return 'WsEvent.printingSettingsUpdated(groupId: $groupId)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingSettingsUpdatedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingSettingsUpdatedCopyWith(WsEventPrintingSettingsUpdated value, $Res Function(WsEventPrintingSettingsUpdated) _then) = _$WsEventPrintingSettingsUpdatedCopyWithImpl;
@useResult
$Res call({
 String groupId
});




}
/// @nodoc
class _$WsEventPrintingSettingsUpdatedCopyWithImpl<$Res>
    implements $WsEventPrintingSettingsUpdatedCopyWith<$Res> {
  _$WsEventPrintingSettingsUpdatedCopyWithImpl(this._self, this._then);

  final WsEventPrintingSettingsUpdated _self;
  final $Res Function(WsEventPrintingSettingsUpdated) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupId = null,}) {
  return _then(WsEventPrintingSettingsUpdated(
groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingLabelPresetCreated implements WsEvent {
  const WsEventPrintingLabelPresetCreated({required this.id, required this.name,  String? $type}): $type = $type ?? 'printingLabelPresetCreated';
  factory WsEventPrintingLabelPresetCreated.fromJson(Map<String, dynamic> json) => _$WsEventPrintingLabelPresetCreatedFromJson(json);

 final  String id;
 final  String name;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingLabelPresetCreatedCopyWith<WsEventPrintingLabelPresetCreated> get copyWith => _$WsEventPrintingLabelPresetCreatedCopyWithImpl<WsEventPrintingLabelPresetCreated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingLabelPresetCreatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingLabelPresetCreated&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'WsEvent.printingLabelPresetCreated(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingLabelPresetCreatedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingLabelPresetCreatedCopyWith(WsEventPrintingLabelPresetCreated value, $Res Function(WsEventPrintingLabelPresetCreated) _then) = _$WsEventPrintingLabelPresetCreatedCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$WsEventPrintingLabelPresetCreatedCopyWithImpl<$Res>
    implements $WsEventPrintingLabelPresetCreatedCopyWith<$Res> {
  _$WsEventPrintingLabelPresetCreatedCopyWithImpl(this._self, this._then);

  final WsEventPrintingLabelPresetCreated _self;
  final $Res Function(WsEventPrintingLabelPresetCreated) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(WsEventPrintingLabelPresetCreated(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingLabelPresetUpdated implements WsEvent {
  const WsEventPrintingLabelPresetUpdated({required this.id,  String? $type}): $type = $type ?? 'printingLabelPresetUpdated';
  factory WsEventPrintingLabelPresetUpdated.fromJson(Map<String, dynamic> json) => _$WsEventPrintingLabelPresetUpdatedFromJson(json);

 final  String id;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingLabelPresetUpdatedCopyWith<WsEventPrintingLabelPresetUpdated> get copyWith => _$WsEventPrintingLabelPresetUpdatedCopyWithImpl<WsEventPrintingLabelPresetUpdated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingLabelPresetUpdatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingLabelPresetUpdated&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'WsEvent.printingLabelPresetUpdated(id: $id)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingLabelPresetUpdatedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingLabelPresetUpdatedCopyWith(WsEventPrintingLabelPresetUpdated value, $Res Function(WsEventPrintingLabelPresetUpdated) _then) = _$WsEventPrintingLabelPresetUpdatedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$WsEventPrintingLabelPresetUpdatedCopyWithImpl<$Res>
    implements $WsEventPrintingLabelPresetUpdatedCopyWith<$Res> {
  _$WsEventPrintingLabelPresetUpdatedCopyWithImpl(this._self, this._then);

  final WsEventPrintingLabelPresetUpdated _self;
  final $Res Function(WsEventPrintingLabelPresetUpdated) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(WsEventPrintingLabelPresetUpdated(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WsEventPrintingLabelPresetDeleted implements WsEvent {
  const WsEventPrintingLabelPresetDeleted({required this.id,  String? $type}): $type = $type ?? 'printingLabelPresetDeleted';
  factory WsEventPrintingLabelPresetDeleted.fromJson(Map<String, dynamic> json) => _$WsEventPrintingLabelPresetDeletedFromJson(json);

 final  String id;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WsEventPrintingLabelPresetDeletedCopyWith<WsEventPrintingLabelPresetDeleted> get copyWith => _$WsEventPrintingLabelPresetDeletedCopyWithImpl<WsEventPrintingLabelPresetDeleted>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WsEventPrintingLabelPresetDeletedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WsEventPrintingLabelPresetDeleted&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'WsEvent.printingLabelPresetDeleted(id: $id)';
}


}

/// @nodoc
abstract mixin class $WsEventPrintingLabelPresetDeletedCopyWith<$Res> implements $WsEventCopyWith<$Res> {
  factory $WsEventPrintingLabelPresetDeletedCopyWith(WsEventPrintingLabelPresetDeleted value, $Res Function(WsEventPrintingLabelPresetDeleted) _then) = _$WsEventPrintingLabelPresetDeletedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$WsEventPrintingLabelPresetDeletedCopyWithImpl<$Res>
    implements $WsEventPrintingLabelPresetDeletedCopyWith<$Res> {
  _$WsEventPrintingLabelPresetDeletedCopyWithImpl(this._self, this._then);

  final WsEventPrintingLabelPresetDeleted _self;
  final $Res Function(WsEventPrintingLabelPresetDeleted) _then;

/// Create a copy of WsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(WsEventPrintingLabelPresetDeleted(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
