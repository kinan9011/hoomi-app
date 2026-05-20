// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shared_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SharedItem _$SharedItemFromJson(Map<String, dynamic> json) {
  return _SharedItem.fromJson(json);
}

/// @nodoc
mixin _$SharedItem {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get assetId => throw _privateConstructorUsedError;
  String? get locationName => throw _privateConstructorUsedError;
  String? get primaryPhotoUrl => throw _privateConstructorUsedError;

  /// Serializes this SharedItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SharedItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SharedItemCopyWith<SharedItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SharedItemCopyWith<$Res> {
  factory $SharedItemCopyWith(
    SharedItem value,
    $Res Function(SharedItem) then,
  ) = _$SharedItemCopyWithImpl<$Res, SharedItem>;
  @useResult
  $Res call({
    String id,
    String name,
    String? assetId,
    String? locationName,
    String? primaryPhotoUrl,
  });
}

/// @nodoc
class _$SharedItemCopyWithImpl<$Res, $Val extends SharedItem>
    implements $SharedItemCopyWith<$Res> {
  _$SharedItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SharedItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? assetId = freezed,
    Object? locationName = freezed,
    Object? primaryPhotoUrl = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            assetId: freezed == assetId
                ? _value.assetId
                : assetId // ignore: cast_nullable_to_non_nullable
                      as String?,
            locationName: freezed == locationName
                ? _value.locationName
                : locationName // ignore: cast_nullable_to_non_nullable
                      as String?,
            primaryPhotoUrl: freezed == primaryPhotoUrl
                ? _value.primaryPhotoUrl
                : primaryPhotoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SharedItemImplCopyWith<$Res>
    implements $SharedItemCopyWith<$Res> {
  factory _$$SharedItemImplCopyWith(
    _$SharedItemImpl value,
    $Res Function(_$SharedItemImpl) then,
  ) = __$$SharedItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? assetId,
    String? locationName,
    String? primaryPhotoUrl,
  });
}

/// @nodoc
class __$$SharedItemImplCopyWithImpl<$Res>
    extends _$SharedItemCopyWithImpl<$Res, _$SharedItemImpl>
    implements _$$SharedItemImplCopyWith<$Res> {
  __$$SharedItemImplCopyWithImpl(
    _$SharedItemImpl _value,
    $Res Function(_$SharedItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SharedItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? assetId = freezed,
    Object? locationName = freezed,
    Object? primaryPhotoUrl = freezed,
  }) {
    return _then(
      _$SharedItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        assetId: freezed == assetId
            ? _value.assetId
            : assetId // ignore: cast_nullable_to_non_nullable
                  as String?,
        locationName: freezed == locationName
            ? _value.locationName
            : locationName // ignore: cast_nullable_to_non_nullable
                  as String?,
        primaryPhotoUrl: freezed == primaryPhotoUrl
            ? _value.primaryPhotoUrl
            : primaryPhotoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SharedItemImpl implements _SharedItem {
  const _$SharedItemImpl({
    required this.id,
    required this.name,
    this.assetId,
    this.locationName,
    this.primaryPhotoUrl,
  });

  factory _$SharedItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$SharedItemImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? assetId;
  @override
  final String? locationName;
  @override
  final String? primaryPhotoUrl;

  @override
  String toString() {
    return 'SharedItem(id: $id, name: $name, assetId: $assetId, locationName: $locationName, primaryPhotoUrl: $primaryPhotoUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SharedItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.assetId, assetId) || other.assetId == assetId) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.primaryPhotoUrl, primaryPhotoUrl) ||
                other.primaryPhotoUrl == primaryPhotoUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    assetId,
    locationName,
    primaryPhotoUrl,
  );

  /// Create a copy of SharedItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SharedItemImplCopyWith<_$SharedItemImpl> get copyWith =>
      __$$SharedItemImplCopyWithImpl<_$SharedItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SharedItemImplToJson(this);
  }
}

abstract class _SharedItem implements SharedItem {
  const factory _SharedItem({
    required final String id,
    required final String name,
    final String? assetId,
    final String? locationName,
    final String? primaryPhotoUrl,
  }) = _$SharedItemImpl;

  factory _SharedItem.fromJson(Map<String, dynamic> json) =
      _$SharedItemImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get assetId;
  @override
  String? get locationName;
  @override
  String? get primaryPhotoUrl;

  /// Create a copy of SharedItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SharedItemImplCopyWith<_$SharedItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
