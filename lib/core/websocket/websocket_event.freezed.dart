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
    case 'printingSpoolLow':
      return WsEventPrintingSpoolLow.fromJson(json);
    case 'printingSpoolEmpty':
      return WsEventPrintingSpoolEmpty.fromJson(json);
    case 'printingSpoolUpdated':
      return WsEventPrintingSpoolUpdated.fromJson(json);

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
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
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
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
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
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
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
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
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
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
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
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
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
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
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
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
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
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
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
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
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
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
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
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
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
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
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
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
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
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    required TResult Function(WsEventPrintingSpoolLow value) printingSpoolLow,
    required TResult Function(WsEventPrintingSpoolEmpty value)
    printingSpoolEmpty,
    required TResult Function(WsEventPrintingSpoolUpdated value)
    printingSpoolUpdated,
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
    TResult? Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult? Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult? Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
    TResult Function(WsEventPrintingSpoolLow value)? printingSpoolLow,
    TResult Function(WsEventPrintingSpoolEmpty value)? printingSpoolEmpty,
    TResult Function(WsEventPrintingSpoolUpdated value)? printingSpoolUpdated,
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
