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
