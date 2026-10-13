// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'websocket_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WsEvent _$WsEventFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'itemCreated':
      return WsEventItemCreated.fromJson(json);
    case 'itemUpdated':
      return WsEventItemUpdated.fromJson(json);
    case 'itemDeleted':
      return WsEventItemDeleted.fromJson(json);
    case 'locationMutated':
      return WsEventLocationMutated.fromJson(json);
    case 'tagMutated':
      return WsEventTagMutated.fromJson(json);
    case 'maintenanceMutated':
      return WsEventMaintenanceMutated.fromJson(json);
    case 'notificationReceived':
      return WsEventNotificationReceived.fromJson(json);
    case 'foodMutated':
      return WsEventFoodMutated.fromJson(json);
    case 'suppliesMutated':
      return WsEventSuppliesMutated.fromJson(json);
    case 'shoppingMutated':
      return WsEventShoppingMutated.fromJson(json);
    case 'recipeMutated':
      return WsEventRecipeMutated.fromJson(json);
    case 'templateMutated':
      return WsEventTemplateMutated.fromJson(json);
    case 'subscriptionsMutation':
      return WsEventSubscriptionsMutation.fromJson(json);
    case 'wardrobeMutation':
      return WsEventWardrobeMutation.fromJson(json);
    case 'wardrobePlanMutation':
      return WsEventWardrobePlanMutation.fromJson(json);
    case 'wardrobeTripMutation':
      return WsEventWardrobeTripMutation.fromJson(json);
    case 'wardrobeWishlistMutation':
      return WsEventWardrobeWishlistMutation.fromJson(json);
    case 'printingSpoolLow':
      return WsEventPrintingSpoolLow.fromJson(json);
    case 'printingSpoolEmpty':
      return WsEventPrintingSpoolEmpty.fromJson(json);
    case 'printingSpoolUpdated':
      return WsEventPrintingSpoolUpdated.fromJson(json);
    case 'printingFilamentCreated':
      return WsEventPrintingFilamentCreated.fromJson(json);
    case 'printingFilamentUpdated':
      return WsEventPrintingFilamentUpdated.fromJson(json);
    case 'printingFilamentDeleted':
      return WsEventPrintingFilamentDeleted.fromJson(json);
    case 'printingManufacturerCreated':
      return WsEventPrintingManufacturerCreated.fromJson(json);
    case 'printingManufacturerUpdated':
      return WsEventPrintingManufacturerUpdated.fromJson(json);
    case 'printingManufacturerDeleted':
      return WsEventPrintingManufacturerDeleted.fromJson(json);
    case 'printingSpoolCreated':
      return WsEventPrintingSpoolCreated.fromJson(json);
    case 'printingSpoolDeleted':
      return WsEventPrintingSpoolDeleted.fromJson(json);
    case 'printingSpoolBatch':
      return WsEventPrintingSpoolBatch.fromJson(json);
    case 'printingPrinterCreated':
      return WsEventPrintingPrinterCreated.fromJson(json);
    case 'printingPrinterUpdated':
      return WsEventPrintingPrinterUpdated.fromJson(json);
    case 'printingPrinterDeleted':
      return WsEventPrintingPrinterDeleted.fromJson(json);
    case 'printingSettingsUpdated':
      return WsEventPrintingSettingsUpdated.fromJson(json);
    case 'printingLabelPresetCreated':
      return WsEventPrintingLabelPresetCreated.fromJson(json);
    case 'printingLabelPresetUpdated':
      return WsEventPrintingLabelPresetUpdated.fromJson(json);
    case 'printingLabelPresetDeleted':
      return WsEventPrintingLabelPresetDeleted.fromJson(json);

    default:
      throw CheckedFromJsonException(
        json,
        'runtimeType',
        'WsEvent',
        'Invalid union type "${json['runtimeType']}"!',
      );
  }
}

/// @nodoc
mixin _$WsEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;

  /// Serializes this WsEvent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WsEventCopyWith<$Res> {
  factory $WsEventCopyWith(WsEvent value, $Res Function(WsEvent) then) =
      _$WsEventCopyWithImpl<$Res, WsEvent>;
}

/// @nodoc
class _$WsEventCopyWithImpl<$Res, $Val extends WsEvent>
    implements $WsEventCopyWith<$Res> {
  _$WsEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$WsEventItemCreatedImplCopyWith<$Res> {
  factory _$$WsEventItemCreatedImplCopyWith(
    _$WsEventItemCreatedImpl value,
    $Res Function(_$WsEventItemCreatedImpl) then,
  ) = __$$WsEventItemCreatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String itemId});
}

/// @nodoc
class __$$WsEventItemCreatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventItemCreatedImpl>
    implements _$$WsEventItemCreatedImplCopyWith<$Res> {
  __$$WsEventItemCreatedImplCopyWithImpl(
    _$WsEventItemCreatedImpl _value,
    $Res Function(_$WsEventItemCreatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? itemId = null}) {
    return _then(
      _$WsEventItemCreatedImpl(
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventItemCreatedImpl implements WsEventItemCreated {
  const _$WsEventItemCreatedImpl({required this.itemId, final String? $type})
    : $type = $type ?? 'itemCreated';

  factory _$WsEventItemCreatedImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsEventItemCreatedImplFromJson(json);

  @override
  final String itemId;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.itemCreated(itemId: $itemId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventItemCreatedImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, itemId);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventItemCreatedImplCopyWith<_$WsEventItemCreatedImpl> get copyWith =>
      __$$WsEventItemCreatedImplCopyWithImpl<_$WsEventItemCreatedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return itemCreated(itemId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return itemCreated?.call(itemId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (itemCreated != null) {
      return itemCreated(itemId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return itemCreated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return itemCreated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (itemCreated != null) {
      return itemCreated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventItemCreatedImplToJson(this);
  }
}

abstract class WsEventItemCreated implements WsEvent {
  const factory WsEventItemCreated({required final String itemId}) =
      _$WsEventItemCreatedImpl;

  factory WsEventItemCreated.fromJson(Map<String, dynamic> json) =
      _$WsEventItemCreatedImpl.fromJson;

  String get itemId;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventItemCreatedImplCopyWith<_$WsEventItemCreatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventItemUpdatedImplCopyWith<$Res> {
  factory _$$WsEventItemUpdatedImplCopyWith(
    _$WsEventItemUpdatedImpl value,
    $Res Function(_$WsEventItemUpdatedImpl) then,
  ) = __$$WsEventItemUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String itemId});
}

/// @nodoc
class __$$WsEventItemUpdatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventItemUpdatedImpl>
    implements _$$WsEventItemUpdatedImplCopyWith<$Res> {
  __$$WsEventItemUpdatedImplCopyWithImpl(
    _$WsEventItemUpdatedImpl _value,
    $Res Function(_$WsEventItemUpdatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? itemId = null}) {
    return _then(
      _$WsEventItemUpdatedImpl(
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventItemUpdatedImpl implements WsEventItemUpdated {
  const _$WsEventItemUpdatedImpl({required this.itemId, final String? $type})
    : $type = $type ?? 'itemUpdated';

  factory _$WsEventItemUpdatedImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsEventItemUpdatedImplFromJson(json);

  @override
  final String itemId;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.itemUpdated(itemId: $itemId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventItemUpdatedImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, itemId);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventItemUpdatedImplCopyWith<_$WsEventItemUpdatedImpl> get copyWith =>
      __$$WsEventItemUpdatedImplCopyWithImpl<_$WsEventItemUpdatedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return itemUpdated(itemId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return itemUpdated?.call(itemId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (itemUpdated != null) {
      return itemUpdated(itemId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return itemUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return itemUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (itemUpdated != null) {
      return itemUpdated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventItemUpdatedImplToJson(this);
  }
}

abstract class WsEventItemUpdated implements WsEvent {
  const factory WsEventItemUpdated({required final String itemId}) =
      _$WsEventItemUpdatedImpl;

  factory WsEventItemUpdated.fromJson(Map<String, dynamic> json) =
      _$WsEventItemUpdatedImpl.fromJson;

  String get itemId;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventItemUpdatedImplCopyWith<_$WsEventItemUpdatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventItemDeletedImplCopyWith<$Res> {
  factory _$$WsEventItemDeletedImplCopyWith(
    _$WsEventItemDeletedImpl value,
    $Res Function(_$WsEventItemDeletedImpl) then,
  ) = __$$WsEventItemDeletedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String itemId});
}

/// @nodoc
class __$$WsEventItemDeletedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventItemDeletedImpl>
    implements _$$WsEventItemDeletedImplCopyWith<$Res> {
  __$$WsEventItemDeletedImplCopyWithImpl(
    _$WsEventItemDeletedImpl _value,
    $Res Function(_$WsEventItemDeletedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? itemId = null}) {
    return _then(
      _$WsEventItemDeletedImpl(
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventItemDeletedImpl implements WsEventItemDeleted {
  const _$WsEventItemDeletedImpl({required this.itemId, final String? $type})
    : $type = $type ?? 'itemDeleted';

  factory _$WsEventItemDeletedImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsEventItemDeletedImplFromJson(json);

  @override
  final String itemId;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.itemDeleted(itemId: $itemId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventItemDeletedImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, itemId);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventItemDeletedImplCopyWith<_$WsEventItemDeletedImpl> get copyWith =>
      __$$WsEventItemDeletedImplCopyWithImpl<_$WsEventItemDeletedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return itemDeleted(itemId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return itemDeleted?.call(itemId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (itemDeleted != null) {
      return itemDeleted(itemId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return itemDeleted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return itemDeleted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (itemDeleted != null) {
      return itemDeleted(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventItemDeletedImplToJson(this);
  }
}

abstract class WsEventItemDeleted implements WsEvent {
  const factory WsEventItemDeleted({required final String itemId}) =
      _$WsEventItemDeletedImpl;

  factory WsEventItemDeleted.fromJson(Map<String, dynamic> json) =
      _$WsEventItemDeletedImpl.fromJson;

  String get itemId;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventItemDeletedImplCopyWith<_$WsEventItemDeletedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventLocationMutatedImplCopyWith<$Res> {
  factory _$$WsEventLocationMutatedImplCopyWith(
    _$WsEventLocationMutatedImpl value,
    $Res Function(_$WsEventLocationMutatedImpl) then,
  ) = __$$WsEventLocationMutatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$WsEventLocationMutatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventLocationMutatedImpl>
    implements _$$WsEventLocationMutatedImplCopyWith<$Res> {
  __$$WsEventLocationMutatedImplCopyWithImpl(
    _$WsEventLocationMutatedImpl _value,
    $Res Function(_$WsEventLocationMutatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
@JsonSerializable()
class _$WsEventLocationMutatedImpl implements WsEventLocationMutated {
  const _$WsEventLocationMutatedImpl({final String? $type})
    : $type = $type ?? 'locationMutated';

  factory _$WsEventLocationMutatedImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsEventLocationMutatedImplFromJson(json);

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.locationMutated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventLocationMutatedImpl);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return locationMutated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return locationMutated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (locationMutated != null) {
      return locationMutated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return locationMutated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return locationMutated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (locationMutated != null) {
      return locationMutated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventLocationMutatedImplToJson(this);
  }
}

abstract class WsEventLocationMutated implements WsEvent {
  const factory WsEventLocationMutated() = _$WsEventLocationMutatedImpl;

  factory WsEventLocationMutated.fromJson(Map<String, dynamic> json) =
      _$WsEventLocationMutatedImpl.fromJson;
}

/// @nodoc
abstract class _$$WsEventTagMutatedImplCopyWith<$Res> {
  factory _$$WsEventTagMutatedImplCopyWith(
    _$WsEventTagMutatedImpl value,
    $Res Function(_$WsEventTagMutatedImpl) then,
  ) = __$$WsEventTagMutatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$WsEventTagMutatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventTagMutatedImpl>
    implements _$$WsEventTagMutatedImplCopyWith<$Res> {
  __$$WsEventTagMutatedImplCopyWithImpl(
    _$WsEventTagMutatedImpl _value,
    $Res Function(_$WsEventTagMutatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
@JsonSerializable()
class _$WsEventTagMutatedImpl implements WsEventTagMutated {
  const _$WsEventTagMutatedImpl({final String? $type})
    : $type = $type ?? 'tagMutated';

  factory _$WsEventTagMutatedImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsEventTagMutatedImplFromJson(json);

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.tagMutated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$WsEventTagMutatedImpl);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return tagMutated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return tagMutated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (tagMutated != null) {
      return tagMutated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return tagMutated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return tagMutated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (tagMutated != null) {
      return tagMutated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventTagMutatedImplToJson(this);
  }
}

abstract class WsEventTagMutated implements WsEvent {
  const factory WsEventTagMutated() = _$WsEventTagMutatedImpl;

  factory WsEventTagMutated.fromJson(Map<String, dynamic> json) =
      _$WsEventTagMutatedImpl.fromJson;
}

/// @nodoc
abstract class _$$WsEventMaintenanceMutatedImplCopyWith<$Res> {
  factory _$$WsEventMaintenanceMutatedImplCopyWith(
    _$WsEventMaintenanceMutatedImpl value,
    $Res Function(_$WsEventMaintenanceMutatedImpl) then,
  ) = __$$WsEventMaintenanceMutatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$WsEventMaintenanceMutatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventMaintenanceMutatedImpl>
    implements _$$WsEventMaintenanceMutatedImplCopyWith<$Res> {
  __$$WsEventMaintenanceMutatedImplCopyWithImpl(
    _$WsEventMaintenanceMutatedImpl _value,
    $Res Function(_$WsEventMaintenanceMutatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
@JsonSerializable()
class _$WsEventMaintenanceMutatedImpl implements WsEventMaintenanceMutated {
  const _$WsEventMaintenanceMutatedImpl({final String? $type})
    : $type = $type ?? 'maintenanceMutated';

  factory _$WsEventMaintenanceMutatedImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsEventMaintenanceMutatedImplFromJson(json);

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.maintenanceMutated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventMaintenanceMutatedImpl);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return maintenanceMutated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return maintenanceMutated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (maintenanceMutated != null) {
      return maintenanceMutated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return maintenanceMutated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return maintenanceMutated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (maintenanceMutated != null) {
      return maintenanceMutated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventMaintenanceMutatedImplToJson(this);
  }
}

abstract class WsEventMaintenanceMutated implements WsEvent {
  const factory WsEventMaintenanceMutated() = _$WsEventMaintenanceMutatedImpl;

  factory WsEventMaintenanceMutated.fromJson(Map<String, dynamic> json) =
      _$WsEventMaintenanceMutatedImpl.fromJson;
}

/// @nodoc
abstract class _$$WsEventNotificationReceivedImplCopyWith<$Res> {
  factory _$$WsEventNotificationReceivedImplCopyWith(
    _$WsEventNotificationReceivedImpl value,
    $Res Function(_$WsEventNotificationReceivedImpl) then,
  ) = __$$WsEventNotificationReceivedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$WsEventNotificationReceivedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventNotificationReceivedImpl>
    implements _$$WsEventNotificationReceivedImplCopyWith<$Res> {
  __$$WsEventNotificationReceivedImplCopyWithImpl(
    _$WsEventNotificationReceivedImpl _value,
    $Res Function(_$WsEventNotificationReceivedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
@JsonSerializable()
class _$WsEventNotificationReceivedImpl implements WsEventNotificationReceived {
  const _$WsEventNotificationReceivedImpl({final String? $type})
    : $type = $type ?? 'notificationReceived';

  factory _$WsEventNotificationReceivedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventNotificationReceivedImplFromJson(json);

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.notificationReceived()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventNotificationReceivedImpl);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return notificationReceived();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return notificationReceived?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (notificationReceived != null) {
      return notificationReceived();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return notificationReceived(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return notificationReceived?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (notificationReceived != null) {
      return notificationReceived(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventNotificationReceivedImplToJson(this);
  }
}

abstract class WsEventNotificationReceived implements WsEvent {
  const factory WsEventNotificationReceived() =
      _$WsEventNotificationReceivedImpl;

  factory WsEventNotificationReceived.fromJson(Map<String, dynamic> json) =
      _$WsEventNotificationReceivedImpl.fromJson;
}

/// @nodoc
abstract class _$$WsEventFoodMutatedImplCopyWith<$Res> {
  factory _$$WsEventFoodMutatedImplCopyWith(
    _$WsEventFoodMutatedImpl value,
    $Res Function(_$WsEventFoodMutatedImpl) then,
  ) = __$$WsEventFoodMutatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$WsEventFoodMutatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventFoodMutatedImpl>
    implements _$$WsEventFoodMutatedImplCopyWith<$Res> {
  __$$WsEventFoodMutatedImplCopyWithImpl(
    _$WsEventFoodMutatedImpl _value,
    $Res Function(_$WsEventFoodMutatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
@JsonSerializable()
class _$WsEventFoodMutatedImpl implements WsEventFoodMutated {
  const _$WsEventFoodMutatedImpl({final String? $type})
    : $type = $type ?? 'foodMutated';

  factory _$WsEventFoodMutatedImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsEventFoodMutatedImplFromJson(json);

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.foodMutated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$WsEventFoodMutatedImpl);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return foodMutated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return foodMutated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (foodMutated != null) {
      return foodMutated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return foodMutated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return foodMutated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (foodMutated != null) {
      return foodMutated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventFoodMutatedImplToJson(this);
  }
}

abstract class WsEventFoodMutated implements WsEvent {
  const factory WsEventFoodMutated() = _$WsEventFoodMutatedImpl;

  factory WsEventFoodMutated.fromJson(Map<String, dynamic> json) =
      _$WsEventFoodMutatedImpl.fromJson;
}

/// @nodoc
abstract class _$$WsEventSuppliesMutatedImplCopyWith<$Res> {
  factory _$$WsEventSuppliesMutatedImplCopyWith(
    _$WsEventSuppliesMutatedImpl value,
    $Res Function(_$WsEventSuppliesMutatedImpl) then,
  ) = __$$WsEventSuppliesMutatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$WsEventSuppliesMutatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventSuppliesMutatedImpl>
    implements _$$WsEventSuppliesMutatedImplCopyWith<$Res> {
  __$$WsEventSuppliesMutatedImplCopyWithImpl(
    _$WsEventSuppliesMutatedImpl _value,
    $Res Function(_$WsEventSuppliesMutatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
@JsonSerializable()
class _$WsEventSuppliesMutatedImpl implements WsEventSuppliesMutated {
  const _$WsEventSuppliesMutatedImpl({final String? $type})
    : $type = $type ?? 'suppliesMutated';

  factory _$WsEventSuppliesMutatedImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsEventSuppliesMutatedImplFromJson(json);

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.suppliesMutated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventSuppliesMutatedImpl);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return suppliesMutated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return suppliesMutated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (suppliesMutated != null) {
      return suppliesMutated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return suppliesMutated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return suppliesMutated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (suppliesMutated != null) {
      return suppliesMutated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventSuppliesMutatedImplToJson(this);
  }
}

abstract class WsEventSuppliesMutated implements WsEvent {
  const factory WsEventSuppliesMutated() = _$WsEventSuppliesMutatedImpl;

  factory WsEventSuppliesMutated.fromJson(Map<String, dynamic> json) =
      _$WsEventSuppliesMutatedImpl.fromJson;
}

/// @nodoc
abstract class _$$WsEventShoppingMutatedImplCopyWith<$Res> {
  factory _$$WsEventShoppingMutatedImplCopyWith(
    _$WsEventShoppingMutatedImpl value,
    $Res Function(_$WsEventShoppingMutatedImpl) then,
  ) = __$$WsEventShoppingMutatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$WsEventShoppingMutatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventShoppingMutatedImpl>
    implements _$$WsEventShoppingMutatedImplCopyWith<$Res> {
  __$$WsEventShoppingMutatedImplCopyWithImpl(
    _$WsEventShoppingMutatedImpl _value,
    $Res Function(_$WsEventShoppingMutatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
@JsonSerializable()
class _$WsEventShoppingMutatedImpl implements WsEventShoppingMutated {
  const _$WsEventShoppingMutatedImpl({final String? $type})
    : $type = $type ?? 'shoppingMutated';

  factory _$WsEventShoppingMutatedImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsEventShoppingMutatedImplFromJson(json);

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.shoppingMutated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventShoppingMutatedImpl);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return shoppingMutated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return shoppingMutated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (shoppingMutated != null) {
      return shoppingMutated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return shoppingMutated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return shoppingMutated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (shoppingMutated != null) {
      return shoppingMutated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventShoppingMutatedImplToJson(this);
  }
}

abstract class WsEventShoppingMutated implements WsEvent {
  const factory WsEventShoppingMutated() = _$WsEventShoppingMutatedImpl;

  factory WsEventShoppingMutated.fromJson(Map<String, dynamic> json) =
      _$WsEventShoppingMutatedImpl.fromJson;
}

/// @nodoc
abstract class _$$WsEventRecipeMutatedImplCopyWith<$Res> {
  factory _$$WsEventRecipeMutatedImplCopyWith(
    _$WsEventRecipeMutatedImpl value,
    $Res Function(_$WsEventRecipeMutatedImpl) then,
  ) = __$$WsEventRecipeMutatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$WsEventRecipeMutatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventRecipeMutatedImpl>
    implements _$$WsEventRecipeMutatedImplCopyWith<$Res> {
  __$$WsEventRecipeMutatedImplCopyWithImpl(
    _$WsEventRecipeMutatedImpl _value,
    $Res Function(_$WsEventRecipeMutatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
@JsonSerializable()
class _$WsEventRecipeMutatedImpl implements WsEventRecipeMutated {
  const _$WsEventRecipeMutatedImpl({final String? $type})
    : $type = $type ?? 'recipeMutated';

  factory _$WsEventRecipeMutatedImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsEventRecipeMutatedImplFromJson(json);

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.recipeMutated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventRecipeMutatedImpl);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return recipeMutated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return recipeMutated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (recipeMutated != null) {
      return recipeMutated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return recipeMutated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return recipeMutated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (recipeMutated != null) {
      return recipeMutated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventRecipeMutatedImplToJson(this);
  }
}

abstract class WsEventRecipeMutated implements WsEvent {
  const factory WsEventRecipeMutated() = _$WsEventRecipeMutatedImpl;

  factory WsEventRecipeMutated.fromJson(Map<String, dynamic> json) =
      _$WsEventRecipeMutatedImpl.fromJson;
}

/// @nodoc
abstract class _$$WsEventTemplateMutatedImplCopyWith<$Res> {
  factory _$$WsEventTemplateMutatedImplCopyWith(
    _$WsEventTemplateMutatedImpl value,
    $Res Function(_$WsEventTemplateMutatedImpl) then,
  ) = __$$WsEventTemplateMutatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$WsEventTemplateMutatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventTemplateMutatedImpl>
    implements _$$WsEventTemplateMutatedImplCopyWith<$Res> {
  __$$WsEventTemplateMutatedImplCopyWithImpl(
    _$WsEventTemplateMutatedImpl _value,
    $Res Function(_$WsEventTemplateMutatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
@JsonSerializable()
class _$WsEventTemplateMutatedImpl implements WsEventTemplateMutated {
  const _$WsEventTemplateMutatedImpl({final String? $type})
    : $type = $type ?? 'templateMutated';

  factory _$WsEventTemplateMutatedImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsEventTemplateMutatedImplFromJson(json);

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.templateMutated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventTemplateMutatedImpl);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return templateMutated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return templateMutated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (templateMutated != null) {
      return templateMutated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return templateMutated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return templateMutated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (templateMutated != null) {
      return templateMutated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventTemplateMutatedImplToJson(this);
  }
}

abstract class WsEventTemplateMutated implements WsEvent {
  const factory WsEventTemplateMutated() = _$WsEventTemplateMutatedImpl;

  factory WsEventTemplateMutated.fromJson(Map<String, dynamic> json) =
      _$WsEventTemplateMutatedImpl.fromJson;
}

/// @nodoc
abstract class _$$WsEventSubscriptionsMutationImplCopyWith<$Res> {
  factory _$$WsEventSubscriptionsMutationImplCopyWith(
    _$WsEventSubscriptionsMutationImpl value,
    $Res Function(_$WsEventSubscriptionsMutationImpl) then,
  ) = __$$WsEventSubscriptionsMutationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? id, String? action});
}

/// @nodoc
class __$$WsEventSubscriptionsMutationImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventSubscriptionsMutationImpl>
    implements _$$WsEventSubscriptionsMutationImplCopyWith<$Res> {
  __$$WsEventSubscriptionsMutationImplCopyWithImpl(
    _$WsEventSubscriptionsMutationImpl _value,
    $Res Function(_$WsEventSubscriptionsMutationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = freezed, Object? action = freezed}) {
    return _then(
      _$WsEventSubscriptionsMutationImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        action: freezed == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventSubscriptionsMutationImpl
    implements WsEventSubscriptionsMutation {
  const _$WsEventSubscriptionsMutationImpl({
    this.id,
    this.action,
    final String? $type,
  }) : $type = $type ?? 'subscriptionsMutation';

  factory _$WsEventSubscriptionsMutationImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventSubscriptionsMutationImplFromJson(json);

  @override
  final String? id;
  @override
  final String? action;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.subscriptionsMutation(id: $id, action: $action)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventSubscriptionsMutationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.action, action) || other.action == action));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, action);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventSubscriptionsMutationImplCopyWith<
    _$WsEventSubscriptionsMutationImpl
  >
  get copyWith =>
      __$$WsEventSubscriptionsMutationImplCopyWithImpl<
        _$WsEventSubscriptionsMutationImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return subscriptionsMutation(id, action);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return subscriptionsMutation?.call(id, action);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (subscriptionsMutation != null) {
      return subscriptionsMutation(id, action);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return subscriptionsMutation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return subscriptionsMutation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (subscriptionsMutation != null) {
      return subscriptionsMutation(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventSubscriptionsMutationImplToJson(this);
  }
}

abstract class WsEventSubscriptionsMutation implements WsEvent {
  const factory WsEventSubscriptionsMutation({
    final String? id,
    final String? action,
  }) = _$WsEventSubscriptionsMutationImpl;

  factory WsEventSubscriptionsMutation.fromJson(Map<String, dynamic> json) =
      _$WsEventSubscriptionsMutationImpl.fromJson;

  String? get id;
  String? get action;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventSubscriptionsMutationImplCopyWith<
    _$WsEventSubscriptionsMutationImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventWardrobeMutationImplCopyWith<$Res> {
  factory _$$WsEventWardrobeMutationImplCopyWith(
    _$WsEventWardrobeMutationImpl value,
    $Res Function(_$WsEventWardrobeMutationImpl) then,
  ) = __$$WsEventWardrobeMutationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? entity, String? action, String? id});
}

/// @nodoc
class __$$WsEventWardrobeMutationImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventWardrobeMutationImpl>
    implements _$$WsEventWardrobeMutationImplCopyWith<$Res> {
  __$$WsEventWardrobeMutationImplCopyWithImpl(
    _$WsEventWardrobeMutationImpl _value,
    $Res Function(_$WsEventWardrobeMutationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? entity = freezed,
    Object? action = freezed,
    Object? id = freezed,
  }) {
    return _then(
      _$WsEventWardrobeMutationImpl(
        entity: freezed == entity
            ? _value.entity
            : entity // ignore: cast_nullable_to_non_nullable
                  as String?,
        action: freezed == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String?,
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventWardrobeMutationImpl implements WsEventWardrobeMutation {
  const _$WsEventWardrobeMutationImpl({
    this.entity,
    this.action,
    this.id,
    final String? $type,
  }) : $type = $type ?? 'wardrobeMutation';

  factory _$WsEventWardrobeMutationImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsEventWardrobeMutationImplFromJson(json);

  @override
  final String? entity;
  @override
  final String? action;
  @override
  final String? id;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.wardrobeMutation(entity: $entity, action: $action, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventWardrobeMutationImpl &&
            (identical(other.entity, entity) || other.entity == entity) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, entity, action, id);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventWardrobeMutationImplCopyWith<_$WsEventWardrobeMutationImpl>
  get copyWith =>
      __$$WsEventWardrobeMutationImplCopyWithImpl<
        _$WsEventWardrobeMutationImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return wardrobeMutation(entity, action, id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return wardrobeMutation?.call(entity, action, id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (wardrobeMutation != null) {
      return wardrobeMutation(entity, action, id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return wardrobeMutation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return wardrobeMutation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (wardrobeMutation != null) {
      return wardrobeMutation(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventWardrobeMutationImplToJson(this);
  }
}

abstract class WsEventWardrobeMutation implements WsEvent {
  const factory WsEventWardrobeMutation({
    final String? entity,
    final String? action,
    final String? id,
  }) = _$WsEventWardrobeMutationImpl;

  factory WsEventWardrobeMutation.fromJson(Map<String, dynamic> json) =
      _$WsEventWardrobeMutationImpl.fromJson;

  String? get entity;
  String? get action;
  String? get id;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventWardrobeMutationImplCopyWith<_$WsEventWardrobeMutationImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventWardrobePlanMutationImplCopyWith<$Res> {
  factory _$$WsEventWardrobePlanMutationImplCopyWith(
    _$WsEventWardrobePlanMutationImpl value,
    $Res Function(_$WsEventWardrobePlanMutationImpl) then,
  ) = __$$WsEventWardrobePlanMutationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? entity, String? action, String? id});
}

/// @nodoc
class __$$WsEventWardrobePlanMutationImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventWardrobePlanMutationImpl>
    implements _$$WsEventWardrobePlanMutationImplCopyWith<$Res> {
  __$$WsEventWardrobePlanMutationImplCopyWithImpl(
    _$WsEventWardrobePlanMutationImpl _value,
    $Res Function(_$WsEventWardrobePlanMutationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? entity = freezed,
    Object? action = freezed,
    Object? id = freezed,
  }) {
    return _then(
      _$WsEventWardrobePlanMutationImpl(
        entity: freezed == entity
            ? _value.entity
            : entity // ignore: cast_nullable_to_non_nullable
                  as String?,
        action: freezed == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String?,
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventWardrobePlanMutationImpl implements WsEventWardrobePlanMutation {
  const _$WsEventWardrobePlanMutationImpl({
    this.entity,
    this.action,
    this.id,
    final String? $type,
  }) : $type = $type ?? 'wardrobePlanMutation';

  factory _$WsEventWardrobePlanMutationImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventWardrobePlanMutationImplFromJson(json);

  @override
  final String? entity;
  @override
  final String? action;
  @override
  final String? id;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.wardrobePlanMutation(entity: $entity, action: $action, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventWardrobePlanMutationImpl &&
            (identical(other.entity, entity) || other.entity == entity) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, entity, action, id);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventWardrobePlanMutationImplCopyWith<_$WsEventWardrobePlanMutationImpl>
  get copyWith =>
      __$$WsEventWardrobePlanMutationImplCopyWithImpl<
        _$WsEventWardrobePlanMutationImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return wardrobePlanMutation(entity, action, id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return wardrobePlanMutation?.call(entity, action, id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (wardrobePlanMutation != null) {
      return wardrobePlanMutation(entity, action, id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return wardrobePlanMutation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return wardrobePlanMutation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (wardrobePlanMutation != null) {
      return wardrobePlanMutation(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventWardrobePlanMutationImplToJson(this);
  }
}

abstract class WsEventWardrobePlanMutation implements WsEvent {
  const factory WsEventWardrobePlanMutation({
    final String? entity,
    final String? action,
    final String? id,
  }) = _$WsEventWardrobePlanMutationImpl;

  factory WsEventWardrobePlanMutation.fromJson(Map<String, dynamic> json) =
      _$WsEventWardrobePlanMutationImpl.fromJson;

  String? get entity;
  String? get action;
  String? get id;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventWardrobePlanMutationImplCopyWith<_$WsEventWardrobePlanMutationImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventWardrobeTripMutationImplCopyWith<$Res> {
  factory _$$WsEventWardrobeTripMutationImplCopyWith(
    _$WsEventWardrobeTripMutationImpl value,
    $Res Function(_$WsEventWardrobeTripMutationImpl) then,
  ) = __$$WsEventWardrobeTripMutationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? entity, String? action, String? id});
}

/// @nodoc
class __$$WsEventWardrobeTripMutationImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventWardrobeTripMutationImpl>
    implements _$$WsEventWardrobeTripMutationImplCopyWith<$Res> {
  __$$WsEventWardrobeTripMutationImplCopyWithImpl(
    _$WsEventWardrobeTripMutationImpl _value,
    $Res Function(_$WsEventWardrobeTripMutationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? entity = freezed,
    Object? action = freezed,
    Object? id = freezed,
  }) {
    return _then(
      _$WsEventWardrobeTripMutationImpl(
        entity: freezed == entity
            ? _value.entity
            : entity // ignore: cast_nullable_to_non_nullable
                  as String?,
        action: freezed == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String?,
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventWardrobeTripMutationImpl implements WsEventWardrobeTripMutation {
  const _$WsEventWardrobeTripMutationImpl({
    this.entity,
    this.action,
    this.id,
    final String? $type,
  }) : $type = $type ?? 'wardrobeTripMutation';

  factory _$WsEventWardrobeTripMutationImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventWardrobeTripMutationImplFromJson(json);

  @override
  final String? entity;
  @override
  final String? action;
  @override
  final String? id;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.wardrobeTripMutation(entity: $entity, action: $action, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventWardrobeTripMutationImpl &&
            (identical(other.entity, entity) || other.entity == entity) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, entity, action, id);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventWardrobeTripMutationImplCopyWith<_$WsEventWardrobeTripMutationImpl>
  get copyWith =>
      __$$WsEventWardrobeTripMutationImplCopyWithImpl<
        _$WsEventWardrobeTripMutationImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return wardrobeTripMutation(entity, action, id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return wardrobeTripMutation?.call(entity, action, id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (wardrobeTripMutation != null) {
      return wardrobeTripMutation(entity, action, id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return wardrobeTripMutation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return wardrobeTripMutation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (wardrobeTripMutation != null) {
      return wardrobeTripMutation(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventWardrobeTripMutationImplToJson(this);
  }
}

abstract class WsEventWardrobeTripMutation implements WsEvent {
  const factory WsEventWardrobeTripMutation({
    final String? entity,
    final String? action,
    final String? id,
  }) = _$WsEventWardrobeTripMutationImpl;

  factory WsEventWardrobeTripMutation.fromJson(Map<String, dynamic> json) =
      _$WsEventWardrobeTripMutationImpl.fromJson;

  String? get entity;
  String? get action;
  String? get id;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventWardrobeTripMutationImplCopyWith<_$WsEventWardrobeTripMutationImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventWardrobeWishlistMutationImplCopyWith<$Res> {
  factory _$$WsEventWardrobeWishlistMutationImplCopyWith(
    _$WsEventWardrobeWishlistMutationImpl value,
    $Res Function(_$WsEventWardrobeWishlistMutationImpl) then,
  ) = __$$WsEventWardrobeWishlistMutationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? entity, String? action, String? id});
}

/// @nodoc
class __$$WsEventWardrobeWishlistMutationImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventWardrobeWishlistMutationImpl>
    implements _$$WsEventWardrobeWishlistMutationImplCopyWith<$Res> {
  __$$WsEventWardrobeWishlistMutationImplCopyWithImpl(
    _$WsEventWardrobeWishlistMutationImpl _value,
    $Res Function(_$WsEventWardrobeWishlistMutationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? entity = freezed,
    Object? action = freezed,
    Object? id = freezed,
  }) {
    return _then(
      _$WsEventWardrobeWishlistMutationImpl(
        entity: freezed == entity
            ? _value.entity
            : entity // ignore: cast_nullable_to_non_nullable
                  as String?,
        action: freezed == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String?,
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventWardrobeWishlistMutationImpl
    implements WsEventWardrobeWishlistMutation {
  const _$WsEventWardrobeWishlistMutationImpl({
    this.entity,
    this.action,
    this.id,
    final String? $type,
  }) : $type = $type ?? 'wardrobeWishlistMutation';

  factory _$WsEventWardrobeWishlistMutationImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventWardrobeWishlistMutationImplFromJson(json);

  @override
  final String? entity;
  @override
  final String? action;
  @override
  final String? id;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.wardrobeWishlistMutation(entity: $entity, action: $action, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventWardrobeWishlistMutationImpl &&
            (identical(other.entity, entity) || other.entity == entity) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, entity, action, id);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventWardrobeWishlistMutationImplCopyWith<
    _$WsEventWardrobeWishlistMutationImpl
  >
  get copyWith =>
      __$$WsEventWardrobeWishlistMutationImplCopyWithImpl<
        _$WsEventWardrobeWishlistMutationImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return wardrobeWishlistMutation(entity, action, id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return wardrobeWishlistMutation?.call(entity, action, id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (wardrobeWishlistMutation != null) {
      return wardrobeWishlistMutation(entity, action, id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return wardrobeWishlistMutation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return wardrobeWishlistMutation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (wardrobeWishlistMutation != null) {
      return wardrobeWishlistMutation(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventWardrobeWishlistMutationImplToJson(this);
  }
}

abstract class WsEventWardrobeWishlistMutation implements WsEvent {
  const factory WsEventWardrobeWishlistMutation({
    final String? entity,
    final String? action,
    final String? id,
  }) = _$WsEventWardrobeWishlistMutationImpl;

  factory WsEventWardrobeWishlistMutation.fromJson(Map<String, dynamic> json) =
      _$WsEventWardrobeWishlistMutationImpl.fromJson;

  String? get entity;
  String? get action;
  String? get id;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventWardrobeWishlistMutationImplCopyWith<
    _$WsEventWardrobeWishlistMutationImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingSpoolLowImplCopyWith<$Res> {
  factory _$$WsEventPrintingSpoolLowImplCopyWith(
    _$WsEventPrintingSpoolLowImpl value,
    $Res Function(_$WsEventPrintingSpoolLowImpl) then,
  ) = __$$WsEventPrintingSpoolLowImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    String spoolId,
    String filamentName,
    double percentRemaining,
    double weightRemaining,
  });
}

/// @nodoc
class __$$WsEventPrintingSpoolLowImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingSpoolLowImpl>
    implements _$$WsEventPrintingSpoolLowImplCopyWith<$Res> {
  __$$WsEventPrintingSpoolLowImplCopyWithImpl(
    _$WsEventPrintingSpoolLowImpl _value,
    $Res Function(_$WsEventPrintingSpoolLowImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? spoolId = null,
    Object? filamentName = null,
    Object? percentRemaining = null,
    Object? weightRemaining = null,
  }) {
    return _then(
      _$WsEventPrintingSpoolLowImpl(
        spoolId: null == spoolId
            ? _value.spoolId
            : spoolId // ignore: cast_nullable_to_non_nullable
                  as String,
        filamentName: null == filamentName
            ? _value.filamentName
            : filamentName // ignore: cast_nullable_to_non_nullable
                  as String,
        percentRemaining: null == percentRemaining
            ? _value.percentRemaining
            : percentRemaining // ignore: cast_nullable_to_non_nullable
                  as double,
        weightRemaining: null == weightRemaining
            ? _value.weightRemaining
            : weightRemaining // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingSpoolLowImpl implements WsEventPrintingSpoolLow {
  const _$WsEventPrintingSpoolLowImpl({
    required this.spoolId,
    required this.filamentName,
    this.percentRemaining = 0.0,
    this.weightRemaining = 0.0,
    final String? $type,
  }) : $type = $type ?? 'printingSpoolLow';

  factory _$WsEventPrintingSpoolLowImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsEventPrintingSpoolLowImplFromJson(json);

  @override
  final String spoolId;
  @override
  final String filamentName;
  @override
  @JsonKey()
  final double percentRemaining;
  @override
  @JsonKey()
  final double weightRemaining;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingSpoolLow(spoolId: $spoolId, filamentName: $filamentName, percentRemaining: $percentRemaining, weightRemaining: $weightRemaining)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingSpoolLowImpl &&
            (identical(other.spoolId, spoolId) || other.spoolId == spoolId) &&
            (identical(other.filamentName, filamentName) ||
                other.filamentName == filamentName) &&
            (identical(other.percentRemaining, percentRemaining) ||
                other.percentRemaining == percentRemaining) &&
            (identical(other.weightRemaining, weightRemaining) ||
                other.weightRemaining == weightRemaining));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    spoolId,
    filamentName,
    percentRemaining,
    weightRemaining,
  );

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingSpoolLowImplCopyWith<_$WsEventPrintingSpoolLowImpl>
  get copyWith =>
      __$$WsEventPrintingSpoolLowImplCopyWithImpl<
        _$WsEventPrintingSpoolLowImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingSpoolLow(
      spoolId,
      filamentName,
      percentRemaining,
      weightRemaining,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingSpoolLow?.call(
      spoolId,
      filamentName,
      percentRemaining,
      weightRemaining,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingSpoolLow != null) {
      return printingSpoolLow(
        spoolId,
        filamentName,
        percentRemaining,
        weightRemaining,
      );
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingSpoolLow(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingSpoolLow?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingSpoolLow != null) {
      return printingSpoolLow(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingSpoolLowImplToJson(this);
  }
}

abstract class WsEventPrintingSpoolLow implements WsEvent {
  const factory WsEventPrintingSpoolLow({
    required final String spoolId,
    required final String filamentName,
    final double percentRemaining,
    final double weightRemaining,
  }) = _$WsEventPrintingSpoolLowImpl;

  factory WsEventPrintingSpoolLow.fromJson(Map<String, dynamic> json) =
      _$WsEventPrintingSpoolLowImpl.fromJson;

  String get spoolId;
  String get filamentName;
  double get percentRemaining;
  double get weightRemaining;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingSpoolLowImplCopyWith<_$WsEventPrintingSpoolLowImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingSpoolEmptyImplCopyWith<$Res> {
  factory _$$WsEventPrintingSpoolEmptyImplCopyWith(
    _$WsEventPrintingSpoolEmptyImpl value,
    $Res Function(_$WsEventPrintingSpoolEmptyImpl) then,
  ) = __$$WsEventPrintingSpoolEmptyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String spoolId, String filamentName});
}

/// @nodoc
class __$$WsEventPrintingSpoolEmptyImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingSpoolEmptyImpl>
    implements _$$WsEventPrintingSpoolEmptyImplCopyWith<$Res> {
  __$$WsEventPrintingSpoolEmptyImplCopyWithImpl(
    _$WsEventPrintingSpoolEmptyImpl _value,
    $Res Function(_$WsEventPrintingSpoolEmptyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? spoolId = null, Object? filamentName = null}) {
    return _then(
      _$WsEventPrintingSpoolEmptyImpl(
        spoolId: null == spoolId
            ? _value.spoolId
            : spoolId // ignore: cast_nullable_to_non_nullable
                  as String,
        filamentName: null == filamentName
            ? _value.filamentName
            : filamentName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingSpoolEmptyImpl implements WsEventPrintingSpoolEmpty {
  const _$WsEventPrintingSpoolEmptyImpl({
    required this.spoolId,
    required this.filamentName,
    final String? $type,
  }) : $type = $type ?? 'printingSpoolEmpty';

  factory _$WsEventPrintingSpoolEmptyImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsEventPrintingSpoolEmptyImplFromJson(json);

  @override
  final String spoolId;
  @override
  final String filamentName;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingSpoolEmpty(spoolId: $spoolId, filamentName: $filamentName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingSpoolEmptyImpl &&
            (identical(other.spoolId, spoolId) || other.spoolId == spoolId) &&
            (identical(other.filamentName, filamentName) ||
                other.filamentName == filamentName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, spoolId, filamentName);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingSpoolEmptyImplCopyWith<_$WsEventPrintingSpoolEmptyImpl>
  get copyWith =>
      __$$WsEventPrintingSpoolEmptyImplCopyWithImpl<
        _$WsEventPrintingSpoolEmptyImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingSpoolEmpty(spoolId, filamentName);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingSpoolEmpty?.call(spoolId, filamentName);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingSpoolEmpty != null) {
      return printingSpoolEmpty(spoolId, filamentName);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingSpoolEmpty(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingSpoolEmpty?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingSpoolEmpty != null) {
      return printingSpoolEmpty(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingSpoolEmptyImplToJson(this);
  }
}

abstract class WsEventPrintingSpoolEmpty implements WsEvent {
  const factory WsEventPrintingSpoolEmpty({
    required final String spoolId,
    required final String filamentName,
  }) = _$WsEventPrintingSpoolEmptyImpl;

  factory WsEventPrintingSpoolEmpty.fromJson(Map<String, dynamic> json) =
      _$WsEventPrintingSpoolEmptyImpl.fromJson;

  String get spoolId;
  String get filamentName;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingSpoolEmptyImplCopyWith<_$WsEventPrintingSpoolEmptyImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingSpoolUpdatedImplCopyWith<$Res> {
  factory _$$WsEventPrintingSpoolUpdatedImplCopyWith(
    _$WsEventPrintingSpoolUpdatedImpl value,
    $Res Function(_$WsEventPrintingSpoolUpdatedImpl) then,
  ) = __$$WsEventPrintingSpoolUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    String spoolId,
    String filamentName,
    bool previousAutoArchived,
    bool autoArchived,
    bool autoArchiveEmpty,
  });
}

/// @nodoc
class __$$WsEventPrintingSpoolUpdatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingSpoolUpdatedImpl>
    implements _$$WsEventPrintingSpoolUpdatedImplCopyWith<$Res> {
  __$$WsEventPrintingSpoolUpdatedImplCopyWithImpl(
    _$WsEventPrintingSpoolUpdatedImpl _value,
    $Res Function(_$WsEventPrintingSpoolUpdatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? spoolId = null,
    Object? filamentName = null,
    Object? previousAutoArchived = null,
    Object? autoArchived = null,
    Object? autoArchiveEmpty = null,
  }) {
    return _then(
      _$WsEventPrintingSpoolUpdatedImpl(
        spoolId: null == spoolId
            ? _value.spoolId
            : spoolId // ignore: cast_nullable_to_non_nullable
                  as String,
        filamentName: null == filamentName
            ? _value.filamentName
            : filamentName // ignore: cast_nullable_to_non_nullable
                  as String,
        previousAutoArchived: null == previousAutoArchived
            ? _value.previousAutoArchived
            : previousAutoArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
        autoArchived: null == autoArchived
            ? _value.autoArchived
            : autoArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
        autoArchiveEmpty: null == autoArchiveEmpty
            ? _value.autoArchiveEmpty
            : autoArchiveEmpty // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingSpoolUpdatedImpl implements WsEventPrintingSpoolUpdated {
  const _$WsEventPrintingSpoolUpdatedImpl({
    required this.spoolId,
    required this.filamentName,
    this.previousAutoArchived = false,
    this.autoArchived = false,
    this.autoArchiveEmpty = true,
    final String? $type,
  }) : $type = $type ?? 'printingSpoolUpdated';

  factory _$WsEventPrintingSpoolUpdatedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingSpoolUpdatedImplFromJson(json);

  @override
  final String spoolId;
  @override
  final String filamentName;
  @override
  @JsonKey()
  final bool previousAutoArchived;
  @override
  @JsonKey()
  final bool autoArchived;
  @override
  @JsonKey()
  final bool autoArchiveEmpty;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingSpoolUpdated(spoolId: $spoolId, filamentName: $filamentName, previousAutoArchived: $previousAutoArchived, autoArchived: $autoArchived, autoArchiveEmpty: $autoArchiveEmpty)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingSpoolUpdatedImpl &&
            (identical(other.spoolId, spoolId) || other.spoolId == spoolId) &&
            (identical(other.filamentName, filamentName) ||
                other.filamentName == filamentName) &&
            (identical(other.previousAutoArchived, previousAutoArchived) ||
                other.previousAutoArchived == previousAutoArchived) &&
            (identical(other.autoArchived, autoArchived) ||
                other.autoArchived == autoArchived) &&
            (identical(other.autoArchiveEmpty, autoArchiveEmpty) ||
                other.autoArchiveEmpty == autoArchiveEmpty));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    spoolId,
    filamentName,
    previousAutoArchived,
    autoArchived,
    autoArchiveEmpty,
  );

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingSpoolUpdatedImplCopyWith<_$WsEventPrintingSpoolUpdatedImpl>
  get copyWith =>
      __$$WsEventPrintingSpoolUpdatedImplCopyWithImpl<
        _$WsEventPrintingSpoolUpdatedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingSpoolUpdated(
      spoolId,
      filamentName,
      previousAutoArchived,
      autoArchived,
      autoArchiveEmpty,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingSpoolUpdated?.call(
      spoolId,
      filamentName,
      previousAutoArchived,
      autoArchived,
      autoArchiveEmpty,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingSpoolUpdated != null) {
      return printingSpoolUpdated(
        spoolId,
        filamentName,
        previousAutoArchived,
        autoArchived,
        autoArchiveEmpty,
      );
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingSpoolUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingSpoolUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingSpoolUpdated != null) {
      return printingSpoolUpdated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingSpoolUpdatedImplToJson(this);
  }
}

abstract class WsEventPrintingSpoolUpdated implements WsEvent {
  const factory WsEventPrintingSpoolUpdated({
    required final String spoolId,
    required final String filamentName,
    final bool previousAutoArchived,
    final bool autoArchived,
    final bool autoArchiveEmpty,
  }) = _$WsEventPrintingSpoolUpdatedImpl;

  factory WsEventPrintingSpoolUpdated.fromJson(Map<String, dynamic> json) =
      _$WsEventPrintingSpoolUpdatedImpl.fromJson;

  String get spoolId;
  String get filamentName;
  bool get previousAutoArchived;
  bool get autoArchived;
  bool get autoArchiveEmpty;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingSpoolUpdatedImplCopyWith<_$WsEventPrintingSpoolUpdatedImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingFilamentCreatedImplCopyWith<$Res> {
  factory _$$WsEventPrintingFilamentCreatedImplCopyWith(
    _$WsEventPrintingFilamentCreatedImpl value,
    $Res Function(_$WsEventPrintingFilamentCreatedImpl) then,
  ) = __$$WsEventPrintingFilamentCreatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id, String name, String material, String? manufacturerId});
}

/// @nodoc
class __$$WsEventPrintingFilamentCreatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingFilamentCreatedImpl>
    implements _$$WsEventPrintingFilamentCreatedImplCopyWith<$Res> {
  __$$WsEventPrintingFilamentCreatedImplCopyWithImpl(
    _$WsEventPrintingFilamentCreatedImpl _value,
    $Res Function(_$WsEventPrintingFilamentCreatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? material = null,
    Object? manufacturerId = freezed,
  }) {
    return _then(
      _$WsEventPrintingFilamentCreatedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        material: null == material
            ? _value.material
            : material // ignore: cast_nullable_to_non_nullable
                  as String,
        manufacturerId: freezed == manufacturerId
            ? _value.manufacturerId
            : manufacturerId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingFilamentCreatedImpl
    implements WsEventPrintingFilamentCreated {
  const _$WsEventPrintingFilamentCreatedImpl({
    required this.id,
    required this.name,
    required this.material,
    this.manufacturerId,
    final String? $type,
  }) : $type = $type ?? 'printingFilamentCreated';

  factory _$WsEventPrintingFilamentCreatedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingFilamentCreatedImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String material;
  @override
  final String? manufacturerId;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingFilamentCreated(id: $id, name: $name, material: $material, manufacturerId: $manufacturerId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingFilamentCreatedImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.manufacturerId, manufacturerId) ||
                other.manufacturerId == manufacturerId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, material, manufacturerId);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingFilamentCreatedImplCopyWith<
    _$WsEventPrintingFilamentCreatedImpl
  >
  get copyWith =>
      __$$WsEventPrintingFilamentCreatedImplCopyWithImpl<
        _$WsEventPrintingFilamentCreatedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingFilamentCreated(id, name, material, manufacturerId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingFilamentCreated?.call(id, name, material, manufacturerId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingFilamentCreated != null) {
      return printingFilamentCreated(id, name, material, manufacturerId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingFilamentCreated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingFilamentCreated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingFilamentCreated != null) {
      return printingFilamentCreated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingFilamentCreatedImplToJson(this);
  }
}

abstract class WsEventPrintingFilamentCreated implements WsEvent {
  const factory WsEventPrintingFilamentCreated({
    required final String id,
    required final String name,
    required final String material,
    final String? manufacturerId,
  }) = _$WsEventPrintingFilamentCreatedImpl;

  factory WsEventPrintingFilamentCreated.fromJson(Map<String, dynamic> json) =
      _$WsEventPrintingFilamentCreatedImpl.fromJson;

  String get id;
  String get name;
  String get material;
  String? get manufacturerId;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingFilamentCreatedImplCopyWith<
    _$WsEventPrintingFilamentCreatedImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingFilamentUpdatedImplCopyWith<$Res> {
  factory _$$WsEventPrintingFilamentUpdatedImplCopyWith(
    _$WsEventPrintingFilamentUpdatedImpl value,
    $Res Function(_$WsEventPrintingFilamentUpdatedImpl) then,
  ) = __$$WsEventPrintingFilamentUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$WsEventPrintingFilamentUpdatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingFilamentUpdatedImpl>
    implements _$$WsEventPrintingFilamentUpdatedImplCopyWith<$Res> {
  __$$WsEventPrintingFilamentUpdatedImplCopyWithImpl(
    _$WsEventPrintingFilamentUpdatedImpl _value,
    $Res Function(_$WsEventPrintingFilamentUpdatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null}) {
    return _then(
      _$WsEventPrintingFilamentUpdatedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingFilamentUpdatedImpl
    implements WsEventPrintingFilamentUpdated {
  const _$WsEventPrintingFilamentUpdatedImpl({
    required this.id,
    final String? $type,
  }) : $type = $type ?? 'printingFilamentUpdated';

  factory _$WsEventPrintingFilamentUpdatedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingFilamentUpdatedImplFromJson(json);

  @override
  final String id;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingFilamentUpdated(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingFilamentUpdatedImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingFilamentUpdatedImplCopyWith<
    _$WsEventPrintingFilamentUpdatedImpl
  >
  get copyWith =>
      __$$WsEventPrintingFilamentUpdatedImplCopyWithImpl<
        _$WsEventPrintingFilamentUpdatedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingFilamentUpdated(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingFilamentUpdated?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingFilamentUpdated != null) {
      return printingFilamentUpdated(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingFilamentUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingFilamentUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingFilamentUpdated != null) {
      return printingFilamentUpdated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingFilamentUpdatedImplToJson(this);
  }
}

abstract class WsEventPrintingFilamentUpdated implements WsEvent {
  const factory WsEventPrintingFilamentUpdated({required final String id}) =
      _$WsEventPrintingFilamentUpdatedImpl;

  factory WsEventPrintingFilamentUpdated.fromJson(Map<String, dynamic> json) =
      _$WsEventPrintingFilamentUpdatedImpl.fromJson;

  String get id;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingFilamentUpdatedImplCopyWith<
    _$WsEventPrintingFilamentUpdatedImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingFilamentDeletedImplCopyWith<$Res> {
  factory _$$WsEventPrintingFilamentDeletedImplCopyWith(
    _$WsEventPrintingFilamentDeletedImpl value,
    $Res Function(_$WsEventPrintingFilamentDeletedImpl) then,
  ) = __$$WsEventPrintingFilamentDeletedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$WsEventPrintingFilamentDeletedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingFilamentDeletedImpl>
    implements _$$WsEventPrintingFilamentDeletedImplCopyWith<$Res> {
  __$$WsEventPrintingFilamentDeletedImplCopyWithImpl(
    _$WsEventPrintingFilamentDeletedImpl _value,
    $Res Function(_$WsEventPrintingFilamentDeletedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null}) {
    return _then(
      _$WsEventPrintingFilamentDeletedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingFilamentDeletedImpl
    implements WsEventPrintingFilamentDeleted {
  const _$WsEventPrintingFilamentDeletedImpl({
    required this.id,
    final String? $type,
  }) : $type = $type ?? 'printingFilamentDeleted';

  factory _$WsEventPrintingFilamentDeletedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingFilamentDeletedImplFromJson(json);

  @override
  final String id;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingFilamentDeleted(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingFilamentDeletedImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingFilamentDeletedImplCopyWith<
    _$WsEventPrintingFilamentDeletedImpl
  >
  get copyWith =>
      __$$WsEventPrintingFilamentDeletedImplCopyWithImpl<
        _$WsEventPrintingFilamentDeletedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingFilamentDeleted(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingFilamentDeleted?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingFilamentDeleted != null) {
      return printingFilamentDeleted(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingFilamentDeleted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingFilamentDeleted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingFilamentDeleted != null) {
      return printingFilamentDeleted(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingFilamentDeletedImplToJson(this);
  }
}

abstract class WsEventPrintingFilamentDeleted implements WsEvent {
  const factory WsEventPrintingFilamentDeleted({required final String id}) =
      _$WsEventPrintingFilamentDeletedImpl;

  factory WsEventPrintingFilamentDeleted.fromJson(Map<String, dynamic> json) =
      _$WsEventPrintingFilamentDeletedImpl.fromJson;

  String get id;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingFilamentDeletedImplCopyWith<
    _$WsEventPrintingFilamentDeletedImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingManufacturerCreatedImplCopyWith<$Res> {
  factory _$$WsEventPrintingManufacturerCreatedImplCopyWith(
    _$WsEventPrintingManufacturerCreatedImpl value,
    $Res Function(_$WsEventPrintingManufacturerCreatedImpl) then,
  ) = __$$WsEventPrintingManufacturerCreatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$$WsEventPrintingManufacturerCreatedImplCopyWithImpl<$Res>
    extends
        _$WsEventCopyWithImpl<$Res, _$WsEventPrintingManufacturerCreatedImpl>
    implements _$$WsEventPrintingManufacturerCreatedImplCopyWith<$Res> {
  __$$WsEventPrintingManufacturerCreatedImplCopyWithImpl(
    _$WsEventPrintingManufacturerCreatedImpl _value,
    $Res Function(_$WsEventPrintingManufacturerCreatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$WsEventPrintingManufacturerCreatedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingManufacturerCreatedImpl
    implements WsEventPrintingManufacturerCreated {
  const _$WsEventPrintingManufacturerCreatedImpl({
    required this.id,
    required this.name,
    final String? $type,
  }) : $type = $type ?? 'printingManufacturerCreated';

  factory _$WsEventPrintingManufacturerCreatedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingManufacturerCreatedImplFromJson(json);

  @override
  final String id;
  @override
  final String name;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingManufacturerCreated(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingManufacturerCreatedImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingManufacturerCreatedImplCopyWith<
    _$WsEventPrintingManufacturerCreatedImpl
  >
  get copyWith =>
      __$$WsEventPrintingManufacturerCreatedImplCopyWithImpl<
        _$WsEventPrintingManufacturerCreatedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingManufacturerCreated(id, name);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingManufacturerCreated?.call(id, name);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingManufacturerCreated != null) {
      return printingManufacturerCreated(id, name);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingManufacturerCreated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingManufacturerCreated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingManufacturerCreated != null) {
      return printingManufacturerCreated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingManufacturerCreatedImplToJson(this);
  }
}

abstract class WsEventPrintingManufacturerCreated implements WsEvent {
  const factory WsEventPrintingManufacturerCreated({
    required final String id,
    required final String name,
  }) = _$WsEventPrintingManufacturerCreatedImpl;

  factory WsEventPrintingManufacturerCreated.fromJson(
    Map<String, dynamic> json,
  ) = _$WsEventPrintingManufacturerCreatedImpl.fromJson;

  String get id;
  String get name;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingManufacturerCreatedImplCopyWith<
    _$WsEventPrintingManufacturerCreatedImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingManufacturerUpdatedImplCopyWith<$Res> {
  factory _$$WsEventPrintingManufacturerUpdatedImplCopyWith(
    _$WsEventPrintingManufacturerUpdatedImpl value,
    $Res Function(_$WsEventPrintingManufacturerUpdatedImpl) then,
  ) = __$$WsEventPrintingManufacturerUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$WsEventPrintingManufacturerUpdatedImplCopyWithImpl<$Res>
    extends
        _$WsEventCopyWithImpl<$Res, _$WsEventPrintingManufacturerUpdatedImpl>
    implements _$$WsEventPrintingManufacturerUpdatedImplCopyWith<$Res> {
  __$$WsEventPrintingManufacturerUpdatedImplCopyWithImpl(
    _$WsEventPrintingManufacturerUpdatedImpl _value,
    $Res Function(_$WsEventPrintingManufacturerUpdatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null}) {
    return _then(
      _$WsEventPrintingManufacturerUpdatedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingManufacturerUpdatedImpl
    implements WsEventPrintingManufacturerUpdated {
  const _$WsEventPrintingManufacturerUpdatedImpl({
    required this.id,
    final String? $type,
  }) : $type = $type ?? 'printingManufacturerUpdated';

  factory _$WsEventPrintingManufacturerUpdatedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingManufacturerUpdatedImplFromJson(json);

  @override
  final String id;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingManufacturerUpdated(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingManufacturerUpdatedImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingManufacturerUpdatedImplCopyWith<
    _$WsEventPrintingManufacturerUpdatedImpl
  >
  get copyWith =>
      __$$WsEventPrintingManufacturerUpdatedImplCopyWithImpl<
        _$WsEventPrintingManufacturerUpdatedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingManufacturerUpdated(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingManufacturerUpdated?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingManufacturerUpdated != null) {
      return printingManufacturerUpdated(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingManufacturerUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingManufacturerUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingManufacturerUpdated != null) {
      return printingManufacturerUpdated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingManufacturerUpdatedImplToJson(this);
  }
}

abstract class WsEventPrintingManufacturerUpdated implements WsEvent {
  const factory WsEventPrintingManufacturerUpdated({required final String id}) =
      _$WsEventPrintingManufacturerUpdatedImpl;

  factory WsEventPrintingManufacturerUpdated.fromJson(
    Map<String, dynamic> json,
  ) = _$WsEventPrintingManufacturerUpdatedImpl.fromJson;

  String get id;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingManufacturerUpdatedImplCopyWith<
    _$WsEventPrintingManufacturerUpdatedImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingManufacturerDeletedImplCopyWith<$Res> {
  factory _$$WsEventPrintingManufacturerDeletedImplCopyWith(
    _$WsEventPrintingManufacturerDeletedImpl value,
    $Res Function(_$WsEventPrintingManufacturerDeletedImpl) then,
  ) = __$$WsEventPrintingManufacturerDeletedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$WsEventPrintingManufacturerDeletedImplCopyWithImpl<$Res>
    extends
        _$WsEventCopyWithImpl<$Res, _$WsEventPrintingManufacturerDeletedImpl>
    implements _$$WsEventPrintingManufacturerDeletedImplCopyWith<$Res> {
  __$$WsEventPrintingManufacturerDeletedImplCopyWithImpl(
    _$WsEventPrintingManufacturerDeletedImpl _value,
    $Res Function(_$WsEventPrintingManufacturerDeletedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null}) {
    return _then(
      _$WsEventPrintingManufacturerDeletedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingManufacturerDeletedImpl
    implements WsEventPrintingManufacturerDeleted {
  const _$WsEventPrintingManufacturerDeletedImpl({
    required this.id,
    final String? $type,
  }) : $type = $type ?? 'printingManufacturerDeleted';

  factory _$WsEventPrintingManufacturerDeletedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingManufacturerDeletedImplFromJson(json);

  @override
  final String id;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingManufacturerDeleted(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingManufacturerDeletedImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingManufacturerDeletedImplCopyWith<
    _$WsEventPrintingManufacturerDeletedImpl
  >
  get copyWith =>
      __$$WsEventPrintingManufacturerDeletedImplCopyWithImpl<
        _$WsEventPrintingManufacturerDeletedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingManufacturerDeleted(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingManufacturerDeleted?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingManufacturerDeleted != null) {
      return printingManufacturerDeleted(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingManufacturerDeleted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingManufacturerDeleted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingManufacturerDeleted != null) {
      return printingManufacturerDeleted(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingManufacturerDeletedImplToJson(this);
  }
}

abstract class WsEventPrintingManufacturerDeleted implements WsEvent {
  const factory WsEventPrintingManufacturerDeleted({required final String id}) =
      _$WsEventPrintingManufacturerDeletedImpl;

  factory WsEventPrintingManufacturerDeleted.fromJson(
    Map<String, dynamic> json,
  ) = _$WsEventPrintingManufacturerDeletedImpl.fromJson;

  String get id;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingManufacturerDeletedImplCopyWith<
    _$WsEventPrintingManufacturerDeletedImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingSpoolCreatedImplCopyWith<$Res> {
  factory _$$WsEventPrintingSpoolCreatedImplCopyWith(
    _$WsEventPrintingSpoolCreatedImpl value,
    $Res Function(_$WsEventPrintingSpoolCreatedImpl) then,
  ) = __$$WsEventPrintingSpoolCreatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id, String filamentId, double weightTotal});
}

/// @nodoc
class __$$WsEventPrintingSpoolCreatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingSpoolCreatedImpl>
    implements _$$WsEventPrintingSpoolCreatedImplCopyWith<$Res> {
  __$$WsEventPrintingSpoolCreatedImplCopyWithImpl(
    _$WsEventPrintingSpoolCreatedImpl _value,
    $Res Function(_$WsEventPrintingSpoolCreatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? filamentId = null,
    Object? weightTotal = null,
  }) {
    return _then(
      _$WsEventPrintingSpoolCreatedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        filamentId: null == filamentId
            ? _value.filamentId
            : filamentId // ignore: cast_nullable_to_non_nullable
                  as String,
        weightTotal: null == weightTotal
            ? _value.weightTotal
            : weightTotal // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingSpoolCreatedImpl implements WsEventPrintingSpoolCreated {
  const _$WsEventPrintingSpoolCreatedImpl({
    required this.id,
    required this.filamentId,
    required this.weightTotal,
    final String? $type,
  }) : $type = $type ?? 'printingSpoolCreated';

  factory _$WsEventPrintingSpoolCreatedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingSpoolCreatedImplFromJson(json);

  @override
  final String id;
  @override
  final String filamentId;
  @override
  final double weightTotal;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingSpoolCreated(id: $id, filamentId: $filamentId, weightTotal: $weightTotal)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingSpoolCreatedImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.filamentId, filamentId) ||
                other.filamentId == filamentId) &&
            (identical(other.weightTotal, weightTotal) ||
                other.weightTotal == weightTotal));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, filamentId, weightTotal);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingSpoolCreatedImplCopyWith<_$WsEventPrintingSpoolCreatedImpl>
  get copyWith =>
      __$$WsEventPrintingSpoolCreatedImplCopyWithImpl<
        _$WsEventPrintingSpoolCreatedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingSpoolCreated(id, filamentId, weightTotal);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingSpoolCreated?.call(id, filamentId, weightTotal);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingSpoolCreated != null) {
      return printingSpoolCreated(id, filamentId, weightTotal);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingSpoolCreated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingSpoolCreated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingSpoolCreated != null) {
      return printingSpoolCreated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingSpoolCreatedImplToJson(this);
  }
}

abstract class WsEventPrintingSpoolCreated implements WsEvent {
  const factory WsEventPrintingSpoolCreated({
    required final String id,
    required final String filamentId,
    required final double weightTotal,
  }) = _$WsEventPrintingSpoolCreatedImpl;

  factory WsEventPrintingSpoolCreated.fromJson(Map<String, dynamic> json) =
      _$WsEventPrintingSpoolCreatedImpl.fromJson;

  String get id;
  String get filamentId;
  double get weightTotal;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingSpoolCreatedImplCopyWith<_$WsEventPrintingSpoolCreatedImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingSpoolDeletedImplCopyWith<$Res> {
  factory _$$WsEventPrintingSpoolDeletedImplCopyWith(
    _$WsEventPrintingSpoolDeletedImpl value,
    $Res Function(_$WsEventPrintingSpoolDeletedImpl) then,
  ) = __$$WsEventPrintingSpoolDeletedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$WsEventPrintingSpoolDeletedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingSpoolDeletedImpl>
    implements _$$WsEventPrintingSpoolDeletedImplCopyWith<$Res> {
  __$$WsEventPrintingSpoolDeletedImplCopyWithImpl(
    _$WsEventPrintingSpoolDeletedImpl _value,
    $Res Function(_$WsEventPrintingSpoolDeletedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null}) {
    return _then(
      _$WsEventPrintingSpoolDeletedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingSpoolDeletedImpl implements WsEventPrintingSpoolDeleted {
  const _$WsEventPrintingSpoolDeletedImpl({
    required this.id,
    final String? $type,
  }) : $type = $type ?? 'printingSpoolDeleted';

  factory _$WsEventPrintingSpoolDeletedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingSpoolDeletedImplFromJson(json);

  @override
  final String id;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingSpoolDeleted(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingSpoolDeletedImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingSpoolDeletedImplCopyWith<_$WsEventPrintingSpoolDeletedImpl>
  get copyWith =>
      __$$WsEventPrintingSpoolDeletedImplCopyWithImpl<
        _$WsEventPrintingSpoolDeletedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingSpoolDeleted(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingSpoolDeleted?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingSpoolDeleted != null) {
      return printingSpoolDeleted(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingSpoolDeleted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingSpoolDeleted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingSpoolDeleted != null) {
      return printingSpoolDeleted(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingSpoolDeletedImplToJson(this);
  }
}

abstract class WsEventPrintingSpoolDeleted implements WsEvent {
  const factory WsEventPrintingSpoolDeleted({required final String id}) =
      _$WsEventPrintingSpoolDeletedImpl;

  factory WsEventPrintingSpoolDeleted.fromJson(Map<String, dynamic> json) =
      _$WsEventPrintingSpoolDeletedImpl.fromJson;

  String get id;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingSpoolDeletedImplCopyWith<_$WsEventPrintingSpoolDeletedImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingSpoolBatchImplCopyWith<$Res> {
  factory _$$WsEventPrintingSpoolBatchImplCopyWith(
    _$WsEventPrintingSpoolBatchImpl value,
    $Res Function(_$WsEventPrintingSpoolBatchImpl) then,
  ) = __$$WsEventPrintingSpoolBatchImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String action, List<String> ids});
}

/// @nodoc
class __$$WsEventPrintingSpoolBatchImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingSpoolBatchImpl>
    implements _$$WsEventPrintingSpoolBatchImplCopyWith<$Res> {
  __$$WsEventPrintingSpoolBatchImplCopyWithImpl(
    _$WsEventPrintingSpoolBatchImpl _value,
    $Res Function(_$WsEventPrintingSpoolBatchImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? ids = null}) {
    return _then(
      _$WsEventPrintingSpoolBatchImpl(
        action: null == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String,
        ids: null == ids
            ? _value._ids
            : ids // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingSpoolBatchImpl implements WsEventPrintingSpoolBatch {
  const _$WsEventPrintingSpoolBatchImpl({
    required this.action,
    required final List<String> ids,
    final String? $type,
  }) : _ids = ids,
       $type = $type ?? 'printingSpoolBatch';

  factory _$WsEventPrintingSpoolBatchImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsEventPrintingSpoolBatchImplFromJson(json);

  @override
  final String action;
  final List<String> _ids;
  @override
  List<String> get ids {
    if (_ids is EqualUnmodifiableListView) return _ids;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ids);
  }

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingSpoolBatch(action: $action, ids: $ids)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingSpoolBatchImpl &&
            (identical(other.action, action) || other.action == action) &&
            const DeepCollectionEquality().equals(other._ids, _ids));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    action,
    const DeepCollectionEquality().hash(_ids),
  );

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingSpoolBatchImplCopyWith<_$WsEventPrintingSpoolBatchImpl>
  get copyWith =>
      __$$WsEventPrintingSpoolBatchImplCopyWithImpl<
        _$WsEventPrintingSpoolBatchImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingSpoolBatch(action, ids);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingSpoolBatch?.call(action, ids);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingSpoolBatch != null) {
      return printingSpoolBatch(action, ids);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingSpoolBatch(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingSpoolBatch?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingSpoolBatch != null) {
      return printingSpoolBatch(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingSpoolBatchImplToJson(this);
  }
}

abstract class WsEventPrintingSpoolBatch implements WsEvent {
  const factory WsEventPrintingSpoolBatch({
    required final String action,
    required final List<String> ids,
  }) = _$WsEventPrintingSpoolBatchImpl;

  factory WsEventPrintingSpoolBatch.fromJson(Map<String, dynamic> json) =
      _$WsEventPrintingSpoolBatchImpl.fromJson;

  String get action;
  List<String> get ids;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingSpoolBatchImplCopyWith<_$WsEventPrintingSpoolBatchImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingPrinterCreatedImplCopyWith<$Res> {
  factory _$$WsEventPrintingPrinterCreatedImplCopyWith(
    _$WsEventPrintingPrinterCreatedImpl value,
    $Res Function(_$WsEventPrintingPrinterCreatedImpl) then,
  ) = __$$WsEventPrintingPrinterCreatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id, String name, String? moonrakerUrl});
}

/// @nodoc
class __$$WsEventPrintingPrinterCreatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingPrinterCreatedImpl>
    implements _$$WsEventPrintingPrinterCreatedImplCopyWith<$Res> {
  __$$WsEventPrintingPrinterCreatedImplCopyWithImpl(
    _$WsEventPrintingPrinterCreatedImpl _value,
    $Res Function(_$WsEventPrintingPrinterCreatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? moonrakerUrl = freezed,
  }) {
    return _then(
      _$WsEventPrintingPrinterCreatedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        moonrakerUrl: freezed == moonrakerUrl
            ? _value.moonrakerUrl
            : moonrakerUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingPrinterCreatedImpl
    implements WsEventPrintingPrinterCreated {
  const _$WsEventPrintingPrinterCreatedImpl({
    required this.id,
    required this.name,
    this.moonrakerUrl,
    final String? $type,
  }) : $type = $type ?? 'printingPrinterCreated';

  factory _$WsEventPrintingPrinterCreatedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingPrinterCreatedImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? moonrakerUrl;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingPrinterCreated(id: $id, name: $name, moonrakerUrl: $moonrakerUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingPrinterCreatedImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.moonrakerUrl, moonrakerUrl) ||
                other.moonrakerUrl == moonrakerUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, moonrakerUrl);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingPrinterCreatedImplCopyWith<
    _$WsEventPrintingPrinterCreatedImpl
  >
  get copyWith =>
      __$$WsEventPrintingPrinterCreatedImplCopyWithImpl<
        _$WsEventPrintingPrinterCreatedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingPrinterCreated(id, name, moonrakerUrl);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingPrinterCreated?.call(id, name, moonrakerUrl);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingPrinterCreated != null) {
      return printingPrinterCreated(id, name, moonrakerUrl);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingPrinterCreated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingPrinterCreated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingPrinterCreated != null) {
      return printingPrinterCreated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingPrinterCreatedImplToJson(this);
  }
}

abstract class WsEventPrintingPrinterCreated implements WsEvent {
  const factory WsEventPrintingPrinterCreated({
    required final String id,
    required final String name,
    final String? moonrakerUrl,
  }) = _$WsEventPrintingPrinterCreatedImpl;

  factory WsEventPrintingPrinterCreated.fromJson(Map<String, dynamic> json) =
      _$WsEventPrintingPrinterCreatedImpl.fromJson;

  String get id;
  String get name;
  String? get moonrakerUrl;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingPrinterCreatedImplCopyWith<
    _$WsEventPrintingPrinterCreatedImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingPrinterUpdatedImplCopyWith<$Res> {
  factory _$$WsEventPrintingPrinterUpdatedImplCopyWith(
    _$WsEventPrintingPrinterUpdatedImpl value,
    $Res Function(_$WsEventPrintingPrinterUpdatedImpl) then,
  ) = __$$WsEventPrintingPrinterUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$WsEventPrintingPrinterUpdatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingPrinterUpdatedImpl>
    implements _$$WsEventPrintingPrinterUpdatedImplCopyWith<$Res> {
  __$$WsEventPrintingPrinterUpdatedImplCopyWithImpl(
    _$WsEventPrintingPrinterUpdatedImpl _value,
    $Res Function(_$WsEventPrintingPrinterUpdatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null}) {
    return _then(
      _$WsEventPrintingPrinterUpdatedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingPrinterUpdatedImpl
    implements WsEventPrintingPrinterUpdated {
  const _$WsEventPrintingPrinterUpdatedImpl({
    required this.id,
    final String? $type,
  }) : $type = $type ?? 'printingPrinterUpdated';

  factory _$WsEventPrintingPrinterUpdatedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingPrinterUpdatedImplFromJson(json);

  @override
  final String id;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingPrinterUpdated(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingPrinterUpdatedImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingPrinterUpdatedImplCopyWith<
    _$WsEventPrintingPrinterUpdatedImpl
  >
  get copyWith =>
      __$$WsEventPrintingPrinterUpdatedImplCopyWithImpl<
        _$WsEventPrintingPrinterUpdatedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingPrinterUpdated(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingPrinterUpdated?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingPrinterUpdated != null) {
      return printingPrinterUpdated(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingPrinterUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingPrinterUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingPrinterUpdated != null) {
      return printingPrinterUpdated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingPrinterUpdatedImplToJson(this);
  }
}

abstract class WsEventPrintingPrinterUpdated implements WsEvent {
  const factory WsEventPrintingPrinterUpdated({required final String id}) =
      _$WsEventPrintingPrinterUpdatedImpl;

  factory WsEventPrintingPrinterUpdated.fromJson(Map<String, dynamic> json) =
      _$WsEventPrintingPrinterUpdatedImpl.fromJson;

  String get id;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingPrinterUpdatedImplCopyWith<
    _$WsEventPrintingPrinterUpdatedImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingPrinterDeletedImplCopyWith<$Res> {
  factory _$$WsEventPrintingPrinterDeletedImplCopyWith(
    _$WsEventPrintingPrinterDeletedImpl value,
    $Res Function(_$WsEventPrintingPrinterDeletedImpl) then,
  ) = __$$WsEventPrintingPrinterDeletedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$WsEventPrintingPrinterDeletedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingPrinterDeletedImpl>
    implements _$$WsEventPrintingPrinterDeletedImplCopyWith<$Res> {
  __$$WsEventPrintingPrinterDeletedImplCopyWithImpl(
    _$WsEventPrintingPrinterDeletedImpl _value,
    $Res Function(_$WsEventPrintingPrinterDeletedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null}) {
    return _then(
      _$WsEventPrintingPrinterDeletedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingPrinterDeletedImpl
    implements WsEventPrintingPrinterDeleted {
  const _$WsEventPrintingPrinterDeletedImpl({
    required this.id,
    final String? $type,
  }) : $type = $type ?? 'printingPrinterDeleted';

  factory _$WsEventPrintingPrinterDeletedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingPrinterDeletedImplFromJson(json);

  @override
  final String id;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingPrinterDeleted(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingPrinterDeletedImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingPrinterDeletedImplCopyWith<
    _$WsEventPrintingPrinterDeletedImpl
  >
  get copyWith =>
      __$$WsEventPrintingPrinterDeletedImplCopyWithImpl<
        _$WsEventPrintingPrinterDeletedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingPrinterDeleted(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingPrinterDeleted?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingPrinterDeleted != null) {
      return printingPrinterDeleted(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingPrinterDeleted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingPrinterDeleted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingPrinterDeleted != null) {
      return printingPrinterDeleted(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingPrinterDeletedImplToJson(this);
  }
}

abstract class WsEventPrintingPrinterDeleted implements WsEvent {
  const factory WsEventPrintingPrinterDeleted({required final String id}) =
      _$WsEventPrintingPrinterDeletedImpl;

  factory WsEventPrintingPrinterDeleted.fromJson(Map<String, dynamic> json) =
      _$WsEventPrintingPrinterDeletedImpl.fromJson;

  String get id;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingPrinterDeletedImplCopyWith<
    _$WsEventPrintingPrinterDeletedImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingSettingsUpdatedImplCopyWith<$Res> {
  factory _$$WsEventPrintingSettingsUpdatedImplCopyWith(
    _$WsEventPrintingSettingsUpdatedImpl value,
    $Res Function(_$WsEventPrintingSettingsUpdatedImpl) then,
  ) = __$$WsEventPrintingSettingsUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String groupId});
}

/// @nodoc
class __$$WsEventPrintingSettingsUpdatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingSettingsUpdatedImpl>
    implements _$$WsEventPrintingSettingsUpdatedImplCopyWith<$Res> {
  __$$WsEventPrintingSettingsUpdatedImplCopyWithImpl(
    _$WsEventPrintingSettingsUpdatedImpl _value,
    $Res Function(_$WsEventPrintingSettingsUpdatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? groupId = null}) {
    return _then(
      _$WsEventPrintingSettingsUpdatedImpl(
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingSettingsUpdatedImpl
    implements WsEventPrintingSettingsUpdated {
  const _$WsEventPrintingSettingsUpdatedImpl({
    required this.groupId,
    final String? $type,
  }) : $type = $type ?? 'printingSettingsUpdated';

  factory _$WsEventPrintingSettingsUpdatedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingSettingsUpdatedImplFromJson(json);

  @override
  final String groupId;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingSettingsUpdated(groupId: $groupId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingSettingsUpdatedImpl &&
            (identical(other.groupId, groupId) || other.groupId == groupId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, groupId);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingSettingsUpdatedImplCopyWith<
    _$WsEventPrintingSettingsUpdatedImpl
  >
  get copyWith =>
      __$$WsEventPrintingSettingsUpdatedImplCopyWithImpl<
        _$WsEventPrintingSettingsUpdatedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingSettingsUpdated(groupId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingSettingsUpdated?.call(groupId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingSettingsUpdated != null) {
      return printingSettingsUpdated(groupId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingSettingsUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingSettingsUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingSettingsUpdated != null) {
      return printingSettingsUpdated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingSettingsUpdatedImplToJson(this);
  }
}

abstract class WsEventPrintingSettingsUpdated implements WsEvent {
  const factory WsEventPrintingSettingsUpdated({
    required final String groupId,
  }) = _$WsEventPrintingSettingsUpdatedImpl;

  factory WsEventPrintingSettingsUpdated.fromJson(Map<String, dynamic> json) =
      _$WsEventPrintingSettingsUpdatedImpl.fromJson;

  String get groupId;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingSettingsUpdatedImplCopyWith<
    _$WsEventPrintingSettingsUpdatedImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingLabelPresetCreatedImplCopyWith<$Res> {
  factory _$$WsEventPrintingLabelPresetCreatedImplCopyWith(
    _$WsEventPrintingLabelPresetCreatedImpl value,
    $Res Function(_$WsEventPrintingLabelPresetCreatedImpl) then,
  ) = __$$WsEventPrintingLabelPresetCreatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$$WsEventPrintingLabelPresetCreatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingLabelPresetCreatedImpl>
    implements _$$WsEventPrintingLabelPresetCreatedImplCopyWith<$Res> {
  __$$WsEventPrintingLabelPresetCreatedImplCopyWithImpl(
    _$WsEventPrintingLabelPresetCreatedImpl _value,
    $Res Function(_$WsEventPrintingLabelPresetCreatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$WsEventPrintingLabelPresetCreatedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingLabelPresetCreatedImpl
    implements WsEventPrintingLabelPresetCreated {
  const _$WsEventPrintingLabelPresetCreatedImpl({
    required this.id,
    required this.name,
    final String? $type,
  }) : $type = $type ?? 'printingLabelPresetCreated';

  factory _$WsEventPrintingLabelPresetCreatedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingLabelPresetCreatedImplFromJson(json);

  @override
  final String id;
  @override
  final String name;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingLabelPresetCreated(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingLabelPresetCreatedImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingLabelPresetCreatedImplCopyWith<
    _$WsEventPrintingLabelPresetCreatedImpl
  >
  get copyWith =>
      __$$WsEventPrintingLabelPresetCreatedImplCopyWithImpl<
        _$WsEventPrintingLabelPresetCreatedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingLabelPresetCreated(id, name);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingLabelPresetCreated?.call(id, name);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingLabelPresetCreated != null) {
      return printingLabelPresetCreated(id, name);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingLabelPresetCreated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingLabelPresetCreated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingLabelPresetCreated != null) {
      return printingLabelPresetCreated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingLabelPresetCreatedImplToJson(this);
  }
}

abstract class WsEventPrintingLabelPresetCreated implements WsEvent {
  const factory WsEventPrintingLabelPresetCreated({
    required final String id,
    required final String name,
  }) = _$WsEventPrintingLabelPresetCreatedImpl;

  factory WsEventPrintingLabelPresetCreated.fromJson(
    Map<String, dynamic> json,
  ) = _$WsEventPrintingLabelPresetCreatedImpl.fromJson;

  String get id;
  String get name;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingLabelPresetCreatedImplCopyWith<
    _$WsEventPrintingLabelPresetCreatedImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingLabelPresetUpdatedImplCopyWith<$Res> {
  factory _$$WsEventPrintingLabelPresetUpdatedImplCopyWith(
    _$WsEventPrintingLabelPresetUpdatedImpl value,
    $Res Function(_$WsEventPrintingLabelPresetUpdatedImpl) then,
  ) = __$$WsEventPrintingLabelPresetUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$WsEventPrintingLabelPresetUpdatedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingLabelPresetUpdatedImpl>
    implements _$$WsEventPrintingLabelPresetUpdatedImplCopyWith<$Res> {
  __$$WsEventPrintingLabelPresetUpdatedImplCopyWithImpl(
    _$WsEventPrintingLabelPresetUpdatedImpl _value,
    $Res Function(_$WsEventPrintingLabelPresetUpdatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null}) {
    return _then(
      _$WsEventPrintingLabelPresetUpdatedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingLabelPresetUpdatedImpl
    implements WsEventPrintingLabelPresetUpdated {
  const _$WsEventPrintingLabelPresetUpdatedImpl({
    required this.id,
    final String? $type,
  }) : $type = $type ?? 'printingLabelPresetUpdated';

  factory _$WsEventPrintingLabelPresetUpdatedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingLabelPresetUpdatedImplFromJson(json);

  @override
  final String id;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingLabelPresetUpdated(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingLabelPresetUpdatedImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingLabelPresetUpdatedImplCopyWith<
    _$WsEventPrintingLabelPresetUpdatedImpl
  >
  get copyWith =>
      __$$WsEventPrintingLabelPresetUpdatedImplCopyWithImpl<
        _$WsEventPrintingLabelPresetUpdatedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingLabelPresetUpdated(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingLabelPresetUpdated?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingLabelPresetUpdated != null) {
      return printingLabelPresetUpdated(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingLabelPresetUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingLabelPresetUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingLabelPresetUpdated != null) {
      return printingLabelPresetUpdated(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingLabelPresetUpdatedImplToJson(this);
  }
}

abstract class WsEventPrintingLabelPresetUpdated implements WsEvent {
  const factory WsEventPrintingLabelPresetUpdated({required final String id}) =
      _$WsEventPrintingLabelPresetUpdatedImpl;

  factory WsEventPrintingLabelPresetUpdated.fromJson(
    Map<String, dynamic> json,
  ) = _$WsEventPrintingLabelPresetUpdatedImpl.fromJson;

  String get id;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingLabelPresetUpdatedImplCopyWith<
    _$WsEventPrintingLabelPresetUpdatedImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WsEventPrintingLabelPresetDeletedImplCopyWith<$Res> {
  factory _$$WsEventPrintingLabelPresetDeletedImplCopyWith(
    _$WsEventPrintingLabelPresetDeletedImpl value,
    $Res Function(_$WsEventPrintingLabelPresetDeletedImpl) then,
  ) = __$$WsEventPrintingLabelPresetDeletedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$WsEventPrintingLabelPresetDeletedImplCopyWithImpl<$Res>
    extends _$WsEventCopyWithImpl<$Res, _$WsEventPrintingLabelPresetDeletedImpl>
    implements _$$WsEventPrintingLabelPresetDeletedImplCopyWith<$Res> {
  __$$WsEventPrintingLabelPresetDeletedImplCopyWithImpl(
    _$WsEventPrintingLabelPresetDeletedImpl _value,
    $Res Function(_$WsEventPrintingLabelPresetDeletedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null}) {
    return _then(
      _$WsEventPrintingLabelPresetDeletedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsEventPrintingLabelPresetDeletedImpl
    implements WsEventPrintingLabelPresetDeleted {
  const _$WsEventPrintingLabelPresetDeletedImpl({
    required this.id,
    final String? $type,
  }) : $type = $type ?? 'printingLabelPresetDeleted';

  factory _$WsEventPrintingLabelPresetDeletedImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WsEventPrintingLabelPresetDeletedImplFromJson(json);

  @override
  final String id;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'WsEvent.printingLabelPresetDeleted(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsEventPrintingLabelPresetDeletedImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsEventPrintingLabelPresetDeletedImplCopyWith<
    _$WsEventPrintingLabelPresetDeletedImpl
  >
  get copyWith =>
      __$$WsEventPrintingLabelPresetDeletedImplCopyWithImpl<
        _$WsEventPrintingLabelPresetDeletedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String itemId) itemCreated,
    required TResult Function(String itemId) itemUpdated,
    required TResult Function(String itemId) itemDeleted,
    required TResult Function() locationMutated,
    required TResult Function() tagMutated,
    required TResult Function() maintenanceMutated,
    required TResult Function() notificationReceived,
    required TResult Function() foodMutated,
    required TResult Function() suppliesMutated,
    required TResult Function() shoppingMutated,
    required TResult Function() recipeMutated,
    required TResult Function() templateMutated,
    required TResult Function(String? id, String? action) subscriptionsMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobePlanMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeTripMutation,
    required TResult Function(String? entity, String? action, String? id)
    wardrobeWishlistMutation,
    required TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )
    printingSpoolLow,
    required TResult Function(String spoolId, String filamentName)
    printingSpoolEmpty,
    required TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )
    printingSpoolUpdated,
    required TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )
    printingFilamentCreated,
    required TResult Function(String id) printingFilamentUpdated,
    required TResult Function(String id) printingFilamentDeleted,
    required TResult Function(String id, String name)
    printingManufacturerCreated,
    required TResult Function(String id) printingManufacturerUpdated,
    required TResult Function(String id) printingManufacturerDeleted,
    required TResult Function(String id, String filamentId, double weightTotal)
    printingSpoolCreated,
    required TResult Function(String id) printingSpoolDeleted,
    required TResult Function(String action, List<String> ids)
    printingSpoolBatch,
    required TResult Function(String id, String name, String? moonrakerUrl)
    printingPrinterCreated,
    required TResult Function(String id) printingPrinterUpdated,
    required TResult Function(String id) printingPrinterDeleted,
    required TResult Function(String groupId) printingSettingsUpdated,
    required TResult Function(String id, String name)
    printingLabelPresetCreated,
    required TResult Function(String id) printingLabelPresetUpdated,
    required TResult Function(String id) printingLabelPresetDeleted,
  }) {
    return printingLabelPresetDeleted(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String itemId)? itemCreated,
    TResult? Function(String itemId)? itemUpdated,
    TResult? Function(String itemId)? itemDeleted,
    TResult? Function()? locationMutated,
    TResult? Function()? tagMutated,
    TResult? Function()? maintenanceMutated,
    TResult? Function()? notificationReceived,
    TResult? Function()? foodMutated,
    TResult? Function()? suppliesMutated,
    TResult? Function()? shoppingMutated,
    TResult? Function()? recipeMutated,
    TResult? Function()? templateMutated,
    TResult? Function(String? id, String? action)? subscriptionsMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult? Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult? Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult? Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult? Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult? Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult? Function(String id)? printingFilamentUpdated,
    TResult? Function(String id)? printingFilamentDeleted,
    TResult? Function(String id, String name)? printingManufacturerCreated,
    TResult? Function(String id)? printingManufacturerUpdated,
    TResult? Function(String id)? printingManufacturerDeleted,
    TResult? Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult? Function(String id)? printingSpoolDeleted,
    TResult? Function(String action, List<String> ids)? printingSpoolBatch,
    TResult? Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult? Function(String id)? printingPrinterUpdated,
    TResult? Function(String id)? printingPrinterDeleted,
    TResult? Function(String groupId)? printingSettingsUpdated,
    TResult? Function(String id, String name)? printingLabelPresetCreated,
    TResult? Function(String id)? printingLabelPresetUpdated,
    TResult? Function(String id)? printingLabelPresetDeleted,
  }) {
    return printingLabelPresetDeleted?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String itemId)? itemCreated,
    TResult Function(String itemId)? itemUpdated,
    TResult Function(String itemId)? itemDeleted,
    TResult Function()? locationMutated,
    TResult Function()? tagMutated,
    TResult Function()? maintenanceMutated,
    TResult Function()? notificationReceived,
    TResult Function()? foodMutated,
    TResult Function()? suppliesMutated,
    TResult Function()? shoppingMutated,
    TResult Function()? recipeMutated,
    TResult Function()? templateMutated,
    TResult Function(String? id, String? action)? subscriptionsMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobePlanMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeTripMutation,
    TResult Function(String? entity, String? action, String? id)?
    wardrobeWishlistMutation,
    TResult Function(
      String spoolId,
      String filamentName,
      double percentRemaining,
      double weightRemaining,
    )?
    printingSpoolLow,
    TResult Function(String spoolId, String filamentName)? printingSpoolEmpty,
    TResult Function(
      String spoolId,
      String filamentName,
      bool previousAutoArchived,
      bool autoArchived,
      bool autoArchiveEmpty,
    )?
    printingSpoolUpdated,
    TResult Function(
      String id,
      String name,
      String material,
      String? manufacturerId,
    )?
    printingFilamentCreated,
    TResult Function(String id)? printingFilamentUpdated,
    TResult Function(String id)? printingFilamentDeleted,
    TResult Function(String id, String name)? printingManufacturerCreated,
    TResult Function(String id)? printingManufacturerUpdated,
    TResult Function(String id)? printingManufacturerDeleted,
    TResult Function(String id, String filamentId, double weightTotal)?
    printingSpoolCreated,
    TResult Function(String id)? printingSpoolDeleted,
    TResult Function(String action, List<String> ids)? printingSpoolBatch,
    TResult Function(String id, String name, String? moonrakerUrl)?
    printingPrinterCreated,
    TResult Function(String id)? printingPrinterUpdated,
    TResult Function(String id)? printingPrinterDeleted,
    TResult Function(String groupId)? printingSettingsUpdated,
    TResult Function(String id, String name)? printingLabelPresetCreated,
    TResult Function(String id)? printingLabelPresetUpdated,
    TResult Function(String id)? printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingLabelPresetDeleted != null) {
      return printingLabelPresetDeleted(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WsEventItemCreated value) itemCreated,
    required TResult Function(WsEventItemUpdated value) itemUpdated,
    required TResult Function(WsEventItemDeleted value) itemDeleted,
    required TResult Function(WsEventLocationMutated value) locationMutated,
    required TResult Function(WsEventTagMutated value) tagMutated,
    required TResult Function(WsEventMaintenanceMutated value)
    maintenanceMutated,
    required TResult Function(WsEventNotificationReceived value)
    notificationReceived,
    required TResult Function(WsEventFoodMutated value) foodMutated,
    required TResult Function(WsEventSuppliesMutated value) suppliesMutated,
    required TResult Function(WsEventShoppingMutated value) shoppingMutated,
    required TResult Function(WsEventRecipeMutated value) recipeMutated,
    required TResult Function(WsEventTemplateMutated value) templateMutated,
    required TResult Function(WsEventSubscriptionsMutation value)
    subscriptionsMutation,
    required TResult Function(WsEventWardrobeMutation value) wardrobeMutation,
    required TResult Function(WsEventWardrobePlanMutation value)
    wardrobePlanMutation,
    required TResult Function(WsEventWardrobeTripMutation value)
    wardrobeTripMutation,
    required TResult Function(WsEventWardrobeWishlistMutation value)
    wardrobeWishlistMutation,
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
    required TResult Function(WsEventPrintingFilamentCreated value)
    printingFilamentCreated,
    required TResult Function(WsEventPrintingFilamentUpdated value)
    printingFilamentUpdated,
    required TResult Function(WsEventPrintingFilamentDeleted value)
    printingFilamentDeleted,
    required TResult Function(WsEventPrintingManufacturerCreated value)
    printingManufacturerCreated,
    required TResult Function(WsEventPrintingManufacturerUpdated value)
    printingManufacturerUpdated,
    required TResult Function(WsEventPrintingManufacturerDeleted value)
    printingManufacturerDeleted,
    required TResult Function(WsEventPrintingSpoolCreated value)
    printingSpoolCreated,
    required TResult Function(WsEventPrintingSpoolDeleted value)
    printingSpoolDeleted,
    required TResult Function(WsEventPrintingSpoolBatch value)
    printingSpoolBatch,
    required TResult Function(WsEventPrintingPrinterCreated value)
    printingPrinterCreated,
    required TResult Function(WsEventPrintingPrinterUpdated value)
    printingPrinterUpdated,
    required TResult Function(WsEventPrintingPrinterDeleted value)
    printingPrinterDeleted,
    required TResult Function(WsEventPrintingSettingsUpdated value)
    printingSettingsUpdated,
    required TResult Function(WsEventPrintingLabelPresetCreated value)
    printingLabelPresetCreated,
    required TResult Function(WsEventPrintingLabelPresetUpdated value)
    printingLabelPresetUpdated,
    required TResult Function(WsEventPrintingLabelPresetDeleted value)
    printingLabelPresetDeleted,
  }) {
    return printingLabelPresetDeleted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WsEventItemCreated value)? itemCreated,
    TResult? Function(WsEventItemUpdated value)? itemUpdated,
    TResult? Function(WsEventItemDeleted value)? itemDeleted,
    TResult? Function(WsEventLocationMutated value)? locationMutated,
    TResult? Function(WsEventTagMutated value)? tagMutated,
    TResult? Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult? Function(WsEventNotificationReceived value)? notificationReceived,
    TResult? Function(WsEventFoodMutated value)? foodMutated,
    TResult? Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult? Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult? Function(WsEventRecipeMutated value)? recipeMutated,
    TResult? Function(WsEventTemplateMutated value)? templateMutated,
    TResult? Function(WsEventSubscriptionsMutation value)?
    subscriptionsMutation,
    TResult? Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult? Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult? Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult? Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult? Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult? Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult? Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult? Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult? Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult? Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult? Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult? Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult? Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult? Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult? Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult? Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult? Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult? Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult? Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult? Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
  }) {
    return printingLabelPresetDeleted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WsEventItemCreated value)? itemCreated,
    TResult Function(WsEventItemUpdated value)? itemUpdated,
    TResult Function(WsEventItemDeleted value)? itemDeleted,
    TResult Function(WsEventLocationMutated value)? locationMutated,
    TResult Function(WsEventTagMutated value)? tagMutated,
    TResult Function(WsEventMaintenanceMutated value)? maintenanceMutated,
    TResult Function(WsEventNotificationReceived value)? notificationReceived,
    TResult Function(WsEventFoodMutated value)? foodMutated,
    TResult Function(WsEventSuppliesMutated value)? suppliesMutated,
    TResult Function(WsEventShoppingMutated value)? shoppingMutated,
    TResult Function(WsEventRecipeMutated value)? recipeMutated,
    TResult Function(WsEventTemplateMutated value)? templateMutated,
    TResult Function(WsEventSubscriptionsMutation value)? subscriptionsMutation,
    TResult Function(WsEventWardrobeMutation value)? wardrobeMutation,
    TResult Function(WsEventWardrobePlanMutation value)? wardrobePlanMutation,
    TResult Function(WsEventWardrobeTripMutation value)? wardrobeTripMutation,
    TResult Function(WsEventWardrobeWishlistMutation value)?
    wardrobeWishlistMutation,
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
    TResult Function(WsEventPrintingFilamentCreated value)?
    printingFilamentCreated,
    TResult Function(WsEventPrintingFilamentUpdated value)?
    printingFilamentUpdated,
    TResult Function(WsEventPrintingFilamentDeleted value)?
    printingFilamentDeleted,
    TResult Function(WsEventPrintingManufacturerCreated value)?
    printingManufacturerCreated,
    TResult Function(WsEventPrintingManufacturerUpdated value)?
    printingManufacturerUpdated,
    TResult Function(WsEventPrintingManufacturerDeleted value)?
    printingManufacturerDeleted,
    TResult Function(WsEventPrintingSpoolCreated value)? printingSpoolCreated,
    TResult Function(WsEventPrintingSpoolDeleted value)? printingSpoolDeleted,
    TResult Function(WsEventPrintingSpoolBatch value)? printingSpoolBatch,
    TResult Function(WsEventPrintingPrinterCreated value)?
    printingPrinterCreated,
    TResult Function(WsEventPrintingPrinterUpdated value)?
    printingPrinterUpdated,
    TResult Function(WsEventPrintingPrinterDeleted value)?
    printingPrinterDeleted,
    TResult Function(WsEventPrintingSettingsUpdated value)?
    printingSettingsUpdated,
    TResult Function(WsEventPrintingLabelPresetCreated value)?
    printingLabelPresetCreated,
    TResult Function(WsEventPrintingLabelPresetUpdated value)?
    printingLabelPresetUpdated,
    TResult Function(WsEventPrintingLabelPresetDeleted value)?
    printingLabelPresetDeleted,
    required TResult orElse(),
  }) {
    if (printingLabelPresetDeleted != null) {
      return printingLabelPresetDeleted(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WsEventPrintingLabelPresetDeletedImplToJson(this);
  }
}

abstract class WsEventPrintingLabelPresetDeleted implements WsEvent {
  const factory WsEventPrintingLabelPresetDeleted({required final String id}) =
      _$WsEventPrintingLabelPresetDeletedImpl;

  factory WsEventPrintingLabelPresetDeleted.fromJson(
    Map<String, dynamic> json,
  ) = _$WsEventPrintingLabelPresetDeletedImpl.fromJson;

  String get id;

  /// Create a copy of WsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsEventPrintingLabelPresetDeletedImplCopyWith<
    _$WsEventPrintingLabelPresetDeletedImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}
