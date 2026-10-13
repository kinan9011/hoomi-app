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
  String get description => throw _privateConstructorUsedError;
  int get quantity =>
      throw _privateConstructorUsedError; // Backend sends "" when the item has no asset id.
  String? get assetId => throw _privateConstructorUsedError;

  /// Public, token-scoped thumbnail (SH3); null without a photo. The
  /// server sends it relative to its origin; the repository resolves it.
  String? get thumbnailUrl => throw _privateConstructorUsedError;
  @JsonKey(readValue: _readLocationName)
  String? get locationName => throw _privateConstructorUsedError;
  @JsonKey(readValue: _readTagNames)
  List<String> get tags => throw _privateConstructorUsedError;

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
    String description,
    int quantity,
    String? assetId,
    String? thumbnailUrl,
    @JsonKey(readValue: _readLocationName) String? locationName,
    @JsonKey(readValue: _readTagNames) List<String> tags,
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
    Object? description = null,
    Object? quantity = null,
    Object? assetId = freezed,
    Object? thumbnailUrl = freezed,
    Object? locationName = freezed,
    Object? tags = null,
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
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int,
            assetId: freezed == assetId
                ? _value.assetId
                : assetId // ignore: cast_nullable_to_non_nullable
                      as String?,
            thumbnailUrl: freezed == thumbnailUrl
                ? _value.thumbnailUrl
                : thumbnailUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            locationName: freezed == locationName
                ? _value.locationName
                : locationName // ignore: cast_nullable_to_non_nullable
                      as String?,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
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
    String description,
    int quantity,
    String? assetId,
    String? thumbnailUrl,
    @JsonKey(readValue: _readLocationName) String? locationName,
    @JsonKey(readValue: _readTagNames) List<String> tags,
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
    Object? description = null,
    Object? quantity = null,
    Object? assetId = freezed,
    Object? thumbnailUrl = freezed,
    Object? locationName = freezed,
    Object? tags = null,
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
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int,
        assetId: freezed == assetId
            ? _value.assetId
            : assetId // ignore: cast_nullable_to_non_nullable
                  as String?,
        thumbnailUrl: freezed == thumbnailUrl
            ? _value.thumbnailUrl
            : thumbnailUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        locationName: freezed == locationName
            ? _value.locationName
            : locationName // ignore: cast_nullable_to_non_nullable
                  as String?,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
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
    this.description = '',
    this.quantity = 1,
    this.assetId,
    this.thumbnailUrl,
    @JsonKey(readValue: _readLocationName) this.locationName,
    @JsonKey(readValue: _readTagNames)
    final List<String> tags = const <String>[],
  }) : _tags = tags;

  factory _$SharedItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$SharedItemImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final int quantity;
  // Backend sends "" when the item has no asset id.
  @override
  final String? assetId;

  /// Public, token-scoped thumbnail (SH3); null without a photo. The
  /// server sends it relative to its origin; the repository resolves it.
  @override
  final String? thumbnailUrl;
  @override
  @JsonKey(readValue: _readLocationName)
  final String? locationName;
  final List<String> _tags;
  @override
  @JsonKey(readValue: _readTagNames)
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  String toString() {
    return 'SharedItem(id: $id, name: $name, description: $description, quantity: $quantity, assetId: $assetId, thumbnailUrl: $thumbnailUrl, locationName: $locationName, tags: $tags)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SharedItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.assetId, assetId) || other.assetId == assetId) &&
            (identical(other.thumbnailUrl, thumbnailUrl) ||
                other.thumbnailUrl == thumbnailUrl) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            const DeepCollectionEquality().equals(other._tags, _tags));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    quantity,
    assetId,
    thumbnailUrl,
    locationName,
    const DeepCollectionEquality().hash(_tags),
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
    final String description,
    final int quantity,
    final String? assetId,
    final String? thumbnailUrl,
    @JsonKey(readValue: _readLocationName) final String? locationName,
    @JsonKey(readValue: _readTagNames) final List<String> tags,
  }) = _$SharedItemImpl;

  factory _SharedItem.fromJson(Map<String, dynamic> json) =
      _$SharedItemImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  int get quantity; // Backend sends "" when the item has no asset id.
  @override
  String? get assetId;

  /// Public, token-scoped thumbnail (SH3); null without a photo. The
  /// server sends it relative to its origin; the repository resolves it.
  @override
  String? get thumbnailUrl;
  @override
  @JsonKey(readValue: _readLocationName)
  String? get locationName;
  @override
  @JsonKey(readValue: _readTagNames)
  List<String> get tags;

  /// Create a copy of SharedItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SharedItemImplCopyWith<_$SharedItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SharedInfo _$SharedInfoFromJson(Map<String, dynamic> json) {
  return _SharedInfo.fromJson(json);
}

/// @nodoc
mixin _$SharedInfo {
  DateTime? get expiresAt => throw _privateConstructorUsedError;
  String get collectionName => throw _privateConstructorUsedError;
  String get ownerName => throw _privateConstructorUsedError;

  /// Serializes this SharedInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SharedInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SharedInfoCopyWith<SharedInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SharedInfoCopyWith<$Res> {
  factory $SharedInfoCopyWith(
    SharedInfo value,
    $Res Function(SharedInfo) then,
  ) = _$SharedInfoCopyWithImpl<$Res, SharedInfo>;
  @useResult
  $Res call({DateTime? expiresAt, String collectionName, String ownerName});
}

/// @nodoc
class _$SharedInfoCopyWithImpl<$Res, $Val extends SharedInfo>
    implements $SharedInfoCopyWith<$Res> {
  _$SharedInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SharedInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? expiresAt = freezed,
    Object? collectionName = null,
    Object? ownerName = null,
  }) {
    return _then(
      _value.copyWith(
            expiresAt: freezed == expiresAt
                ? _value.expiresAt
                : expiresAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            collectionName: null == collectionName
                ? _value.collectionName
                : collectionName // ignore: cast_nullable_to_non_nullable
                      as String,
            ownerName: null == ownerName
                ? _value.ownerName
                : ownerName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SharedInfoImplCopyWith<$Res>
    implements $SharedInfoCopyWith<$Res> {
  factory _$$SharedInfoImplCopyWith(
    _$SharedInfoImpl value,
    $Res Function(_$SharedInfoImpl) then,
  ) = __$$SharedInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime? expiresAt, String collectionName, String ownerName});
}

/// @nodoc
class __$$SharedInfoImplCopyWithImpl<$Res>
    extends _$SharedInfoCopyWithImpl<$Res, _$SharedInfoImpl>
    implements _$$SharedInfoImplCopyWith<$Res> {
  __$$SharedInfoImplCopyWithImpl(
    _$SharedInfoImpl _value,
    $Res Function(_$SharedInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SharedInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? expiresAt = freezed,
    Object? collectionName = null,
    Object? ownerName = null,
  }) {
    return _then(
      _$SharedInfoImpl(
        expiresAt: freezed == expiresAt
            ? _value.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        collectionName: null == collectionName
            ? _value.collectionName
            : collectionName // ignore: cast_nullable_to_non_nullable
                  as String,
        ownerName: null == ownerName
            ? _value.ownerName
            : ownerName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SharedInfoImpl implements _SharedInfo {
  const _$SharedInfoImpl({
    this.expiresAt,
    this.collectionName = '',
    this.ownerName = '',
  });

  factory _$SharedInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$SharedInfoImplFromJson(json);

  @override
  final DateTime? expiresAt;
  @override
  @JsonKey()
  final String collectionName;
  @override
  @JsonKey()
  final String ownerName;

  @override
  String toString() {
    return 'SharedInfo(expiresAt: $expiresAt, collectionName: $collectionName, ownerName: $ownerName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SharedInfoImpl &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.collectionName, collectionName) ||
                other.collectionName == collectionName) &&
            (identical(other.ownerName, ownerName) ||
                other.ownerName == ownerName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, expiresAt, collectionName, ownerName);

  /// Create a copy of SharedInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SharedInfoImplCopyWith<_$SharedInfoImpl> get copyWith =>
      __$$SharedInfoImplCopyWithImpl<_$SharedInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SharedInfoImplToJson(this);
  }
}

abstract class _SharedInfo implements SharedInfo {
  const factory _SharedInfo({
    final DateTime? expiresAt,
    final String collectionName,
    final String ownerName,
  }) = _$SharedInfoImpl;

  factory _SharedInfo.fromJson(Map<String, dynamic> json) =
      _$SharedInfoImpl.fromJson;

  @override
  DateTime? get expiresAt;
  @override
  String get collectionName;
  @override
  String get ownerName;

  /// Create a copy of SharedInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SharedInfoImplCopyWith<_$SharedInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SharedPage _$SharedPageFromJson(Map<String, dynamic> json) {
  return _SharedPage.fromJson(json);
}

/// @nodoc
mixin _$SharedPage {
  List<SharedItem> get items => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  SharedInfo? get share => throw _privateConstructorUsedError;

  /// Serializes this SharedPage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SharedPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SharedPageCopyWith<SharedPage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SharedPageCopyWith<$Res> {
  factory $SharedPageCopyWith(
    SharedPage value,
    $Res Function(SharedPage) then,
  ) = _$SharedPageCopyWithImpl<$Res, SharedPage>;
  @useResult
  $Res call({List<SharedItem> items, int page, int total, SharedInfo? share});

  $SharedInfoCopyWith<$Res>? get share;
}

/// @nodoc
class _$SharedPageCopyWithImpl<$Res, $Val extends SharedPage>
    implements $SharedPageCopyWith<$Res> {
  _$SharedPageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SharedPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? page = null,
    Object? total = null,
    Object? share = freezed,
  }) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<SharedItem>,
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
            share: freezed == share
                ? _value.share
                : share // ignore: cast_nullable_to_non_nullable
                      as SharedInfo?,
          )
          as $Val,
    );
  }

  /// Create a copy of SharedPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SharedInfoCopyWith<$Res>? get share {
    if (_value.share == null) {
      return null;
    }

    return $SharedInfoCopyWith<$Res>(_value.share!, (value) {
      return _then(_value.copyWith(share: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SharedPageImplCopyWith<$Res>
    implements $SharedPageCopyWith<$Res> {
  factory _$$SharedPageImplCopyWith(
    _$SharedPageImpl value,
    $Res Function(_$SharedPageImpl) then,
  ) = __$$SharedPageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<SharedItem> items, int page, int total, SharedInfo? share});

  @override
  $SharedInfoCopyWith<$Res>? get share;
}

/// @nodoc
class __$$SharedPageImplCopyWithImpl<$Res>
    extends _$SharedPageCopyWithImpl<$Res, _$SharedPageImpl>
    implements _$$SharedPageImplCopyWith<$Res> {
  __$$SharedPageImplCopyWithImpl(
    _$SharedPageImpl _value,
    $Res Function(_$SharedPageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SharedPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? page = null,
    Object? total = null,
    Object? share = freezed,
  }) {
    return _then(
      _$SharedPageImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<SharedItem>,
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
        share: freezed == share
            ? _value.share
            : share // ignore: cast_nullable_to_non_nullable
                  as SharedInfo?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SharedPageImpl implements _SharedPage {
  const _$SharedPageImpl({
    final List<SharedItem> items = const <SharedItem>[],
    this.page = 1,
    this.total = 0,
    this.share,
  }) : _items = items;

  factory _$SharedPageImpl.fromJson(Map<String, dynamic> json) =>
      _$$SharedPageImplFromJson(json);

  final List<SharedItem> _items;
  @override
  @JsonKey()
  List<SharedItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int total;
  @override
  final SharedInfo? share;

  @override
  String toString() {
    return 'SharedPage(items: $items, page: $page, total: $total, share: $share)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SharedPageImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.share, share) || other.share == share));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_items),
    page,
    total,
    share,
  );

  /// Create a copy of SharedPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SharedPageImplCopyWith<_$SharedPageImpl> get copyWith =>
      __$$SharedPageImplCopyWithImpl<_$SharedPageImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SharedPageImplToJson(this);
  }
}

abstract class _SharedPage implements SharedPage {
  const factory _SharedPage({
    final List<SharedItem> items,
    final int page,
    final int total,
    final SharedInfo? share,
  }) = _$SharedPageImpl;

  factory _SharedPage.fromJson(Map<String, dynamic> json) =
      _$SharedPageImpl.fromJson;

  @override
  List<SharedItem> get items;
  @override
  int get page;
  @override
  int get total;
  @override
  SharedInfo? get share;

  /// Create a copy of SharedPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SharedPageImplCopyWith<_$SharedPageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
