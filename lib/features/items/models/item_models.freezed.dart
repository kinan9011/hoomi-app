// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ItemLocationSummary _$ItemLocationSummaryFromJson(Map<String, dynamic> json) {
  return _ItemLocationSummary.fromJson(json);
}

/// @nodoc
mixin _$ItemLocationSummary {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this ItemLocationSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemLocationSummaryCopyWith<ItemLocationSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemLocationSummaryCopyWith<$Res> {
  factory $ItemLocationSummaryCopyWith(
    ItemLocationSummary value,
    $Res Function(ItemLocationSummary) then,
  ) = _$ItemLocationSummaryCopyWithImpl<$Res, ItemLocationSummary>;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class _$ItemLocationSummaryCopyWithImpl<$Res, $Val extends ItemLocationSummary>
    implements $ItemLocationSummaryCopyWith<$Res> {
  _$ItemLocationSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemLocationSummaryImplCopyWith<$Res>
    implements $ItemLocationSummaryCopyWith<$Res> {
  factory _$$ItemLocationSummaryImplCopyWith(
    _$ItemLocationSummaryImpl value,
    $Res Function(_$ItemLocationSummaryImpl) then,
  ) = __$$ItemLocationSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$$ItemLocationSummaryImplCopyWithImpl<$Res>
    extends _$ItemLocationSummaryCopyWithImpl<$Res, _$ItemLocationSummaryImpl>
    implements _$$ItemLocationSummaryImplCopyWith<$Res> {
  __$$ItemLocationSummaryImplCopyWithImpl(
    _$ItemLocationSummaryImpl _value,
    $Res Function(_$ItemLocationSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$ItemLocationSummaryImpl(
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
class _$ItemLocationSummaryImpl implements _ItemLocationSummary {
  const _$ItemLocationSummaryImpl({required this.id, required this.name});

  factory _$ItemLocationSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemLocationSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String name;

  @override
  String toString() {
    return 'ItemLocationSummary(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemLocationSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of ItemLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemLocationSummaryImplCopyWith<_$ItemLocationSummaryImpl> get copyWith =>
      __$$ItemLocationSummaryImplCopyWithImpl<_$ItemLocationSummaryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemLocationSummaryImplToJson(this);
  }
}

abstract class _ItemLocationSummary implements ItemLocationSummary {
  const factory _ItemLocationSummary({
    required final String id,
    required final String name,
  }) = _$ItemLocationSummaryImpl;

  factory _ItemLocationSummary.fromJson(Map<String, dynamic> json) =
      _$ItemLocationSummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get name;

  /// Create a copy of ItemLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemLocationSummaryImplCopyWith<_$ItemLocationSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ItemTagSummary _$ItemTagSummaryFromJson(Map<String, dynamic> json) {
  return _ItemTagSummary.fromJson(json);
}

/// @nodoc
mixin _$ItemTagSummary {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;

  /// Serializes this ItemTagSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemTagSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemTagSummaryCopyWith<ItemTagSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemTagSummaryCopyWith<$Res> {
  factory $ItemTagSummaryCopyWith(
    ItemTagSummary value,
    $Res Function(ItemTagSummary) then,
  ) = _$ItemTagSummaryCopyWithImpl<$Res, ItemTagSummary>;
  @useResult
  $Res call({String id, String name, String? color});
}

/// @nodoc
class _$ItemTagSummaryCopyWithImpl<$Res, $Val extends ItemTagSummary>
    implements $ItemTagSummaryCopyWith<$Res> {
  _$ItemTagSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemTagSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? color = freezed}) {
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
            color: freezed == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemTagSummaryImplCopyWith<$Res>
    implements $ItemTagSummaryCopyWith<$Res> {
  factory _$$ItemTagSummaryImplCopyWith(
    _$ItemTagSummaryImpl value,
    $Res Function(_$ItemTagSummaryImpl) then,
  ) = __$$ItemTagSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, String? color});
}

/// @nodoc
class __$$ItemTagSummaryImplCopyWithImpl<$Res>
    extends _$ItemTagSummaryCopyWithImpl<$Res, _$ItemTagSummaryImpl>
    implements _$$ItemTagSummaryImplCopyWith<$Res> {
  __$$ItemTagSummaryImplCopyWithImpl(
    _$ItemTagSummaryImpl _value,
    $Res Function(_$ItemTagSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemTagSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? color = freezed}) {
    return _then(
      _$ItemTagSummaryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        color: freezed == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemTagSummaryImpl implements _ItemTagSummary {
  const _$ItemTagSummaryImpl({
    required this.id,
    required this.name,
    this.color,
  });

  factory _$ItemTagSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemTagSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? color;

  @override
  String toString() {
    return 'ItemTagSummary(id: $id, name: $name, color: $color)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemTagSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.color, color) || other.color == color));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, color);

  /// Create a copy of ItemTagSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemTagSummaryImplCopyWith<_$ItemTagSummaryImpl> get copyWith =>
      __$$ItemTagSummaryImplCopyWithImpl<_$ItemTagSummaryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemTagSummaryImplToJson(this);
  }
}

abstract class _ItemTagSummary implements ItemTagSummary {
  const factory _ItemTagSummary({
    required final String id,
    required final String name,
    final String? color,
  }) = _$ItemTagSummaryImpl;

  factory _ItemTagSummary.fromJson(Map<String, dynamic> json) =
      _$ItemTagSummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get color;

  /// Create a copy of ItemTagSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemTagSummaryImplCopyWith<_$ItemTagSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ItemSummary _$ItemSummaryFromJson(Map<String, dynamic> json) {
  return _ItemSummary.fromJson(json);
}

/// @nodoc
mixin _$ItemSummary {
  String get id => throw _privateConstructorUsedError;
  String get assetId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get purchasePrice => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get insuranceValue => throw _privateConstructorUsedError;
  bool get archived => throw _privateConstructorUsedError;
  String? get itemType => throw _privateConstructorUsedError;
  String? get condition => throw _privateConstructorUsedError;
  int get lowStockThreshold => throw _privateConstructorUsedError;
  ItemLocationSummary? get location => throw _privateConstructorUsedError;
  List<ItemTagSummary> get tags => throw _privateConstructorUsedError;
  String? get imageId => throw _privateConstructorUsedError;
  @JsonKey(name: 'thumbnailId')
  String? get thumbnailId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get warrantyExpires => throw _privateConstructorUsedError;
  String? get barcode => throw _privateConstructorUsedError;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  int? get version => throw _privateConstructorUsedError;

  /// Serializes this ItemSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemSummaryCopyWith<ItemSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemSummaryCopyWith<$Res> {
  factory $ItemSummaryCopyWith(
    ItemSummary value,
    $Res Function(ItemSummary) then,
  ) = _$ItemSummaryCopyWithImpl<$Res, ItemSummary>;
  @useResult
  $Res call({
    String id,
    String assetId,
    String name,
    String? description,
    int quantity,
    DateTime createdAt,
    DateTime updatedAt,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? purchasePrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? insuranceValue,
    bool archived,
    String? itemType,
    String? condition,
    int lowStockThreshold,
    ItemLocationSummary? location,
    List<ItemTagSummary> tags,
    String? imageId,
    @JsonKey(name: 'thumbnailId') String? thumbnailId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? warrantyExpires,
    String? barcode,
    int? version,
  });

  $ItemLocationSummaryCopyWith<$Res>? get location;
}

/// @nodoc
class _$ItemSummaryCopyWithImpl<$Res, $Val extends ItemSummary>
    implements $ItemSummaryCopyWith<$Res> {
  _$ItemSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? assetId = null,
    Object? name = null,
    Object? description = freezed,
    Object? quantity = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? purchasePrice = freezed,
    Object? insuranceValue = freezed,
    Object? archived = null,
    Object? itemType = freezed,
    Object? condition = freezed,
    Object? lowStockThreshold = null,
    Object? location = freezed,
    Object? tags = null,
    Object? imageId = freezed,
    Object? thumbnailId = freezed,
    Object? warrantyExpires = freezed,
    Object? barcode = freezed,
    Object? version = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            assetId: null == assetId
                ? _value.assetId
                : assetId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            purchasePrice: freezed == purchasePrice
                ? _value.purchasePrice
                : purchasePrice // ignore: cast_nullable_to_non_nullable
                      as num?,
            insuranceValue: freezed == insuranceValue
                ? _value.insuranceValue
                : insuranceValue // ignore: cast_nullable_to_non_nullable
                      as num?,
            archived: null == archived
                ? _value.archived
                : archived // ignore: cast_nullable_to_non_nullable
                      as bool,
            itemType: freezed == itemType
                ? _value.itemType
                : itemType // ignore: cast_nullable_to_non_nullable
                      as String?,
            condition: freezed == condition
                ? _value.condition
                : condition // ignore: cast_nullable_to_non_nullable
                      as String?,
            lowStockThreshold: null == lowStockThreshold
                ? _value.lowStockThreshold
                : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                      as int,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as ItemLocationSummary?,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<ItemTagSummary>,
            imageId: freezed == imageId
                ? _value.imageId
                : imageId // ignore: cast_nullable_to_non_nullable
                      as String?,
            thumbnailId: freezed == thumbnailId
                ? _value.thumbnailId
                : thumbnailId // ignore: cast_nullable_to_non_nullable
                      as String?,
            warrantyExpires: freezed == warrantyExpires
                ? _value.warrantyExpires
                : warrantyExpires // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            barcode: freezed == barcode
                ? _value.barcode
                : barcode // ignore: cast_nullable_to_non_nullable
                      as String?,
            version: freezed == version
                ? _value.version
                : version // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }

  /// Create a copy of ItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ItemLocationSummaryCopyWith<$Res>? get location {
    if (_value.location == null) {
      return null;
    }

    return $ItemLocationSummaryCopyWith<$Res>(_value.location!, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ItemSummaryImplCopyWith<$Res>
    implements $ItemSummaryCopyWith<$Res> {
  factory _$$ItemSummaryImplCopyWith(
    _$ItemSummaryImpl value,
    $Res Function(_$ItemSummaryImpl) then,
  ) = __$$ItemSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String assetId,
    String name,
    String? description,
    int quantity,
    DateTime createdAt,
    DateTime updatedAt,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? purchasePrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? insuranceValue,
    bool archived,
    String? itemType,
    String? condition,
    int lowStockThreshold,
    ItemLocationSummary? location,
    List<ItemTagSummary> tags,
    String? imageId,
    @JsonKey(name: 'thumbnailId') String? thumbnailId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? warrantyExpires,
    String? barcode,
    int? version,
  });

  @override
  $ItemLocationSummaryCopyWith<$Res>? get location;
}

/// @nodoc
class __$$ItemSummaryImplCopyWithImpl<$Res>
    extends _$ItemSummaryCopyWithImpl<$Res, _$ItemSummaryImpl>
    implements _$$ItemSummaryImplCopyWith<$Res> {
  __$$ItemSummaryImplCopyWithImpl(
    _$ItemSummaryImpl _value,
    $Res Function(_$ItemSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? assetId = null,
    Object? name = null,
    Object? description = freezed,
    Object? quantity = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? purchasePrice = freezed,
    Object? insuranceValue = freezed,
    Object? archived = null,
    Object? itemType = freezed,
    Object? condition = freezed,
    Object? lowStockThreshold = null,
    Object? location = freezed,
    Object? tags = null,
    Object? imageId = freezed,
    Object? thumbnailId = freezed,
    Object? warrantyExpires = freezed,
    Object? barcode = freezed,
    Object? version = freezed,
  }) {
    return _then(
      _$ItemSummaryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        assetId: null == assetId
            ? _value.assetId
            : assetId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        purchasePrice: freezed == purchasePrice
            ? _value.purchasePrice
            : purchasePrice // ignore: cast_nullable_to_non_nullable
                  as num?,
        insuranceValue: freezed == insuranceValue
            ? _value.insuranceValue
            : insuranceValue // ignore: cast_nullable_to_non_nullable
                  as num?,
        archived: null == archived
            ? _value.archived
            : archived // ignore: cast_nullable_to_non_nullable
                  as bool,
        itemType: freezed == itemType
            ? _value.itemType
            : itemType // ignore: cast_nullable_to_non_nullable
                  as String?,
        condition: freezed == condition
            ? _value.condition
            : condition // ignore: cast_nullable_to_non_nullable
                  as String?,
        lowStockThreshold: null == lowStockThreshold
            ? _value.lowStockThreshold
            : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                  as int,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as ItemLocationSummary?,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<ItemTagSummary>,
        imageId: freezed == imageId
            ? _value.imageId
            : imageId // ignore: cast_nullable_to_non_nullable
                  as String?,
        thumbnailId: freezed == thumbnailId
            ? _value.thumbnailId
            : thumbnailId // ignore: cast_nullable_to_non_nullable
                  as String?,
        warrantyExpires: freezed == warrantyExpires
            ? _value.warrantyExpires
            : warrantyExpires // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        barcode: freezed == barcode
            ? _value.barcode
            : barcode // ignore: cast_nullable_to_non_nullable
                  as String?,
        version: freezed == version
            ? _value.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemSummaryImpl implements _ItemSummary {
  const _$ItemSummaryImpl({
    required this.id,
    required this.assetId,
    required this.name,
    this.description,
    required this.quantity,
    required this.createdAt,
    required this.updatedAt,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.purchasePrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.insuranceValue,
    this.archived = false,
    this.itemType,
    this.condition,
    this.lowStockThreshold = 0,
    this.location,
    final List<ItemTagSummary> tags = const <ItemTagSummary>[],
    this.imageId,
    @JsonKey(name: 'thumbnailId') this.thumbnailId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.warrantyExpires,
    this.barcode,
    this.version,
  }) : _tags = tags;

  factory _$ItemSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String assetId;
  @override
  final String name;
  @override
  final String? description;
  @override
  final int quantity;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? purchasePrice;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? insuranceValue;
  @override
  @JsonKey()
  final bool archived;
  @override
  final String? itemType;
  @override
  final String? condition;
  @override
  @JsonKey()
  final int lowStockThreshold;
  @override
  final ItemLocationSummary? location;
  final List<ItemTagSummary> _tags;
  @override
  @JsonKey()
  List<ItemTagSummary> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final String? imageId;
  @override
  @JsonKey(name: 'thumbnailId')
  final String? thumbnailId;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? warrantyExpires;
  @override
  final String? barcode;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  @override
  final int? version;

  @override
  String toString() {
    return 'ItemSummary(id: $id, assetId: $assetId, name: $name, description: $description, quantity: $quantity, createdAt: $createdAt, updatedAt: $updatedAt, purchasePrice: $purchasePrice, insuranceValue: $insuranceValue, archived: $archived, itemType: $itemType, condition: $condition, lowStockThreshold: $lowStockThreshold, location: $location, tags: $tags, imageId: $imageId, thumbnailId: $thumbnailId, warrantyExpires: $warrantyExpires, barcode: $barcode, version: $version)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.assetId, assetId) || other.assetId == assetId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.purchasePrice, purchasePrice) ||
                other.purchasePrice == purchasePrice) &&
            (identical(other.insuranceValue, insuranceValue) ||
                other.insuranceValue == insuranceValue) &&
            (identical(other.archived, archived) ||
                other.archived == archived) &&
            (identical(other.itemType, itemType) ||
                other.itemType == itemType) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.lowStockThreshold, lowStockThreshold) ||
                other.lowStockThreshold == lowStockThreshold) &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.imageId, imageId) || other.imageId == imageId) &&
            (identical(other.thumbnailId, thumbnailId) ||
                other.thumbnailId == thumbnailId) &&
            (identical(other.warrantyExpires, warrantyExpires) ||
                other.warrantyExpires == warrantyExpires) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.version, version) || other.version == version));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    assetId,
    name,
    description,
    quantity,
    createdAt,
    updatedAt,
    purchasePrice,
    insuranceValue,
    archived,
    itemType,
    condition,
    lowStockThreshold,
    location,
    const DeepCollectionEquality().hash(_tags),
    imageId,
    thumbnailId,
    warrantyExpires,
    barcode,
    version,
  ]);

  /// Create a copy of ItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemSummaryImplCopyWith<_$ItemSummaryImpl> get copyWith =>
      __$$ItemSummaryImplCopyWithImpl<_$ItemSummaryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemSummaryImplToJson(this);
  }
}

abstract class _ItemSummary implements ItemSummary {
  const factory _ItemSummary({
    required final String id,
    required final String assetId,
    required final String name,
    final String? description,
    required final int quantity,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? purchasePrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? insuranceValue,
    final bool archived,
    final String? itemType,
    final String? condition,
    final int lowStockThreshold,
    final ItemLocationSummary? location,
    final List<ItemTagSummary> tags,
    final String? imageId,
    @JsonKey(name: 'thumbnailId') final String? thumbnailId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? warrantyExpires,
    final String? barcode,
    final int? version,
  }) = _$ItemSummaryImpl;

  factory _ItemSummary.fromJson(Map<String, dynamic> json) =
      _$ItemSummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get assetId;
  @override
  String get name;
  @override
  String? get description;
  @override
  int get quantity;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get purchasePrice;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get insuranceValue;
  @override
  bool get archived;
  @override
  String? get itemType;
  @override
  String? get condition;
  @override
  int get lowStockThreshold;
  @override
  ItemLocationSummary? get location;
  @override
  List<ItemTagSummary> get tags;
  @override
  String? get imageId;
  @override
  @JsonKey(name: 'thumbnailId')
  String? get thumbnailId;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get warrantyExpires;
  @override
  String? get barcode;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  @override
  int? get version;

  /// Create a copy of ItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemSummaryImplCopyWith<_$ItemSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ItemCustomField _$ItemCustomFieldFromJson(Map<String, dynamic> json) {
  return _ItemCustomField.fromJson(json);
}

/// @nodoc
mixin _$ItemCustomField {
  String? get id => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get textValue => throw _privateConstructorUsedError;
  int get numberValue => throw _privateConstructorUsedError;
  bool get booleanValue => throw _privateConstructorUsedError;

  /// Serializes this ItemCustomField to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemCustomField
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemCustomFieldCopyWith<ItemCustomField> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemCustomFieldCopyWith<$Res> {
  factory $ItemCustomFieldCopyWith(
    ItemCustomField value,
    $Res Function(ItemCustomField) then,
  ) = _$ItemCustomFieldCopyWithImpl<$Res, ItemCustomField>;
  @useResult
  $Res call({
    String? id,
    String type,
    String name,
    String textValue,
    int numberValue,
    bool booleanValue,
  });
}

/// @nodoc
class _$ItemCustomFieldCopyWithImpl<$Res, $Val extends ItemCustomField>
    implements $ItemCustomFieldCopyWith<$Res> {
  _$ItemCustomFieldCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemCustomField
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? type = null,
    Object? name = null,
    Object? textValue = null,
    Object? numberValue = null,
    Object? booleanValue = null,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            textValue: null == textValue
                ? _value.textValue
                : textValue // ignore: cast_nullable_to_non_nullable
                      as String,
            numberValue: null == numberValue
                ? _value.numberValue
                : numberValue // ignore: cast_nullable_to_non_nullable
                      as int,
            booleanValue: null == booleanValue
                ? _value.booleanValue
                : booleanValue // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemCustomFieldImplCopyWith<$Res>
    implements $ItemCustomFieldCopyWith<$Res> {
  factory _$$ItemCustomFieldImplCopyWith(
    _$ItemCustomFieldImpl value,
    $Res Function(_$ItemCustomFieldImpl) then,
  ) = __$$ItemCustomFieldImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? id,
    String type,
    String name,
    String textValue,
    int numberValue,
    bool booleanValue,
  });
}

/// @nodoc
class __$$ItemCustomFieldImplCopyWithImpl<$Res>
    extends _$ItemCustomFieldCopyWithImpl<$Res, _$ItemCustomFieldImpl>
    implements _$$ItemCustomFieldImplCopyWith<$Res> {
  __$$ItemCustomFieldImplCopyWithImpl(
    _$ItemCustomFieldImpl _value,
    $Res Function(_$ItemCustomFieldImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemCustomField
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? type = null,
    Object? name = null,
    Object? textValue = null,
    Object? numberValue = null,
    Object? booleanValue = null,
  }) {
    return _then(
      _$ItemCustomFieldImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        textValue: null == textValue
            ? _value.textValue
            : textValue // ignore: cast_nullable_to_non_nullable
                  as String,
        numberValue: null == numberValue
            ? _value.numberValue
            : numberValue // ignore: cast_nullable_to_non_nullable
                  as int,
        booleanValue: null == booleanValue
            ? _value.booleanValue
            : booleanValue // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemCustomFieldImpl implements _ItemCustomField {
  const _$ItemCustomFieldImpl({
    this.id,
    required this.type,
    required this.name,
    this.textValue = '',
    this.numberValue = 0,
    this.booleanValue = false,
  });

  factory _$ItemCustomFieldImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemCustomFieldImplFromJson(json);

  @override
  final String? id;
  @override
  final String type;
  @override
  final String name;
  @override
  @JsonKey()
  final String textValue;
  @override
  @JsonKey()
  final int numberValue;
  @override
  @JsonKey()
  final bool booleanValue;

  @override
  String toString() {
    return 'ItemCustomField(id: $id, type: $type, name: $name, textValue: $textValue, numberValue: $numberValue, booleanValue: $booleanValue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemCustomFieldImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.textValue, textValue) ||
                other.textValue == textValue) &&
            (identical(other.numberValue, numberValue) ||
                other.numberValue == numberValue) &&
            (identical(other.booleanValue, booleanValue) ||
                other.booleanValue == booleanValue));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    type,
    name,
    textValue,
    numberValue,
    booleanValue,
  );

  /// Create a copy of ItemCustomField
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemCustomFieldImplCopyWith<_$ItemCustomFieldImpl> get copyWith =>
      __$$ItemCustomFieldImplCopyWithImpl<_$ItemCustomFieldImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemCustomFieldImplToJson(this);
  }
}

abstract class _ItemCustomField implements ItemCustomField {
  const factory _ItemCustomField({
    final String? id,
    required final String type,
    required final String name,
    final String textValue,
    final int numberValue,
    final bool booleanValue,
  }) = _$ItemCustomFieldImpl;

  factory _ItemCustomField.fromJson(Map<String, dynamic> json) =
      _$ItemCustomFieldImpl.fromJson;

  @override
  String? get id;
  @override
  String get type;
  @override
  String get name;
  @override
  String get textValue;
  @override
  int get numberValue;
  @override
  bool get booleanValue;

  /// Create a copy of ItemCustomField
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemCustomFieldImplCopyWith<_$ItemCustomFieldImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ItemAttachmentThumbnail _$ItemAttachmentThumbnailFromJson(
  Map<String, dynamic> json,
) {
  return _ItemAttachmentThumbnail.fromJson(json);
}

/// @nodoc
mixin _$ItemAttachmentThumbnail {
  String get id =>
      throw _privateConstructorUsedError; // camelCase attachment DTO (IT12). Builds before that embedded a raw
  // `ent.Attachment` (snake_case, optional `path`); cached rows may still
  // carry `mime_type`.
  String get path => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  @JsonKey(readValue: _readThumbnailMimeType)
  String? get mimeType => throw _privateConstructorUsedError;

  /// Serializes this ItemAttachmentThumbnail to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemAttachmentThumbnail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemAttachmentThumbnailCopyWith<ItemAttachmentThumbnail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemAttachmentThumbnailCopyWith<$Res> {
  factory $ItemAttachmentThumbnailCopyWith(
    ItemAttachmentThumbnail value,
    $Res Function(ItemAttachmentThumbnail) then,
  ) = _$ItemAttachmentThumbnailCopyWithImpl<$Res, ItemAttachmentThumbnail>;
  @useResult
  $Res call({
    String id,
    String path,
    String? title,
    @JsonKey(readValue: _readThumbnailMimeType) String? mimeType,
  });
}

/// @nodoc
class _$ItemAttachmentThumbnailCopyWithImpl<
  $Res,
  $Val extends ItemAttachmentThumbnail
>
    implements $ItemAttachmentThumbnailCopyWith<$Res> {
  _$ItemAttachmentThumbnailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemAttachmentThumbnail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? path = null,
    Object? title = freezed,
    Object? mimeType = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            path: null == path
                ? _value.path
                : path // ignore: cast_nullable_to_non_nullable
                      as String,
            title: freezed == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String?,
            mimeType: freezed == mimeType
                ? _value.mimeType
                : mimeType // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemAttachmentThumbnailImplCopyWith<$Res>
    implements $ItemAttachmentThumbnailCopyWith<$Res> {
  factory _$$ItemAttachmentThumbnailImplCopyWith(
    _$ItemAttachmentThumbnailImpl value,
    $Res Function(_$ItemAttachmentThumbnailImpl) then,
  ) = __$$ItemAttachmentThumbnailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String path,
    String? title,
    @JsonKey(readValue: _readThumbnailMimeType) String? mimeType,
  });
}

/// @nodoc
class __$$ItemAttachmentThumbnailImplCopyWithImpl<$Res>
    extends
        _$ItemAttachmentThumbnailCopyWithImpl<
          $Res,
          _$ItemAttachmentThumbnailImpl
        >
    implements _$$ItemAttachmentThumbnailImplCopyWith<$Res> {
  __$$ItemAttachmentThumbnailImplCopyWithImpl(
    _$ItemAttachmentThumbnailImpl _value,
    $Res Function(_$ItemAttachmentThumbnailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemAttachmentThumbnail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? path = null,
    Object? title = freezed,
    Object? mimeType = freezed,
  }) {
    return _then(
      _$ItemAttachmentThumbnailImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        path: null == path
            ? _value.path
            : path // ignore: cast_nullable_to_non_nullable
                  as String,
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        mimeType: freezed == mimeType
            ? _value.mimeType
            : mimeType // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemAttachmentThumbnailImpl implements _ItemAttachmentThumbnail {
  const _$ItemAttachmentThumbnailImpl({
    required this.id,
    this.path = '',
    this.title,
    @JsonKey(readValue: _readThumbnailMimeType) this.mimeType,
  });

  factory _$ItemAttachmentThumbnailImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemAttachmentThumbnailImplFromJson(json);

  @override
  final String id;
  // camelCase attachment DTO (IT12). Builds before that embedded a raw
  // `ent.Attachment` (snake_case, optional `path`); cached rows may still
  // carry `mime_type`.
  @override
  @JsonKey()
  final String path;
  @override
  final String? title;
  @override
  @JsonKey(readValue: _readThumbnailMimeType)
  final String? mimeType;

  @override
  String toString() {
    return 'ItemAttachmentThumbnail(id: $id, path: $path, title: $title, mimeType: $mimeType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemAttachmentThumbnailImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, path, title, mimeType);

  /// Create a copy of ItemAttachmentThumbnail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemAttachmentThumbnailImplCopyWith<_$ItemAttachmentThumbnailImpl>
  get copyWith =>
      __$$ItemAttachmentThumbnailImplCopyWithImpl<
        _$ItemAttachmentThumbnailImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemAttachmentThumbnailImplToJson(this);
  }
}

abstract class _ItemAttachmentThumbnail implements ItemAttachmentThumbnail {
  const factory _ItemAttachmentThumbnail({
    required final String id,
    final String path,
    final String? title,
    @JsonKey(readValue: _readThumbnailMimeType) final String? mimeType,
  }) = _$ItemAttachmentThumbnailImpl;

  factory _ItemAttachmentThumbnail.fromJson(Map<String, dynamic> json) =
      _$ItemAttachmentThumbnailImpl.fromJson;

  @override
  String get id; // camelCase attachment DTO (IT12). Builds before that embedded a raw
  // `ent.Attachment` (snake_case, optional `path`); cached rows may still
  // carry `mime_type`.
  @override
  String get path;
  @override
  String? get title;
  @override
  @JsonKey(readValue: _readThumbnailMimeType)
  String? get mimeType;

  /// Create a copy of ItemAttachmentThumbnail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemAttachmentThumbnailImplCopyWith<_$ItemAttachmentThumbnailImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ItemAttachment _$ItemAttachmentFromJson(Map<String, dynamic> json) {
  return _ItemAttachment.fromJson(json);
}

/// @nodoc
mixin _$ItemAttachment {
  String get id => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  bool get primary => throw _privateConstructorUsedError;
  String get path => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get mimeType => throw _privateConstructorUsedError;
  ItemAttachmentThumbnail? get thumbnail => throw _privateConstructorUsedError;

  /// Serializes this ItemAttachment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemAttachment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemAttachmentCopyWith<ItemAttachment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemAttachmentCopyWith<$Res> {
  factory $ItemAttachmentCopyWith(
    ItemAttachment value,
    $Res Function(ItemAttachment) then,
  ) = _$ItemAttachmentCopyWithImpl<$Res, ItemAttachment>;
  @useResult
  $Res call({
    String id,
    DateTime createdAt,
    DateTime updatedAt,
    String type,
    bool primary,
    String path,
    String title,
    String? mimeType,
    ItemAttachmentThumbnail? thumbnail,
  });

  $ItemAttachmentThumbnailCopyWith<$Res>? get thumbnail;
}

/// @nodoc
class _$ItemAttachmentCopyWithImpl<$Res, $Val extends ItemAttachment>
    implements $ItemAttachmentCopyWith<$Res> {
  _$ItemAttachmentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemAttachment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? type = null,
    Object? primary = null,
    Object? path = null,
    Object? title = null,
    Object? mimeType = freezed,
    Object? thumbnail = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            primary: null == primary
                ? _value.primary
                : primary // ignore: cast_nullable_to_non_nullable
                      as bool,
            path: null == path
                ? _value.path
                : path // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            mimeType: freezed == mimeType
                ? _value.mimeType
                : mimeType // ignore: cast_nullable_to_non_nullable
                      as String?,
            thumbnail: freezed == thumbnail
                ? _value.thumbnail
                : thumbnail // ignore: cast_nullable_to_non_nullable
                      as ItemAttachmentThumbnail?,
          )
          as $Val,
    );
  }

  /// Create a copy of ItemAttachment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ItemAttachmentThumbnailCopyWith<$Res>? get thumbnail {
    if (_value.thumbnail == null) {
      return null;
    }

    return $ItemAttachmentThumbnailCopyWith<$Res>(_value.thumbnail!, (value) {
      return _then(_value.copyWith(thumbnail: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ItemAttachmentImplCopyWith<$Res>
    implements $ItemAttachmentCopyWith<$Res> {
  factory _$$ItemAttachmentImplCopyWith(
    _$ItemAttachmentImpl value,
    $Res Function(_$ItemAttachmentImpl) then,
  ) = __$$ItemAttachmentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    DateTime createdAt,
    DateTime updatedAt,
    String type,
    bool primary,
    String path,
    String title,
    String? mimeType,
    ItemAttachmentThumbnail? thumbnail,
  });

  @override
  $ItemAttachmentThumbnailCopyWith<$Res>? get thumbnail;
}

/// @nodoc
class __$$ItemAttachmentImplCopyWithImpl<$Res>
    extends _$ItemAttachmentCopyWithImpl<$Res, _$ItemAttachmentImpl>
    implements _$$ItemAttachmentImplCopyWith<$Res> {
  __$$ItemAttachmentImplCopyWithImpl(
    _$ItemAttachmentImpl _value,
    $Res Function(_$ItemAttachmentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemAttachment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? type = null,
    Object? primary = null,
    Object? path = null,
    Object? title = null,
    Object? mimeType = freezed,
    Object? thumbnail = freezed,
  }) {
    return _then(
      _$ItemAttachmentImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        primary: null == primary
            ? _value.primary
            : primary // ignore: cast_nullable_to_non_nullable
                  as bool,
        path: null == path
            ? _value.path
            : path // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        mimeType: freezed == mimeType
            ? _value.mimeType
            : mimeType // ignore: cast_nullable_to_non_nullable
                  as String?,
        thumbnail: freezed == thumbnail
            ? _value.thumbnail
            : thumbnail // ignore: cast_nullable_to_non_nullable
                  as ItemAttachmentThumbnail?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemAttachmentImpl extends _ItemAttachment {
  const _$ItemAttachmentImpl({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.type,
    this.primary = false,
    required this.path,
    required this.title,
    this.mimeType,
    this.thumbnail,
  }) : super._();

  factory _$ItemAttachmentImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemAttachmentImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final String type;
  @override
  @JsonKey()
  final bool primary;
  @override
  final String path;
  @override
  final String title;
  @override
  final String? mimeType;
  @override
  final ItemAttachmentThumbnail? thumbnail;

  @override
  String toString() {
    return 'ItemAttachment(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, type: $type, primary: $primary, path: $path, title: $title, mimeType: $mimeType, thumbnail: $thumbnail)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemAttachmentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.primary, primary) || other.primary == primary) &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            (identical(other.thumbnail, thumbnail) ||
                other.thumbnail == thumbnail));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    createdAt,
    updatedAt,
    type,
    primary,
    path,
    title,
    mimeType,
    thumbnail,
  );

  /// Create a copy of ItemAttachment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemAttachmentImplCopyWith<_$ItemAttachmentImpl> get copyWith =>
      __$$ItemAttachmentImplCopyWithImpl<_$ItemAttachmentImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemAttachmentImplToJson(this);
  }
}

abstract class _ItemAttachment extends ItemAttachment {
  const factory _ItemAttachment({
    required final String id,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    required final String type,
    final bool primary,
    required final String path,
    required final String title,
    final String? mimeType,
    final ItemAttachmentThumbnail? thumbnail,
  }) = _$ItemAttachmentImpl;
  const _ItemAttachment._() : super._();

  factory _ItemAttachment.fromJson(Map<String, dynamic> json) =
      _$ItemAttachmentImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  String get type;
  @override
  bool get primary;
  @override
  String get path;
  @override
  String get title;
  @override
  String? get mimeType;
  @override
  ItemAttachmentThumbnail? get thumbnail;

  /// Create a copy of ItemAttachment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemAttachmentImplCopyWith<_$ItemAttachmentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ItemDetail _$ItemDetailFromJson(Map<String, dynamic> json) {
  return _ItemDetail.fromJson(json);
}

/// @nodoc
mixin _$ItemDetail {
  String get id => throw _privateConstructorUsedError;
  String get assetId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get purchasePrice => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get purchaseTime => throw _privateConstructorUsedError;
  String? get purchaseFrom => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get insuranceValue => throw _privateConstructorUsedError;
  bool get insured => throw _privateConstructorUsedError;
  String? get insuranceProvider => throw _privateConstructorUsedError;
  String? get insurancePolicyNumber => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get insuranceStartDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get insuranceEndDate => throw _privateConstructorUsedError;
  String? get insuranceNotes => throw _privateConstructorUsedError;
  bool get lifetimeWarranty => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get warrantyExpires => throw _privateConstructorUsedError;
  String? get warrantyDetails => throw _privateConstructorUsedError;
  String? get serialNumber => throw _privateConstructorUsedError;
  String? get modelNumber => throw _privateConstructorUsedError;
  String? get manufacturer => throw _privateConstructorUsedError;
  String? get itemType => throw _privateConstructorUsedError;
  String? get condition => throw _privateConstructorUsedError;
  int get lowStockThreshold => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  ItemLocationSummary? get location => throw _privateConstructorUsedError;
  List<ItemTagSummary> get tags => throw _privateConstructorUsedError;
  ItemSummary? get parent => throw _privateConstructorUsedError;
  List<ItemAttachment> get attachments => throw _privateConstructorUsedError;
  List<ItemCustomField> get fields => throw _privateConstructorUsedError;
  bool get archived => throw _privateConstructorUsedError;
  bool get syncChildItemsLocations => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get soldTime => throw _privateConstructorUsedError;
  String? get soldTo => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get soldPrice => throw _privateConstructorUsedError;
  String? get soldNotes => throw _privateConstructorUsedError;
  String? get barcode => throw _privateConstructorUsedError;

  /// Template the item was created from (TPL7); null otherwise.
  String? get templateId => throw _privateConstructorUsedError;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  int? get version => throw _privateConstructorUsedError;

  /// Serializes this ItemDetail to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemDetailCopyWith<ItemDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemDetailCopyWith<$Res> {
  factory $ItemDetailCopyWith(
    ItemDetail value,
    $Res Function(ItemDetail) then,
  ) = _$ItemDetailCopyWithImpl<$Res, ItemDetail>;
  @useResult
  $Res call({
    String id,
    String assetId,
    String name,
    String? description,
    int quantity,
    DateTime createdAt,
    DateTime updatedAt,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? purchasePrice,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? purchaseTime,
    String? purchaseFrom,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? insuranceValue,
    bool insured,
    String? insuranceProvider,
    String? insurancePolicyNumber,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? insuranceStartDate,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? insuranceEndDate,
    String? insuranceNotes,
    bool lifetimeWarranty,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? warrantyExpires,
    String? warrantyDetails,
    String? serialNumber,
    String? modelNumber,
    String? manufacturer,
    String? itemType,
    String? condition,
    int lowStockThreshold,
    String? notes,
    ItemLocationSummary? location,
    List<ItemTagSummary> tags,
    ItemSummary? parent,
    List<ItemAttachment> attachments,
    List<ItemCustomField> fields,
    bool archived,
    bool syncChildItemsLocations,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? soldTime,
    String? soldTo,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? soldPrice,
    String? soldNotes,
    String? barcode,
    String? templateId,
    int? version,
  });

  $ItemLocationSummaryCopyWith<$Res>? get location;
  $ItemSummaryCopyWith<$Res>? get parent;
}

/// @nodoc
class _$ItemDetailCopyWithImpl<$Res, $Val extends ItemDetail>
    implements $ItemDetailCopyWith<$Res> {
  _$ItemDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? assetId = null,
    Object? name = null,
    Object? description = freezed,
    Object? quantity = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? purchasePrice = freezed,
    Object? purchaseTime = freezed,
    Object? purchaseFrom = freezed,
    Object? insuranceValue = freezed,
    Object? insured = null,
    Object? insuranceProvider = freezed,
    Object? insurancePolicyNumber = freezed,
    Object? insuranceStartDate = freezed,
    Object? insuranceEndDate = freezed,
    Object? insuranceNotes = freezed,
    Object? lifetimeWarranty = null,
    Object? warrantyExpires = freezed,
    Object? warrantyDetails = freezed,
    Object? serialNumber = freezed,
    Object? modelNumber = freezed,
    Object? manufacturer = freezed,
    Object? itemType = freezed,
    Object? condition = freezed,
    Object? lowStockThreshold = null,
    Object? notes = freezed,
    Object? location = freezed,
    Object? tags = null,
    Object? parent = freezed,
    Object? attachments = null,
    Object? fields = null,
    Object? archived = null,
    Object? syncChildItemsLocations = null,
    Object? soldTime = freezed,
    Object? soldTo = freezed,
    Object? soldPrice = freezed,
    Object? soldNotes = freezed,
    Object? barcode = freezed,
    Object? templateId = freezed,
    Object? version = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            assetId: null == assetId
                ? _value.assetId
                : assetId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            purchasePrice: freezed == purchasePrice
                ? _value.purchasePrice
                : purchasePrice // ignore: cast_nullable_to_non_nullable
                      as num?,
            purchaseTime: freezed == purchaseTime
                ? _value.purchaseTime
                : purchaseTime // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            purchaseFrom: freezed == purchaseFrom
                ? _value.purchaseFrom
                : purchaseFrom // ignore: cast_nullable_to_non_nullable
                      as String?,
            insuranceValue: freezed == insuranceValue
                ? _value.insuranceValue
                : insuranceValue // ignore: cast_nullable_to_non_nullable
                      as num?,
            insured: null == insured
                ? _value.insured
                : insured // ignore: cast_nullable_to_non_nullable
                      as bool,
            insuranceProvider: freezed == insuranceProvider
                ? _value.insuranceProvider
                : insuranceProvider // ignore: cast_nullable_to_non_nullable
                      as String?,
            insurancePolicyNumber: freezed == insurancePolicyNumber
                ? _value.insurancePolicyNumber
                : insurancePolicyNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            insuranceStartDate: freezed == insuranceStartDate
                ? _value.insuranceStartDate
                : insuranceStartDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            insuranceEndDate: freezed == insuranceEndDate
                ? _value.insuranceEndDate
                : insuranceEndDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            insuranceNotes: freezed == insuranceNotes
                ? _value.insuranceNotes
                : insuranceNotes // ignore: cast_nullable_to_non_nullable
                      as String?,
            lifetimeWarranty: null == lifetimeWarranty
                ? _value.lifetimeWarranty
                : lifetimeWarranty // ignore: cast_nullable_to_non_nullable
                      as bool,
            warrantyExpires: freezed == warrantyExpires
                ? _value.warrantyExpires
                : warrantyExpires // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            warrantyDetails: freezed == warrantyDetails
                ? _value.warrantyDetails
                : warrantyDetails // ignore: cast_nullable_to_non_nullable
                      as String?,
            serialNumber: freezed == serialNumber
                ? _value.serialNumber
                : serialNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            modelNumber: freezed == modelNumber
                ? _value.modelNumber
                : modelNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            manufacturer: freezed == manufacturer
                ? _value.manufacturer
                : manufacturer // ignore: cast_nullable_to_non_nullable
                      as String?,
            itemType: freezed == itemType
                ? _value.itemType
                : itemType // ignore: cast_nullable_to_non_nullable
                      as String?,
            condition: freezed == condition
                ? _value.condition
                : condition // ignore: cast_nullable_to_non_nullable
                      as String?,
            lowStockThreshold: null == lowStockThreshold
                ? _value.lowStockThreshold
                : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                      as int,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as ItemLocationSummary?,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<ItemTagSummary>,
            parent: freezed == parent
                ? _value.parent
                : parent // ignore: cast_nullable_to_non_nullable
                      as ItemSummary?,
            attachments: null == attachments
                ? _value.attachments
                : attachments // ignore: cast_nullable_to_non_nullable
                      as List<ItemAttachment>,
            fields: null == fields
                ? _value.fields
                : fields // ignore: cast_nullable_to_non_nullable
                      as List<ItemCustomField>,
            archived: null == archived
                ? _value.archived
                : archived // ignore: cast_nullable_to_non_nullable
                      as bool,
            syncChildItemsLocations: null == syncChildItemsLocations
                ? _value.syncChildItemsLocations
                : syncChildItemsLocations // ignore: cast_nullable_to_non_nullable
                      as bool,
            soldTime: freezed == soldTime
                ? _value.soldTime
                : soldTime // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            soldTo: freezed == soldTo
                ? _value.soldTo
                : soldTo // ignore: cast_nullable_to_non_nullable
                      as String?,
            soldPrice: freezed == soldPrice
                ? _value.soldPrice
                : soldPrice // ignore: cast_nullable_to_non_nullable
                      as num?,
            soldNotes: freezed == soldNotes
                ? _value.soldNotes
                : soldNotes // ignore: cast_nullable_to_non_nullable
                      as String?,
            barcode: freezed == barcode
                ? _value.barcode
                : barcode // ignore: cast_nullable_to_non_nullable
                      as String?,
            templateId: freezed == templateId
                ? _value.templateId
                : templateId // ignore: cast_nullable_to_non_nullable
                      as String?,
            version: freezed == version
                ? _value.version
                : version // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }

  /// Create a copy of ItemDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ItemLocationSummaryCopyWith<$Res>? get location {
    if (_value.location == null) {
      return null;
    }

    return $ItemLocationSummaryCopyWith<$Res>(_value.location!, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }

  /// Create a copy of ItemDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ItemSummaryCopyWith<$Res>? get parent {
    if (_value.parent == null) {
      return null;
    }

    return $ItemSummaryCopyWith<$Res>(_value.parent!, (value) {
      return _then(_value.copyWith(parent: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ItemDetailImplCopyWith<$Res>
    implements $ItemDetailCopyWith<$Res> {
  factory _$$ItemDetailImplCopyWith(
    _$ItemDetailImpl value,
    $Res Function(_$ItemDetailImpl) then,
  ) = __$$ItemDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String assetId,
    String name,
    String? description,
    int quantity,
    DateTime createdAt,
    DateTime updatedAt,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? purchasePrice,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? purchaseTime,
    String? purchaseFrom,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? insuranceValue,
    bool insured,
    String? insuranceProvider,
    String? insurancePolicyNumber,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? insuranceStartDate,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? insuranceEndDate,
    String? insuranceNotes,
    bool lifetimeWarranty,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? warrantyExpires,
    String? warrantyDetails,
    String? serialNumber,
    String? modelNumber,
    String? manufacturer,
    String? itemType,
    String? condition,
    int lowStockThreshold,
    String? notes,
    ItemLocationSummary? location,
    List<ItemTagSummary> tags,
    ItemSummary? parent,
    List<ItemAttachment> attachments,
    List<ItemCustomField> fields,
    bool archived,
    bool syncChildItemsLocations,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? soldTime,
    String? soldTo,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? soldPrice,
    String? soldNotes,
    String? barcode,
    String? templateId,
    int? version,
  });

  @override
  $ItemLocationSummaryCopyWith<$Res>? get location;
  @override
  $ItemSummaryCopyWith<$Res>? get parent;
}

/// @nodoc
class __$$ItemDetailImplCopyWithImpl<$Res>
    extends _$ItemDetailCopyWithImpl<$Res, _$ItemDetailImpl>
    implements _$$ItemDetailImplCopyWith<$Res> {
  __$$ItemDetailImplCopyWithImpl(
    _$ItemDetailImpl _value,
    $Res Function(_$ItemDetailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? assetId = null,
    Object? name = null,
    Object? description = freezed,
    Object? quantity = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? purchasePrice = freezed,
    Object? purchaseTime = freezed,
    Object? purchaseFrom = freezed,
    Object? insuranceValue = freezed,
    Object? insured = null,
    Object? insuranceProvider = freezed,
    Object? insurancePolicyNumber = freezed,
    Object? insuranceStartDate = freezed,
    Object? insuranceEndDate = freezed,
    Object? insuranceNotes = freezed,
    Object? lifetimeWarranty = null,
    Object? warrantyExpires = freezed,
    Object? warrantyDetails = freezed,
    Object? serialNumber = freezed,
    Object? modelNumber = freezed,
    Object? manufacturer = freezed,
    Object? itemType = freezed,
    Object? condition = freezed,
    Object? lowStockThreshold = null,
    Object? notes = freezed,
    Object? location = freezed,
    Object? tags = null,
    Object? parent = freezed,
    Object? attachments = null,
    Object? fields = null,
    Object? archived = null,
    Object? syncChildItemsLocations = null,
    Object? soldTime = freezed,
    Object? soldTo = freezed,
    Object? soldPrice = freezed,
    Object? soldNotes = freezed,
    Object? barcode = freezed,
    Object? templateId = freezed,
    Object? version = freezed,
  }) {
    return _then(
      _$ItemDetailImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        assetId: null == assetId
            ? _value.assetId
            : assetId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        purchasePrice: freezed == purchasePrice
            ? _value.purchasePrice
            : purchasePrice // ignore: cast_nullable_to_non_nullable
                  as num?,
        purchaseTime: freezed == purchaseTime
            ? _value.purchaseTime
            : purchaseTime // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        purchaseFrom: freezed == purchaseFrom
            ? _value.purchaseFrom
            : purchaseFrom // ignore: cast_nullable_to_non_nullable
                  as String?,
        insuranceValue: freezed == insuranceValue
            ? _value.insuranceValue
            : insuranceValue // ignore: cast_nullable_to_non_nullable
                  as num?,
        insured: null == insured
            ? _value.insured
            : insured // ignore: cast_nullable_to_non_nullable
                  as bool,
        insuranceProvider: freezed == insuranceProvider
            ? _value.insuranceProvider
            : insuranceProvider // ignore: cast_nullable_to_non_nullable
                  as String?,
        insurancePolicyNumber: freezed == insurancePolicyNumber
            ? _value.insurancePolicyNumber
            : insurancePolicyNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        insuranceStartDate: freezed == insuranceStartDate
            ? _value.insuranceStartDate
            : insuranceStartDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        insuranceEndDate: freezed == insuranceEndDate
            ? _value.insuranceEndDate
            : insuranceEndDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        insuranceNotes: freezed == insuranceNotes
            ? _value.insuranceNotes
            : insuranceNotes // ignore: cast_nullable_to_non_nullable
                  as String?,
        lifetimeWarranty: null == lifetimeWarranty
            ? _value.lifetimeWarranty
            : lifetimeWarranty // ignore: cast_nullable_to_non_nullable
                  as bool,
        warrantyExpires: freezed == warrantyExpires
            ? _value.warrantyExpires
            : warrantyExpires // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        warrantyDetails: freezed == warrantyDetails
            ? _value.warrantyDetails
            : warrantyDetails // ignore: cast_nullable_to_non_nullable
                  as String?,
        serialNumber: freezed == serialNumber
            ? _value.serialNumber
            : serialNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        modelNumber: freezed == modelNumber
            ? _value.modelNumber
            : modelNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        manufacturer: freezed == manufacturer
            ? _value.manufacturer
            : manufacturer // ignore: cast_nullable_to_non_nullable
                  as String?,
        itemType: freezed == itemType
            ? _value.itemType
            : itemType // ignore: cast_nullable_to_non_nullable
                  as String?,
        condition: freezed == condition
            ? _value.condition
            : condition // ignore: cast_nullable_to_non_nullable
                  as String?,
        lowStockThreshold: null == lowStockThreshold
            ? _value.lowStockThreshold
            : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                  as int,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as ItemLocationSummary?,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<ItemTagSummary>,
        parent: freezed == parent
            ? _value.parent
            : parent // ignore: cast_nullable_to_non_nullable
                  as ItemSummary?,
        attachments: null == attachments
            ? _value._attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<ItemAttachment>,
        fields: null == fields
            ? _value._fields
            : fields // ignore: cast_nullable_to_non_nullable
                  as List<ItemCustomField>,
        archived: null == archived
            ? _value.archived
            : archived // ignore: cast_nullable_to_non_nullable
                  as bool,
        syncChildItemsLocations: null == syncChildItemsLocations
            ? _value.syncChildItemsLocations
            : syncChildItemsLocations // ignore: cast_nullable_to_non_nullable
                  as bool,
        soldTime: freezed == soldTime
            ? _value.soldTime
            : soldTime // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        soldTo: freezed == soldTo
            ? _value.soldTo
            : soldTo // ignore: cast_nullable_to_non_nullable
                  as String?,
        soldPrice: freezed == soldPrice
            ? _value.soldPrice
            : soldPrice // ignore: cast_nullable_to_non_nullable
                  as num?,
        soldNotes: freezed == soldNotes
            ? _value.soldNotes
            : soldNotes // ignore: cast_nullable_to_non_nullable
                  as String?,
        barcode: freezed == barcode
            ? _value.barcode
            : barcode // ignore: cast_nullable_to_non_nullable
                  as String?,
        templateId: freezed == templateId
            ? _value.templateId
            : templateId // ignore: cast_nullable_to_non_nullable
                  as String?,
        version: freezed == version
            ? _value.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemDetailImpl extends _ItemDetail {
  const _$ItemDetailImpl({
    required this.id,
    required this.assetId,
    required this.name,
    this.description,
    required this.quantity,
    required this.createdAt,
    required this.updatedAt,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.purchasePrice,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.purchaseTime,
    this.purchaseFrom,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.insuranceValue,
    this.insured = false,
    this.insuranceProvider,
    this.insurancePolicyNumber,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.insuranceStartDate,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.insuranceEndDate,
    this.insuranceNotes,
    this.lifetimeWarranty = false,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.warrantyExpires,
    this.warrantyDetails,
    this.serialNumber,
    this.modelNumber,
    this.manufacturer,
    this.itemType,
    this.condition,
    this.lowStockThreshold = 0,
    this.notes,
    this.location,
    final List<ItemTagSummary> tags = const <ItemTagSummary>[],
    this.parent,
    final List<ItemAttachment> attachments = const <ItemAttachment>[],
    final List<ItemCustomField> fields = const <ItemCustomField>[],
    this.archived = false,
    this.syncChildItemsLocations = false,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.soldTime,
    this.soldTo,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.soldPrice,
    this.soldNotes,
    this.barcode,
    this.templateId,
    this.version,
  }) : _tags = tags,
       _attachments = attachments,
       _fields = fields,
       super._();

  factory _$ItemDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemDetailImplFromJson(json);

  @override
  final String id;
  @override
  final String assetId;
  @override
  final String name;
  @override
  final String? description;
  @override
  final int quantity;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? purchasePrice;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? purchaseTime;
  @override
  final String? purchaseFrom;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? insuranceValue;
  @override
  @JsonKey()
  final bool insured;
  @override
  final String? insuranceProvider;
  @override
  final String? insurancePolicyNumber;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? insuranceStartDate;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? insuranceEndDate;
  @override
  final String? insuranceNotes;
  @override
  @JsonKey()
  final bool lifetimeWarranty;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? warrantyExpires;
  @override
  final String? warrantyDetails;
  @override
  final String? serialNumber;
  @override
  final String? modelNumber;
  @override
  final String? manufacturer;
  @override
  final String? itemType;
  @override
  final String? condition;
  @override
  @JsonKey()
  final int lowStockThreshold;
  @override
  final String? notes;
  @override
  final ItemLocationSummary? location;
  final List<ItemTagSummary> _tags;
  @override
  @JsonKey()
  List<ItemTagSummary> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final ItemSummary? parent;
  final List<ItemAttachment> _attachments;
  @override
  @JsonKey()
  List<ItemAttachment> get attachments {
    if (_attachments is EqualUnmodifiableListView) return _attachments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attachments);
  }

  final List<ItemCustomField> _fields;
  @override
  @JsonKey()
  List<ItemCustomField> get fields {
    if (_fields is EqualUnmodifiableListView) return _fields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_fields);
  }

  @override
  @JsonKey()
  final bool archived;
  @override
  @JsonKey()
  final bool syncChildItemsLocations;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? soldTime;
  @override
  final String? soldTo;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? soldPrice;
  @override
  final String? soldNotes;
  @override
  final String? barcode;

  /// Template the item was created from (TPL7); null otherwise.
  @override
  final String? templateId;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  @override
  final int? version;

  @override
  String toString() {
    return 'ItemDetail(id: $id, assetId: $assetId, name: $name, description: $description, quantity: $quantity, createdAt: $createdAt, updatedAt: $updatedAt, purchasePrice: $purchasePrice, purchaseTime: $purchaseTime, purchaseFrom: $purchaseFrom, insuranceValue: $insuranceValue, insured: $insured, insuranceProvider: $insuranceProvider, insurancePolicyNumber: $insurancePolicyNumber, insuranceStartDate: $insuranceStartDate, insuranceEndDate: $insuranceEndDate, insuranceNotes: $insuranceNotes, lifetimeWarranty: $lifetimeWarranty, warrantyExpires: $warrantyExpires, warrantyDetails: $warrantyDetails, serialNumber: $serialNumber, modelNumber: $modelNumber, manufacturer: $manufacturer, itemType: $itemType, condition: $condition, lowStockThreshold: $lowStockThreshold, notes: $notes, location: $location, tags: $tags, parent: $parent, attachments: $attachments, fields: $fields, archived: $archived, syncChildItemsLocations: $syncChildItemsLocations, soldTime: $soldTime, soldTo: $soldTo, soldPrice: $soldPrice, soldNotes: $soldNotes, barcode: $barcode, templateId: $templateId, version: $version)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemDetailImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.assetId, assetId) || other.assetId == assetId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.purchasePrice, purchasePrice) ||
                other.purchasePrice == purchasePrice) &&
            (identical(other.purchaseTime, purchaseTime) ||
                other.purchaseTime == purchaseTime) &&
            (identical(other.purchaseFrom, purchaseFrom) ||
                other.purchaseFrom == purchaseFrom) &&
            (identical(other.insuranceValue, insuranceValue) ||
                other.insuranceValue == insuranceValue) &&
            (identical(other.insured, insured) || other.insured == insured) &&
            (identical(other.insuranceProvider, insuranceProvider) ||
                other.insuranceProvider == insuranceProvider) &&
            (identical(other.insurancePolicyNumber, insurancePolicyNumber) ||
                other.insurancePolicyNumber == insurancePolicyNumber) &&
            (identical(other.insuranceStartDate, insuranceStartDate) ||
                other.insuranceStartDate == insuranceStartDate) &&
            (identical(other.insuranceEndDate, insuranceEndDate) ||
                other.insuranceEndDate == insuranceEndDate) &&
            (identical(other.insuranceNotes, insuranceNotes) ||
                other.insuranceNotes == insuranceNotes) &&
            (identical(other.lifetimeWarranty, lifetimeWarranty) ||
                other.lifetimeWarranty == lifetimeWarranty) &&
            (identical(other.warrantyExpires, warrantyExpires) ||
                other.warrantyExpires == warrantyExpires) &&
            (identical(other.warrantyDetails, warrantyDetails) ||
                other.warrantyDetails == warrantyDetails) &&
            (identical(other.serialNumber, serialNumber) ||
                other.serialNumber == serialNumber) &&
            (identical(other.modelNumber, modelNumber) ||
                other.modelNumber == modelNumber) &&
            (identical(other.manufacturer, manufacturer) ||
                other.manufacturer == manufacturer) &&
            (identical(other.itemType, itemType) ||
                other.itemType == itemType) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.lowStockThreshold, lowStockThreshold) ||
                other.lowStockThreshold == lowStockThreshold) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.parent, parent) || other.parent == parent) &&
            const DeepCollectionEquality().equals(
              other._attachments,
              _attachments,
            ) &&
            const DeepCollectionEquality().equals(other._fields, _fields) &&
            (identical(other.archived, archived) ||
                other.archived == archived) &&
            (identical(
                  other.syncChildItemsLocations,
                  syncChildItemsLocations,
                ) ||
                other.syncChildItemsLocations == syncChildItemsLocations) &&
            (identical(other.soldTime, soldTime) ||
                other.soldTime == soldTime) &&
            (identical(other.soldTo, soldTo) || other.soldTo == soldTo) &&
            (identical(other.soldPrice, soldPrice) ||
                other.soldPrice == soldPrice) &&
            (identical(other.soldNotes, soldNotes) ||
                other.soldNotes == soldNotes) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.templateId, templateId) ||
                other.templateId == templateId) &&
            (identical(other.version, version) || other.version == version));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    assetId,
    name,
    description,
    quantity,
    createdAt,
    updatedAt,
    purchasePrice,
    purchaseTime,
    purchaseFrom,
    insuranceValue,
    insured,
    insuranceProvider,
    insurancePolicyNumber,
    insuranceStartDate,
    insuranceEndDate,
    insuranceNotes,
    lifetimeWarranty,
    warrantyExpires,
    warrantyDetails,
    serialNumber,
    modelNumber,
    manufacturer,
    itemType,
    condition,
    lowStockThreshold,
    notes,
    location,
    const DeepCollectionEquality().hash(_tags),
    parent,
    const DeepCollectionEquality().hash(_attachments),
    const DeepCollectionEquality().hash(_fields),
    archived,
    syncChildItemsLocations,
    soldTime,
    soldTo,
    soldPrice,
    soldNotes,
    barcode,
    templateId,
    version,
  ]);

  /// Create a copy of ItemDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemDetailImplCopyWith<_$ItemDetailImpl> get copyWith =>
      __$$ItemDetailImplCopyWithImpl<_$ItemDetailImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemDetailImplToJson(this);
  }
}

abstract class _ItemDetail extends ItemDetail {
  const factory _ItemDetail({
    required final String id,
    required final String assetId,
    required final String name,
    final String? description,
    required final int quantity,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? purchasePrice,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? purchaseTime,
    final String? purchaseFrom,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? insuranceValue,
    final bool insured,
    final String? insuranceProvider,
    final String? insurancePolicyNumber,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? insuranceStartDate,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? insuranceEndDate,
    final String? insuranceNotes,
    final bool lifetimeWarranty,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? warrantyExpires,
    final String? warrantyDetails,
    final String? serialNumber,
    final String? modelNumber,
    final String? manufacturer,
    final String? itemType,
    final String? condition,
    final int lowStockThreshold,
    final String? notes,
    final ItemLocationSummary? location,
    final List<ItemTagSummary> tags,
    final ItemSummary? parent,
    final List<ItemAttachment> attachments,
    final List<ItemCustomField> fields,
    final bool archived,
    final bool syncChildItemsLocations,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? soldTime,
    final String? soldTo,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? soldPrice,
    final String? soldNotes,
    final String? barcode,
    final String? templateId,
    final int? version,
  }) = _$ItemDetailImpl;
  const _ItemDetail._() : super._();

  factory _ItemDetail.fromJson(Map<String, dynamic> json) =
      _$ItemDetailImpl.fromJson;

  @override
  String get id;
  @override
  String get assetId;
  @override
  String get name;
  @override
  String? get description;
  @override
  int get quantity;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get purchasePrice;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get purchaseTime;
  @override
  String? get purchaseFrom;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get insuranceValue;
  @override
  bool get insured;
  @override
  String? get insuranceProvider;
  @override
  String? get insurancePolicyNumber;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get insuranceStartDate;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get insuranceEndDate;
  @override
  String? get insuranceNotes;
  @override
  bool get lifetimeWarranty;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get warrantyExpires;
  @override
  String? get warrantyDetails;
  @override
  String? get serialNumber;
  @override
  String? get modelNumber;
  @override
  String? get manufacturer;
  @override
  String? get itemType;
  @override
  String? get condition;
  @override
  int get lowStockThreshold;
  @override
  String? get notes;
  @override
  ItemLocationSummary? get location;
  @override
  List<ItemTagSummary> get tags;
  @override
  ItemSummary? get parent;
  @override
  List<ItemAttachment> get attachments;
  @override
  List<ItemCustomField> get fields;
  @override
  bool get archived;
  @override
  bool get syncChildItemsLocations;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get soldTime;
  @override
  String? get soldTo;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get soldPrice;
  @override
  String? get soldNotes;
  @override
  String? get barcode;

  /// Template the item was created from (TPL7); null otherwise.
  @override
  String? get templateId;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  @override
  int? get version;

  /// Create a copy of ItemDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemDetailImplCopyWith<_$ItemDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ItemsPage _$ItemsPageFromJson(Map<String, dynamic> json) {
  return _ItemsPage.fromJson(json);
}

/// @nodoc
mixin _$ItemsPage {
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  List<ItemSummary> get items => throw _privateConstructorUsedError;

  /// Serializes this ItemsPage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemsPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemsPageCopyWith<ItemsPage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemsPageCopyWith<$Res> {
  factory $ItemsPageCopyWith(ItemsPage value, $Res Function(ItemsPage) then) =
      _$ItemsPageCopyWithImpl<$Res, ItemsPage>;
  @useResult
  $Res call({int page, int pageSize, int total, List<ItemSummary> items});
}

/// @nodoc
class _$ItemsPageCopyWithImpl<$Res, $Val extends ItemsPage>
    implements $ItemsPageCopyWith<$Res> {
  _$ItemsPageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemsPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? pageSize = null,
    Object? total = null,
    Object? items = null,
  }) {
    return _then(
      _value.copyWith(
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            pageSize: null == pageSize
                ? _value.pageSize
                : pageSize // ignore: cast_nullable_to_non_nullable
                      as int,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<ItemSummary>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemsPageImplCopyWith<$Res>
    implements $ItemsPageCopyWith<$Res> {
  factory _$$ItemsPageImplCopyWith(
    _$ItemsPageImpl value,
    $Res Function(_$ItemsPageImpl) then,
  ) = __$$ItemsPageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int page, int pageSize, int total, List<ItemSummary> items});
}

/// @nodoc
class __$$ItemsPageImplCopyWithImpl<$Res>
    extends _$ItemsPageCopyWithImpl<$Res, _$ItemsPageImpl>
    implements _$$ItemsPageImplCopyWith<$Res> {
  __$$ItemsPageImplCopyWithImpl(
    _$ItemsPageImpl _value,
    $Res Function(_$ItemsPageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemsPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? pageSize = null,
    Object? total = null,
    Object? items = null,
  }) {
    return _then(
      _$ItemsPageImpl(
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _value.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<ItemSummary>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemsPageImpl implements _ItemsPage {
  const _$ItemsPageImpl({
    this.page = 1,
    this.pageSize = 0,
    this.total = 0,
    final List<ItemSummary> items = const <ItemSummary>[],
  }) : _items = items;

  factory _$ItemsPageImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemsPageImplFromJson(json);

  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int pageSize;
  @override
  @JsonKey()
  final int total;
  final List<ItemSummary> _items;
  @override
  @JsonKey()
  List<ItemSummary> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'ItemsPage(page: $page, pageSize: $pageSize, total: $total, items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemsPageImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.total, total) || other.total == total) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    page,
    pageSize,
    total,
    const DeepCollectionEquality().hash(_items),
  );

  /// Create a copy of ItemsPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemsPageImplCopyWith<_$ItemsPageImpl> get copyWith =>
      __$$ItemsPageImplCopyWithImpl<_$ItemsPageImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemsPageImplToJson(this);
  }
}

abstract class _ItemsPage implements ItemsPage {
  const factory _ItemsPage({
    final int page,
    final int pageSize,
    final int total,
    final List<ItemSummary> items,
  }) = _$ItemsPageImpl;

  factory _ItemsPage.fromJson(Map<String, dynamic> json) =
      _$ItemsPageImpl.fromJson;

  @override
  int get page;
  @override
  int get pageSize;
  @override
  int get total;
  @override
  List<ItemSummary> get items;

  /// Create a copy of ItemsPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemsPageImplCopyWith<_$ItemsPageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ItemsQuery {
  String get search => throw _privateConstructorUsedError;
  List<String> get locationIds => throw _privateConstructorUsedError;
  List<String> get tagIds => throw _privateConstructorUsedError;
  bool get includeArchived => throw _privateConstructorUsedError;
  PhotoFilter get photoFilter => throw _privateConstructorUsedError;
  ItemsSort get sort => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get parentId => throw _privateConstructorUsedError;
  bool get negateTags => throw _privateConstructorUsedError;
  List<String> get customFieldFilters => throw _privateConstructorUsedError;
  List<String> get itemTypes => throw _privateConstructorUsedError;
  List<String> get assignedModules => throw _privateConstructorUsedError;

  /// Create a copy of ItemsQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemsQueryCopyWith<ItemsQuery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemsQueryCopyWith<$Res> {
  factory $ItemsQueryCopyWith(
    ItemsQuery value,
    $Res Function(ItemsQuery) then,
  ) = _$ItemsQueryCopyWithImpl<$Res, ItemsQuery>;
  @useResult
  $Res call({
    String search,
    List<String> locationIds,
    List<String> tagIds,
    bool includeArchived,
    PhotoFilter photoFilter,
    ItemsSort sort,
    int page,
    int pageSize,
    @JsonKey(includeIfNull: false) String? parentId,
    bool negateTags,
    List<String> customFieldFilters,
    List<String> itemTypes,
    List<String> assignedModules,
  });
}

/// @nodoc
class _$ItemsQueryCopyWithImpl<$Res, $Val extends ItemsQuery>
    implements $ItemsQueryCopyWith<$Res> {
  _$ItemsQueryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemsQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? search = null,
    Object? locationIds = null,
    Object? tagIds = null,
    Object? includeArchived = null,
    Object? photoFilter = null,
    Object? sort = null,
    Object? page = null,
    Object? pageSize = null,
    Object? parentId = freezed,
    Object? negateTags = null,
    Object? customFieldFilters = null,
    Object? itemTypes = null,
    Object? assignedModules = null,
  }) {
    return _then(
      _value.copyWith(
            search: null == search
                ? _value.search
                : search // ignore: cast_nullable_to_non_nullable
                      as String,
            locationIds: null == locationIds
                ? _value.locationIds
                : locationIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            tagIds: null == tagIds
                ? _value.tagIds
                : tagIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            includeArchived: null == includeArchived
                ? _value.includeArchived
                : includeArchived // ignore: cast_nullable_to_non_nullable
                      as bool,
            photoFilter: null == photoFilter
                ? _value.photoFilter
                : photoFilter // ignore: cast_nullable_to_non_nullable
                      as PhotoFilter,
            sort: null == sort
                ? _value.sort
                : sort // ignore: cast_nullable_to_non_nullable
                      as ItemsSort,
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            pageSize: null == pageSize
                ? _value.pageSize
                : pageSize // ignore: cast_nullable_to_non_nullable
                      as int,
            parentId: freezed == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                      as String?,
            negateTags: null == negateTags
                ? _value.negateTags
                : negateTags // ignore: cast_nullable_to_non_nullable
                      as bool,
            customFieldFilters: null == customFieldFilters
                ? _value.customFieldFilters
                : customFieldFilters // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            itemTypes: null == itemTypes
                ? _value.itemTypes
                : itemTypes // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            assignedModules: null == assignedModules
                ? _value.assignedModules
                : assignedModules // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemsQueryImplCopyWith<$Res>
    implements $ItemsQueryCopyWith<$Res> {
  factory _$$ItemsQueryImplCopyWith(
    _$ItemsQueryImpl value,
    $Res Function(_$ItemsQueryImpl) then,
  ) = __$$ItemsQueryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String search,
    List<String> locationIds,
    List<String> tagIds,
    bool includeArchived,
    PhotoFilter photoFilter,
    ItemsSort sort,
    int page,
    int pageSize,
    @JsonKey(includeIfNull: false) String? parentId,
    bool negateTags,
    List<String> customFieldFilters,
    List<String> itemTypes,
    List<String> assignedModules,
  });
}

/// @nodoc
class __$$ItemsQueryImplCopyWithImpl<$Res>
    extends _$ItemsQueryCopyWithImpl<$Res, _$ItemsQueryImpl>
    implements _$$ItemsQueryImplCopyWith<$Res> {
  __$$ItemsQueryImplCopyWithImpl(
    _$ItemsQueryImpl _value,
    $Res Function(_$ItemsQueryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemsQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? search = null,
    Object? locationIds = null,
    Object? tagIds = null,
    Object? includeArchived = null,
    Object? photoFilter = null,
    Object? sort = null,
    Object? page = null,
    Object? pageSize = null,
    Object? parentId = freezed,
    Object? negateTags = null,
    Object? customFieldFilters = null,
    Object? itemTypes = null,
    Object? assignedModules = null,
  }) {
    return _then(
      _$ItemsQueryImpl(
        search: null == search
            ? _value.search
            : search // ignore: cast_nullable_to_non_nullable
                  as String,
        locationIds: null == locationIds
            ? _value._locationIds
            : locationIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        tagIds: null == tagIds
            ? _value._tagIds
            : tagIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        includeArchived: null == includeArchived
            ? _value.includeArchived
            : includeArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
        photoFilter: null == photoFilter
            ? _value.photoFilter
            : photoFilter // ignore: cast_nullable_to_non_nullable
                  as PhotoFilter,
        sort: null == sort
            ? _value.sort
            : sort // ignore: cast_nullable_to_non_nullable
                  as ItemsSort,
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _value.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
        parentId: freezed == parentId
            ? _value.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        negateTags: null == negateTags
            ? _value.negateTags
            : negateTags // ignore: cast_nullable_to_non_nullable
                  as bool,
        customFieldFilters: null == customFieldFilters
            ? _value._customFieldFilters
            : customFieldFilters // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        itemTypes: null == itemTypes
            ? _value._itemTypes
            : itemTypes // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        assignedModules: null == assignedModules
            ? _value._assignedModules
            : assignedModules // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc

class _$ItemsQueryImpl extends _ItemsQuery {
  const _$ItemsQueryImpl({
    this.search = '',
    final List<String> locationIds = const <String>[],
    final List<String> tagIds = const <String>[],
    this.includeArchived = false,
    this.photoFilter = PhotoFilter.any,
    this.sort = ItemsSort.newest,
    this.page = 1,
    this.pageSize = 25,
    @JsonKey(includeIfNull: false) this.parentId,
    this.negateTags = false,
    final List<String> customFieldFilters = const <String>[],
    final List<String> itemTypes = const <String>[],
    final List<String> assignedModules = const <String>[],
  }) : _locationIds = locationIds,
       _tagIds = tagIds,
       _customFieldFilters = customFieldFilters,
       _itemTypes = itemTypes,
       _assignedModules = assignedModules,
       super._();

  @override
  @JsonKey()
  final String search;
  final List<String> _locationIds;
  @override
  @JsonKey()
  List<String> get locationIds {
    if (_locationIds is EqualUnmodifiableListView) return _locationIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_locationIds);
  }

  final List<String> _tagIds;
  @override
  @JsonKey()
  List<String> get tagIds {
    if (_tagIds is EqualUnmodifiableListView) return _tagIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tagIds);
  }

  @override
  @JsonKey()
  final bool includeArchived;
  @override
  @JsonKey()
  final PhotoFilter photoFilter;
  @override
  @JsonKey()
  final ItemsSort sort;
  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int pageSize;
  @override
  @JsonKey(includeIfNull: false)
  final String? parentId;
  @override
  @JsonKey()
  final bool negateTags;
  final List<String> _customFieldFilters;
  @override
  @JsonKey()
  List<String> get customFieldFilters {
    if (_customFieldFilters is EqualUnmodifiableListView)
      return _customFieldFilters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_customFieldFilters);
  }

  final List<String> _itemTypes;
  @override
  @JsonKey()
  List<String> get itemTypes {
    if (_itemTypes is EqualUnmodifiableListView) return _itemTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_itemTypes);
  }

  final List<String> _assignedModules;
  @override
  @JsonKey()
  List<String> get assignedModules {
    if (_assignedModules is EqualUnmodifiableListView) return _assignedModules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_assignedModules);
  }

  @override
  String toString() {
    return 'ItemsQuery(search: $search, locationIds: $locationIds, tagIds: $tagIds, includeArchived: $includeArchived, photoFilter: $photoFilter, sort: $sort, page: $page, pageSize: $pageSize, parentId: $parentId, negateTags: $negateTags, customFieldFilters: $customFieldFilters, itemTypes: $itemTypes, assignedModules: $assignedModules)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemsQueryImpl &&
            (identical(other.search, search) || other.search == search) &&
            const DeepCollectionEquality().equals(
              other._locationIds,
              _locationIds,
            ) &&
            const DeepCollectionEquality().equals(other._tagIds, _tagIds) &&
            (identical(other.includeArchived, includeArchived) ||
                other.includeArchived == includeArchived) &&
            (identical(other.photoFilter, photoFilter) ||
                other.photoFilter == photoFilter) &&
            (identical(other.sort, sort) || other.sort == sort) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.negateTags, negateTags) ||
                other.negateTags == negateTags) &&
            const DeepCollectionEquality().equals(
              other._customFieldFilters,
              _customFieldFilters,
            ) &&
            const DeepCollectionEquality().equals(
              other._itemTypes,
              _itemTypes,
            ) &&
            const DeepCollectionEquality().equals(
              other._assignedModules,
              _assignedModules,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    search,
    const DeepCollectionEquality().hash(_locationIds),
    const DeepCollectionEquality().hash(_tagIds),
    includeArchived,
    photoFilter,
    sort,
    page,
    pageSize,
    parentId,
    negateTags,
    const DeepCollectionEquality().hash(_customFieldFilters),
    const DeepCollectionEquality().hash(_itemTypes),
    const DeepCollectionEquality().hash(_assignedModules),
  );

  /// Create a copy of ItemsQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemsQueryImplCopyWith<_$ItemsQueryImpl> get copyWith =>
      __$$ItemsQueryImplCopyWithImpl<_$ItemsQueryImpl>(this, _$identity);
}

abstract class _ItemsQuery extends ItemsQuery {
  const factory _ItemsQuery({
    final String search,
    final List<String> locationIds,
    final List<String> tagIds,
    final bool includeArchived,
    final PhotoFilter photoFilter,
    final ItemsSort sort,
    final int page,
    final int pageSize,
    @JsonKey(includeIfNull: false) final String? parentId,
    final bool negateTags,
    final List<String> customFieldFilters,
    final List<String> itemTypes,
    final List<String> assignedModules,
  }) = _$ItemsQueryImpl;
  const _ItemsQuery._() : super._();

  @override
  String get search;
  @override
  List<String> get locationIds;
  @override
  List<String> get tagIds;
  @override
  bool get includeArchived;
  @override
  PhotoFilter get photoFilter;
  @override
  ItemsSort get sort;
  @override
  int get page;
  @override
  int get pageSize;
  @override
  @JsonKey(includeIfNull: false)
  String? get parentId;
  @override
  bool get negateTags;
  @override
  List<String> get customFieldFilters;
  @override
  List<String> get itemTypes;
  @override
  List<String> get assignedModules;

  /// Create a copy of ItemsQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemsQueryImplCopyWith<_$ItemsQueryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BulkEditRequest _$BulkEditRequestFromJson(Map<String, dynamic> json) {
  return _BulkEditRequest.fromJson(json);
}

/// @nodoc
mixin _$BulkEditRequest {
  List<String> get itemIds => throw _privateConstructorUsedError;
  BulkEditAction get action => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;

  /// Serializes this BulkEditRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BulkEditRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BulkEditRequestCopyWith<BulkEditRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BulkEditRequestCopyWith<$Res> {
  factory $BulkEditRequestCopyWith(
    BulkEditRequest value,
    $Res Function(BulkEditRequest) then,
  ) = _$BulkEditRequestCopyWithImpl<$Res, BulkEditRequest>;
  @useResult
  $Res call({List<String> itemIds, BulkEditAction action, String value});
}

/// @nodoc
class _$BulkEditRequestCopyWithImpl<$Res, $Val extends BulkEditRequest>
    implements $BulkEditRequestCopyWith<$Res> {
  _$BulkEditRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BulkEditRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemIds = null,
    Object? action = null,
    Object? value = null,
  }) {
    return _then(
      _value.copyWith(
            itemIds: null == itemIds
                ? _value.itemIds
                : itemIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            action: null == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as BulkEditAction,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BulkEditRequestImplCopyWith<$Res>
    implements $BulkEditRequestCopyWith<$Res> {
  factory _$$BulkEditRequestImplCopyWith(
    _$BulkEditRequestImpl value,
    $Res Function(_$BulkEditRequestImpl) then,
  ) = __$$BulkEditRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<String> itemIds, BulkEditAction action, String value});
}

/// @nodoc
class __$$BulkEditRequestImplCopyWithImpl<$Res>
    extends _$BulkEditRequestCopyWithImpl<$Res, _$BulkEditRequestImpl>
    implements _$$BulkEditRequestImplCopyWith<$Res> {
  __$$BulkEditRequestImplCopyWithImpl(
    _$BulkEditRequestImpl _value,
    $Res Function(_$BulkEditRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BulkEditRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemIds = null,
    Object? action = null,
    Object? value = null,
  }) {
    return _then(
      _$BulkEditRequestImpl(
        itemIds: null == itemIds
            ? _value._itemIds
            : itemIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        action: null == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as BulkEditAction,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BulkEditRequestImpl implements _BulkEditRequest {
  const _$BulkEditRequestImpl({
    required final List<String> itemIds,
    required this.action,
    required this.value,
  }) : _itemIds = itemIds;

  factory _$BulkEditRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$BulkEditRequestImplFromJson(json);

  final List<String> _itemIds;
  @override
  List<String> get itemIds {
    if (_itemIds is EqualUnmodifiableListView) return _itemIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_itemIds);
  }

  @override
  final BulkEditAction action;
  @override
  final String value;

  @override
  String toString() {
    return 'BulkEditRequest(itemIds: $itemIds, action: $action, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BulkEditRequestImpl &&
            const DeepCollectionEquality().equals(other._itemIds, _itemIds) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_itemIds),
    action,
    value,
  );

  /// Create a copy of BulkEditRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BulkEditRequestImplCopyWith<_$BulkEditRequestImpl> get copyWith =>
      __$$BulkEditRequestImplCopyWithImpl<_$BulkEditRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BulkEditRequestImplToJson(this);
  }
}

abstract class _BulkEditRequest implements BulkEditRequest {
  const factory _BulkEditRequest({
    required final List<String> itemIds,
    required final BulkEditAction action,
    required final String value,
  }) = _$BulkEditRequestImpl;

  factory _BulkEditRequest.fromJson(Map<String, dynamic> json) =
      _$BulkEditRequestImpl.fromJson;

  @override
  List<String> get itemIds;
  @override
  BulkEditAction get action;
  @override
  String get value;

  /// Create a copy of BulkEditRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BulkEditRequestImplCopyWith<_$BulkEditRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BulkEditResult _$BulkEditResultFromJson(Map<String, dynamic> json) {
  return _BulkEditResult.fromJson(json);
}

/// @nodoc
mixin _$BulkEditResult {
  int get updated => throw _privateConstructorUsedError;

  /// Ids sent; `requested - updated` matched no item of the collection.
  int get requested => throw _privateConstructorUsedError;
  List<String> get errors => throw _privateConstructorUsedError;

  /// Serializes this BulkEditResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BulkEditResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BulkEditResultCopyWith<BulkEditResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BulkEditResultCopyWith<$Res> {
  factory $BulkEditResultCopyWith(
    BulkEditResult value,
    $Res Function(BulkEditResult) then,
  ) = _$BulkEditResultCopyWithImpl<$Res, BulkEditResult>;
  @useResult
  $Res call({int updated, int requested, List<String> errors});
}

/// @nodoc
class _$BulkEditResultCopyWithImpl<$Res, $Val extends BulkEditResult>
    implements $BulkEditResultCopyWith<$Res> {
  _$BulkEditResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BulkEditResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? updated = null,
    Object? requested = null,
    Object? errors = null,
  }) {
    return _then(
      _value.copyWith(
            updated: null == updated
                ? _value.updated
                : updated // ignore: cast_nullable_to_non_nullable
                      as int,
            requested: null == requested
                ? _value.requested
                : requested // ignore: cast_nullable_to_non_nullable
                      as int,
            errors: null == errors
                ? _value.errors
                : errors // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BulkEditResultImplCopyWith<$Res>
    implements $BulkEditResultCopyWith<$Res> {
  factory _$$BulkEditResultImplCopyWith(
    _$BulkEditResultImpl value,
    $Res Function(_$BulkEditResultImpl) then,
  ) = __$$BulkEditResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int updated, int requested, List<String> errors});
}

/// @nodoc
class __$$BulkEditResultImplCopyWithImpl<$Res>
    extends _$BulkEditResultCopyWithImpl<$Res, _$BulkEditResultImpl>
    implements _$$BulkEditResultImplCopyWith<$Res> {
  __$$BulkEditResultImplCopyWithImpl(
    _$BulkEditResultImpl _value,
    $Res Function(_$BulkEditResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BulkEditResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? updated = null,
    Object? requested = null,
    Object? errors = null,
  }) {
    return _then(
      _$BulkEditResultImpl(
        updated: null == updated
            ? _value.updated
            : updated // ignore: cast_nullable_to_non_nullable
                  as int,
        requested: null == requested
            ? _value.requested
            : requested // ignore: cast_nullable_to_non_nullable
                  as int,
        errors: null == errors
            ? _value._errors
            : errors // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BulkEditResultImpl implements _BulkEditResult {
  const _$BulkEditResultImpl({
    this.updated = 0,
    this.requested = 0,
    final List<String> errors = const <String>[],
  }) : _errors = errors;

  factory _$BulkEditResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$BulkEditResultImplFromJson(json);

  @override
  @JsonKey()
  final int updated;

  /// Ids sent; `requested - updated` matched no item of the collection.
  @override
  @JsonKey()
  final int requested;
  final List<String> _errors;
  @override
  @JsonKey()
  List<String> get errors {
    if (_errors is EqualUnmodifiableListView) return _errors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_errors);
  }

  @override
  String toString() {
    return 'BulkEditResult(updated: $updated, requested: $requested, errors: $errors)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BulkEditResultImpl &&
            (identical(other.updated, updated) || other.updated == updated) &&
            (identical(other.requested, requested) ||
                other.requested == requested) &&
            const DeepCollectionEquality().equals(other._errors, _errors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    updated,
    requested,
    const DeepCollectionEquality().hash(_errors),
  );

  /// Create a copy of BulkEditResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BulkEditResultImplCopyWith<_$BulkEditResultImpl> get copyWith =>
      __$$BulkEditResultImplCopyWithImpl<_$BulkEditResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BulkEditResultImplToJson(this);
  }
}

abstract class _BulkEditResult implements BulkEditResult {
  const factory _BulkEditResult({
    final int updated,
    final int requested,
    final List<String> errors,
  }) = _$BulkEditResultImpl;

  factory _BulkEditResult.fromJson(Map<String, dynamic> json) =
      _$BulkEditResultImpl.fromJson;

  @override
  int get updated;

  /// Ids sent; `requested - updated` matched no item of the collection.
  @override
  int get requested;
  @override
  List<String> get errors;

  /// Create a copy of BulkEditResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BulkEditResultImplCopyWith<_$BulkEditResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ItemPathEntry _$ItemPathEntryFromJson(Map<String, dynamic> json) {
  return _ItemPathEntry.fromJson(json);
}

/// @nodoc
mixin _$ItemPathEntry {
  ItemPathEntryType get type => throw _privateConstructorUsedError;
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this ItemPathEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemPathEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemPathEntryCopyWith<ItemPathEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemPathEntryCopyWith<$Res> {
  factory $ItemPathEntryCopyWith(
    ItemPathEntry value,
    $Res Function(ItemPathEntry) then,
  ) = _$ItemPathEntryCopyWithImpl<$Res, ItemPathEntry>;
  @useResult
  $Res call({ItemPathEntryType type, String id, String name});
}

/// @nodoc
class _$ItemPathEntryCopyWithImpl<$Res, $Val extends ItemPathEntry>
    implements $ItemPathEntryCopyWith<$Res> {
  _$ItemPathEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemPathEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = null, Object? id = null, Object? name = null}) {
    return _then(
      _value.copyWith(
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as ItemPathEntryType,
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemPathEntryImplCopyWith<$Res>
    implements $ItemPathEntryCopyWith<$Res> {
  factory _$$ItemPathEntryImplCopyWith(
    _$ItemPathEntryImpl value,
    $Res Function(_$ItemPathEntryImpl) then,
  ) = __$$ItemPathEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ItemPathEntryType type, String id, String name});
}

/// @nodoc
class __$$ItemPathEntryImplCopyWithImpl<$Res>
    extends _$ItemPathEntryCopyWithImpl<$Res, _$ItemPathEntryImpl>
    implements _$$ItemPathEntryImplCopyWith<$Res> {
  __$$ItemPathEntryImplCopyWithImpl(
    _$ItemPathEntryImpl _value,
    $Res Function(_$ItemPathEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemPathEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = null, Object? id = null, Object? name = null}) {
    return _then(
      _$ItemPathEntryImpl(
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ItemPathEntryType,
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
class _$ItemPathEntryImpl implements _ItemPathEntry {
  const _$ItemPathEntryImpl({
    required this.type,
    required this.id,
    required this.name,
  });

  factory _$ItemPathEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemPathEntryImplFromJson(json);

  @override
  final ItemPathEntryType type;
  @override
  final String id;
  @override
  final String name;

  @override
  String toString() {
    return 'ItemPathEntry(type: $type, id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemPathEntryImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, id, name);

  /// Create a copy of ItemPathEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemPathEntryImplCopyWith<_$ItemPathEntryImpl> get copyWith =>
      __$$ItemPathEntryImplCopyWithImpl<_$ItemPathEntryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemPathEntryImplToJson(this);
  }
}

abstract class _ItemPathEntry implements ItemPathEntry {
  const factory _ItemPathEntry({
    required final ItemPathEntryType type,
    required final String id,
    required final String name,
  }) = _$ItemPathEntryImpl;

  factory _ItemPathEntry.fromJson(Map<String, dynamic> json) =
      _$ItemPathEntryImpl.fromJson;

  @override
  ItemPathEntryType get type;
  @override
  String get id;
  @override
  String get name;

  /// Create a copy of ItemPathEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemPathEntryImplCopyWith<_$ItemPathEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MaintenanceEntrySummary _$MaintenanceEntrySummaryFromJson(
  Map<String, dynamic> json,
) {
  return _MaintenanceEntrySummary.fromJson(json);
}

/// @nodoc
mixin _$MaintenanceEntrySummary {
  String get id => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get completedDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get scheduledDate => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get cost => throw _privateConstructorUsedError;
  int get recurringIntervalDays => throw _privateConstructorUsedError;
  String? get itemName => throw _privateConstructorUsedError;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  int? get version => throw _privateConstructorUsedError;

  /// Serializes this MaintenanceEntrySummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MaintenanceEntrySummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MaintenanceEntrySummaryCopyWith<MaintenanceEntrySummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaintenanceEntrySummaryCopyWith<$Res> {
  factory $MaintenanceEntrySummaryCopyWith(
    MaintenanceEntrySummary value,
    $Res Function(MaintenanceEntrySummary) then,
  ) = _$MaintenanceEntrySummaryCopyWithImpl<$Res, MaintenanceEntrySummary>;
  @useResult
  $Res call({
    String id,
    String itemId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? completedDate,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? scheduledDate,
    String name,
    String? description,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num cost,
    int recurringIntervalDays,
    String? itemName,
    int? version,
  });
}

/// @nodoc
class _$MaintenanceEntrySummaryCopyWithImpl<
  $Res,
  $Val extends MaintenanceEntrySummary
>
    implements $MaintenanceEntrySummaryCopyWith<$Res> {
  _$MaintenanceEntrySummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MaintenanceEntrySummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? completedDate = freezed,
    Object? scheduledDate = freezed,
    Object? name = null,
    Object? description = freezed,
    Object? cost = null,
    Object? recurringIntervalDays = null,
    Object? itemName = freezed,
    Object? version = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            completedDate: freezed == completedDate
                ? _value.completedDate
                : completedDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            scheduledDate: freezed == scheduledDate
                ? _value.scheduledDate
                : scheduledDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            cost: null == cost
                ? _value.cost
                : cost // ignore: cast_nullable_to_non_nullable
                      as num,
            recurringIntervalDays: null == recurringIntervalDays
                ? _value.recurringIntervalDays
                : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
                      as int,
            itemName: freezed == itemName
                ? _value.itemName
                : itemName // ignore: cast_nullable_to_non_nullable
                      as String?,
            version: freezed == version
                ? _value.version
                : version // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MaintenanceEntrySummaryImplCopyWith<$Res>
    implements $MaintenanceEntrySummaryCopyWith<$Res> {
  factory _$$MaintenanceEntrySummaryImplCopyWith(
    _$MaintenanceEntrySummaryImpl value,
    $Res Function(_$MaintenanceEntrySummaryImpl) then,
  ) = __$$MaintenanceEntrySummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String itemId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? completedDate,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? scheduledDate,
    String name,
    String? description,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num cost,
    int recurringIntervalDays,
    String? itemName,
    int? version,
  });
}

/// @nodoc
class __$$MaintenanceEntrySummaryImplCopyWithImpl<$Res>
    extends
        _$MaintenanceEntrySummaryCopyWithImpl<
          $Res,
          _$MaintenanceEntrySummaryImpl
        >
    implements _$$MaintenanceEntrySummaryImplCopyWith<$Res> {
  __$$MaintenanceEntrySummaryImplCopyWithImpl(
    _$MaintenanceEntrySummaryImpl _value,
    $Res Function(_$MaintenanceEntrySummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MaintenanceEntrySummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? completedDate = freezed,
    Object? scheduledDate = freezed,
    Object? name = null,
    Object? description = freezed,
    Object? cost = null,
    Object? recurringIntervalDays = null,
    Object? itemName = freezed,
    Object? version = freezed,
  }) {
    return _then(
      _$MaintenanceEntrySummaryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        completedDate: freezed == completedDate
            ? _value.completedDate
            : completedDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        scheduledDate: freezed == scheduledDate
            ? _value.scheduledDate
            : scheduledDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        cost: null == cost
            ? _value.cost
            : cost // ignore: cast_nullable_to_non_nullable
                  as num,
        recurringIntervalDays: null == recurringIntervalDays
            ? _value.recurringIntervalDays
            : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
                  as int,
        itemName: freezed == itemName
            ? _value.itemName
            : itemName // ignore: cast_nullable_to_non_nullable
                  as String?,
        version: freezed == version
            ? _value.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MaintenanceEntrySummaryImpl implements _MaintenanceEntrySummary {
  const _$MaintenanceEntrySummaryImpl({
    required this.id,
    required this.itemId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.completedDate,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.scheduledDate,
    required this.name,
    this.description,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) this.cost = 0,
    this.recurringIntervalDays = 0,
    this.itemName,
    this.version,
  });

  factory _$MaintenanceEntrySummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$MaintenanceEntrySummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String itemId;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? completedDate;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? scheduledDate;
  @override
  final String name;
  @override
  final String? description;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  final num cost;
  @override
  @JsonKey()
  final int recurringIntervalDays;
  @override
  final String? itemName;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  @override
  final int? version;

  @override
  String toString() {
    return 'MaintenanceEntrySummary(id: $id, itemId: $itemId, completedDate: $completedDate, scheduledDate: $scheduledDate, name: $name, description: $description, cost: $cost, recurringIntervalDays: $recurringIntervalDays, itemName: $itemName, version: $version)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaintenanceEntrySummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.completedDate, completedDate) ||
                other.completedDate == completedDate) &&
            (identical(other.scheduledDate, scheduledDate) ||
                other.scheduledDate == scheduledDate) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.cost, cost) || other.cost == cost) &&
            (identical(other.recurringIntervalDays, recurringIntervalDays) ||
                other.recurringIntervalDays == recurringIntervalDays) &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.version, version) || other.version == version));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    itemId,
    completedDate,
    scheduledDate,
    name,
    description,
    cost,
    recurringIntervalDays,
    itemName,
    version,
  );

  /// Create a copy of MaintenanceEntrySummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MaintenanceEntrySummaryImplCopyWith<_$MaintenanceEntrySummaryImpl>
  get copyWith =>
      __$$MaintenanceEntrySummaryImplCopyWithImpl<
        _$MaintenanceEntrySummaryImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MaintenanceEntrySummaryImplToJson(this);
  }
}

abstract class _MaintenanceEntrySummary implements MaintenanceEntrySummary {
  const factory _MaintenanceEntrySummary({
    required final String id,
    required final String itemId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? completedDate,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? scheduledDate,
    required final String name,
    final String? description,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) final num cost,
    final int recurringIntervalDays,
    final String? itemName,
    final int? version,
  }) = _$MaintenanceEntrySummaryImpl;

  factory _MaintenanceEntrySummary.fromJson(Map<String, dynamic> json) =
      _$MaintenanceEntrySummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get itemId;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get completedDate;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get scheduledDate;
  @override
  String get name;
  @override
  String? get description;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get cost;
  @override
  int get recurringIntervalDays;
  @override
  String? get itemName;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  @override
  int? get version;

  /// Create a copy of MaintenanceEntrySummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MaintenanceEntrySummaryImplCopyWith<_$MaintenanceEntrySummaryImpl>
  get copyWith => throw _privateConstructorUsedError;
}

MaintenancePage _$MaintenancePageFromJson(Map<String, dynamic> json) {
  return _MaintenancePage.fromJson(json);
}

/// @nodoc
mixin _$MaintenancePage {
  List<MaintenanceEntrySummary> get items => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;

  /// Serializes this MaintenancePage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MaintenancePage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MaintenancePageCopyWith<MaintenancePage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaintenancePageCopyWith<$Res> {
  factory $MaintenancePageCopyWith(
    MaintenancePage value,
    $Res Function(MaintenancePage) then,
  ) = _$MaintenancePageCopyWithImpl<$Res, MaintenancePage>;
  @useResult
  $Res call({
    List<MaintenanceEntrySummary> items,
    int total,
    int page,
    int pageSize,
  });
}

/// @nodoc
class _$MaintenancePageCopyWithImpl<$Res, $Val extends MaintenancePage>
    implements $MaintenancePageCopyWith<$Res> {
  _$MaintenancePageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MaintenancePage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<MaintenanceEntrySummary>,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            pageSize: null == pageSize
                ? _value.pageSize
                : pageSize // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MaintenancePageImplCopyWith<$Res>
    implements $MaintenancePageCopyWith<$Res> {
  factory _$$MaintenancePageImplCopyWith(
    _$MaintenancePageImpl value,
    $Res Function(_$MaintenancePageImpl) then,
  ) = __$$MaintenancePageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<MaintenanceEntrySummary> items,
    int total,
    int page,
    int pageSize,
  });
}

/// @nodoc
class __$$MaintenancePageImplCopyWithImpl<$Res>
    extends _$MaintenancePageCopyWithImpl<$Res, _$MaintenancePageImpl>
    implements _$$MaintenancePageImplCopyWith<$Res> {
  __$$MaintenancePageImplCopyWithImpl(
    _$MaintenancePageImpl _value,
    $Res Function(_$MaintenancePageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MaintenancePage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _$MaintenancePageImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<MaintenanceEntrySummary>,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _value.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MaintenancePageImpl implements _MaintenancePage {
  const _$MaintenancePageImpl({
    final List<MaintenanceEntrySummary> items = const [],
    this.total = 0,
    this.page = 1,
    this.pageSize = 25,
  }) : _items = items;

  factory _$MaintenancePageImpl.fromJson(Map<String, dynamic> json) =>
      _$$MaintenancePageImplFromJson(json);

  final List<MaintenanceEntrySummary> _items;
  @override
  @JsonKey()
  List<MaintenanceEntrySummary> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final int total;
  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int pageSize;

  @override
  String toString() {
    return 'MaintenancePage(items: $items, total: $total, page: $page, pageSize: $pageSize)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaintenancePageImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_items),
    total,
    page,
    pageSize,
  );

  /// Create a copy of MaintenancePage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MaintenancePageImplCopyWith<_$MaintenancePageImpl> get copyWith =>
      __$$MaintenancePageImplCopyWithImpl<_$MaintenancePageImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MaintenancePageImplToJson(this);
  }
}

abstract class _MaintenancePage implements MaintenancePage {
  const factory _MaintenancePage({
    final List<MaintenanceEntrySummary> items,
    final int total,
    final int page,
    final int pageSize,
  }) = _$MaintenancePageImpl;

  factory _MaintenancePage.fromJson(Map<String, dynamic> json) =
      _$MaintenancePageImpl.fromJson;

  @override
  List<MaintenanceEntrySummary> get items;
  @override
  int get total;
  @override
  int get page;
  @override
  int get pageSize;

  /// Create a copy of MaintenancePage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MaintenancePageImplCopyWith<_$MaintenancePageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ItemCreateRequest _$ItemCreateRequestFromJson(Map<String, dynamic> json) {
  return _ItemCreateRequest.fromJson(json);
}

/// @nodoc
mixin _$ItemCreateRequest {
  @JsonKey(includeIfNull: false)
  String? get parentId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get locationId => throw _privateConstructorUsedError;
  List<String> get tagIds => throw _privateConstructorUsedError;
  String get serialNumber => throw _privateConstructorUsedError;
  String get itemType => throw _privateConstructorUsedError;
  String get condition => throw _privateConstructorUsedError;
  bool get skipDuplicateCheck => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get barcode => throw _privateConstructorUsedError;

  /// Serializes this ItemCreateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemCreateRequestCopyWith<ItemCreateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemCreateRequestCopyWith<$Res> {
  factory $ItemCreateRequestCopyWith(
    ItemCreateRequest value,
    $Res Function(ItemCreateRequest) then,
  ) = _$ItemCreateRequestCopyWithImpl<$Res, ItemCreateRequest>;
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) String? parentId,
    String name,
    int quantity,
    String description,
    String locationId,
    List<String> tagIds,
    String serialNumber,
    String itemType,
    String condition,
    bool skipDuplicateCheck,
    @JsonKey(includeIfNull: false) String? barcode,
  });
}

/// @nodoc
class _$ItemCreateRequestCopyWithImpl<$Res, $Val extends ItemCreateRequest>
    implements $ItemCreateRequestCopyWith<$Res> {
  _$ItemCreateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parentId = freezed,
    Object? name = null,
    Object? quantity = null,
    Object? description = null,
    Object? locationId = null,
    Object? tagIds = null,
    Object? serialNumber = null,
    Object? itemType = null,
    Object? condition = null,
    Object? skipDuplicateCheck = null,
    Object? barcode = freezed,
  }) {
    return _then(
      _value.copyWith(
            parentId: freezed == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            locationId: null == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String,
            tagIds: null == tagIds
                ? _value.tagIds
                : tagIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            serialNumber: null == serialNumber
                ? _value.serialNumber
                : serialNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            itemType: null == itemType
                ? _value.itemType
                : itemType // ignore: cast_nullable_to_non_nullable
                      as String,
            condition: null == condition
                ? _value.condition
                : condition // ignore: cast_nullable_to_non_nullable
                      as String,
            skipDuplicateCheck: null == skipDuplicateCheck
                ? _value.skipDuplicateCheck
                : skipDuplicateCheck // ignore: cast_nullable_to_non_nullable
                      as bool,
            barcode: freezed == barcode
                ? _value.barcode
                : barcode // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemCreateRequestImplCopyWith<$Res>
    implements $ItemCreateRequestCopyWith<$Res> {
  factory _$$ItemCreateRequestImplCopyWith(
    _$ItemCreateRequestImpl value,
    $Res Function(_$ItemCreateRequestImpl) then,
  ) = __$$ItemCreateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) String? parentId,
    String name,
    int quantity,
    String description,
    String locationId,
    List<String> tagIds,
    String serialNumber,
    String itemType,
    String condition,
    bool skipDuplicateCheck,
    @JsonKey(includeIfNull: false) String? barcode,
  });
}

/// @nodoc
class __$$ItemCreateRequestImplCopyWithImpl<$Res>
    extends _$ItemCreateRequestCopyWithImpl<$Res, _$ItemCreateRequestImpl>
    implements _$$ItemCreateRequestImplCopyWith<$Res> {
  __$$ItemCreateRequestImplCopyWithImpl(
    _$ItemCreateRequestImpl _value,
    $Res Function(_$ItemCreateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parentId = freezed,
    Object? name = null,
    Object? quantity = null,
    Object? description = null,
    Object? locationId = null,
    Object? tagIds = null,
    Object? serialNumber = null,
    Object? itemType = null,
    Object? condition = null,
    Object? skipDuplicateCheck = null,
    Object? barcode = freezed,
  }) {
    return _then(
      _$ItemCreateRequestImpl(
        parentId: freezed == parentId
            ? _value.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        locationId: null == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String,
        tagIds: null == tagIds
            ? _value._tagIds
            : tagIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        serialNumber: null == serialNumber
            ? _value.serialNumber
            : serialNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        itemType: null == itemType
            ? _value.itemType
            : itemType // ignore: cast_nullable_to_non_nullable
                  as String,
        condition: null == condition
            ? _value.condition
            : condition // ignore: cast_nullable_to_non_nullable
                  as String,
        skipDuplicateCheck: null == skipDuplicateCheck
            ? _value.skipDuplicateCheck
            : skipDuplicateCheck // ignore: cast_nullable_to_non_nullable
                  as bool,
        barcode: freezed == barcode
            ? _value.barcode
            : barcode // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemCreateRequestImpl implements _ItemCreateRequest {
  const _$ItemCreateRequestImpl({
    @JsonKey(includeIfNull: false) this.parentId,
    required this.name,
    this.quantity = 1,
    this.description = '',
    required this.locationId,
    final List<String> tagIds = const <String>[],
    this.serialNumber = '',
    this.itemType = '',
    this.condition = '',
    this.skipDuplicateCheck = false,
    @JsonKey(includeIfNull: false) this.barcode,
  }) : _tagIds = tagIds;

  factory _$ItemCreateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemCreateRequestImplFromJson(json);

  @override
  @JsonKey(includeIfNull: false)
  final String? parentId;
  @override
  final String name;
  @override
  @JsonKey()
  final int quantity;
  @override
  @JsonKey()
  final String description;
  @override
  final String locationId;
  final List<String> _tagIds;
  @override
  @JsonKey()
  List<String> get tagIds {
    if (_tagIds is EqualUnmodifiableListView) return _tagIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tagIds);
  }

  @override
  @JsonKey()
  final String serialNumber;
  @override
  @JsonKey()
  final String itemType;
  @override
  @JsonKey()
  final String condition;
  @override
  @JsonKey()
  final bool skipDuplicateCheck;
  @override
  @JsonKey(includeIfNull: false)
  final String? barcode;

  @override
  String toString() {
    return 'ItemCreateRequest(parentId: $parentId, name: $name, quantity: $quantity, description: $description, locationId: $locationId, tagIds: $tagIds, serialNumber: $serialNumber, itemType: $itemType, condition: $condition, skipDuplicateCheck: $skipDuplicateCheck, barcode: $barcode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemCreateRequestImpl &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            const DeepCollectionEquality().equals(other._tagIds, _tagIds) &&
            (identical(other.serialNumber, serialNumber) ||
                other.serialNumber == serialNumber) &&
            (identical(other.itemType, itemType) ||
                other.itemType == itemType) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.skipDuplicateCheck, skipDuplicateCheck) ||
                other.skipDuplicateCheck == skipDuplicateCheck) &&
            (identical(other.barcode, barcode) || other.barcode == barcode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    parentId,
    name,
    quantity,
    description,
    locationId,
    const DeepCollectionEquality().hash(_tagIds),
    serialNumber,
    itemType,
    condition,
    skipDuplicateCheck,
    barcode,
  );

  /// Create a copy of ItemCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemCreateRequestImplCopyWith<_$ItemCreateRequestImpl> get copyWith =>
      __$$ItemCreateRequestImplCopyWithImpl<_$ItemCreateRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemCreateRequestImplToJson(this);
  }
}

abstract class _ItemCreateRequest implements ItemCreateRequest {
  const factory _ItemCreateRequest({
    @JsonKey(includeIfNull: false) final String? parentId,
    required final String name,
    final int quantity,
    final String description,
    required final String locationId,
    final List<String> tagIds,
    final String serialNumber,
    final String itemType,
    final String condition,
    final bool skipDuplicateCheck,
    @JsonKey(includeIfNull: false) final String? barcode,
  }) = _$ItemCreateRequestImpl;

  factory _ItemCreateRequest.fromJson(Map<String, dynamic> json) =
      _$ItemCreateRequestImpl.fromJson;

  @override
  @JsonKey(includeIfNull: false)
  String? get parentId;
  @override
  String get name;
  @override
  int get quantity;
  @override
  String get description;
  @override
  String get locationId;
  @override
  List<String> get tagIds;
  @override
  String get serialNumber;
  @override
  String get itemType;
  @override
  String get condition;
  @override
  bool get skipDuplicateCheck;
  @override
  @JsonKey(includeIfNull: false)
  String? get barcode;

  /// Create a copy of ItemCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemCreateRequestImplCopyWith<_$ItemCreateRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ItemUpdateRequest _$ItemUpdateRequestFromJson(Map<String, dynamic> json) {
  return _ItemUpdateRequest.fromJson(json);
}

/// @nodoc
mixin _$ItemUpdateRequest {
  @JsonKey(includeIfNull: false)
  String? get parentId => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get assetId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  bool get insured => throw _privateConstructorUsedError;
  String get insuranceProvider => throw _privateConstructorUsedError;
  String get insurancePolicyNumber => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get insuranceStartDate => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get insuranceEndDate => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableNumFromJson,
    toJson: _nullableNumToJson,
    includeIfNull: false,
  )
  num? get insuranceValue => throw _privateConstructorUsedError;
  String get insuranceNotes => throw _privateConstructorUsedError;
  bool get archived => throw _privateConstructorUsedError;
  bool get syncChildItemsLocations => throw _privateConstructorUsedError;
  String get locationId => throw _privateConstructorUsedError;
  List<String> get tagIds => throw _privateConstructorUsedError;
  String get serialNumber => throw _privateConstructorUsedError;
  String get modelNumber => throw _privateConstructorUsedError;
  String get manufacturer => throw _privateConstructorUsedError;
  bool get lifetimeWarranty => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get warrantyExpires => throw _privateConstructorUsedError;
  String get warrantyDetails => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get purchaseTime => throw _privateConstructorUsedError;
  String get purchaseFrom => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableNumFromJson,
    toJson: _nullableNumToJson,
    includeIfNull: false,
  )
  num? get purchasePrice => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get soldTime => throw _privateConstructorUsedError;
  String get soldTo => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableNumFromJson,
    toJson: _nullableNumToJson,
    includeIfNull: false,
  )
  num? get soldPrice => throw _privateConstructorUsedError;
  String get soldNotes => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  List<ItemCustomField> get fields => throw _privateConstructorUsedError;
  String get itemType => throw _privateConstructorUsedError;
  String get condition => throw _privateConstructorUsedError;
  int get lowStockThreshold =>
      throw _privateConstructorUsedError; // The backend only runs its duplicate check when the name or serial
  // changed (IT8), so a rename can answer 409 [ItemDuplicateMatch]es; true
  // after the user chose "Save anyway". Offline replays always skip it.
  bool get skipDuplicateCheck => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get barcode => throw _privateConstructorUsedError;

  /// Serializes this ItemUpdateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemUpdateRequestCopyWith<ItemUpdateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemUpdateRequestCopyWith<$Res> {
  factory $ItemUpdateRequestCopyWith(
    ItemUpdateRequest value,
    $Res Function(ItemUpdateRequest) then,
  ) = _$ItemUpdateRequestCopyWithImpl<$Res, ItemUpdateRequest>;
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) String? parentId,
    @JsonKey(includeIfNull: false) String? assetId,
    String name,
    String description,
    int quantity,
    bool insured,
    String insuranceProvider,
    String insurancePolicyNumber,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? insuranceStartDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? insuranceEndDate,
    @JsonKey(
      fromJson: _nullableNumFromJson,
      toJson: _nullableNumToJson,
      includeIfNull: false,
    )
    num? insuranceValue,
    String insuranceNotes,
    bool archived,
    bool syncChildItemsLocations,
    String locationId,
    List<String> tagIds,
    String serialNumber,
    String modelNumber,
    String manufacturer,
    bool lifetimeWarranty,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? warrantyExpires,
    String warrantyDetails,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? purchaseTime,
    String purchaseFrom,
    @JsonKey(
      fromJson: _nullableNumFromJson,
      toJson: _nullableNumToJson,
      includeIfNull: false,
    )
    num? purchasePrice,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? soldTime,
    String soldTo,
    @JsonKey(
      fromJson: _nullableNumFromJson,
      toJson: _nullableNumToJson,
      includeIfNull: false,
    )
    num? soldPrice,
    String soldNotes,
    String notes,
    List<ItemCustomField> fields,
    String itemType,
    String condition,
    int lowStockThreshold,
    bool skipDuplicateCheck,
    @JsonKey(includeIfNull: false) String? barcode,
  });
}

/// @nodoc
class _$ItemUpdateRequestCopyWithImpl<$Res, $Val extends ItemUpdateRequest>
    implements $ItemUpdateRequestCopyWith<$Res> {
  _$ItemUpdateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parentId = freezed,
    Object? assetId = freezed,
    Object? name = null,
    Object? description = null,
    Object? quantity = null,
    Object? insured = null,
    Object? insuranceProvider = null,
    Object? insurancePolicyNumber = null,
    Object? insuranceStartDate = freezed,
    Object? insuranceEndDate = freezed,
    Object? insuranceValue = freezed,
    Object? insuranceNotes = null,
    Object? archived = null,
    Object? syncChildItemsLocations = null,
    Object? locationId = null,
    Object? tagIds = null,
    Object? serialNumber = null,
    Object? modelNumber = null,
    Object? manufacturer = null,
    Object? lifetimeWarranty = null,
    Object? warrantyExpires = freezed,
    Object? warrantyDetails = null,
    Object? purchaseTime = freezed,
    Object? purchaseFrom = null,
    Object? purchasePrice = freezed,
    Object? soldTime = freezed,
    Object? soldTo = null,
    Object? soldPrice = freezed,
    Object? soldNotes = null,
    Object? notes = null,
    Object? fields = null,
    Object? itemType = null,
    Object? condition = null,
    Object? lowStockThreshold = null,
    Object? skipDuplicateCheck = null,
    Object? barcode = freezed,
  }) {
    return _then(
      _value.copyWith(
            parentId: freezed == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                      as String?,
            assetId: freezed == assetId
                ? _value.assetId
                : assetId // ignore: cast_nullable_to_non_nullable
                      as String?,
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
            insured: null == insured
                ? _value.insured
                : insured // ignore: cast_nullable_to_non_nullable
                      as bool,
            insuranceProvider: null == insuranceProvider
                ? _value.insuranceProvider
                : insuranceProvider // ignore: cast_nullable_to_non_nullable
                      as String,
            insurancePolicyNumber: null == insurancePolicyNumber
                ? _value.insurancePolicyNumber
                : insurancePolicyNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            insuranceStartDate: freezed == insuranceStartDate
                ? _value.insuranceStartDate
                : insuranceStartDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            insuranceEndDate: freezed == insuranceEndDate
                ? _value.insuranceEndDate
                : insuranceEndDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            insuranceValue: freezed == insuranceValue
                ? _value.insuranceValue
                : insuranceValue // ignore: cast_nullable_to_non_nullable
                      as num?,
            insuranceNotes: null == insuranceNotes
                ? _value.insuranceNotes
                : insuranceNotes // ignore: cast_nullable_to_non_nullable
                      as String,
            archived: null == archived
                ? _value.archived
                : archived // ignore: cast_nullable_to_non_nullable
                      as bool,
            syncChildItemsLocations: null == syncChildItemsLocations
                ? _value.syncChildItemsLocations
                : syncChildItemsLocations // ignore: cast_nullable_to_non_nullable
                      as bool,
            locationId: null == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String,
            tagIds: null == tagIds
                ? _value.tagIds
                : tagIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            serialNumber: null == serialNumber
                ? _value.serialNumber
                : serialNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            modelNumber: null == modelNumber
                ? _value.modelNumber
                : modelNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            manufacturer: null == manufacturer
                ? _value.manufacturer
                : manufacturer // ignore: cast_nullable_to_non_nullable
                      as String,
            lifetimeWarranty: null == lifetimeWarranty
                ? _value.lifetimeWarranty
                : lifetimeWarranty // ignore: cast_nullable_to_non_nullable
                      as bool,
            warrantyExpires: freezed == warrantyExpires
                ? _value.warrantyExpires
                : warrantyExpires // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            warrantyDetails: null == warrantyDetails
                ? _value.warrantyDetails
                : warrantyDetails // ignore: cast_nullable_to_non_nullable
                      as String,
            purchaseTime: freezed == purchaseTime
                ? _value.purchaseTime
                : purchaseTime // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            purchaseFrom: null == purchaseFrom
                ? _value.purchaseFrom
                : purchaseFrom // ignore: cast_nullable_to_non_nullable
                      as String,
            purchasePrice: freezed == purchasePrice
                ? _value.purchasePrice
                : purchasePrice // ignore: cast_nullable_to_non_nullable
                      as num?,
            soldTime: freezed == soldTime
                ? _value.soldTime
                : soldTime // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            soldTo: null == soldTo
                ? _value.soldTo
                : soldTo // ignore: cast_nullable_to_non_nullable
                      as String,
            soldPrice: freezed == soldPrice
                ? _value.soldPrice
                : soldPrice // ignore: cast_nullable_to_non_nullable
                      as num?,
            soldNotes: null == soldNotes
                ? _value.soldNotes
                : soldNotes // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            fields: null == fields
                ? _value.fields
                : fields // ignore: cast_nullable_to_non_nullable
                      as List<ItemCustomField>,
            itemType: null == itemType
                ? _value.itemType
                : itemType // ignore: cast_nullable_to_non_nullable
                      as String,
            condition: null == condition
                ? _value.condition
                : condition // ignore: cast_nullable_to_non_nullable
                      as String,
            lowStockThreshold: null == lowStockThreshold
                ? _value.lowStockThreshold
                : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                      as int,
            skipDuplicateCheck: null == skipDuplicateCheck
                ? _value.skipDuplicateCheck
                : skipDuplicateCheck // ignore: cast_nullable_to_non_nullable
                      as bool,
            barcode: freezed == barcode
                ? _value.barcode
                : barcode // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemUpdateRequestImplCopyWith<$Res>
    implements $ItemUpdateRequestCopyWith<$Res> {
  factory _$$ItemUpdateRequestImplCopyWith(
    _$ItemUpdateRequestImpl value,
    $Res Function(_$ItemUpdateRequestImpl) then,
  ) = __$$ItemUpdateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) String? parentId,
    @JsonKey(includeIfNull: false) String? assetId,
    String name,
    String description,
    int quantity,
    bool insured,
    String insuranceProvider,
    String insurancePolicyNumber,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? insuranceStartDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? insuranceEndDate,
    @JsonKey(
      fromJson: _nullableNumFromJson,
      toJson: _nullableNumToJson,
      includeIfNull: false,
    )
    num? insuranceValue,
    String insuranceNotes,
    bool archived,
    bool syncChildItemsLocations,
    String locationId,
    List<String> tagIds,
    String serialNumber,
    String modelNumber,
    String manufacturer,
    bool lifetimeWarranty,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? warrantyExpires,
    String warrantyDetails,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? purchaseTime,
    String purchaseFrom,
    @JsonKey(
      fromJson: _nullableNumFromJson,
      toJson: _nullableNumToJson,
      includeIfNull: false,
    )
    num? purchasePrice,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? soldTime,
    String soldTo,
    @JsonKey(
      fromJson: _nullableNumFromJson,
      toJson: _nullableNumToJson,
      includeIfNull: false,
    )
    num? soldPrice,
    String soldNotes,
    String notes,
    List<ItemCustomField> fields,
    String itemType,
    String condition,
    int lowStockThreshold,
    bool skipDuplicateCheck,
    @JsonKey(includeIfNull: false) String? barcode,
  });
}

/// @nodoc
class __$$ItemUpdateRequestImplCopyWithImpl<$Res>
    extends _$ItemUpdateRequestCopyWithImpl<$Res, _$ItemUpdateRequestImpl>
    implements _$$ItemUpdateRequestImplCopyWith<$Res> {
  __$$ItemUpdateRequestImplCopyWithImpl(
    _$ItemUpdateRequestImpl _value,
    $Res Function(_$ItemUpdateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parentId = freezed,
    Object? assetId = freezed,
    Object? name = null,
    Object? description = null,
    Object? quantity = null,
    Object? insured = null,
    Object? insuranceProvider = null,
    Object? insurancePolicyNumber = null,
    Object? insuranceStartDate = freezed,
    Object? insuranceEndDate = freezed,
    Object? insuranceValue = freezed,
    Object? insuranceNotes = null,
    Object? archived = null,
    Object? syncChildItemsLocations = null,
    Object? locationId = null,
    Object? tagIds = null,
    Object? serialNumber = null,
    Object? modelNumber = null,
    Object? manufacturer = null,
    Object? lifetimeWarranty = null,
    Object? warrantyExpires = freezed,
    Object? warrantyDetails = null,
    Object? purchaseTime = freezed,
    Object? purchaseFrom = null,
    Object? purchasePrice = freezed,
    Object? soldTime = freezed,
    Object? soldTo = null,
    Object? soldPrice = freezed,
    Object? soldNotes = null,
    Object? notes = null,
    Object? fields = null,
    Object? itemType = null,
    Object? condition = null,
    Object? lowStockThreshold = null,
    Object? skipDuplicateCheck = null,
    Object? barcode = freezed,
  }) {
    return _then(
      _$ItemUpdateRequestImpl(
        parentId: freezed == parentId
            ? _value.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        assetId: freezed == assetId
            ? _value.assetId
            : assetId // ignore: cast_nullable_to_non_nullable
                  as String?,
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
        insured: null == insured
            ? _value.insured
            : insured // ignore: cast_nullable_to_non_nullable
                  as bool,
        insuranceProvider: null == insuranceProvider
            ? _value.insuranceProvider
            : insuranceProvider // ignore: cast_nullable_to_non_nullable
                  as String,
        insurancePolicyNumber: null == insurancePolicyNumber
            ? _value.insurancePolicyNumber
            : insurancePolicyNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        insuranceStartDate: freezed == insuranceStartDate
            ? _value.insuranceStartDate
            : insuranceStartDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        insuranceEndDate: freezed == insuranceEndDate
            ? _value.insuranceEndDate
            : insuranceEndDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        insuranceValue: freezed == insuranceValue
            ? _value.insuranceValue
            : insuranceValue // ignore: cast_nullable_to_non_nullable
                  as num?,
        insuranceNotes: null == insuranceNotes
            ? _value.insuranceNotes
            : insuranceNotes // ignore: cast_nullable_to_non_nullable
                  as String,
        archived: null == archived
            ? _value.archived
            : archived // ignore: cast_nullable_to_non_nullable
                  as bool,
        syncChildItemsLocations: null == syncChildItemsLocations
            ? _value.syncChildItemsLocations
            : syncChildItemsLocations // ignore: cast_nullable_to_non_nullable
                  as bool,
        locationId: null == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String,
        tagIds: null == tagIds
            ? _value._tagIds
            : tagIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        serialNumber: null == serialNumber
            ? _value.serialNumber
            : serialNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        modelNumber: null == modelNumber
            ? _value.modelNumber
            : modelNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        manufacturer: null == manufacturer
            ? _value.manufacturer
            : manufacturer // ignore: cast_nullable_to_non_nullable
                  as String,
        lifetimeWarranty: null == lifetimeWarranty
            ? _value.lifetimeWarranty
            : lifetimeWarranty // ignore: cast_nullable_to_non_nullable
                  as bool,
        warrantyExpires: freezed == warrantyExpires
            ? _value.warrantyExpires
            : warrantyExpires // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        warrantyDetails: null == warrantyDetails
            ? _value.warrantyDetails
            : warrantyDetails // ignore: cast_nullable_to_non_nullable
                  as String,
        purchaseTime: freezed == purchaseTime
            ? _value.purchaseTime
            : purchaseTime // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        purchaseFrom: null == purchaseFrom
            ? _value.purchaseFrom
            : purchaseFrom // ignore: cast_nullable_to_non_nullable
                  as String,
        purchasePrice: freezed == purchasePrice
            ? _value.purchasePrice
            : purchasePrice // ignore: cast_nullable_to_non_nullable
                  as num?,
        soldTime: freezed == soldTime
            ? _value.soldTime
            : soldTime // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        soldTo: null == soldTo
            ? _value.soldTo
            : soldTo // ignore: cast_nullable_to_non_nullable
                  as String,
        soldPrice: freezed == soldPrice
            ? _value.soldPrice
            : soldPrice // ignore: cast_nullable_to_non_nullable
                  as num?,
        soldNotes: null == soldNotes
            ? _value.soldNotes
            : soldNotes // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        fields: null == fields
            ? _value._fields
            : fields // ignore: cast_nullable_to_non_nullable
                  as List<ItemCustomField>,
        itemType: null == itemType
            ? _value.itemType
            : itemType // ignore: cast_nullable_to_non_nullable
                  as String,
        condition: null == condition
            ? _value.condition
            : condition // ignore: cast_nullable_to_non_nullable
                  as String,
        lowStockThreshold: null == lowStockThreshold
            ? _value.lowStockThreshold
            : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                  as int,
        skipDuplicateCheck: null == skipDuplicateCheck
            ? _value.skipDuplicateCheck
            : skipDuplicateCheck // ignore: cast_nullable_to_non_nullable
                  as bool,
        barcode: freezed == barcode
            ? _value.barcode
            : barcode // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ItemUpdateRequestImpl implements _ItemUpdateRequest {
  const _$ItemUpdateRequestImpl({
    @JsonKey(includeIfNull: false) this.parentId,
    @JsonKey(includeIfNull: false) this.assetId,
    required this.name,
    this.description = '',
    this.quantity = 1,
    this.insured = false,
    this.insuranceProvider = '',
    this.insurancePolicyNumber = '',
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    this.insuranceStartDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    this.insuranceEndDate,
    @JsonKey(
      fromJson: _nullableNumFromJson,
      toJson: _nullableNumToJson,
      includeIfNull: false,
    )
    this.insuranceValue,
    this.insuranceNotes = '',
    this.archived = false,
    this.syncChildItemsLocations = false,
    required this.locationId,
    final List<String> tagIds = const <String>[],
    this.serialNumber = '',
    this.modelNumber = '',
    this.manufacturer = '',
    this.lifetimeWarranty = false,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    this.warrantyExpires,
    this.warrantyDetails = '',
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    this.purchaseTime,
    this.purchaseFrom = '',
    @JsonKey(
      fromJson: _nullableNumFromJson,
      toJson: _nullableNumToJson,
      includeIfNull: false,
    )
    this.purchasePrice,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    this.soldTime,
    this.soldTo = '',
    @JsonKey(
      fromJson: _nullableNumFromJson,
      toJson: _nullableNumToJson,
      includeIfNull: false,
    )
    this.soldPrice,
    this.soldNotes = '',
    this.notes = '',
    final List<ItemCustomField> fields = const <ItemCustomField>[],
    this.itemType = '',
    this.condition = '',
    this.lowStockThreshold = 0,
    this.skipDuplicateCheck = false,
    @JsonKey(includeIfNull: false) this.barcode,
  }) : _tagIds = tagIds,
       _fields = fields;

  factory _$ItemUpdateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemUpdateRequestImplFromJson(json);

  @override
  @JsonKey(includeIfNull: false)
  final String? parentId;
  @override
  @JsonKey(includeIfNull: false)
  final String? assetId;
  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final int quantity;
  @override
  @JsonKey()
  final bool insured;
  @override
  @JsonKey()
  final String insuranceProvider;
  @override
  @JsonKey()
  final String insurancePolicyNumber;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  final DateTime? insuranceStartDate;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  final DateTime? insuranceEndDate;
  @override
  @JsonKey(
    fromJson: _nullableNumFromJson,
    toJson: _nullableNumToJson,
    includeIfNull: false,
  )
  final num? insuranceValue;
  @override
  @JsonKey()
  final String insuranceNotes;
  @override
  @JsonKey()
  final bool archived;
  @override
  @JsonKey()
  final bool syncChildItemsLocations;
  @override
  final String locationId;
  final List<String> _tagIds;
  @override
  @JsonKey()
  List<String> get tagIds {
    if (_tagIds is EqualUnmodifiableListView) return _tagIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tagIds);
  }

  @override
  @JsonKey()
  final String serialNumber;
  @override
  @JsonKey()
  final String modelNumber;
  @override
  @JsonKey()
  final String manufacturer;
  @override
  @JsonKey()
  final bool lifetimeWarranty;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  final DateTime? warrantyExpires;
  @override
  @JsonKey()
  final String warrantyDetails;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  final DateTime? purchaseTime;
  @override
  @JsonKey()
  final String purchaseFrom;
  @override
  @JsonKey(
    fromJson: _nullableNumFromJson,
    toJson: _nullableNumToJson,
    includeIfNull: false,
  )
  final num? purchasePrice;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  final DateTime? soldTime;
  @override
  @JsonKey()
  final String soldTo;
  @override
  @JsonKey(
    fromJson: _nullableNumFromJson,
    toJson: _nullableNumToJson,
    includeIfNull: false,
  )
  final num? soldPrice;
  @override
  @JsonKey()
  final String soldNotes;
  @override
  @JsonKey()
  final String notes;
  final List<ItemCustomField> _fields;
  @override
  @JsonKey()
  List<ItemCustomField> get fields {
    if (_fields is EqualUnmodifiableListView) return _fields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_fields);
  }

  @override
  @JsonKey()
  final String itemType;
  @override
  @JsonKey()
  final String condition;
  @override
  @JsonKey()
  final int lowStockThreshold;
  // The backend only runs its duplicate check when the name or serial
  // changed (IT8), so a rename can answer 409 [ItemDuplicateMatch]es; true
  // after the user chose "Save anyway". Offline replays always skip it.
  @override
  @JsonKey()
  final bool skipDuplicateCheck;
  @override
  @JsonKey(includeIfNull: false)
  final String? barcode;

  @override
  String toString() {
    return 'ItemUpdateRequest(parentId: $parentId, assetId: $assetId, name: $name, description: $description, quantity: $quantity, insured: $insured, insuranceProvider: $insuranceProvider, insurancePolicyNumber: $insurancePolicyNumber, insuranceStartDate: $insuranceStartDate, insuranceEndDate: $insuranceEndDate, insuranceValue: $insuranceValue, insuranceNotes: $insuranceNotes, archived: $archived, syncChildItemsLocations: $syncChildItemsLocations, locationId: $locationId, tagIds: $tagIds, serialNumber: $serialNumber, modelNumber: $modelNumber, manufacturer: $manufacturer, lifetimeWarranty: $lifetimeWarranty, warrantyExpires: $warrantyExpires, warrantyDetails: $warrantyDetails, purchaseTime: $purchaseTime, purchaseFrom: $purchaseFrom, purchasePrice: $purchasePrice, soldTime: $soldTime, soldTo: $soldTo, soldPrice: $soldPrice, soldNotes: $soldNotes, notes: $notes, fields: $fields, itemType: $itemType, condition: $condition, lowStockThreshold: $lowStockThreshold, skipDuplicateCheck: $skipDuplicateCheck, barcode: $barcode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemUpdateRequestImpl &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.assetId, assetId) || other.assetId == assetId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.insured, insured) || other.insured == insured) &&
            (identical(other.insuranceProvider, insuranceProvider) ||
                other.insuranceProvider == insuranceProvider) &&
            (identical(other.insurancePolicyNumber, insurancePolicyNumber) ||
                other.insurancePolicyNumber == insurancePolicyNumber) &&
            (identical(other.insuranceStartDate, insuranceStartDate) ||
                other.insuranceStartDate == insuranceStartDate) &&
            (identical(other.insuranceEndDate, insuranceEndDate) ||
                other.insuranceEndDate == insuranceEndDate) &&
            (identical(other.insuranceValue, insuranceValue) ||
                other.insuranceValue == insuranceValue) &&
            (identical(other.insuranceNotes, insuranceNotes) ||
                other.insuranceNotes == insuranceNotes) &&
            (identical(other.archived, archived) ||
                other.archived == archived) &&
            (identical(
                  other.syncChildItemsLocations,
                  syncChildItemsLocations,
                ) ||
                other.syncChildItemsLocations == syncChildItemsLocations) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            const DeepCollectionEquality().equals(other._tagIds, _tagIds) &&
            (identical(other.serialNumber, serialNumber) ||
                other.serialNumber == serialNumber) &&
            (identical(other.modelNumber, modelNumber) ||
                other.modelNumber == modelNumber) &&
            (identical(other.manufacturer, manufacturer) ||
                other.manufacturer == manufacturer) &&
            (identical(other.lifetimeWarranty, lifetimeWarranty) ||
                other.lifetimeWarranty == lifetimeWarranty) &&
            (identical(other.warrantyExpires, warrantyExpires) ||
                other.warrantyExpires == warrantyExpires) &&
            (identical(other.warrantyDetails, warrantyDetails) ||
                other.warrantyDetails == warrantyDetails) &&
            (identical(other.purchaseTime, purchaseTime) ||
                other.purchaseTime == purchaseTime) &&
            (identical(other.purchaseFrom, purchaseFrom) ||
                other.purchaseFrom == purchaseFrom) &&
            (identical(other.purchasePrice, purchasePrice) ||
                other.purchasePrice == purchasePrice) &&
            (identical(other.soldTime, soldTime) ||
                other.soldTime == soldTime) &&
            (identical(other.soldTo, soldTo) || other.soldTo == soldTo) &&
            (identical(other.soldPrice, soldPrice) ||
                other.soldPrice == soldPrice) &&
            (identical(other.soldNotes, soldNotes) ||
                other.soldNotes == soldNotes) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(other._fields, _fields) &&
            (identical(other.itemType, itemType) ||
                other.itemType == itemType) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.lowStockThreshold, lowStockThreshold) ||
                other.lowStockThreshold == lowStockThreshold) &&
            (identical(other.skipDuplicateCheck, skipDuplicateCheck) ||
                other.skipDuplicateCheck == skipDuplicateCheck) &&
            (identical(other.barcode, barcode) || other.barcode == barcode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    parentId,
    assetId,
    name,
    description,
    quantity,
    insured,
    insuranceProvider,
    insurancePolicyNumber,
    insuranceStartDate,
    insuranceEndDate,
    insuranceValue,
    insuranceNotes,
    archived,
    syncChildItemsLocations,
    locationId,
    const DeepCollectionEquality().hash(_tagIds),
    serialNumber,
    modelNumber,
    manufacturer,
    lifetimeWarranty,
    warrantyExpires,
    warrantyDetails,
    purchaseTime,
    purchaseFrom,
    purchasePrice,
    soldTime,
    soldTo,
    soldPrice,
    soldNotes,
    notes,
    const DeepCollectionEquality().hash(_fields),
    itemType,
    condition,
    lowStockThreshold,
    skipDuplicateCheck,
    barcode,
  ]);

  /// Create a copy of ItemUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemUpdateRequestImplCopyWith<_$ItemUpdateRequestImpl> get copyWith =>
      __$$ItemUpdateRequestImplCopyWithImpl<_$ItemUpdateRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemUpdateRequestImplToJson(this);
  }
}

abstract class _ItemUpdateRequest implements ItemUpdateRequest {
  const factory _ItemUpdateRequest({
    @JsonKey(includeIfNull: false) final String? parentId,
    @JsonKey(includeIfNull: false) final String? assetId,
    required final String name,
    final String description,
    final int quantity,
    final bool insured,
    final String insuranceProvider,
    final String insurancePolicyNumber,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    final DateTime? insuranceStartDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    final DateTime? insuranceEndDate,
    @JsonKey(
      fromJson: _nullableNumFromJson,
      toJson: _nullableNumToJson,
      includeIfNull: false,
    )
    final num? insuranceValue,
    final String insuranceNotes,
    final bool archived,
    final bool syncChildItemsLocations,
    required final String locationId,
    final List<String> tagIds,
    final String serialNumber,
    final String modelNumber,
    final String manufacturer,
    final bool lifetimeWarranty,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    final DateTime? warrantyExpires,
    final String warrantyDetails,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    final DateTime? purchaseTime,
    final String purchaseFrom,
    @JsonKey(
      fromJson: _nullableNumFromJson,
      toJson: _nullableNumToJson,
      includeIfNull: false,
    )
    final num? purchasePrice,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    final DateTime? soldTime,
    final String soldTo,
    @JsonKey(
      fromJson: _nullableNumFromJson,
      toJson: _nullableNumToJson,
      includeIfNull: false,
    )
    final num? soldPrice,
    final String soldNotes,
    final String notes,
    final List<ItemCustomField> fields,
    final String itemType,
    final String condition,
    final int lowStockThreshold,
    final bool skipDuplicateCheck,
    @JsonKey(includeIfNull: false) final String? barcode,
  }) = _$ItemUpdateRequestImpl;

  factory _ItemUpdateRequest.fromJson(Map<String, dynamic> json) =
      _$ItemUpdateRequestImpl.fromJson;

  @override
  @JsonKey(includeIfNull: false)
  String? get parentId;
  @override
  @JsonKey(includeIfNull: false)
  String? get assetId;
  @override
  String get name;
  @override
  String get description;
  @override
  int get quantity;
  @override
  bool get insured;
  @override
  String get insuranceProvider;
  @override
  String get insurancePolicyNumber;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get insuranceStartDate;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get insuranceEndDate;
  @override
  @JsonKey(
    fromJson: _nullableNumFromJson,
    toJson: _nullableNumToJson,
    includeIfNull: false,
  )
  num? get insuranceValue;
  @override
  String get insuranceNotes;
  @override
  bool get archived;
  @override
  bool get syncChildItemsLocations;
  @override
  String get locationId;
  @override
  List<String> get tagIds;
  @override
  String get serialNumber;
  @override
  String get modelNumber;
  @override
  String get manufacturer;
  @override
  bool get lifetimeWarranty;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get warrantyExpires;
  @override
  String get warrantyDetails;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get purchaseTime;
  @override
  String get purchaseFrom;
  @override
  @JsonKey(
    fromJson: _nullableNumFromJson,
    toJson: _nullableNumToJson,
    includeIfNull: false,
  )
  num? get purchasePrice;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get soldTime;
  @override
  String get soldTo;
  @override
  @JsonKey(
    fromJson: _nullableNumFromJson,
    toJson: _nullableNumToJson,
    includeIfNull: false,
  )
  num? get soldPrice;
  @override
  String get soldNotes;
  @override
  String get notes;
  @override
  List<ItemCustomField> get fields;
  @override
  String get itemType;
  @override
  String get condition;
  @override
  int get lowStockThreshold; // The backend only runs its duplicate check when the name or serial
  // changed (IT8), so a rename can answer 409 [ItemDuplicateMatch]es; true
  // after the user chose "Save anyway". Offline replays always skip it.
  @override
  bool get skipDuplicateCheck;
  @override
  @JsonKey(includeIfNull: false)
  String? get barcode;

  /// Create a copy of ItemUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemUpdateRequestImplCopyWith<_$ItemUpdateRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ItemPatchRequest _$ItemPatchRequestFromJson(Map<String, dynamic> json) {
  return _ItemPatchRequest.fromJson(json);
}

/// @nodoc
mixin _$ItemPatchRequest {
  int? get quantity => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get locationId => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  List<String>? get tagIds => throw _privateConstructorUsedError;

  /// Serializes this ItemPatchRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemPatchRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemPatchRequestCopyWith<ItemPatchRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemPatchRequestCopyWith<$Res> {
  factory $ItemPatchRequestCopyWith(
    ItemPatchRequest value,
    $Res Function(ItemPatchRequest) then,
  ) = _$ItemPatchRequestCopyWithImpl<$Res, ItemPatchRequest>;
  @useResult
  $Res call({
    int? quantity,
    @JsonKey(includeIfNull: false) String? locationId,
    @JsonKey(includeIfNull: false) List<String>? tagIds,
  });
}

/// @nodoc
class _$ItemPatchRequestCopyWithImpl<$Res, $Val extends ItemPatchRequest>
    implements $ItemPatchRequestCopyWith<$Res> {
  _$ItemPatchRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemPatchRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = freezed,
    Object? locationId = freezed,
    Object? tagIds = freezed,
  }) {
    return _then(
      _value.copyWith(
            quantity: freezed == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int?,
            locationId: freezed == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            tagIds: freezed == tagIds
                ? _value.tagIds
                : tagIds // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemPatchRequestImplCopyWith<$Res>
    implements $ItemPatchRequestCopyWith<$Res> {
  factory _$$ItemPatchRequestImplCopyWith(
    _$ItemPatchRequestImpl value,
    $Res Function(_$ItemPatchRequestImpl) then,
  ) = __$$ItemPatchRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? quantity,
    @JsonKey(includeIfNull: false) String? locationId,
    @JsonKey(includeIfNull: false) List<String>? tagIds,
  });
}

/// @nodoc
class __$$ItemPatchRequestImplCopyWithImpl<$Res>
    extends _$ItemPatchRequestCopyWithImpl<$Res, _$ItemPatchRequestImpl>
    implements _$$ItemPatchRequestImplCopyWith<$Res> {
  __$$ItemPatchRequestImplCopyWithImpl(
    _$ItemPatchRequestImpl _value,
    $Res Function(_$ItemPatchRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemPatchRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = freezed,
    Object? locationId = freezed,
    Object? tagIds = freezed,
  }) {
    return _then(
      _$ItemPatchRequestImpl(
        quantity: freezed == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int?,
        locationId: freezed == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        tagIds: freezed == tagIds
            ? _value._tagIds
            : tagIds // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemPatchRequestImpl implements _ItemPatchRequest {
  const _$ItemPatchRequestImpl({
    this.quantity,
    @JsonKey(includeIfNull: false) this.locationId,
    @JsonKey(includeIfNull: false) final List<String>? tagIds,
  }) : _tagIds = tagIds;

  factory _$ItemPatchRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemPatchRequestImplFromJson(json);

  @override
  final int? quantity;
  @override
  @JsonKey(includeIfNull: false)
  final String? locationId;
  final List<String>? _tagIds;
  @override
  @JsonKey(includeIfNull: false)
  List<String>? get tagIds {
    final value = _tagIds;
    if (value == null) return null;
    if (_tagIds is EqualUnmodifiableListView) return _tagIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ItemPatchRequest(quantity: $quantity, locationId: $locationId, tagIds: $tagIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemPatchRequestImpl &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            const DeepCollectionEquality().equals(other._tagIds, _tagIds));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    quantity,
    locationId,
    const DeepCollectionEquality().hash(_tagIds),
  );

  /// Create a copy of ItemPatchRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemPatchRequestImplCopyWith<_$ItemPatchRequestImpl> get copyWith =>
      __$$ItemPatchRequestImplCopyWithImpl<_$ItemPatchRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemPatchRequestImplToJson(this);
  }
}

abstract class _ItemPatchRequest implements ItemPatchRequest {
  const factory _ItemPatchRequest({
    final int? quantity,
    @JsonKey(includeIfNull: false) final String? locationId,
    @JsonKey(includeIfNull: false) final List<String>? tagIds,
  }) = _$ItemPatchRequestImpl;

  factory _ItemPatchRequest.fromJson(Map<String, dynamic> json) =
      _$ItemPatchRequestImpl.fromJson;

  @override
  int? get quantity;
  @override
  @JsonKey(includeIfNull: false)
  String? get locationId;
  @override
  @JsonKey(includeIfNull: false)
  List<String>? get tagIds;

  /// Create a copy of ItemPatchRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemPatchRequestImplCopyWith<_$ItemPatchRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ItemAttachmentUpdateRequest _$ItemAttachmentUpdateRequestFromJson(
  Map<String, dynamic> json,
) {
  return _ItemAttachmentUpdateRequest.fromJson(json);
}

/// @nodoc
mixin _$ItemAttachmentUpdateRequest {
  String get type => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  bool get primary => throw _privateConstructorUsedError;
  @JsonKey(includeFromJson: false, includeToJson: false)
  List<int>? get bytes => throw _privateConstructorUsedError;
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get name => throw _privateConstructorUsedError;

  /// Serializes this ItemAttachmentUpdateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemAttachmentUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemAttachmentUpdateRequestCopyWith<ItemAttachmentUpdateRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemAttachmentUpdateRequestCopyWith<$Res> {
  factory $ItemAttachmentUpdateRequestCopyWith(
    ItemAttachmentUpdateRequest value,
    $Res Function(ItemAttachmentUpdateRequest) then,
  ) =
      _$ItemAttachmentUpdateRequestCopyWithImpl<
        $Res,
        ItemAttachmentUpdateRequest
      >;
  @useResult
  $Res call({
    String type,
    String title,
    bool primary,
    @JsonKey(includeFromJson: false, includeToJson: false) List<int>? bytes,
    @JsonKey(includeFromJson: false, includeToJson: false) String? name,
  });
}

/// @nodoc
class _$ItemAttachmentUpdateRequestCopyWithImpl<
  $Res,
  $Val extends ItemAttachmentUpdateRequest
>
    implements $ItemAttachmentUpdateRequestCopyWith<$Res> {
  _$ItemAttachmentUpdateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemAttachmentUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? title = null,
    Object? primary = null,
    Object? bytes = freezed,
    Object? name = freezed,
  }) {
    return _then(
      _value.copyWith(
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            primary: null == primary
                ? _value.primary
                : primary // ignore: cast_nullable_to_non_nullable
                      as bool,
            bytes: freezed == bytes
                ? _value.bytes
                : bytes // ignore: cast_nullable_to_non_nullable
                      as List<int>?,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemAttachmentUpdateRequestImplCopyWith<$Res>
    implements $ItemAttachmentUpdateRequestCopyWith<$Res> {
  factory _$$ItemAttachmentUpdateRequestImplCopyWith(
    _$ItemAttachmentUpdateRequestImpl value,
    $Res Function(_$ItemAttachmentUpdateRequestImpl) then,
  ) = __$$ItemAttachmentUpdateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String type,
    String title,
    bool primary,
    @JsonKey(includeFromJson: false, includeToJson: false) List<int>? bytes,
    @JsonKey(includeFromJson: false, includeToJson: false) String? name,
  });
}

/// @nodoc
class __$$ItemAttachmentUpdateRequestImplCopyWithImpl<$Res>
    extends
        _$ItemAttachmentUpdateRequestCopyWithImpl<
          $Res,
          _$ItemAttachmentUpdateRequestImpl
        >
    implements _$$ItemAttachmentUpdateRequestImplCopyWith<$Res> {
  __$$ItemAttachmentUpdateRequestImplCopyWithImpl(
    _$ItemAttachmentUpdateRequestImpl _value,
    $Res Function(_$ItemAttachmentUpdateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemAttachmentUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? title = null,
    Object? primary = null,
    Object? bytes = freezed,
    Object? name = freezed,
  }) {
    return _then(
      _$ItemAttachmentUpdateRequestImpl(
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        primary: null == primary
            ? _value.primary
            : primary // ignore: cast_nullable_to_non_nullable
                  as bool,
        bytes: freezed == bytes
            ? _value._bytes
            : bytes // ignore: cast_nullable_to_non_nullable
                  as List<int>?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemAttachmentUpdateRequestImpl
    implements _ItemAttachmentUpdateRequest {
  const _$ItemAttachmentUpdateRequestImpl({
    required this.type,
    required this.title,
    this.primary = false,
    @JsonKey(includeFromJson: false, includeToJson: false)
    final List<int>? bytes,
    @JsonKey(includeFromJson: false, includeToJson: false) this.name,
  }) : _bytes = bytes;

  factory _$ItemAttachmentUpdateRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$ItemAttachmentUpdateRequestImplFromJson(json);

  @override
  final String type;
  @override
  final String title;
  @override
  @JsonKey()
  final bool primary;
  final List<int>? _bytes;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  List<int>? get bytes {
    final value = _bytes;
    if (value == null) return null;
    if (_bytes is EqualUnmodifiableListView) return _bytes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? name;

  @override
  String toString() {
    return 'ItemAttachmentUpdateRequest(type: $type, title: $title, primary: $primary, bytes: $bytes, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemAttachmentUpdateRequestImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.primary, primary) || other.primary == primary) &&
            const DeepCollectionEquality().equals(other._bytes, _bytes) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    type,
    title,
    primary,
    const DeepCollectionEquality().hash(_bytes),
    name,
  );

  /// Create a copy of ItemAttachmentUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemAttachmentUpdateRequestImplCopyWith<_$ItemAttachmentUpdateRequestImpl>
  get copyWith =>
      __$$ItemAttachmentUpdateRequestImplCopyWithImpl<
        _$ItemAttachmentUpdateRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemAttachmentUpdateRequestImplToJson(this);
  }
}

abstract class _ItemAttachmentUpdateRequest
    implements ItemAttachmentUpdateRequest {
  const factory _ItemAttachmentUpdateRequest({
    required final String type,
    required final String title,
    final bool primary,
    @JsonKey(includeFromJson: false, includeToJson: false)
    final List<int>? bytes,
    @JsonKey(includeFromJson: false, includeToJson: false) final String? name,
  }) = _$ItemAttachmentUpdateRequestImpl;

  factory _ItemAttachmentUpdateRequest.fromJson(Map<String, dynamic> json) =
      _$ItemAttachmentUpdateRequestImpl.fromJson;

  @override
  String get type;
  @override
  String get title;
  @override
  bool get primary;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  List<int>? get bytes;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get name;

  /// Create a copy of ItemAttachmentUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemAttachmentUpdateRequestImplCopyWith<_$ItemAttachmentUpdateRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ItemMediaUploadDraft _$ItemMediaUploadDraftFromJson(Map<String, dynamic> json) {
  return _ItemMediaUploadDraft.fromJson(json);
}

/// @nodoc
mixin _$ItemMediaUploadDraft {
  String get name => throw _privateConstructorUsedError;
  String get filePath => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  bool get primary => throw _privateConstructorUsedError;
  String? get mimeType => throw _privateConstructorUsedError;
  @JsonKey(includeFromJson: false, includeToJson: false)
  List<int>? get bytes => throw _privateConstructorUsedError;
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get draftId => throw _privateConstructorUsedError;

  /// Serializes this ItemMediaUploadDraft to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemMediaUploadDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemMediaUploadDraftCopyWith<ItemMediaUploadDraft> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemMediaUploadDraftCopyWith<$Res> {
  factory $ItemMediaUploadDraftCopyWith(
    ItemMediaUploadDraft value,
    $Res Function(ItemMediaUploadDraft) then,
  ) = _$ItemMediaUploadDraftCopyWithImpl<$Res, ItemMediaUploadDraft>;
  @useResult
  $Res call({
    String name,
    String filePath,
    String type,
    bool primary,
    String? mimeType,
    @JsonKey(includeFromJson: false, includeToJson: false) List<int>? bytes,
    @JsonKey(includeFromJson: false, includeToJson: false) String? draftId,
  });
}

/// @nodoc
class _$ItemMediaUploadDraftCopyWithImpl<
  $Res,
  $Val extends ItemMediaUploadDraft
>
    implements $ItemMediaUploadDraftCopyWith<$Res> {
  _$ItemMediaUploadDraftCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemMediaUploadDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? filePath = null,
    Object? type = null,
    Object? primary = null,
    Object? mimeType = freezed,
    Object? bytes = freezed,
    Object? draftId = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            filePath: null == filePath
                ? _value.filePath
                : filePath // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            primary: null == primary
                ? _value.primary
                : primary // ignore: cast_nullable_to_non_nullable
                      as bool,
            mimeType: freezed == mimeType
                ? _value.mimeType
                : mimeType // ignore: cast_nullable_to_non_nullable
                      as String?,
            bytes: freezed == bytes
                ? _value.bytes
                : bytes // ignore: cast_nullable_to_non_nullable
                      as List<int>?,
            draftId: freezed == draftId
                ? _value.draftId
                : draftId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemMediaUploadDraftImplCopyWith<$Res>
    implements $ItemMediaUploadDraftCopyWith<$Res> {
  factory _$$ItemMediaUploadDraftImplCopyWith(
    _$ItemMediaUploadDraftImpl value,
    $Res Function(_$ItemMediaUploadDraftImpl) then,
  ) = __$$ItemMediaUploadDraftImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String filePath,
    String type,
    bool primary,
    String? mimeType,
    @JsonKey(includeFromJson: false, includeToJson: false) List<int>? bytes,
    @JsonKey(includeFromJson: false, includeToJson: false) String? draftId,
  });
}

/// @nodoc
class __$$ItemMediaUploadDraftImplCopyWithImpl<$Res>
    extends _$ItemMediaUploadDraftCopyWithImpl<$Res, _$ItemMediaUploadDraftImpl>
    implements _$$ItemMediaUploadDraftImplCopyWith<$Res> {
  __$$ItemMediaUploadDraftImplCopyWithImpl(
    _$ItemMediaUploadDraftImpl _value,
    $Res Function(_$ItemMediaUploadDraftImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemMediaUploadDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? filePath = null,
    Object? type = null,
    Object? primary = null,
    Object? mimeType = freezed,
    Object? bytes = freezed,
    Object? draftId = freezed,
  }) {
    return _then(
      _$ItemMediaUploadDraftImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        filePath: null == filePath
            ? _value.filePath
            : filePath // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        primary: null == primary
            ? _value.primary
            : primary // ignore: cast_nullable_to_non_nullable
                  as bool,
        mimeType: freezed == mimeType
            ? _value.mimeType
            : mimeType // ignore: cast_nullable_to_non_nullable
                  as String?,
        bytes: freezed == bytes
            ? _value._bytes
            : bytes // ignore: cast_nullable_to_non_nullable
                  as List<int>?,
        draftId: freezed == draftId
            ? _value.draftId
            : draftId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemMediaUploadDraftImpl implements _ItemMediaUploadDraft {
  const _$ItemMediaUploadDraftImpl({
    required this.name,
    required this.filePath,
    this.type = 'attachment',
    this.primary = false,
    this.mimeType,
    @JsonKey(includeFromJson: false, includeToJson: false)
    final List<int>? bytes,
    @JsonKey(includeFromJson: false, includeToJson: false) this.draftId,
  }) : _bytes = bytes;

  factory _$ItemMediaUploadDraftImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemMediaUploadDraftImplFromJson(json);

  @override
  final String name;
  @override
  final String filePath;
  @override
  @JsonKey()
  final String type;
  @override
  @JsonKey()
  final bool primary;
  @override
  final String? mimeType;
  final List<int>? _bytes;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  List<int>? get bytes {
    final value = _bytes;
    if (value == null) return null;
    if (_bytes is EqualUnmodifiableListView) return _bytes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? draftId;

  @override
  String toString() {
    return 'ItemMediaUploadDraft(name: $name, filePath: $filePath, type: $type, primary: $primary, mimeType: $mimeType, bytes: $bytes, draftId: $draftId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemMediaUploadDraftImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.filePath, filePath) ||
                other.filePath == filePath) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.primary, primary) || other.primary == primary) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            const DeepCollectionEquality().equals(other._bytes, _bytes) &&
            (identical(other.draftId, draftId) || other.draftId == draftId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    filePath,
    type,
    primary,
    mimeType,
    const DeepCollectionEquality().hash(_bytes),
    draftId,
  );

  /// Create a copy of ItemMediaUploadDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemMediaUploadDraftImplCopyWith<_$ItemMediaUploadDraftImpl>
  get copyWith =>
      __$$ItemMediaUploadDraftImplCopyWithImpl<_$ItemMediaUploadDraftImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemMediaUploadDraftImplToJson(this);
  }
}

abstract class _ItemMediaUploadDraft implements ItemMediaUploadDraft {
  const factory _ItemMediaUploadDraft({
    required final String name,
    required final String filePath,
    final String type,
    final bool primary,
    final String? mimeType,
    @JsonKey(includeFromJson: false, includeToJson: false)
    final List<int>? bytes,
    @JsonKey(includeFromJson: false, includeToJson: false)
    final String? draftId,
  }) = _$ItemMediaUploadDraftImpl;

  factory _ItemMediaUploadDraft.fromJson(Map<String, dynamic> json) =
      _$ItemMediaUploadDraftImpl.fromJson;

  @override
  String get name;
  @override
  String get filePath;
  @override
  String get type;
  @override
  bool get primary;
  @override
  String? get mimeType;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  List<int>? get bytes;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get draftId;

  /// Create a copy of ItemMediaUploadDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemMediaUploadDraftImplCopyWith<_$ItemMediaUploadDraftImpl>
  get copyWith => throw _privateConstructorUsedError;
}

LendingRecord _$LendingRecordFromJson(Map<String, dynamic> json) {
  return _LendingRecord.fromJson(json);
}

/// @nodoc
mixin _$LendingRecord {
  String get id => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String get borrowerName => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get lentDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get expectedReturnDate => throw _privateConstructorUsedError; // Set server-side to `time.Now()` — a real timestamp, not a calendar date.
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get returnedDate => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this LendingRecord to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LendingRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LendingRecordCopyWith<LendingRecord> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LendingRecordCopyWith<$Res> {
  factory $LendingRecordCopyWith(
    LendingRecord value,
    $Res Function(LendingRecord) then,
  ) = _$LendingRecordCopyWithImpl<$Res, LendingRecord>;
  @useResult
  $Res call({
    String id,
    String itemId,
    String borrowerName,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? lentDate,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? expectedReturnDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? returnedDate,
    String? notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  });
}

/// @nodoc
class _$LendingRecordCopyWithImpl<$Res, $Val extends LendingRecord>
    implements $LendingRecordCopyWith<$Res> {
  _$LendingRecordCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LendingRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? borrowerName = null,
    Object? lentDate = freezed,
    Object? expectedReturnDate = freezed,
    Object? returnedDate = freezed,
    Object? notes = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            borrowerName: null == borrowerName
                ? _value.borrowerName
                : borrowerName // ignore: cast_nullable_to_non_nullable
                      as String,
            lentDate: freezed == lentDate
                ? _value.lentDate
                : lentDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            expectedReturnDate: freezed == expectedReturnDate
                ? _value.expectedReturnDate
                : expectedReturnDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            returnedDate: freezed == returnedDate
                ? _value.returnedDate
                : returnedDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LendingRecordImplCopyWith<$Res>
    implements $LendingRecordCopyWith<$Res> {
  factory _$$LendingRecordImplCopyWith(
    _$LendingRecordImpl value,
    $Res Function(_$LendingRecordImpl) then,
  ) = __$$LendingRecordImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String itemId,
    String borrowerName,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? lentDate,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? expectedReturnDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? returnedDate,
    String? notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$LendingRecordImplCopyWithImpl<$Res>
    extends _$LendingRecordCopyWithImpl<$Res, _$LendingRecordImpl>
    implements _$$LendingRecordImplCopyWith<$Res> {
  __$$LendingRecordImplCopyWithImpl(
    _$LendingRecordImpl _value,
    $Res Function(_$LendingRecordImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LendingRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? borrowerName = null,
    Object? lentDate = freezed,
    Object? expectedReturnDate = freezed,
    Object? returnedDate = freezed,
    Object? notes = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$LendingRecordImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        borrowerName: null == borrowerName
            ? _value.borrowerName
            : borrowerName // ignore: cast_nullable_to_non_nullable
                  as String,
        lentDate: freezed == lentDate
            ? _value.lentDate
            : lentDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        expectedReturnDate: freezed == expectedReturnDate
            ? _value.expectedReturnDate
            : expectedReturnDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        returnedDate: freezed == returnedDate
            ? _value.returnedDate
            : returnedDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LendingRecordImpl extends _LendingRecord {
  const _$LendingRecordImpl({
    required this.id,
    required this.itemId,
    required this.borrowerName,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.lentDate,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.expectedReturnDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.returnedDate,
    this.notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
  }) : super._();

  factory _$LendingRecordImpl.fromJson(Map<String, dynamic> json) =>
      _$$LendingRecordImplFromJson(json);

  @override
  final String id;
  @override
  final String itemId;
  @override
  final String borrowerName;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? lentDate;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? expectedReturnDate;
  // Set server-side to `time.Now()` — a real timestamp, not a calendar date.
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? returnedDate;
  @override
  final String? notes;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;

  @override
  String toString() {
    return 'LendingRecord(id: $id, itemId: $itemId, borrowerName: $borrowerName, lentDate: $lentDate, expectedReturnDate: $expectedReturnDate, returnedDate: $returnedDate, notes: $notes, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LendingRecordImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.borrowerName, borrowerName) ||
                other.borrowerName == borrowerName) &&
            (identical(other.lentDate, lentDate) ||
                other.lentDate == lentDate) &&
            (identical(other.expectedReturnDate, expectedReturnDate) ||
                other.expectedReturnDate == expectedReturnDate) &&
            (identical(other.returnedDate, returnedDate) ||
                other.returnedDate == returnedDate) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    itemId,
    borrowerName,
    lentDate,
    expectedReturnDate,
    returnedDate,
    notes,
    createdAt,
  );

  /// Create a copy of LendingRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LendingRecordImplCopyWith<_$LendingRecordImpl> get copyWith =>
      __$$LendingRecordImplCopyWithImpl<_$LendingRecordImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LendingRecordImplToJson(this);
  }
}

abstract class _LendingRecord extends LendingRecord {
  const factory _LendingRecord({
    required final String id,
    required final String itemId,
    required final String borrowerName,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? lentDate,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? expectedReturnDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? returnedDate,
    final String? notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
  }) = _$LendingRecordImpl;
  const _LendingRecord._() : super._();

  factory _LendingRecord.fromJson(Map<String, dynamic> json) =
      _$LendingRecordImpl.fromJson;

  @override
  String get id;
  @override
  String get itemId;
  @override
  String get borrowerName;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get lentDate;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get expectedReturnDate; // Set server-side to `time.Now()` — a real timestamp, not a calendar date.
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get returnedDate;
  @override
  String? get notes;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;

  /// Create a copy of LendingRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LendingRecordImplCopyWith<_$LendingRecordImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LendingRecordCreate _$LendingRecordCreateFromJson(Map<String, dynamic> json) {
  return _LendingRecordCreate.fromJson(json);
}

/// @nodoc
mixin _$LendingRecordCreate {
  String get borrowerName =>
      throw _privateConstructorUsedError; // Calendar dates "YYYY-MM-DD" (`types.Date`, IT10); the server defaults
  // an empty lent date to today, the app always sends one.
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson)
  DateTime? get lentDate => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get expectedReturnDate => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this LendingRecordCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LendingRecordCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LendingRecordCreateCopyWith<LendingRecordCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LendingRecordCreateCopyWith<$Res> {
  factory $LendingRecordCreateCopyWith(
    LendingRecordCreate value,
    $Res Function(LendingRecordCreate) then,
  ) = _$LendingRecordCreateCopyWithImpl<$Res, LendingRecordCreate>;
  @useResult
  $Res call({
    String borrowerName,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson)
    DateTime? lentDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? expectedReturnDate,
    @JsonKey(includeIfNull: false) String? notes,
  });
}

/// @nodoc
class _$LendingRecordCreateCopyWithImpl<$Res, $Val extends LendingRecordCreate>
    implements $LendingRecordCreateCopyWith<$Res> {
  _$LendingRecordCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LendingRecordCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? borrowerName = null,
    Object? lentDate = freezed,
    Object? expectedReturnDate = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            borrowerName: null == borrowerName
                ? _value.borrowerName
                : borrowerName // ignore: cast_nullable_to_non_nullable
                      as String,
            lentDate: freezed == lentDate
                ? _value.lentDate
                : lentDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            expectedReturnDate: freezed == expectedReturnDate
                ? _value.expectedReturnDate
                : expectedReturnDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LendingRecordCreateImplCopyWith<$Res>
    implements $LendingRecordCreateCopyWith<$Res> {
  factory _$$LendingRecordCreateImplCopyWith(
    _$LendingRecordCreateImpl value,
    $Res Function(_$LendingRecordCreateImpl) then,
  ) = __$$LendingRecordCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String borrowerName,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson)
    DateTime? lentDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? expectedReturnDate,
    @JsonKey(includeIfNull: false) String? notes,
  });
}

/// @nodoc
class __$$LendingRecordCreateImplCopyWithImpl<$Res>
    extends _$LendingRecordCreateCopyWithImpl<$Res, _$LendingRecordCreateImpl>
    implements _$$LendingRecordCreateImplCopyWith<$Res> {
  __$$LendingRecordCreateImplCopyWithImpl(
    _$LendingRecordCreateImpl _value,
    $Res Function(_$LendingRecordCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LendingRecordCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? borrowerName = null,
    Object? lentDate = freezed,
    Object? expectedReturnDate = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$LendingRecordCreateImpl(
        borrowerName: null == borrowerName
            ? _value.borrowerName
            : borrowerName // ignore: cast_nullable_to_non_nullable
                  as String,
        lentDate: freezed == lentDate
            ? _value.lentDate
            : lentDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        expectedReturnDate: freezed == expectedReturnDate
            ? _value.expectedReturnDate
            : expectedReturnDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LendingRecordCreateImpl implements _LendingRecordCreate {
  const _$LendingRecordCreateImpl({
    required this.borrowerName,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson)
    this.lentDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    this.expectedReturnDate,
    @JsonKey(includeIfNull: false) this.notes,
  });

  factory _$LendingRecordCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$LendingRecordCreateImplFromJson(json);

  @override
  final String borrowerName;
  // Calendar dates "YYYY-MM-DD" (`types.Date`, IT10); the server defaults
  // an empty lent date to today, the app always sends one.
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson)
  final DateTime? lentDate;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  final DateTime? expectedReturnDate;
  @override
  @JsonKey(includeIfNull: false)
  final String? notes;

  @override
  String toString() {
    return 'LendingRecordCreate(borrowerName: $borrowerName, lentDate: $lentDate, expectedReturnDate: $expectedReturnDate, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LendingRecordCreateImpl &&
            (identical(other.borrowerName, borrowerName) ||
                other.borrowerName == borrowerName) &&
            (identical(other.lentDate, lentDate) ||
                other.lentDate == lentDate) &&
            (identical(other.expectedReturnDate, expectedReturnDate) ||
                other.expectedReturnDate == expectedReturnDate) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    borrowerName,
    lentDate,
    expectedReturnDate,
    notes,
  );

  /// Create a copy of LendingRecordCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LendingRecordCreateImplCopyWith<_$LendingRecordCreateImpl> get copyWith =>
      __$$LendingRecordCreateImplCopyWithImpl<_$LendingRecordCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LendingRecordCreateImplToJson(this);
  }
}

abstract class _LendingRecordCreate implements LendingRecordCreate {
  const factory _LendingRecordCreate({
    required final String borrowerName,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson)
    final DateTime? lentDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    final DateTime? expectedReturnDate,
    @JsonKey(includeIfNull: false) final String? notes,
  }) = _$LendingRecordCreateImpl;

  factory _LendingRecordCreate.fromJson(Map<String, dynamic> json) =
      _$LendingRecordCreateImpl.fromJson;

  @override
  String get borrowerName; // Calendar dates "YYYY-MM-DD" (`types.Date`, IT10); the server defaults
  // an empty lent date to today, the app always sends one.
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson)
  DateTime? get lentDate;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get expectedReturnDate;
  @override
  @JsonKey(includeIfNull: false)
  String? get notes;

  /// Create a copy of LendingRecordCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LendingRecordCreateImplCopyWith<_$LendingRecordCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LendingReturnBody _$LendingReturnBodyFromJson(Map<String, dynamic> json) {
  return _LendingReturnBody.fromJson(json);
}

/// @nodoc
mixin _$LendingReturnBody {
  @JsonKey(includeIfNull: false)
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this LendingReturnBody to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LendingReturnBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LendingReturnBodyCopyWith<LendingReturnBody> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LendingReturnBodyCopyWith<$Res> {
  factory $LendingReturnBodyCopyWith(
    LendingReturnBody value,
    $Res Function(LendingReturnBody) then,
  ) = _$LendingReturnBodyCopyWithImpl<$Res, LendingReturnBody>;
  @useResult
  $Res call({@JsonKey(includeIfNull: false) String? notes});
}

/// @nodoc
class _$LendingReturnBodyCopyWithImpl<$Res, $Val extends LendingReturnBody>
    implements $LendingReturnBodyCopyWith<$Res> {
  _$LendingReturnBodyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LendingReturnBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? notes = freezed}) {
    return _then(
      _value.copyWith(
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LendingReturnBodyImplCopyWith<$Res>
    implements $LendingReturnBodyCopyWith<$Res> {
  factory _$$LendingReturnBodyImplCopyWith(
    _$LendingReturnBodyImpl value,
    $Res Function(_$LendingReturnBodyImpl) then,
  ) = __$$LendingReturnBodyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(includeIfNull: false) String? notes});
}

/// @nodoc
class __$$LendingReturnBodyImplCopyWithImpl<$Res>
    extends _$LendingReturnBodyCopyWithImpl<$Res, _$LendingReturnBodyImpl>
    implements _$$LendingReturnBodyImplCopyWith<$Res> {
  __$$LendingReturnBodyImplCopyWithImpl(
    _$LendingReturnBodyImpl _value,
    $Res Function(_$LendingReturnBodyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LendingReturnBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? notes = freezed}) {
    return _then(
      _$LendingReturnBodyImpl(
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LendingReturnBodyImpl implements _LendingReturnBody {
  const _$LendingReturnBodyImpl({@JsonKey(includeIfNull: false) this.notes});

  factory _$LendingReturnBodyImpl.fromJson(Map<String, dynamic> json) =>
      _$$LendingReturnBodyImplFromJson(json);

  @override
  @JsonKey(includeIfNull: false)
  final String? notes;

  @override
  String toString() {
    return 'LendingReturnBody(notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LendingReturnBodyImpl &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, notes);

  /// Create a copy of LendingReturnBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LendingReturnBodyImplCopyWith<_$LendingReturnBodyImpl> get copyWith =>
      __$$LendingReturnBodyImplCopyWithImpl<_$LendingReturnBodyImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LendingReturnBodyImplToJson(this);
  }
}

abstract class _LendingReturnBody implements LendingReturnBody {
  const factory _LendingReturnBody({
    @JsonKey(includeIfNull: false) final String? notes,
  }) = _$LendingReturnBodyImpl;

  factory _LendingReturnBody.fromJson(Map<String, dynamic> json) =
      _$LendingReturnBodyImpl.fromJson;

  @override
  @JsonKey(includeIfNull: false)
  String? get notes;

  /// Create a copy of LendingReturnBody
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LendingReturnBodyImplCopyWith<_$LendingReturnBodyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ActivityLogEntry _$ActivityLogEntryFromJson(Map<String, dynamic> json) {
  return _ActivityLogEntry.fromJson(json);
}

/// @nodoc
mixin _$ActivityLogEntry {
  String get id => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String get eventType => throw _privateConstructorUsedError;
  String? get fieldName => throw _privateConstructorUsedError;
  String? get oldValue => throw _privateConstructorUsedError;
  String? get newValue => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this ActivityLogEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActivityLogEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActivityLogEntryCopyWith<ActivityLogEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActivityLogEntryCopyWith<$Res> {
  factory $ActivityLogEntryCopyWith(
    ActivityLogEntry value,
    $Res Function(ActivityLogEntry) then,
  ) = _$ActivityLogEntryCopyWithImpl<$Res, ActivityLogEntry>;
  @useResult
  $Res call({
    String id,
    String itemId,
    String eventType,
    String? fieldName,
    String? oldValue,
    String? newValue,
    String? userId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  });
}

/// @nodoc
class _$ActivityLogEntryCopyWithImpl<$Res, $Val extends ActivityLogEntry>
    implements $ActivityLogEntryCopyWith<$Res> {
  _$ActivityLogEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActivityLogEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? eventType = null,
    Object? fieldName = freezed,
    Object? oldValue = freezed,
    Object? newValue = freezed,
    Object? userId = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            eventType: null == eventType
                ? _value.eventType
                : eventType // ignore: cast_nullable_to_non_nullable
                      as String,
            fieldName: freezed == fieldName
                ? _value.fieldName
                : fieldName // ignore: cast_nullable_to_non_nullable
                      as String?,
            oldValue: freezed == oldValue
                ? _value.oldValue
                : oldValue // ignore: cast_nullable_to_non_nullable
                      as String?,
            newValue: freezed == newValue
                ? _value.newValue
                : newValue // ignore: cast_nullable_to_non_nullable
                      as String?,
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ActivityLogEntryImplCopyWith<$Res>
    implements $ActivityLogEntryCopyWith<$Res> {
  factory _$$ActivityLogEntryImplCopyWith(
    _$ActivityLogEntryImpl value,
    $Res Function(_$ActivityLogEntryImpl) then,
  ) = __$$ActivityLogEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String itemId,
    String eventType,
    String? fieldName,
    String? oldValue,
    String? newValue,
    String? userId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$ActivityLogEntryImplCopyWithImpl<$Res>
    extends _$ActivityLogEntryCopyWithImpl<$Res, _$ActivityLogEntryImpl>
    implements _$$ActivityLogEntryImplCopyWith<$Res> {
  __$$ActivityLogEntryImplCopyWithImpl(
    _$ActivityLogEntryImpl _value,
    $Res Function(_$ActivityLogEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActivityLogEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? eventType = null,
    Object? fieldName = freezed,
    Object? oldValue = freezed,
    Object? newValue = freezed,
    Object? userId = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$ActivityLogEntryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        eventType: null == eventType
            ? _value.eventType
            : eventType // ignore: cast_nullable_to_non_nullable
                  as String,
        fieldName: freezed == fieldName
            ? _value.fieldName
            : fieldName // ignore: cast_nullable_to_non_nullable
                  as String?,
        oldValue: freezed == oldValue
            ? _value.oldValue
            : oldValue // ignore: cast_nullable_to_non_nullable
                  as String?,
        newValue: freezed == newValue
            ? _value.newValue
            : newValue // ignore: cast_nullable_to_non_nullable
                  as String?,
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ActivityLogEntryImpl implements _ActivityLogEntry {
  const _$ActivityLogEntryImpl({
    required this.id,
    required this.itemId,
    required this.eventType,
    this.fieldName,
    this.oldValue,
    this.newValue,
    this.userId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
  });

  factory _$ActivityLogEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActivityLogEntryImplFromJson(json);

  @override
  final String id;
  @override
  final String itemId;
  @override
  final String eventType;
  @override
  final String? fieldName;
  @override
  final String? oldValue;
  @override
  final String? newValue;
  @override
  final String? userId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;

  @override
  String toString() {
    return 'ActivityLogEntry(id: $id, itemId: $itemId, eventType: $eventType, fieldName: $fieldName, oldValue: $oldValue, newValue: $newValue, userId: $userId, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActivityLogEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType) &&
            (identical(other.fieldName, fieldName) ||
                other.fieldName == fieldName) &&
            (identical(other.oldValue, oldValue) ||
                other.oldValue == oldValue) &&
            (identical(other.newValue, newValue) ||
                other.newValue == newValue) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    itemId,
    eventType,
    fieldName,
    oldValue,
    newValue,
    userId,
    createdAt,
  );

  /// Create a copy of ActivityLogEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActivityLogEntryImplCopyWith<_$ActivityLogEntryImpl> get copyWith =>
      __$$ActivityLogEntryImplCopyWithImpl<_$ActivityLogEntryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ActivityLogEntryImplToJson(this);
  }
}

abstract class _ActivityLogEntry implements ActivityLogEntry {
  const factory _ActivityLogEntry({
    required final String id,
    required final String itemId,
    required final String eventType,
    final String? fieldName,
    final String? oldValue,
    final String? newValue,
    final String? userId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
  }) = _$ActivityLogEntryImpl;

  factory _ActivityLogEntry.fromJson(Map<String, dynamic> json) =
      _$ActivityLogEntryImpl.fromJson;

  @override
  String get id;
  @override
  String get itemId;
  @override
  String get eventType;
  @override
  String? get fieldName;
  @override
  String? get oldValue;
  @override
  String? get newValue;
  @override
  String? get userId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;

  /// Create a copy of ActivityLogEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActivityLogEntryImplCopyWith<_$ActivityLogEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ActivityLogPage _$ActivityLogPageFromJson(Map<String, dynamic> json) {
  return _ActivityLogPage.fromJson(json);
}

/// @nodoc
mixin _$ActivityLogPage {
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  List<ActivityLogEntry> get items => throw _privateConstructorUsedError;

  /// Serializes this ActivityLogPage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActivityLogPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActivityLogPageCopyWith<ActivityLogPage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActivityLogPageCopyWith<$Res> {
  factory $ActivityLogPageCopyWith(
    ActivityLogPage value,
    $Res Function(ActivityLogPage) then,
  ) = _$ActivityLogPageCopyWithImpl<$Res, ActivityLogPage>;
  @useResult
  $Res call({int page, int pageSize, int total, List<ActivityLogEntry> items});
}

/// @nodoc
class _$ActivityLogPageCopyWithImpl<$Res, $Val extends ActivityLogPage>
    implements $ActivityLogPageCopyWith<$Res> {
  _$ActivityLogPageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActivityLogPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? pageSize = null,
    Object? total = null,
    Object? items = null,
  }) {
    return _then(
      _value.copyWith(
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            pageSize: null == pageSize
                ? _value.pageSize
                : pageSize // ignore: cast_nullable_to_non_nullable
                      as int,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<ActivityLogEntry>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ActivityLogPageImplCopyWith<$Res>
    implements $ActivityLogPageCopyWith<$Res> {
  factory _$$ActivityLogPageImplCopyWith(
    _$ActivityLogPageImpl value,
    $Res Function(_$ActivityLogPageImpl) then,
  ) = __$$ActivityLogPageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int page, int pageSize, int total, List<ActivityLogEntry> items});
}

/// @nodoc
class __$$ActivityLogPageImplCopyWithImpl<$Res>
    extends _$ActivityLogPageCopyWithImpl<$Res, _$ActivityLogPageImpl>
    implements _$$ActivityLogPageImplCopyWith<$Res> {
  __$$ActivityLogPageImplCopyWithImpl(
    _$ActivityLogPageImpl _value,
    $Res Function(_$ActivityLogPageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActivityLogPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? pageSize = null,
    Object? total = null,
    Object? items = null,
  }) {
    return _then(
      _$ActivityLogPageImpl(
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _value.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<ActivityLogEntry>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ActivityLogPageImpl implements _ActivityLogPage {
  const _$ActivityLogPageImpl({
    this.page = 1,
    this.pageSize = 0,
    this.total = 0,
    final List<ActivityLogEntry> items = const <ActivityLogEntry>[],
  }) : _items = items;

  factory _$ActivityLogPageImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActivityLogPageImplFromJson(json);

  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int pageSize;
  @override
  @JsonKey()
  final int total;
  final List<ActivityLogEntry> _items;
  @override
  @JsonKey()
  List<ActivityLogEntry> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'ActivityLogPage(page: $page, pageSize: $pageSize, total: $total, items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActivityLogPageImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.total, total) || other.total == total) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    page,
    pageSize,
    total,
    const DeepCollectionEquality().hash(_items),
  );

  /// Create a copy of ActivityLogPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActivityLogPageImplCopyWith<_$ActivityLogPageImpl> get copyWith =>
      __$$ActivityLogPageImplCopyWithImpl<_$ActivityLogPageImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ActivityLogPageImplToJson(this);
  }
}

abstract class _ActivityLogPage implements ActivityLogPage {
  const factory _ActivityLogPage({
    final int page,
    final int pageSize,
    final int total,
    final List<ActivityLogEntry> items,
  }) = _$ActivityLogPageImpl;

  factory _ActivityLogPage.fromJson(Map<String, dynamic> json) =
      _$ActivityLogPageImpl.fromJson;

  @override
  int get page;
  @override
  int get pageSize;
  @override
  int get total;
  @override
  List<ActivityLogEntry> get items;

  /// Create a copy of ActivityLogPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActivityLogPageImplCopyWith<_$ActivityLogPageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ConditionEntry _$ConditionEntryFromJson(Map<String, dynamic> json) {
  return _ConditionEntry.fromJson(json);
}

/// @nodoc
mixin _$ConditionEntry {
  String get id =>
      throw _privateConstructorUsedError; // Backend `repo.ConditionEntryOut` is camelCase; the snake_case fallback
  // keeps cache rows written by older builds readable.
  @JsonKey(readValue: _readConditionItemId)
  String? get itemId => throw _privateConstructorUsedError;
  String get condition => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  String? get userName => throw _privateConstructorUsedError;
  @JsonKey(
    readValue: _readConditionCreatedAt,
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateTimeOrNull,
  )
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(
    readValue: _readConditionUpdatedAt,
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateTimeOrNull,
  )
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ConditionEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ConditionEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ConditionEntryCopyWith<ConditionEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConditionEntryCopyWith<$Res> {
  factory $ConditionEntryCopyWith(
    ConditionEntry value,
    $Res Function(ConditionEntry) then,
  ) = _$ConditionEntryCopyWithImpl<$Res, ConditionEntry>;
  @useResult
  $Res call({
    String id,
    @JsonKey(readValue: _readConditionItemId) String? itemId,
    String condition,
    String? notes,
    String? userId,
    String? userName,
    @JsonKey(
      readValue: _readConditionCreatedAt,
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      readValue: _readConditionUpdatedAt,
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$ConditionEntryCopyWithImpl<$Res, $Val extends ConditionEntry>
    implements $ConditionEntryCopyWith<$Res> {
  _$ConditionEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConditionEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = freezed,
    Object? condition = null,
    Object? notes = freezed,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: freezed == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            condition: null == condition
                ? _value.condition
                : condition // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String?,
            userName: freezed == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ConditionEntryImplCopyWith<$Res>
    implements $ConditionEntryCopyWith<$Res> {
  factory _$$ConditionEntryImplCopyWith(
    _$ConditionEntryImpl value,
    $Res Function(_$ConditionEntryImpl) then,
  ) = __$$ConditionEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(readValue: _readConditionItemId) String? itemId,
    String condition,
    String? notes,
    String? userId,
    String? userName,
    @JsonKey(
      readValue: _readConditionCreatedAt,
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      readValue: _readConditionUpdatedAt,
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$ConditionEntryImplCopyWithImpl<$Res>
    extends _$ConditionEntryCopyWithImpl<$Res, _$ConditionEntryImpl>
    implements _$$ConditionEntryImplCopyWith<$Res> {
  __$$ConditionEntryImplCopyWithImpl(
    _$ConditionEntryImpl _value,
    $Res Function(_$ConditionEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConditionEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = freezed,
    Object? condition = null,
    Object? notes = freezed,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$ConditionEntryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: freezed == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        condition: null == condition
            ? _value.condition
            : condition // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        userName: freezed == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ConditionEntryImpl implements _ConditionEntry {
  const _$ConditionEntryImpl({
    required this.id,
    @JsonKey(readValue: _readConditionItemId) this.itemId,
    required this.condition,
    this.notes,
    this.userId,
    this.userName,
    @JsonKey(
      readValue: _readConditionCreatedAt,
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    this.createdAt,
    @JsonKey(
      readValue: _readConditionUpdatedAt,
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    this.updatedAt,
  });

  factory _$ConditionEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConditionEntryImplFromJson(json);

  @override
  final String id;
  // Backend `repo.ConditionEntryOut` is camelCase; the snake_case fallback
  // keeps cache rows written by older builds readable.
  @override
  @JsonKey(readValue: _readConditionItemId)
  final String? itemId;
  @override
  final String condition;
  @override
  final String? notes;
  @override
  final String? userId;
  @override
  final String? userName;
  @override
  @JsonKey(
    readValue: _readConditionCreatedAt,
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateTimeOrNull,
  )
  final DateTime? createdAt;
  @override
  @JsonKey(
    readValue: _readConditionUpdatedAt,
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateTimeOrNull,
  )
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ConditionEntry(id: $id, itemId: $itemId, condition: $condition, notes: $notes, userId: $userId, userName: $userName, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConditionEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    itemId,
    condition,
    notes,
    userId,
    userName,
    createdAt,
    updatedAt,
  );

  /// Create a copy of ConditionEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConditionEntryImplCopyWith<_$ConditionEntryImpl> get copyWith =>
      __$$ConditionEntryImplCopyWithImpl<_$ConditionEntryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ConditionEntryImplToJson(this);
  }
}

abstract class _ConditionEntry implements ConditionEntry {
  const factory _ConditionEntry({
    required final String id,
    @JsonKey(readValue: _readConditionItemId) final String? itemId,
    required final String condition,
    final String? notes,
    final String? userId,
    final String? userName,
    @JsonKey(
      readValue: _readConditionCreatedAt,
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    final DateTime? createdAt,
    @JsonKey(
      readValue: _readConditionUpdatedAt,
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    final DateTime? updatedAt,
  }) = _$ConditionEntryImpl;

  factory _ConditionEntry.fromJson(Map<String, dynamic> json) =
      _$ConditionEntryImpl.fromJson;

  @override
  String get id; // Backend `repo.ConditionEntryOut` is camelCase; the snake_case fallback
  // keeps cache rows written by older builds readable.
  @override
  @JsonKey(readValue: _readConditionItemId)
  String? get itemId;
  @override
  String get condition;
  @override
  String? get notes;
  @override
  String? get userId;
  @override
  String? get userName;
  @override
  @JsonKey(
    readValue: _readConditionCreatedAt,
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateTimeOrNull,
  )
  DateTime? get createdAt;
  @override
  @JsonKey(
    readValue: _readConditionUpdatedAt,
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateTimeOrNull,
  )
  DateTime? get updatedAt;

  /// Create a copy of ConditionEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConditionEntryImplCopyWith<_$ConditionEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MaintenanceEntryCreate _$MaintenanceEntryCreateFromJson(
  Map<String, dynamic> json,
) {
  return _MaintenanceEntryCreate.fromJson(json);
}

/// @nodoc
mixin _$MaintenanceEntryCreate {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get scheduledDate => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get completedDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString)
  num get cost => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get description => throw _privateConstructorUsedError;
  int get recurringIntervalDays => throw _privateConstructorUsedError;

  /// Serializes this MaintenanceEntryCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MaintenanceEntryCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MaintenanceEntryCreateCopyWith<MaintenanceEntryCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaintenanceEntryCreateCopyWith<$Res> {
  factory $MaintenanceEntryCreateCopyWith(
    MaintenanceEntryCreate value,
    $Res Function(MaintenanceEntryCreate) then,
  ) = _$MaintenanceEntryCreateCopyWithImpl<$Res, MaintenanceEntryCreate>;
  @useResult
  $Res call({
    String name,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? completedDate,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) num cost,
    @JsonKey(includeIfNull: false) String? description,
    int recurringIntervalDays,
  });
}

/// @nodoc
class _$MaintenanceEntryCreateCopyWithImpl<
  $Res,
  $Val extends MaintenanceEntryCreate
>
    implements $MaintenanceEntryCreateCopyWith<$Res> {
  _$MaintenanceEntryCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MaintenanceEntryCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? scheduledDate = freezed,
    Object? completedDate = freezed,
    Object? cost = null,
    Object? description = freezed,
    Object? recurringIntervalDays = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduledDate: freezed == scheduledDate
                ? _value.scheduledDate
                : scheduledDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            completedDate: freezed == completedDate
                ? _value.completedDate
                : completedDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            cost: null == cost
                ? _value.cost
                : cost // ignore: cast_nullable_to_non_nullable
                      as num,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            recurringIntervalDays: null == recurringIntervalDays
                ? _value.recurringIntervalDays
                : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MaintenanceEntryCreateImplCopyWith<$Res>
    implements $MaintenanceEntryCreateCopyWith<$Res> {
  factory _$$MaintenanceEntryCreateImplCopyWith(
    _$MaintenanceEntryCreateImpl value,
    $Res Function(_$MaintenanceEntryCreateImpl) then,
  ) = __$$MaintenanceEntryCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? completedDate,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) num cost,
    @JsonKey(includeIfNull: false) String? description,
    int recurringIntervalDays,
  });
}

/// @nodoc
class __$$MaintenanceEntryCreateImplCopyWithImpl<$Res>
    extends
        _$MaintenanceEntryCreateCopyWithImpl<$Res, _$MaintenanceEntryCreateImpl>
    implements _$$MaintenanceEntryCreateImplCopyWith<$Res> {
  __$$MaintenanceEntryCreateImplCopyWithImpl(
    _$MaintenanceEntryCreateImpl _value,
    $Res Function(_$MaintenanceEntryCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MaintenanceEntryCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? scheduledDate = freezed,
    Object? completedDate = freezed,
    Object? cost = null,
    Object? description = freezed,
    Object? recurringIntervalDays = null,
  }) {
    return _then(
      _$MaintenanceEntryCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduledDate: freezed == scheduledDate
            ? _value.scheduledDate
            : scheduledDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        completedDate: freezed == completedDate
            ? _value.completedDate
            : completedDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cost: null == cost
            ? _value.cost
            : cost // ignore: cast_nullable_to_non_nullable
                  as num,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        recurringIntervalDays: null == recurringIntervalDays
            ? _value.recurringIntervalDays
            : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MaintenanceEntryCreateImpl implements _MaintenanceEntryCreate {
  const _$MaintenanceEntryCreateImpl({
    required this.name,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    this.scheduledDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    this.completedDate,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) this.cost = 0,
    @JsonKey(includeIfNull: false) this.description,
    this.recurringIntervalDays = 0,
  });

  factory _$MaintenanceEntryCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MaintenanceEntryCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  final DateTime? scheduledDate;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  final DateTime? completedDate;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString)
  final num cost;
  @override
  @JsonKey(includeIfNull: false)
  final String? description;
  @override
  @JsonKey()
  final int recurringIntervalDays;

  @override
  String toString() {
    return 'MaintenanceEntryCreate(name: $name, scheduledDate: $scheduledDate, completedDate: $completedDate, cost: $cost, description: $description, recurringIntervalDays: $recurringIntervalDays)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaintenanceEntryCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.scheduledDate, scheduledDate) ||
                other.scheduledDate == scheduledDate) &&
            (identical(other.completedDate, completedDate) ||
                other.completedDate == completedDate) &&
            (identical(other.cost, cost) || other.cost == cost) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.recurringIntervalDays, recurringIntervalDays) ||
                other.recurringIntervalDays == recurringIntervalDays));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    scheduledDate,
    completedDate,
    cost,
    description,
    recurringIntervalDays,
  );

  /// Create a copy of MaintenanceEntryCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MaintenanceEntryCreateImplCopyWith<_$MaintenanceEntryCreateImpl>
  get copyWith =>
      __$$MaintenanceEntryCreateImplCopyWithImpl<_$MaintenanceEntryCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MaintenanceEntryCreateImplToJson(this);
  }
}

abstract class _MaintenanceEntryCreate implements MaintenanceEntryCreate {
  const factory _MaintenanceEntryCreate({
    required final String name,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    final DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    final DateTime? completedDate,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) final num cost,
    @JsonKey(includeIfNull: false) final String? description,
    final int recurringIntervalDays,
  }) = _$MaintenanceEntryCreateImpl;

  factory _MaintenanceEntryCreate.fromJson(Map<String, dynamic> json) =
      _$MaintenanceEntryCreateImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get scheduledDate;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get completedDate;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString)
  num get cost;
  @override
  @JsonKey(includeIfNull: false)
  String? get description;
  @override
  int get recurringIntervalDays;

  /// Create a copy of MaintenanceEntryCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MaintenanceEntryCreateImplCopyWith<_$MaintenanceEntryCreateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

MaintenanceEntryUpdate _$MaintenanceEntryUpdateFromJson(
  Map<String, dynamic> json,
) {
  return _MaintenanceEntryUpdate.fromJson(json);
}

/// @nodoc
mixin _$MaintenanceEntryUpdate {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get scheduledDate => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get completedDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString)
  num get cost => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get description => throw _privateConstructorUsedError;
  int get recurringIntervalDays => throw _privateConstructorUsedError;

  /// Serializes this MaintenanceEntryUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MaintenanceEntryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MaintenanceEntryUpdateCopyWith<MaintenanceEntryUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaintenanceEntryUpdateCopyWith<$Res> {
  factory $MaintenanceEntryUpdateCopyWith(
    MaintenanceEntryUpdate value,
    $Res Function(MaintenanceEntryUpdate) then,
  ) = _$MaintenanceEntryUpdateCopyWithImpl<$Res, MaintenanceEntryUpdate>;
  @useResult
  $Res call({
    String name,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? completedDate,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) num cost,
    @JsonKey(includeIfNull: false) String? description,
    int recurringIntervalDays,
  });
}

/// @nodoc
class _$MaintenanceEntryUpdateCopyWithImpl<
  $Res,
  $Val extends MaintenanceEntryUpdate
>
    implements $MaintenanceEntryUpdateCopyWith<$Res> {
  _$MaintenanceEntryUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MaintenanceEntryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? scheduledDate = freezed,
    Object? completedDate = freezed,
    Object? cost = null,
    Object? description = freezed,
    Object? recurringIntervalDays = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduledDate: freezed == scheduledDate
                ? _value.scheduledDate
                : scheduledDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            completedDate: freezed == completedDate
                ? _value.completedDate
                : completedDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            cost: null == cost
                ? _value.cost
                : cost // ignore: cast_nullable_to_non_nullable
                      as num,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            recurringIntervalDays: null == recurringIntervalDays
                ? _value.recurringIntervalDays
                : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MaintenanceEntryUpdateImplCopyWith<$Res>
    implements $MaintenanceEntryUpdateCopyWith<$Res> {
  factory _$$MaintenanceEntryUpdateImplCopyWith(
    _$MaintenanceEntryUpdateImpl value,
    $Res Function(_$MaintenanceEntryUpdateImpl) then,
  ) = __$$MaintenanceEntryUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? completedDate,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) num cost,
    @JsonKey(includeIfNull: false) String? description,
    int recurringIntervalDays,
  });
}

/// @nodoc
class __$$MaintenanceEntryUpdateImplCopyWithImpl<$Res>
    extends
        _$MaintenanceEntryUpdateCopyWithImpl<$Res, _$MaintenanceEntryUpdateImpl>
    implements _$$MaintenanceEntryUpdateImplCopyWith<$Res> {
  __$$MaintenanceEntryUpdateImplCopyWithImpl(
    _$MaintenanceEntryUpdateImpl _value,
    $Res Function(_$MaintenanceEntryUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MaintenanceEntryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? scheduledDate = freezed,
    Object? completedDate = freezed,
    Object? cost = null,
    Object? description = freezed,
    Object? recurringIntervalDays = null,
  }) {
    return _then(
      _$MaintenanceEntryUpdateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduledDate: freezed == scheduledDate
            ? _value.scheduledDate
            : scheduledDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        completedDate: freezed == completedDate
            ? _value.completedDate
            : completedDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cost: null == cost
            ? _value.cost
            : cost // ignore: cast_nullable_to_non_nullable
                  as num,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        recurringIntervalDays: null == recurringIntervalDays
            ? _value.recurringIntervalDays
            : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MaintenanceEntryUpdateImpl implements _MaintenanceEntryUpdate {
  const _$MaintenanceEntryUpdateImpl({
    required this.name,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    this.scheduledDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    this.completedDate,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) this.cost = 0,
    @JsonKey(includeIfNull: false) this.description,
    this.recurringIntervalDays = 0,
  });

  factory _$MaintenanceEntryUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MaintenanceEntryUpdateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  final DateTime? scheduledDate;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  final DateTime? completedDate;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString)
  final num cost;
  @override
  @JsonKey(includeIfNull: false)
  final String? description;
  @override
  @JsonKey()
  final int recurringIntervalDays;

  @override
  String toString() {
    return 'MaintenanceEntryUpdate(name: $name, scheduledDate: $scheduledDate, completedDate: $completedDate, cost: $cost, description: $description, recurringIntervalDays: $recurringIntervalDays)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaintenanceEntryUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.scheduledDate, scheduledDate) ||
                other.scheduledDate == scheduledDate) &&
            (identical(other.completedDate, completedDate) ||
                other.completedDate == completedDate) &&
            (identical(other.cost, cost) || other.cost == cost) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.recurringIntervalDays, recurringIntervalDays) ||
                other.recurringIntervalDays == recurringIntervalDays));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    scheduledDate,
    completedDate,
    cost,
    description,
    recurringIntervalDays,
  );

  /// Create a copy of MaintenanceEntryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MaintenanceEntryUpdateImplCopyWith<_$MaintenanceEntryUpdateImpl>
  get copyWith =>
      __$$MaintenanceEntryUpdateImplCopyWithImpl<_$MaintenanceEntryUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MaintenanceEntryUpdateImplToJson(this);
  }
}

abstract class _MaintenanceEntryUpdate implements MaintenanceEntryUpdate {
  const factory _MaintenanceEntryUpdate({
    required final String name,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    final DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    final DateTime? completedDate,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) final num cost,
    @JsonKey(includeIfNull: false) final String? description,
    final int recurringIntervalDays,
  }) = _$MaintenanceEntryUpdateImpl;

  factory _MaintenanceEntryUpdate.fromJson(Map<String, dynamic> json) =
      _$MaintenanceEntryUpdateImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get scheduledDate;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get completedDate;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString)
  num get cost;
  @override
  @JsonKey(includeIfNull: false)
  String? get description;
  @override
  int get recurringIntervalDays;

  /// Create a copy of MaintenanceEntryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MaintenanceEntryUpdateImplCopyWith<_$MaintenanceEntryUpdateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ItemDuplicateRequest _$ItemDuplicateRequestFromJson(Map<String, dynamic> json) {
  return _ItemDuplicateRequest.fromJson(json);
}

/// @nodoc
mixin _$ItemDuplicateRequest {
  bool get copyMaintenance => throw _privateConstructorUsedError;
  bool get copyAttachments => throw _privateConstructorUsedError;
  bool get copyCustomFields =>
      throw _privateConstructorUsedError; // `repo.DuplicateOptions`: the server adds no text of its own (IT9), so
  // the copy keeps the original name unless a localized prefix/suffix is
  // sent.
  @JsonKey(includeIfNull: false)
  String? get copyPrefix => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get nameSuffix => throw _privateConstructorUsedError;

  /// Overrides the copied quantity (e.g. 1 to reset); null keeps it.
  @JsonKey(includeIfNull: false)
  int? get quantity => throw _privateConstructorUsedError;

  /// Serializes this ItemDuplicateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemDuplicateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemDuplicateRequestCopyWith<ItemDuplicateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemDuplicateRequestCopyWith<$Res> {
  factory $ItemDuplicateRequestCopyWith(
    ItemDuplicateRequest value,
    $Res Function(ItemDuplicateRequest) then,
  ) = _$ItemDuplicateRequestCopyWithImpl<$Res, ItemDuplicateRequest>;
  @useResult
  $Res call({
    bool copyMaintenance,
    bool copyAttachments,
    bool copyCustomFields,
    @JsonKey(includeIfNull: false) String? copyPrefix,
    @JsonKey(includeIfNull: false) String? nameSuffix,
    @JsonKey(includeIfNull: false) int? quantity,
  });
}

/// @nodoc
class _$ItemDuplicateRequestCopyWithImpl<
  $Res,
  $Val extends ItemDuplicateRequest
>
    implements $ItemDuplicateRequestCopyWith<$Res> {
  _$ItemDuplicateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemDuplicateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? copyMaintenance = null,
    Object? copyAttachments = null,
    Object? copyCustomFields = null,
    Object? copyPrefix = freezed,
    Object? nameSuffix = freezed,
    Object? quantity = freezed,
  }) {
    return _then(
      _value.copyWith(
            copyMaintenance: null == copyMaintenance
                ? _value.copyMaintenance
                : copyMaintenance // ignore: cast_nullable_to_non_nullable
                      as bool,
            copyAttachments: null == copyAttachments
                ? _value.copyAttachments
                : copyAttachments // ignore: cast_nullable_to_non_nullable
                      as bool,
            copyCustomFields: null == copyCustomFields
                ? _value.copyCustomFields
                : copyCustomFields // ignore: cast_nullable_to_non_nullable
                      as bool,
            copyPrefix: freezed == copyPrefix
                ? _value.copyPrefix
                : copyPrefix // ignore: cast_nullable_to_non_nullable
                      as String?,
            nameSuffix: freezed == nameSuffix
                ? _value.nameSuffix
                : nameSuffix // ignore: cast_nullable_to_non_nullable
                      as String?,
            quantity: freezed == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemDuplicateRequestImplCopyWith<$Res>
    implements $ItemDuplicateRequestCopyWith<$Res> {
  factory _$$ItemDuplicateRequestImplCopyWith(
    _$ItemDuplicateRequestImpl value,
    $Res Function(_$ItemDuplicateRequestImpl) then,
  ) = __$$ItemDuplicateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool copyMaintenance,
    bool copyAttachments,
    bool copyCustomFields,
    @JsonKey(includeIfNull: false) String? copyPrefix,
    @JsonKey(includeIfNull: false) String? nameSuffix,
    @JsonKey(includeIfNull: false) int? quantity,
  });
}

/// @nodoc
class __$$ItemDuplicateRequestImplCopyWithImpl<$Res>
    extends _$ItemDuplicateRequestCopyWithImpl<$Res, _$ItemDuplicateRequestImpl>
    implements _$$ItemDuplicateRequestImplCopyWith<$Res> {
  __$$ItemDuplicateRequestImplCopyWithImpl(
    _$ItemDuplicateRequestImpl _value,
    $Res Function(_$ItemDuplicateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemDuplicateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? copyMaintenance = null,
    Object? copyAttachments = null,
    Object? copyCustomFields = null,
    Object? copyPrefix = freezed,
    Object? nameSuffix = freezed,
    Object? quantity = freezed,
  }) {
    return _then(
      _$ItemDuplicateRequestImpl(
        copyMaintenance: null == copyMaintenance
            ? _value.copyMaintenance
            : copyMaintenance // ignore: cast_nullable_to_non_nullable
                  as bool,
        copyAttachments: null == copyAttachments
            ? _value.copyAttachments
            : copyAttachments // ignore: cast_nullable_to_non_nullable
                  as bool,
        copyCustomFields: null == copyCustomFields
            ? _value.copyCustomFields
            : copyCustomFields // ignore: cast_nullable_to_non_nullable
                  as bool,
        copyPrefix: freezed == copyPrefix
            ? _value.copyPrefix
            : copyPrefix // ignore: cast_nullable_to_non_nullable
                  as String?,
        nameSuffix: freezed == nameSuffix
            ? _value.nameSuffix
            : nameSuffix // ignore: cast_nullable_to_non_nullable
                  as String?,
        quantity: freezed == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemDuplicateRequestImpl implements _ItemDuplicateRequest {
  const _$ItemDuplicateRequestImpl({
    this.copyMaintenance = true,
    this.copyAttachments = true,
    this.copyCustomFields = true,
    @JsonKey(includeIfNull: false) this.copyPrefix,
    @JsonKey(includeIfNull: false) this.nameSuffix,
    @JsonKey(includeIfNull: false) this.quantity,
  });

  factory _$ItemDuplicateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemDuplicateRequestImplFromJson(json);

  @override
  @JsonKey()
  final bool copyMaintenance;
  @override
  @JsonKey()
  final bool copyAttachments;
  @override
  @JsonKey()
  final bool copyCustomFields;
  // `repo.DuplicateOptions`: the server adds no text of its own (IT9), so
  // the copy keeps the original name unless a localized prefix/suffix is
  // sent.
  @override
  @JsonKey(includeIfNull: false)
  final String? copyPrefix;
  @override
  @JsonKey(includeIfNull: false)
  final String? nameSuffix;

  /// Overrides the copied quantity (e.g. 1 to reset); null keeps it.
  @override
  @JsonKey(includeIfNull: false)
  final int? quantity;

  @override
  String toString() {
    return 'ItemDuplicateRequest(copyMaintenance: $copyMaintenance, copyAttachments: $copyAttachments, copyCustomFields: $copyCustomFields, copyPrefix: $copyPrefix, nameSuffix: $nameSuffix, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemDuplicateRequestImpl &&
            (identical(other.copyMaintenance, copyMaintenance) ||
                other.copyMaintenance == copyMaintenance) &&
            (identical(other.copyAttachments, copyAttachments) ||
                other.copyAttachments == copyAttachments) &&
            (identical(other.copyCustomFields, copyCustomFields) ||
                other.copyCustomFields == copyCustomFields) &&
            (identical(other.copyPrefix, copyPrefix) ||
                other.copyPrefix == copyPrefix) &&
            (identical(other.nameSuffix, nameSuffix) ||
                other.nameSuffix == nameSuffix) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    copyMaintenance,
    copyAttachments,
    copyCustomFields,
    copyPrefix,
    nameSuffix,
    quantity,
  );

  /// Create a copy of ItemDuplicateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemDuplicateRequestImplCopyWith<_$ItemDuplicateRequestImpl>
  get copyWith =>
      __$$ItemDuplicateRequestImplCopyWithImpl<_$ItemDuplicateRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemDuplicateRequestImplToJson(this);
  }
}

abstract class _ItemDuplicateRequest implements ItemDuplicateRequest {
  const factory _ItemDuplicateRequest({
    final bool copyMaintenance,
    final bool copyAttachments,
    final bool copyCustomFields,
    @JsonKey(includeIfNull: false) final String? copyPrefix,
    @JsonKey(includeIfNull: false) final String? nameSuffix,
    @JsonKey(includeIfNull: false) final int? quantity,
  }) = _$ItemDuplicateRequestImpl;

  factory _ItemDuplicateRequest.fromJson(Map<String, dynamic> json) =
      _$ItemDuplicateRequestImpl.fromJson;

  @override
  bool get copyMaintenance;
  @override
  bool get copyAttachments;
  @override
  bool get copyCustomFields; // `repo.DuplicateOptions`: the server adds no text of its own (IT9), so
  // the copy keeps the original name unless a localized prefix/suffix is
  // sent.
  @override
  @JsonKey(includeIfNull: false)
  String? get copyPrefix;
  @override
  @JsonKey(includeIfNull: false)
  String? get nameSuffix;

  /// Overrides the copied quantity (e.g. 1 to reset); null keeps it.
  @override
  @JsonKey(includeIfNull: false)
  int? get quantity;

  /// Create a copy of ItemDuplicateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemDuplicateRequestImplCopyWith<_$ItemDuplicateRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ItemDuplicateMatch _$ItemDuplicateMatchFromJson(Map<String, dynamic> json) {
  return _ItemDuplicateMatch.fromJson(json);
}

/// @nodoc
mixin _$ItemDuplicateMatch {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this ItemDuplicateMatch to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemDuplicateMatch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemDuplicateMatchCopyWith<ItemDuplicateMatch> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemDuplicateMatchCopyWith<$Res> {
  factory $ItemDuplicateMatchCopyWith(
    ItemDuplicateMatch value,
    $Res Function(ItemDuplicateMatch) then,
  ) = _$ItemDuplicateMatchCopyWithImpl<$Res, ItemDuplicateMatch>;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class _$ItemDuplicateMatchCopyWithImpl<$Res, $Val extends ItemDuplicateMatch>
    implements $ItemDuplicateMatchCopyWith<$Res> {
  _$ItemDuplicateMatchCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemDuplicateMatch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemDuplicateMatchImplCopyWith<$Res>
    implements $ItemDuplicateMatchCopyWith<$Res> {
  factory _$$ItemDuplicateMatchImplCopyWith(
    _$ItemDuplicateMatchImpl value,
    $Res Function(_$ItemDuplicateMatchImpl) then,
  ) = __$$ItemDuplicateMatchImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$$ItemDuplicateMatchImplCopyWithImpl<$Res>
    extends _$ItemDuplicateMatchCopyWithImpl<$Res, _$ItemDuplicateMatchImpl>
    implements _$$ItemDuplicateMatchImplCopyWith<$Res> {
  __$$ItemDuplicateMatchImplCopyWithImpl(
    _$ItemDuplicateMatchImpl _value,
    $Res Function(_$ItemDuplicateMatchImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemDuplicateMatch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$ItemDuplicateMatchImpl(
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
class _$ItemDuplicateMatchImpl extends _ItemDuplicateMatch {
  const _$ItemDuplicateMatchImpl({this.id = '', this.name = ''}) : super._();

  factory _$ItemDuplicateMatchImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemDuplicateMatchImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'ItemDuplicateMatch(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemDuplicateMatchImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of ItemDuplicateMatch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemDuplicateMatchImplCopyWith<_$ItemDuplicateMatchImpl> get copyWith =>
      __$$ItemDuplicateMatchImplCopyWithImpl<_$ItemDuplicateMatchImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemDuplicateMatchImplToJson(this);
  }
}

abstract class _ItemDuplicateMatch extends ItemDuplicateMatch {
  const factory _ItemDuplicateMatch({final String id, final String name}) =
      _$ItemDuplicateMatchImpl;
  const _ItemDuplicateMatch._() : super._();

  factory _ItemDuplicateMatch.fromJson(Map<String, dynamic> json) =
      _$ItemDuplicateMatchImpl.fromJson;

  @override
  String get id;
  @override
  String get name;

  /// Create a copy of ItemDuplicateMatch
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemDuplicateMatchImplCopyWith<_$ItemDuplicateMatchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TemplateCreateRequest _$TemplateCreateRequestFromJson(
  Map<String, dynamic> json,
) {
  return _TemplateCreateRequest.fromJson(json);
}

/// @nodoc
mixin _$TemplateCreateRequest {
  String get itemId => throw _privateConstructorUsedError;

  /// Serializes this TemplateCreateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TemplateCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TemplateCreateRequestCopyWith<TemplateCreateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TemplateCreateRequestCopyWith<$Res> {
  factory $TemplateCreateRequestCopyWith(
    TemplateCreateRequest value,
    $Res Function(TemplateCreateRequest) then,
  ) = _$TemplateCreateRequestCopyWithImpl<$Res, TemplateCreateRequest>;
  @useResult
  $Res call({String itemId});
}

/// @nodoc
class _$TemplateCreateRequestCopyWithImpl<
  $Res,
  $Val extends TemplateCreateRequest
>
    implements $TemplateCreateRequestCopyWith<$Res> {
  _$TemplateCreateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TemplateCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? itemId = null}) {
    return _then(
      _value.copyWith(
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TemplateCreateRequestImplCopyWith<$Res>
    implements $TemplateCreateRequestCopyWith<$Res> {
  factory _$$TemplateCreateRequestImplCopyWith(
    _$TemplateCreateRequestImpl value,
    $Res Function(_$TemplateCreateRequestImpl) then,
  ) = __$$TemplateCreateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String itemId});
}

/// @nodoc
class __$$TemplateCreateRequestImplCopyWithImpl<$Res>
    extends
        _$TemplateCreateRequestCopyWithImpl<$Res, _$TemplateCreateRequestImpl>
    implements _$$TemplateCreateRequestImplCopyWith<$Res> {
  __$$TemplateCreateRequestImplCopyWithImpl(
    _$TemplateCreateRequestImpl _value,
    $Res Function(_$TemplateCreateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TemplateCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? itemId = null}) {
    return _then(
      _$TemplateCreateRequestImpl(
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
class _$TemplateCreateRequestImpl implements _TemplateCreateRequest {
  const _$TemplateCreateRequestImpl({required this.itemId});

  factory _$TemplateCreateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$TemplateCreateRequestImplFromJson(json);

  @override
  final String itemId;

  @override
  String toString() {
    return 'TemplateCreateRequest(itemId: $itemId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TemplateCreateRequestImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, itemId);

  /// Create a copy of TemplateCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TemplateCreateRequestImplCopyWith<_$TemplateCreateRequestImpl>
  get copyWith =>
      __$$TemplateCreateRequestImplCopyWithImpl<_$TemplateCreateRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TemplateCreateRequestImplToJson(this);
  }
}

abstract class _TemplateCreateRequest implements TemplateCreateRequest {
  const factory _TemplateCreateRequest({required final String itemId}) =
      _$TemplateCreateRequestImpl;

  factory _TemplateCreateRequest.fromJson(Map<String, dynamic> json) =
      _$TemplateCreateRequestImpl.fromJson;

  @override
  String get itemId;

  /// Create a copy of TemplateCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TemplateCreateRequestImplCopyWith<_$TemplateCreateRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ItemTemplateSummary _$ItemTemplateSummaryFromJson(Map<String, dynamic> json) {
  return _ItemTemplateSummary.fromJson(json);
}

/// @nodoc
mixin _$ItemTemplateSummary {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Live (not trashed) items created from this template (TPL7).
  int get usageCount => throw _privateConstructorUsedError;

  /// Serializes this ItemTemplateSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemTemplateSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemTemplateSummaryCopyWith<ItemTemplateSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemTemplateSummaryCopyWith<$Res> {
  factory $ItemTemplateSummaryCopyWith(
    ItemTemplateSummary value,
    $Res Function(ItemTemplateSummary) then,
  ) = _$ItemTemplateSummaryCopyWithImpl<$Res, ItemTemplateSummary>;
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    DateTime createdAt,
    DateTime updatedAt,
    int usageCount,
  });
}

/// @nodoc
class _$ItemTemplateSummaryCopyWithImpl<$Res, $Val extends ItemTemplateSummary>
    implements $ItemTemplateSummaryCopyWith<$Res> {
  _$ItemTemplateSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemTemplateSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? usageCount = null,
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
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            usageCount: null == usageCount
                ? _value.usageCount
                : usageCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemTemplateSummaryImplCopyWith<$Res>
    implements $ItemTemplateSummaryCopyWith<$Res> {
  factory _$$ItemTemplateSummaryImplCopyWith(
    _$ItemTemplateSummaryImpl value,
    $Res Function(_$ItemTemplateSummaryImpl) then,
  ) = __$$ItemTemplateSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    DateTime createdAt,
    DateTime updatedAt,
    int usageCount,
  });
}

/// @nodoc
class __$$ItemTemplateSummaryImplCopyWithImpl<$Res>
    extends _$ItemTemplateSummaryCopyWithImpl<$Res, _$ItemTemplateSummaryImpl>
    implements _$$ItemTemplateSummaryImplCopyWith<$Res> {
  __$$ItemTemplateSummaryImplCopyWithImpl(
    _$ItemTemplateSummaryImpl _value,
    $Res Function(_$ItemTemplateSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemTemplateSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? usageCount = null,
  }) {
    return _then(
      _$ItemTemplateSummaryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        usageCount: null == usageCount
            ? _value.usageCount
            : usageCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemTemplateSummaryImpl implements _ItemTemplateSummary {
  const _$ItemTemplateSummaryImpl({
    required this.id,
    required this.name,
    this.description,
    required this.createdAt,
    required this.updatedAt,
    this.usageCount = 0,
  });

  factory _$ItemTemplateSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemTemplateSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  /// Live (not trashed) items created from this template (TPL7).
  @override
  @JsonKey()
  final int usageCount;

  @override
  String toString() {
    return 'ItemTemplateSummary(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, usageCount: $usageCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemTemplateSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.usageCount, usageCount) ||
                other.usageCount == usageCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    createdAt,
    updatedAt,
    usageCount,
  );

  /// Create a copy of ItemTemplateSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemTemplateSummaryImplCopyWith<_$ItemTemplateSummaryImpl> get copyWith =>
      __$$ItemTemplateSummaryImplCopyWithImpl<_$ItemTemplateSummaryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemTemplateSummaryImplToJson(this);
  }
}

abstract class _ItemTemplateSummary implements ItemTemplateSummary {
  const factory _ItemTemplateSummary({
    required final String id,
    required final String name,
    final String? description,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    final int usageCount,
  }) = _$ItemTemplateSummaryImpl;

  factory _ItemTemplateSummary.fromJson(Map<String, dynamic> json) =
      _$ItemTemplateSummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get description;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;

  /// Live (not trashed) items created from this template (TPL7).
  @override
  int get usageCount;

  /// Create a copy of ItemTemplateSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemTemplateSummaryImplCopyWith<_$ItemTemplateSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TemplateRef _$TemplateRefFromJson(Map<String, dynamic> json) {
  return _TemplateRef.fromJson(json);
}

/// @nodoc
mixin _$TemplateRef {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this TemplateRef to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TemplateRef
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TemplateRefCopyWith<TemplateRef> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TemplateRefCopyWith<$Res> {
  factory $TemplateRefCopyWith(
    TemplateRef value,
    $Res Function(TemplateRef) then,
  ) = _$TemplateRefCopyWithImpl<$Res, TemplateRef>;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class _$TemplateRefCopyWithImpl<$Res, $Val extends TemplateRef>
    implements $TemplateRefCopyWith<$Res> {
  _$TemplateRefCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TemplateRef
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TemplateRefImplCopyWith<$Res>
    implements $TemplateRefCopyWith<$Res> {
  factory _$$TemplateRefImplCopyWith(
    _$TemplateRefImpl value,
    $Res Function(_$TemplateRefImpl) then,
  ) = __$$TemplateRefImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$$TemplateRefImplCopyWithImpl<$Res>
    extends _$TemplateRefCopyWithImpl<$Res, _$TemplateRefImpl>
    implements _$$TemplateRefImplCopyWith<$Res> {
  __$$TemplateRefImplCopyWithImpl(
    _$TemplateRefImpl _value,
    $Res Function(_$TemplateRefImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TemplateRef
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$TemplateRefImpl(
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
class _$TemplateRefImpl implements _TemplateRef {
  const _$TemplateRefImpl({required this.id, this.name = ''});

  factory _$TemplateRefImpl.fromJson(Map<String, dynamic> json) =>
      _$$TemplateRefImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'TemplateRef(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TemplateRefImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of TemplateRef
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TemplateRefImplCopyWith<_$TemplateRefImpl> get copyWith =>
      __$$TemplateRefImplCopyWithImpl<_$TemplateRefImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TemplateRefImplToJson(this);
  }
}

abstract class _TemplateRef implements TemplateRef {
  const factory _TemplateRef({required final String id, final String name}) =
      _$TemplateRefImpl;

  factory _TemplateRef.fromJson(Map<String, dynamic> json) =
      _$TemplateRefImpl.fromJson;

  @override
  String get id;
  @override
  String get name;

  /// Create a copy of TemplateRef
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TemplateRefImplCopyWith<_$TemplateRefImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TemplateField _$TemplateFieldFromJson(Map<String, dynamic> json) {
  return _TemplateField.fromJson(json);
}

/// @nodoc
mixin _$TemplateField {
  @JsonKey(includeIfNull: false)
  String? get id => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get textValue => throw _privateConstructorUsedError;

  /// Serializes this TemplateField to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TemplateField
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TemplateFieldCopyWith<TemplateField> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TemplateFieldCopyWith<$Res> {
  factory $TemplateFieldCopyWith(
    TemplateField value,
    $Res Function(TemplateField) then,
  ) = _$TemplateFieldCopyWithImpl<$Res, TemplateField>;
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) String? id,
    String type,
    String name,
    String textValue,
  });
}

/// @nodoc
class _$TemplateFieldCopyWithImpl<$Res, $Val extends TemplateField>
    implements $TemplateFieldCopyWith<$Res> {
  _$TemplateFieldCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TemplateField
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? type = null,
    Object? name = null,
    Object? textValue = null,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            textValue: null == textValue
                ? _value.textValue
                : textValue // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TemplateFieldImplCopyWith<$Res>
    implements $TemplateFieldCopyWith<$Res> {
  factory _$$TemplateFieldImplCopyWith(
    _$TemplateFieldImpl value,
    $Res Function(_$TemplateFieldImpl) then,
  ) = __$$TemplateFieldImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) String? id,
    String type,
    String name,
    String textValue,
  });
}

/// @nodoc
class __$$TemplateFieldImplCopyWithImpl<$Res>
    extends _$TemplateFieldCopyWithImpl<$Res, _$TemplateFieldImpl>
    implements _$$TemplateFieldImplCopyWith<$Res> {
  __$$TemplateFieldImplCopyWithImpl(
    _$TemplateFieldImpl _value,
    $Res Function(_$TemplateFieldImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TemplateField
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? type = null,
    Object? name = null,
    Object? textValue = null,
  }) {
    return _then(
      _$TemplateFieldImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        textValue: null == textValue
            ? _value.textValue
            : textValue // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TemplateFieldImpl implements _TemplateField {
  const _$TemplateFieldImpl({
    @JsonKey(includeIfNull: false) this.id,
    this.type = 'text',
    this.name = '',
    this.textValue = '',
  });

  factory _$TemplateFieldImpl.fromJson(Map<String, dynamic> json) =>
      _$$TemplateFieldImplFromJson(json);

  @override
  @JsonKey(includeIfNull: false)
  final String? id;
  @override
  @JsonKey()
  final String type;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String textValue;

  @override
  String toString() {
    return 'TemplateField(id: $id, type: $type, name: $name, textValue: $textValue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TemplateFieldImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.textValue, textValue) ||
                other.textValue == textValue));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, type, name, textValue);

  /// Create a copy of TemplateField
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TemplateFieldImplCopyWith<_$TemplateFieldImpl> get copyWith =>
      __$$TemplateFieldImplCopyWithImpl<_$TemplateFieldImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TemplateFieldImplToJson(this);
  }
}

abstract class _TemplateField implements TemplateField {
  const factory _TemplateField({
    @JsonKey(includeIfNull: false) final String? id,
    final String type,
    final String name,
    final String textValue,
  }) = _$TemplateFieldImpl;

  factory _TemplateField.fromJson(Map<String, dynamic> json) =
      _$TemplateFieldImpl.fromJson;

  @override
  @JsonKey(includeIfNull: false)
  String? get id;
  @override
  String get type;
  @override
  String get name;
  @override
  String get textValue;

  /// Create a copy of TemplateField
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TemplateFieldImplCopyWith<_$TemplateFieldImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ItemTemplateOut _$ItemTemplateOutFromJson(Map<String, dynamic> json) {
  return _ItemTemplateOut.fromJson(json);
}

/// @nodoc
mixin _$ItemTemplateOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  int get defaultQuantity => throw _privateConstructorUsedError;
  bool get defaultInsured => throw _privateConstructorUsedError;
  String get defaultName => throw _privateConstructorUsedError;
  String get defaultDescription => throw _privateConstructorUsedError;
  String get defaultManufacturer => throw _privateConstructorUsedError;
  String get defaultModelNumber => throw _privateConstructorUsedError;
  bool get defaultLifetimeWarranty => throw _privateConstructorUsedError;
  String get defaultWarrantyDetails => throw _privateConstructorUsedError;
  TemplateRef? get defaultLocation => throw _privateConstructorUsedError;
  List<TemplateRef> get defaultTags => throw _privateConstructorUsedError;
  bool get includeWarrantyFields => throw _privateConstructorUsedError;
  bool get includePurchaseFields => throw _privateConstructorUsedError;
  bool get includeSoldFields => throw _privateConstructorUsedError;
  List<TemplateField> get fields => throw _privateConstructorUsedError;

  /// Live (not trashed) items created from this template (TPL7).
  int get usageCount => throw _privateConstructorUsedError;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  int? get version => throw _privateConstructorUsedError;

  /// Serializes this ItemTemplateOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemTemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemTemplateOutCopyWith<ItemTemplateOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemTemplateOutCopyWith<$Res> {
  factory $ItemTemplateOutCopyWith(
    ItemTemplateOut value,
    $Res Function(ItemTemplateOut) then,
  ) = _$ItemTemplateOutCopyWithImpl<$Res, ItemTemplateOut>;
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    String notes,
    DateTime createdAt,
    DateTime updatedAt,
    int defaultQuantity,
    bool defaultInsured,
    String defaultName,
    String defaultDescription,
    String defaultManufacturer,
    String defaultModelNumber,
    bool defaultLifetimeWarranty,
    String defaultWarrantyDetails,
    TemplateRef? defaultLocation,
    List<TemplateRef> defaultTags,
    bool includeWarrantyFields,
    bool includePurchaseFields,
    bool includeSoldFields,
    List<TemplateField> fields,
    int usageCount,
    int? version,
  });

  $TemplateRefCopyWith<$Res>? get defaultLocation;
}

/// @nodoc
class _$ItemTemplateOutCopyWithImpl<$Res, $Val extends ItemTemplateOut>
    implements $ItemTemplateOutCopyWith<$Res> {
  _$ItemTemplateOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemTemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? notes = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? defaultQuantity = null,
    Object? defaultInsured = null,
    Object? defaultName = null,
    Object? defaultDescription = null,
    Object? defaultManufacturer = null,
    Object? defaultModelNumber = null,
    Object? defaultLifetimeWarranty = null,
    Object? defaultWarrantyDetails = null,
    Object? defaultLocation = freezed,
    Object? defaultTags = null,
    Object? includeWarrantyFields = null,
    Object? includePurchaseFields = null,
    Object? includeSoldFields = null,
    Object? fields = null,
    Object? usageCount = null,
    Object? version = freezed,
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
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            defaultQuantity: null == defaultQuantity
                ? _value.defaultQuantity
                : defaultQuantity // ignore: cast_nullable_to_non_nullable
                      as int,
            defaultInsured: null == defaultInsured
                ? _value.defaultInsured
                : defaultInsured // ignore: cast_nullable_to_non_nullable
                      as bool,
            defaultName: null == defaultName
                ? _value.defaultName
                : defaultName // ignore: cast_nullable_to_non_nullable
                      as String,
            defaultDescription: null == defaultDescription
                ? _value.defaultDescription
                : defaultDescription // ignore: cast_nullable_to_non_nullable
                      as String,
            defaultManufacturer: null == defaultManufacturer
                ? _value.defaultManufacturer
                : defaultManufacturer // ignore: cast_nullable_to_non_nullable
                      as String,
            defaultModelNumber: null == defaultModelNumber
                ? _value.defaultModelNumber
                : defaultModelNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            defaultLifetimeWarranty: null == defaultLifetimeWarranty
                ? _value.defaultLifetimeWarranty
                : defaultLifetimeWarranty // ignore: cast_nullable_to_non_nullable
                      as bool,
            defaultWarrantyDetails: null == defaultWarrantyDetails
                ? _value.defaultWarrantyDetails
                : defaultWarrantyDetails // ignore: cast_nullable_to_non_nullable
                      as String,
            defaultLocation: freezed == defaultLocation
                ? _value.defaultLocation
                : defaultLocation // ignore: cast_nullable_to_non_nullable
                      as TemplateRef?,
            defaultTags: null == defaultTags
                ? _value.defaultTags
                : defaultTags // ignore: cast_nullable_to_non_nullable
                      as List<TemplateRef>,
            includeWarrantyFields: null == includeWarrantyFields
                ? _value.includeWarrantyFields
                : includeWarrantyFields // ignore: cast_nullable_to_non_nullable
                      as bool,
            includePurchaseFields: null == includePurchaseFields
                ? _value.includePurchaseFields
                : includePurchaseFields // ignore: cast_nullable_to_non_nullable
                      as bool,
            includeSoldFields: null == includeSoldFields
                ? _value.includeSoldFields
                : includeSoldFields // ignore: cast_nullable_to_non_nullable
                      as bool,
            fields: null == fields
                ? _value.fields
                : fields // ignore: cast_nullable_to_non_nullable
                      as List<TemplateField>,
            usageCount: null == usageCount
                ? _value.usageCount
                : usageCount // ignore: cast_nullable_to_non_nullable
                      as int,
            version: freezed == version
                ? _value.version
                : version // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }

  /// Create a copy of ItemTemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TemplateRefCopyWith<$Res>? get defaultLocation {
    if (_value.defaultLocation == null) {
      return null;
    }

    return $TemplateRefCopyWith<$Res>(_value.defaultLocation!, (value) {
      return _then(_value.copyWith(defaultLocation: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ItemTemplateOutImplCopyWith<$Res>
    implements $ItemTemplateOutCopyWith<$Res> {
  factory _$$ItemTemplateOutImplCopyWith(
    _$ItemTemplateOutImpl value,
    $Res Function(_$ItemTemplateOutImpl) then,
  ) = __$$ItemTemplateOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    String notes,
    DateTime createdAt,
    DateTime updatedAt,
    int defaultQuantity,
    bool defaultInsured,
    String defaultName,
    String defaultDescription,
    String defaultManufacturer,
    String defaultModelNumber,
    bool defaultLifetimeWarranty,
    String defaultWarrantyDetails,
    TemplateRef? defaultLocation,
    List<TemplateRef> defaultTags,
    bool includeWarrantyFields,
    bool includePurchaseFields,
    bool includeSoldFields,
    List<TemplateField> fields,
    int usageCount,
    int? version,
  });

  @override
  $TemplateRefCopyWith<$Res>? get defaultLocation;
}

/// @nodoc
class __$$ItemTemplateOutImplCopyWithImpl<$Res>
    extends _$ItemTemplateOutCopyWithImpl<$Res, _$ItemTemplateOutImpl>
    implements _$$ItemTemplateOutImplCopyWith<$Res> {
  __$$ItemTemplateOutImplCopyWithImpl(
    _$ItemTemplateOutImpl _value,
    $Res Function(_$ItemTemplateOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemTemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? notes = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? defaultQuantity = null,
    Object? defaultInsured = null,
    Object? defaultName = null,
    Object? defaultDescription = null,
    Object? defaultManufacturer = null,
    Object? defaultModelNumber = null,
    Object? defaultLifetimeWarranty = null,
    Object? defaultWarrantyDetails = null,
    Object? defaultLocation = freezed,
    Object? defaultTags = null,
    Object? includeWarrantyFields = null,
    Object? includePurchaseFields = null,
    Object? includeSoldFields = null,
    Object? fields = null,
    Object? usageCount = null,
    Object? version = freezed,
  }) {
    return _then(
      _$ItemTemplateOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        defaultQuantity: null == defaultQuantity
            ? _value.defaultQuantity
            : defaultQuantity // ignore: cast_nullable_to_non_nullable
                  as int,
        defaultInsured: null == defaultInsured
            ? _value.defaultInsured
            : defaultInsured // ignore: cast_nullable_to_non_nullable
                  as bool,
        defaultName: null == defaultName
            ? _value.defaultName
            : defaultName // ignore: cast_nullable_to_non_nullable
                  as String,
        defaultDescription: null == defaultDescription
            ? _value.defaultDescription
            : defaultDescription // ignore: cast_nullable_to_non_nullable
                  as String,
        defaultManufacturer: null == defaultManufacturer
            ? _value.defaultManufacturer
            : defaultManufacturer // ignore: cast_nullable_to_non_nullable
                  as String,
        defaultModelNumber: null == defaultModelNumber
            ? _value.defaultModelNumber
            : defaultModelNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        defaultLifetimeWarranty: null == defaultLifetimeWarranty
            ? _value.defaultLifetimeWarranty
            : defaultLifetimeWarranty // ignore: cast_nullable_to_non_nullable
                  as bool,
        defaultWarrantyDetails: null == defaultWarrantyDetails
            ? _value.defaultWarrantyDetails
            : defaultWarrantyDetails // ignore: cast_nullable_to_non_nullable
                  as String,
        defaultLocation: freezed == defaultLocation
            ? _value.defaultLocation
            : defaultLocation // ignore: cast_nullable_to_non_nullable
                  as TemplateRef?,
        defaultTags: null == defaultTags
            ? _value._defaultTags
            : defaultTags // ignore: cast_nullable_to_non_nullable
                  as List<TemplateRef>,
        includeWarrantyFields: null == includeWarrantyFields
            ? _value.includeWarrantyFields
            : includeWarrantyFields // ignore: cast_nullable_to_non_nullable
                  as bool,
        includePurchaseFields: null == includePurchaseFields
            ? _value.includePurchaseFields
            : includePurchaseFields // ignore: cast_nullable_to_non_nullable
                  as bool,
        includeSoldFields: null == includeSoldFields
            ? _value.includeSoldFields
            : includeSoldFields // ignore: cast_nullable_to_non_nullable
                  as bool,
        fields: null == fields
            ? _value._fields
            : fields // ignore: cast_nullable_to_non_nullable
                  as List<TemplateField>,
        usageCount: null == usageCount
            ? _value.usageCount
            : usageCount // ignore: cast_nullable_to_non_nullable
                  as int,
        version: freezed == version
            ? _value.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ItemTemplateOutImpl implements _ItemTemplateOut {
  const _$ItemTemplateOutImpl({
    required this.id,
    required this.name,
    this.description,
    this.notes = '',
    required this.createdAt,
    required this.updatedAt,
    this.defaultQuantity = 1,
    this.defaultInsured = false,
    this.defaultName = '',
    this.defaultDescription = '',
    this.defaultManufacturer = '',
    this.defaultModelNumber = '',
    this.defaultLifetimeWarranty = false,
    this.defaultWarrantyDetails = '',
    this.defaultLocation,
    final List<TemplateRef> defaultTags = const <TemplateRef>[],
    this.includeWarrantyFields = false,
    this.includePurchaseFields = false,
    this.includeSoldFields = false,
    final List<TemplateField> fields = const <TemplateField>[],
    this.usageCount = 0,
    this.version,
  }) : _defaultTags = defaultTags,
       _fields = fields;

  factory _$ItemTemplateOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemTemplateOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  @override
  @JsonKey()
  final String notes;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  @JsonKey()
  final int defaultQuantity;
  @override
  @JsonKey()
  final bool defaultInsured;
  @override
  @JsonKey()
  final String defaultName;
  @override
  @JsonKey()
  final String defaultDescription;
  @override
  @JsonKey()
  final String defaultManufacturer;
  @override
  @JsonKey()
  final String defaultModelNumber;
  @override
  @JsonKey()
  final bool defaultLifetimeWarranty;
  @override
  @JsonKey()
  final String defaultWarrantyDetails;
  @override
  final TemplateRef? defaultLocation;
  final List<TemplateRef> _defaultTags;
  @override
  @JsonKey()
  List<TemplateRef> get defaultTags {
    if (_defaultTags is EqualUnmodifiableListView) return _defaultTags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_defaultTags);
  }

  @override
  @JsonKey()
  final bool includeWarrantyFields;
  @override
  @JsonKey()
  final bool includePurchaseFields;
  @override
  @JsonKey()
  final bool includeSoldFields;
  final List<TemplateField> _fields;
  @override
  @JsonKey()
  List<TemplateField> get fields {
    if (_fields is EqualUnmodifiableListView) return _fields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_fields);
  }

  /// Live (not trashed) items created from this template (TPL7).
  @override
  @JsonKey()
  final int usageCount;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  @override
  final int? version;

  @override
  String toString() {
    return 'ItemTemplateOut(id: $id, name: $name, description: $description, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt, defaultQuantity: $defaultQuantity, defaultInsured: $defaultInsured, defaultName: $defaultName, defaultDescription: $defaultDescription, defaultManufacturer: $defaultManufacturer, defaultModelNumber: $defaultModelNumber, defaultLifetimeWarranty: $defaultLifetimeWarranty, defaultWarrantyDetails: $defaultWarrantyDetails, defaultLocation: $defaultLocation, defaultTags: $defaultTags, includeWarrantyFields: $includeWarrantyFields, includePurchaseFields: $includePurchaseFields, includeSoldFields: $includeSoldFields, fields: $fields, usageCount: $usageCount, version: $version)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemTemplateOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.defaultQuantity, defaultQuantity) ||
                other.defaultQuantity == defaultQuantity) &&
            (identical(other.defaultInsured, defaultInsured) ||
                other.defaultInsured == defaultInsured) &&
            (identical(other.defaultName, defaultName) ||
                other.defaultName == defaultName) &&
            (identical(other.defaultDescription, defaultDescription) ||
                other.defaultDescription == defaultDescription) &&
            (identical(other.defaultManufacturer, defaultManufacturer) ||
                other.defaultManufacturer == defaultManufacturer) &&
            (identical(other.defaultModelNumber, defaultModelNumber) ||
                other.defaultModelNumber == defaultModelNumber) &&
            (identical(
                  other.defaultLifetimeWarranty,
                  defaultLifetimeWarranty,
                ) ||
                other.defaultLifetimeWarranty == defaultLifetimeWarranty) &&
            (identical(other.defaultWarrantyDetails, defaultWarrantyDetails) ||
                other.defaultWarrantyDetails == defaultWarrantyDetails) &&
            (identical(other.defaultLocation, defaultLocation) ||
                other.defaultLocation == defaultLocation) &&
            const DeepCollectionEquality().equals(
              other._defaultTags,
              _defaultTags,
            ) &&
            (identical(other.includeWarrantyFields, includeWarrantyFields) ||
                other.includeWarrantyFields == includeWarrantyFields) &&
            (identical(other.includePurchaseFields, includePurchaseFields) ||
                other.includePurchaseFields == includePurchaseFields) &&
            (identical(other.includeSoldFields, includeSoldFields) ||
                other.includeSoldFields == includeSoldFields) &&
            const DeepCollectionEquality().equals(other._fields, _fields) &&
            (identical(other.usageCount, usageCount) ||
                other.usageCount == usageCount) &&
            (identical(other.version, version) || other.version == version));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    name,
    description,
    notes,
    createdAt,
    updatedAt,
    defaultQuantity,
    defaultInsured,
    defaultName,
    defaultDescription,
    defaultManufacturer,
    defaultModelNumber,
    defaultLifetimeWarranty,
    defaultWarrantyDetails,
    defaultLocation,
    const DeepCollectionEquality().hash(_defaultTags),
    includeWarrantyFields,
    includePurchaseFields,
    includeSoldFields,
    const DeepCollectionEquality().hash(_fields),
    usageCount,
    version,
  ]);

  /// Create a copy of ItemTemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemTemplateOutImplCopyWith<_$ItemTemplateOutImpl> get copyWith =>
      __$$ItemTemplateOutImplCopyWithImpl<_$ItemTemplateOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemTemplateOutImplToJson(this);
  }
}

abstract class _ItemTemplateOut implements ItemTemplateOut {
  const factory _ItemTemplateOut({
    required final String id,
    required final String name,
    final String? description,
    final String notes,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    final int defaultQuantity,
    final bool defaultInsured,
    final String defaultName,
    final String defaultDescription,
    final String defaultManufacturer,
    final String defaultModelNumber,
    final bool defaultLifetimeWarranty,
    final String defaultWarrantyDetails,
    final TemplateRef? defaultLocation,
    final List<TemplateRef> defaultTags,
    final bool includeWarrantyFields,
    final bool includePurchaseFields,
    final bool includeSoldFields,
    final List<TemplateField> fields,
    final int usageCount,
    final int? version,
  }) = _$ItemTemplateOutImpl;

  factory _ItemTemplateOut.fromJson(Map<String, dynamic> json) =
      _$ItemTemplateOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get description;
  @override
  String get notes;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  int get defaultQuantity;
  @override
  bool get defaultInsured;
  @override
  String get defaultName;
  @override
  String get defaultDescription;
  @override
  String get defaultManufacturer;
  @override
  String get defaultModelNumber;
  @override
  bool get defaultLifetimeWarranty;
  @override
  String get defaultWarrantyDetails;
  @override
  TemplateRef? get defaultLocation;
  @override
  List<TemplateRef> get defaultTags;
  @override
  bool get includeWarrantyFields;
  @override
  bool get includePurchaseFields;
  @override
  bool get includeSoldFields;
  @override
  List<TemplateField> get fields;

  /// Live (not trashed) items created from this template (TPL7).
  @override
  int get usageCount;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  @override
  int? get version;

  /// Create a copy of ItemTemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemTemplateOutImplCopyWith<_$ItemTemplateOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TemplatesPage _$TemplatesPageFromJson(Map<String, dynamic> json) {
  return _TemplatesPage.fromJson(json);
}

/// @nodoc
mixin _$TemplatesPage {
  List<ItemTemplateSummary> get items => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;

  /// Serializes this TemplatesPage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TemplatesPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TemplatesPageCopyWith<TemplatesPage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TemplatesPageCopyWith<$Res> {
  factory $TemplatesPageCopyWith(
    TemplatesPage value,
    $Res Function(TemplatesPage) then,
  ) = _$TemplatesPageCopyWithImpl<$Res, TemplatesPage>;
  @useResult
  $Res call({
    List<ItemTemplateSummary> items,
    int total,
    int page,
    int pageSize,
  });
}

/// @nodoc
class _$TemplatesPageCopyWithImpl<$Res, $Val extends TemplatesPage>
    implements $TemplatesPageCopyWith<$Res> {
  _$TemplatesPageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TemplatesPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<ItemTemplateSummary>,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            pageSize: null == pageSize
                ? _value.pageSize
                : pageSize // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TemplatesPageImplCopyWith<$Res>
    implements $TemplatesPageCopyWith<$Res> {
  factory _$$TemplatesPageImplCopyWith(
    _$TemplatesPageImpl value,
    $Res Function(_$TemplatesPageImpl) then,
  ) = __$$TemplatesPageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<ItemTemplateSummary> items,
    int total,
    int page,
    int pageSize,
  });
}

/// @nodoc
class __$$TemplatesPageImplCopyWithImpl<$Res>
    extends _$TemplatesPageCopyWithImpl<$Res, _$TemplatesPageImpl>
    implements _$$TemplatesPageImplCopyWith<$Res> {
  __$$TemplatesPageImplCopyWithImpl(
    _$TemplatesPageImpl _value,
    $Res Function(_$TemplatesPageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TemplatesPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _$TemplatesPageImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<ItemTemplateSummary>,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _value.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TemplatesPageImpl implements _TemplatesPage {
  const _$TemplatesPageImpl({
    final List<ItemTemplateSummary> items = const <ItemTemplateSummary>[],
    this.total = 0,
    this.page = 1,
    this.pageSize = 25,
  }) : _items = items;

  factory _$TemplatesPageImpl.fromJson(Map<String, dynamic> json) =>
      _$$TemplatesPageImplFromJson(json);

  final List<ItemTemplateSummary> _items;
  @override
  @JsonKey()
  List<ItemTemplateSummary> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final int total;
  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int pageSize;

  @override
  String toString() {
    return 'TemplatesPage(items: $items, total: $total, page: $page, pageSize: $pageSize)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TemplatesPageImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_items),
    total,
    page,
    pageSize,
  );

  /// Create a copy of TemplatesPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TemplatesPageImplCopyWith<_$TemplatesPageImpl> get copyWith =>
      __$$TemplatesPageImplCopyWithImpl<_$TemplatesPageImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TemplatesPageImplToJson(this);
  }
}

abstract class _TemplatesPage implements TemplatesPage {
  const factory _TemplatesPage({
    final List<ItemTemplateSummary> items,
    final int total,
    final int page,
    final int pageSize,
  }) = _$TemplatesPageImpl;

  factory _TemplatesPage.fromJson(Map<String, dynamic> json) =
      _$TemplatesPageImpl.fromJson;

  @override
  List<ItemTemplateSummary> get items;
  @override
  int get total;
  @override
  int get page;
  @override
  int get pageSize;

  /// Create a copy of TemplatesPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TemplatesPageImplCopyWith<_$TemplatesPageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TemplateCreateBody _$TemplateCreateBodyFromJson(Map<String, dynamic> json) {
  return _TemplateCreateBody.fromJson(json);
}

/// @nodoc
mixin _$TemplateCreateBody {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  int get defaultQuantity => throw _privateConstructorUsedError;
  bool get defaultInsured => throw _privateConstructorUsedError;
  String get defaultName => throw _privateConstructorUsedError;
  String get defaultDescription => throw _privateConstructorUsedError;
  String get defaultManufacturer => throw _privateConstructorUsedError;
  String get defaultModelNumber => throw _privateConstructorUsedError;
  bool get defaultLifetimeWarranty => throw _privateConstructorUsedError;
  String get defaultWarrantyDetails => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get defaultLocationId => throw _privateConstructorUsedError;
  List<String> get defaultTagIds => throw _privateConstructorUsedError;
  bool get includeWarrantyFields => throw _privateConstructorUsedError;
  bool get includePurchaseFields => throw _privateConstructorUsedError;
  bool get includeSoldFields => throw _privateConstructorUsedError;
  List<TemplateField> get fields => throw _privateConstructorUsedError;

  /// Serializes this TemplateCreateBody to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TemplateCreateBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TemplateCreateBodyCopyWith<TemplateCreateBody> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TemplateCreateBodyCopyWith<$Res> {
  factory $TemplateCreateBodyCopyWith(
    TemplateCreateBody value,
    $Res Function(TemplateCreateBody) then,
  ) = _$TemplateCreateBodyCopyWithImpl<$Res, TemplateCreateBody>;
  @useResult
  $Res call({
    String name,
    String description,
    String notes,
    int defaultQuantity,
    bool defaultInsured,
    String defaultName,
    String defaultDescription,
    String defaultManufacturer,
    String defaultModelNumber,
    bool defaultLifetimeWarranty,
    String defaultWarrantyDetails,
    @JsonKey(includeIfNull: false) String? defaultLocationId,
    List<String> defaultTagIds,
    bool includeWarrantyFields,
    bool includePurchaseFields,
    bool includeSoldFields,
    List<TemplateField> fields,
  });
}

/// @nodoc
class _$TemplateCreateBodyCopyWithImpl<$Res, $Val extends TemplateCreateBody>
    implements $TemplateCreateBodyCopyWith<$Res> {
  _$TemplateCreateBodyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TemplateCreateBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? notes = null,
    Object? defaultQuantity = null,
    Object? defaultInsured = null,
    Object? defaultName = null,
    Object? defaultDescription = null,
    Object? defaultManufacturer = null,
    Object? defaultModelNumber = null,
    Object? defaultLifetimeWarranty = null,
    Object? defaultWarrantyDetails = null,
    Object? defaultLocationId = freezed,
    Object? defaultTagIds = null,
    Object? includeWarrantyFields = null,
    Object? includePurchaseFields = null,
    Object? includeSoldFields = null,
    Object? fields = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            defaultQuantity: null == defaultQuantity
                ? _value.defaultQuantity
                : defaultQuantity // ignore: cast_nullable_to_non_nullable
                      as int,
            defaultInsured: null == defaultInsured
                ? _value.defaultInsured
                : defaultInsured // ignore: cast_nullable_to_non_nullable
                      as bool,
            defaultName: null == defaultName
                ? _value.defaultName
                : defaultName // ignore: cast_nullable_to_non_nullable
                      as String,
            defaultDescription: null == defaultDescription
                ? _value.defaultDescription
                : defaultDescription // ignore: cast_nullable_to_non_nullable
                      as String,
            defaultManufacturer: null == defaultManufacturer
                ? _value.defaultManufacturer
                : defaultManufacturer // ignore: cast_nullable_to_non_nullable
                      as String,
            defaultModelNumber: null == defaultModelNumber
                ? _value.defaultModelNumber
                : defaultModelNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            defaultLifetimeWarranty: null == defaultLifetimeWarranty
                ? _value.defaultLifetimeWarranty
                : defaultLifetimeWarranty // ignore: cast_nullable_to_non_nullable
                      as bool,
            defaultWarrantyDetails: null == defaultWarrantyDetails
                ? _value.defaultWarrantyDetails
                : defaultWarrantyDetails // ignore: cast_nullable_to_non_nullable
                      as String,
            defaultLocationId: freezed == defaultLocationId
                ? _value.defaultLocationId
                : defaultLocationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            defaultTagIds: null == defaultTagIds
                ? _value.defaultTagIds
                : defaultTagIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            includeWarrantyFields: null == includeWarrantyFields
                ? _value.includeWarrantyFields
                : includeWarrantyFields // ignore: cast_nullable_to_non_nullable
                      as bool,
            includePurchaseFields: null == includePurchaseFields
                ? _value.includePurchaseFields
                : includePurchaseFields // ignore: cast_nullable_to_non_nullable
                      as bool,
            includeSoldFields: null == includeSoldFields
                ? _value.includeSoldFields
                : includeSoldFields // ignore: cast_nullable_to_non_nullable
                      as bool,
            fields: null == fields
                ? _value.fields
                : fields // ignore: cast_nullable_to_non_nullable
                      as List<TemplateField>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TemplateCreateBodyImplCopyWith<$Res>
    implements $TemplateCreateBodyCopyWith<$Res> {
  factory _$$TemplateCreateBodyImplCopyWith(
    _$TemplateCreateBodyImpl value,
    $Res Function(_$TemplateCreateBodyImpl) then,
  ) = __$$TemplateCreateBodyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String description,
    String notes,
    int defaultQuantity,
    bool defaultInsured,
    String defaultName,
    String defaultDescription,
    String defaultManufacturer,
    String defaultModelNumber,
    bool defaultLifetimeWarranty,
    String defaultWarrantyDetails,
    @JsonKey(includeIfNull: false) String? defaultLocationId,
    List<String> defaultTagIds,
    bool includeWarrantyFields,
    bool includePurchaseFields,
    bool includeSoldFields,
    List<TemplateField> fields,
  });
}

/// @nodoc
class __$$TemplateCreateBodyImplCopyWithImpl<$Res>
    extends _$TemplateCreateBodyCopyWithImpl<$Res, _$TemplateCreateBodyImpl>
    implements _$$TemplateCreateBodyImplCopyWith<$Res> {
  __$$TemplateCreateBodyImplCopyWithImpl(
    _$TemplateCreateBodyImpl _value,
    $Res Function(_$TemplateCreateBodyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TemplateCreateBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? notes = null,
    Object? defaultQuantity = null,
    Object? defaultInsured = null,
    Object? defaultName = null,
    Object? defaultDescription = null,
    Object? defaultManufacturer = null,
    Object? defaultModelNumber = null,
    Object? defaultLifetimeWarranty = null,
    Object? defaultWarrantyDetails = null,
    Object? defaultLocationId = freezed,
    Object? defaultTagIds = null,
    Object? includeWarrantyFields = null,
    Object? includePurchaseFields = null,
    Object? includeSoldFields = null,
    Object? fields = null,
  }) {
    return _then(
      _$TemplateCreateBodyImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        defaultQuantity: null == defaultQuantity
            ? _value.defaultQuantity
            : defaultQuantity // ignore: cast_nullable_to_non_nullable
                  as int,
        defaultInsured: null == defaultInsured
            ? _value.defaultInsured
            : defaultInsured // ignore: cast_nullable_to_non_nullable
                  as bool,
        defaultName: null == defaultName
            ? _value.defaultName
            : defaultName // ignore: cast_nullable_to_non_nullable
                  as String,
        defaultDescription: null == defaultDescription
            ? _value.defaultDescription
            : defaultDescription // ignore: cast_nullable_to_non_nullable
                  as String,
        defaultManufacturer: null == defaultManufacturer
            ? _value.defaultManufacturer
            : defaultManufacturer // ignore: cast_nullable_to_non_nullable
                  as String,
        defaultModelNumber: null == defaultModelNumber
            ? _value.defaultModelNumber
            : defaultModelNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        defaultLifetimeWarranty: null == defaultLifetimeWarranty
            ? _value.defaultLifetimeWarranty
            : defaultLifetimeWarranty // ignore: cast_nullable_to_non_nullable
                  as bool,
        defaultWarrantyDetails: null == defaultWarrantyDetails
            ? _value.defaultWarrantyDetails
            : defaultWarrantyDetails // ignore: cast_nullable_to_non_nullable
                  as String,
        defaultLocationId: freezed == defaultLocationId
            ? _value.defaultLocationId
            : defaultLocationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        defaultTagIds: null == defaultTagIds
            ? _value._defaultTagIds
            : defaultTagIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        includeWarrantyFields: null == includeWarrantyFields
            ? _value.includeWarrantyFields
            : includeWarrantyFields // ignore: cast_nullable_to_non_nullable
                  as bool,
        includePurchaseFields: null == includePurchaseFields
            ? _value.includePurchaseFields
            : includePurchaseFields // ignore: cast_nullable_to_non_nullable
                  as bool,
        includeSoldFields: null == includeSoldFields
            ? _value.includeSoldFields
            : includeSoldFields // ignore: cast_nullable_to_non_nullable
                  as bool,
        fields: null == fields
            ? _value._fields
            : fields // ignore: cast_nullable_to_non_nullable
                  as List<TemplateField>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$TemplateCreateBodyImpl implements _TemplateCreateBody {
  const _$TemplateCreateBodyImpl({
    required this.name,
    this.description = '',
    this.notes = '',
    this.defaultQuantity = 1,
    this.defaultInsured = false,
    this.defaultName = '',
    this.defaultDescription = '',
    this.defaultManufacturer = '',
    this.defaultModelNumber = '',
    this.defaultLifetimeWarranty = false,
    this.defaultWarrantyDetails = '',
    @JsonKey(includeIfNull: false) this.defaultLocationId,
    final List<String> defaultTagIds = const <String>[],
    this.includeWarrantyFields = false,
    this.includePurchaseFields = false,
    this.includeSoldFields = false,
    final List<TemplateField> fields = const <TemplateField>[],
  }) : _defaultTagIds = defaultTagIds,
       _fields = fields;

  factory _$TemplateCreateBodyImpl.fromJson(Map<String, dynamic> json) =>
      _$$TemplateCreateBodyImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey()
  final int defaultQuantity;
  @override
  @JsonKey()
  final bool defaultInsured;
  @override
  @JsonKey()
  final String defaultName;
  @override
  @JsonKey()
  final String defaultDescription;
  @override
  @JsonKey()
  final String defaultManufacturer;
  @override
  @JsonKey()
  final String defaultModelNumber;
  @override
  @JsonKey()
  final bool defaultLifetimeWarranty;
  @override
  @JsonKey()
  final String defaultWarrantyDetails;
  @override
  @JsonKey(includeIfNull: false)
  final String? defaultLocationId;
  final List<String> _defaultTagIds;
  @override
  @JsonKey()
  List<String> get defaultTagIds {
    if (_defaultTagIds is EqualUnmodifiableListView) return _defaultTagIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_defaultTagIds);
  }

  @override
  @JsonKey()
  final bool includeWarrantyFields;
  @override
  @JsonKey()
  final bool includePurchaseFields;
  @override
  @JsonKey()
  final bool includeSoldFields;
  final List<TemplateField> _fields;
  @override
  @JsonKey()
  List<TemplateField> get fields {
    if (_fields is EqualUnmodifiableListView) return _fields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_fields);
  }

  @override
  String toString() {
    return 'TemplateCreateBody(name: $name, description: $description, notes: $notes, defaultQuantity: $defaultQuantity, defaultInsured: $defaultInsured, defaultName: $defaultName, defaultDescription: $defaultDescription, defaultManufacturer: $defaultManufacturer, defaultModelNumber: $defaultModelNumber, defaultLifetimeWarranty: $defaultLifetimeWarranty, defaultWarrantyDetails: $defaultWarrantyDetails, defaultLocationId: $defaultLocationId, defaultTagIds: $defaultTagIds, includeWarrantyFields: $includeWarrantyFields, includePurchaseFields: $includePurchaseFields, includeSoldFields: $includeSoldFields, fields: $fields)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TemplateCreateBodyImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.defaultQuantity, defaultQuantity) ||
                other.defaultQuantity == defaultQuantity) &&
            (identical(other.defaultInsured, defaultInsured) ||
                other.defaultInsured == defaultInsured) &&
            (identical(other.defaultName, defaultName) ||
                other.defaultName == defaultName) &&
            (identical(other.defaultDescription, defaultDescription) ||
                other.defaultDescription == defaultDescription) &&
            (identical(other.defaultManufacturer, defaultManufacturer) ||
                other.defaultManufacturer == defaultManufacturer) &&
            (identical(other.defaultModelNumber, defaultModelNumber) ||
                other.defaultModelNumber == defaultModelNumber) &&
            (identical(
                  other.defaultLifetimeWarranty,
                  defaultLifetimeWarranty,
                ) ||
                other.defaultLifetimeWarranty == defaultLifetimeWarranty) &&
            (identical(other.defaultWarrantyDetails, defaultWarrantyDetails) ||
                other.defaultWarrantyDetails == defaultWarrantyDetails) &&
            (identical(other.defaultLocationId, defaultLocationId) ||
                other.defaultLocationId == defaultLocationId) &&
            const DeepCollectionEquality().equals(
              other._defaultTagIds,
              _defaultTagIds,
            ) &&
            (identical(other.includeWarrantyFields, includeWarrantyFields) ||
                other.includeWarrantyFields == includeWarrantyFields) &&
            (identical(other.includePurchaseFields, includePurchaseFields) ||
                other.includePurchaseFields == includePurchaseFields) &&
            (identical(other.includeSoldFields, includeSoldFields) ||
                other.includeSoldFields == includeSoldFields) &&
            const DeepCollectionEquality().equals(other._fields, _fields));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    description,
    notes,
    defaultQuantity,
    defaultInsured,
    defaultName,
    defaultDescription,
    defaultManufacturer,
    defaultModelNumber,
    defaultLifetimeWarranty,
    defaultWarrantyDetails,
    defaultLocationId,
    const DeepCollectionEquality().hash(_defaultTagIds),
    includeWarrantyFields,
    includePurchaseFields,
    includeSoldFields,
    const DeepCollectionEquality().hash(_fields),
  );

  /// Create a copy of TemplateCreateBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TemplateCreateBodyImplCopyWith<_$TemplateCreateBodyImpl> get copyWith =>
      __$$TemplateCreateBodyImplCopyWithImpl<_$TemplateCreateBodyImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TemplateCreateBodyImplToJson(this);
  }
}

abstract class _TemplateCreateBody implements TemplateCreateBody {
  const factory _TemplateCreateBody({
    required final String name,
    final String description,
    final String notes,
    final int defaultQuantity,
    final bool defaultInsured,
    final String defaultName,
    final String defaultDescription,
    final String defaultManufacturer,
    final String defaultModelNumber,
    final bool defaultLifetimeWarranty,
    final String defaultWarrantyDetails,
    @JsonKey(includeIfNull: false) final String? defaultLocationId,
    final List<String> defaultTagIds,
    final bool includeWarrantyFields,
    final bool includePurchaseFields,
    final bool includeSoldFields,
    final List<TemplateField> fields,
  }) = _$TemplateCreateBodyImpl;

  factory _TemplateCreateBody.fromJson(Map<String, dynamic> json) =
      _$TemplateCreateBodyImpl.fromJson;

  @override
  String get name;
  @override
  String get description;
  @override
  String get notes;
  @override
  int get defaultQuantity;
  @override
  bool get defaultInsured;
  @override
  String get defaultName;
  @override
  String get defaultDescription;
  @override
  String get defaultManufacturer;
  @override
  String get defaultModelNumber;
  @override
  bool get defaultLifetimeWarranty;
  @override
  String get defaultWarrantyDetails;
  @override
  @JsonKey(includeIfNull: false)
  String? get defaultLocationId;
  @override
  List<String> get defaultTagIds;
  @override
  bool get includeWarrantyFields;
  @override
  bool get includePurchaseFields;
  @override
  bool get includeSoldFields;
  @override
  List<TemplateField> get fields;

  /// Create a copy of TemplateCreateBody
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TemplateCreateBodyImplCopyWith<_$TemplateCreateBodyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OcrReceiptResult _$OcrReceiptResultFromJson(Map<String, dynamic> json) {
  return _OcrReceiptResult.fromJson(json);
}

/// @nodoc
mixin _$OcrReceiptResult {
  // Backend `services.ReceiptData` sends the amount as a number under
  // `price`; kept as text because it pre-fills the price input verbatim.
  @JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson)
  String? get purchasePrice => throw _privateConstructorUsedError;
  String? get vendor => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get purchaseDate => throw _privateConstructorUsedError;

  /// Serializes this OcrReceiptResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OcrReceiptResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OcrReceiptResultCopyWith<OcrReceiptResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OcrReceiptResultCopyWith<$Res> {
  factory $OcrReceiptResultCopyWith(
    OcrReceiptResult value,
    $Res Function(OcrReceiptResult) then,
  ) = _$OcrReceiptResultCopyWithImpl<$Res, OcrReceiptResult>;
  @useResult
  $Res call({
    @JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson)
    String? purchasePrice,
    String? vendor,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? purchaseDate,
  });
}

/// @nodoc
class _$OcrReceiptResultCopyWithImpl<$Res, $Val extends OcrReceiptResult>
    implements $OcrReceiptResultCopyWith<$Res> {
  _$OcrReceiptResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OcrReceiptResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? purchasePrice = freezed,
    Object? vendor = freezed,
    Object? purchaseDate = freezed,
  }) {
    return _then(
      _value.copyWith(
            purchasePrice: freezed == purchasePrice
                ? _value.purchasePrice
                : purchasePrice // ignore: cast_nullable_to_non_nullable
                      as String?,
            vendor: freezed == vendor
                ? _value.vendor
                : vendor // ignore: cast_nullable_to_non_nullable
                      as String?,
            purchaseDate: freezed == purchaseDate
                ? _value.purchaseDate
                : purchaseDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$OcrReceiptResultImplCopyWith<$Res>
    implements $OcrReceiptResultCopyWith<$Res> {
  factory _$$OcrReceiptResultImplCopyWith(
    _$OcrReceiptResultImpl value,
    $Res Function(_$OcrReceiptResultImpl) then,
  ) = __$$OcrReceiptResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson)
    String? purchasePrice,
    String? vendor,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? purchaseDate,
  });
}

/// @nodoc
class __$$OcrReceiptResultImplCopyWithImpl<$Res>
    extends _$OcrReceiptResultCopyWithImpl<$Res, _$OcrReceiptResultImpl>
    implements _$$OcrReceiptResultImplCopyWith<$Res> {
  __$$OcrReceiptResultImplCopyWithImpl(
    _$OcrReceiptResultImpl _value,
    $Res Function(_$OcrReceiptResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of OcrReceiptResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? purchasePrice = freezed,
    Object? vendor = freezed,
    Object? purchaseDate = freezed,
  }) {
    return _then(
      _$OcrReceiptResultImpl(
        purchasePrice: freezed == purchasePrice
            ? _value.purchasePrice
            : purchasePrice // ignore: cast_nullable_to_non_nullable
                  as String?,
        vendor: freezed == vendor
            ? _value.vendor
            : vendor // ignore: cast_nullable_to_non_nullable
                  as String?,
        purchaseDate: freezed == purchaseDate
            ? _value.purchaseDate
            : purchaseDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$OcrReceiptResultImpl implements _OcrReceiptResult {
  const _$OcrReceiptResultImpl({
    @JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson)
    this.purchasePrice,
    this.vendor,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.purchaseDate,
  });

  factory _$OcrReceiptResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$OcrReceiptResultImplFromJson(json);

  // Backend `services.ReceiptData` sends the amount as a number under
  // `price`; kept as text because it pre-fills the price input verbatim.
  @override
  @JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson)
  final String? purchasePrice;
  @override
  final String? vendor;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? purchaseDate;

  @override
  String toString() {
    return 'OcrReceiptResult(purchasePrice: $purchasePrice, vendor: $vendor, purchaseDate: $purchaseDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OcrReceiptResultImpl &&
            (identical(other.purchasePrice, purchasePrice) ||
                other.purchasePrice == purchasePrice) &&
            (identical(other.vendor, vendor) || other.vendor == vendor) &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, purchasePrice, vendor, purchaseDate);

  /// Create a copy of OcrReceiptResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OcrReceiptResultImplCopyWith<_$OcrReceiptResultImpl> get copyWith =>
      __$$OcrReceiptResultImplCopyWithImpl<_$OcrReceiptResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$OcrReceiptResultImplToJson(this);
  }
}

abstract class _OcrReceiptResult implements OcrReceiptResult {
  const factory _OcrReceiptResult({
    @JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson)
    final String? purchasePrice,
    final String? vendor,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? purchaseDate,
  }) = _$OcrReceiptResultImpl;

  factory _OcrReceiptResult.fromJson(Map<String, dynamic> json) =
      _$OcrReceiptResultImpl.fromJson;

  // Backend `services.ReceiptData` sends the amount as a number under
  // `price`; kept as text because it pre-fills the price input verbatim.
  @override
  @JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson)
  String? get purchasePrice;
  @override
  String? get vendor;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get purchaseDate;

  /// Create a copy of OcrReceiptResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OcrReceiptResultImplCopyWith<_$OcrReceiptResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ItemTrashOut _$ItemTrashOutFromJson(Map<String, dynamic> json) {
  return _ItemTrashOut.fromJson(json);
}

/// @nodoc
mixin _$ItemTrashOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  String? get condition => throw _privateConstructorUsedError;
  bool get archived => throw _privateConstructorUsedError;
  String? get assetId => throw _privateConstructorUsedError;
  String? get itemType => throw _privateConstructorUsedError;
  bool get insured => throw _privateConstructorUsedError;
  String? get insuranceProvider => throw _privateConstructorUsedError;
  String? get insurancePolicyNumber => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get insuranceValue => throw _privateConstructorUsedError;
  int get lowStockThreshold => throw _privateConstructorUsedError;
  String? get imageId => throw _privateConstructorUsedError;
  String? get thumbnailId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get warrantyExpires => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get soldTime => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get deletedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get expiresAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get purchasePrice => throw _privateConstructorUsedError;
  ItemLocationSummary? get location => throw _privateConstructorUsedError;
  List<ItemTagSummary> get tags => throw _privateConstructorUsedError;

  /// Serializes this ItemTrashOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemTrashOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemTrashOutCopyWith<ItemTrashOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemTrashOutCopyWith<$Res> {
  factory $ItemTrashOutCopyWith(
    ItemTrashOut value,
    $Res Function(ItemTrashOut) then,
  ) = _$ItemTrashOutCopyWithImpl<$Res, ItemTrashOut>;
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    int quantity,
    String? condition,
    bool archived,
    String? assetId,
    String? itemType,
    bool insured,
    String? insuranceProvider,
    String? insurancePolicyNumber,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? insuranceValue,
    int lowStockThreshold,
    String? imageId,
    String? thumbnailId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? warrantyExpires,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? soldTime,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? deletedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? expiresAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? purchasePrice,
    ItemLocationSummary? location,
    List<ItemTagSummary> tags,
  });

  $ItemLocationSummaryCopyWith<$Res>? get location;
}

/// @nodoc
class _$ItemTrashOutCopyWithImpl<$Res, $Val extends ItemTrashOut>
    implements $ItemTrashOutCopyWith<$Res> {
  _$ItemTrashOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemTrashOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? quantity = null,
    Object? condition = freezed,
    Object? archived = null,
    Object? assetId = freezed,
    Object? itemType = freezed,
    Object? insured = null,
    Object? insuranceProvider = freezed,
    Object? insurancePolicyNumber = freezed,
    Object? insuranceValue = freezed,
    Object? lowStockThreshold = null,
    Object? imageId = freezed,
    Object? thumbnailId = freezed,
    Object? warrantyExpires = freezed,
    Object? soldTime = freezed,
    Object? deletedAt = freezed,
    Object? expiresAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? purchasePrice = freezed,
    Object? location = freezed,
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
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int,
            condition: freezed == condition
                ? _value.condition
                : condition // ignore: cast_nullable_to_non_nullable
                      as String?,
            archived: null == archived
                ? _value.archived
                : archived // ignore: cast_nullable_to_non_nullable
                      as bool,
            assetId: freezed == assetId
                ? _value.assetId
                : assetId // ignore: cast_nullable_to_non_nullable
                      as String?,
            itemType: freezed == itemType
                ? _value.itemType
                : itemType // ignore: cast_nullable_to_non_nullable
                      as String?,
            insured: null == insured
                ? _value.insured
                : insured // ignore: cast_nullable_to_non_nullable
                      as bool,
            insuranceProvider: freezed == insuranceProvider
                ? _value.insuranceProvider
                : insuranceProvider // ignore: cast_nullable_to_non_nullable
                      as String?,
            insurancePolicyNumber: freezed == insurancePolicyNumber
                ? _value.insurancePolicyNumber
                : insurancePolicyNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            insuranceValue: freezed == insuranceValue
                ? _value.insuranceValue
                : insuranceValue // ignore: cast_nullable_to_non_nullable
                      as num?,
            lowStockThreshold: null == lowStockThreshold
                ? _value.lowStockThreshold
                : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                      as int,
            imageId: freezed == imageId
                ? _value.imageId
                : imageId // ignore: cast_nullable_to_non_nullable
                      as String?,
            thumbnailId: freezed == thumbnailId
                ? _value.thumbnailId
                : thumbnailId // ignore: cast_nullable_to_non_nullable
                      as String?,
            warrantyExpires: freezed == warrantyExpires
                ? _value.warrantyExpires
                : warrantyExpires // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            soldTime: freezed == soldTime
                ? _value.soldTime
                : soldTime // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            deletedAt: freezed == deletedAt
                ? _value.deletedAt
                : deletedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            expiresAt: freezed == expiresAt
                ? _value.expiresAt
                : expiresAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            purchasePrice: freezed == purchasePrice
                ? _value.purchasePrice
                : purchasePrice // ignore: cast_nullable_to_non_nullable
                      as num?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as ItemLocationSummary?,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<ItemTagSummary>,
          )
          as $Val,
    );
  }

  /// Create a copy of ItemTrashOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ItemLocationSummaryCopyWith<$Res>? get location {
    if (_value.location == null) {
      return null;
    }

    return $ItemLocationSummaryCopyWith<$Res>(_value.location!, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ItemTrashOutImplCopyWith<$Res>
    implements $ItemTrashOutCopyWith<$Res> {
  factory _$$ItemTrashOutImplCopyWith(
    _$ItemTrashOutImpl value,
    $Res Function(_$ItemTrashOutImpl) then,
  ) = __$$ItemTrashOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    int quantity,
    String? condition,
    bool archived,
    String? assetId,
    String? itemType,
    bool insured,
    String? insuranceProvider,
    String? insurancePolicyNumber,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? insuranceValue,
    int lowStockThreshold,
    String? imageId,
    String? thumbnailId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? warrantyExpires,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? soldTime,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? deletedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? expiresAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? purchasePrice,
    ItemLocationSummary? location,
    List<ItemTagSummary> tags,
  });

  @override
  $ItemLocationSummaryCopyWith<$Res>? get location;
}

/// @nodoc
class __$$ItemTrashOutImplCopyWithImpl<$Res>
    extends _$ItemTrashOutCopyWithImpl<$Res, _$ItemTrashOutImpl>
    implements _$$ItemTrashOutImplCopyWith<$Res> {
  __$$ItemTrashOutImplCopyWithImpl(
    _$ItemTrashOutImpl _value,
    $Res Function(_$ItemTrashOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemTrashOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? quantity = null,
    Object? condition = freezed,
    Object? archived = null,
    Object? assetId = freezed,
    Object? itemType = freezed,
    Object? insured = null,
    Object? insuranceProvider = freezed,
    Object? insurancePolicyNumber = freezed,
    Object? insuranceValue = freezed,
    Object? lowStockThreshold = null,
    Object? imageId = freezed,
    Object? thumbnailId = freezed,
    Object? warrantyExpires = freezed,
    Object? soldTime = freezed,
    Object? deletedAt = freezed,
    Object? expiresAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? purchasePrice = freezed,
    Object? location = freezed,
    Object? tags = null,
  }) {
    return _then(
      _$ItemTrashOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int,
        condition: freezed == condition
            ? _value.condition
            : condition // ignore: cast_nullable_to_non_nullable
                  as String?,
        archived: null == archived
            ? _value.archived
            : archived // ignore: cast_nullable_to_non_nullable
                  as bool,
        assetId: freezed == assetId
            ? _value.assetId
            : assetId // ignore: cast_nullable_to_non_nullable
                  as String?,
        itemType: freezed == itemType
            ? _value.itemType
            : itemType // ignore: cast_nullable_to_non_nullable
                  as String?,
        insured: null == insured
            ? _value.insured
            : insured // ignore: cast_nullable_to_non_nullable
                  as bool,
        insuranceProvider: freezed == insuranceProvider
            ? _value.insuranceProvider
            : insuranceProvider // ignore: cast_nullable_to_non_nullable
                  as String?,
        insurancePolicyNumber: freezed == insurancePolicyNumber
            ? _value.insurancePolicyNumber
            : insurancePolicyNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        insuranceValue: freezed == insuranceValue
            ? _value.insuranceValue
            : insuranceValue // ignore: cast_nullable_to_non_nullable
                  as num?,
        lowStockThreshold: null == lowStockThreshold
            ? _value.lowStockThreshold
            : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                  as int,
        imageId: freezed == imageId
            ? _value.imageId
            : imageId // ignore: cast_nullable_to_non_nullable
                  as String?,
        thumbnailId: freezed == thumbnailId
            ? _value.thumbnailId
            : thumbnailId // ignore: cast_nullable_to_non_nullable
                  as String?,
        warrantyExpires: freezed == warrantyExpires
            ? _value.warrantyExpires
            : warrantyExpires // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        soldTime: freezed == soldTime
            ? _value.soldTime
            : soldTime // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        deletedAt: freezed == deletedAt
            ? _value.deletedAt
            : deletedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        expiresAt: freezed == expiresAt
            ? _value.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        purchasePrice: freezed == purchasePrice
            ? _value.purchasePrice
            : purchasePrice // ignore: cast_nullable_to_non_nullable
                  as num?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as ItemLocationSummary?,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<ItemTagSummary>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemTrashOutImpl implements _ItemTrashOut {
  const _$ItemTrashOutImpl({
    required this.id,
    required this.name,
    this.description,
    this.quantity = 0,
    this.condition,
    this.archived = false,
    this.assetId,
    this.itemType,
    this.insured = false,
    this.insuranceProvider,
    this.insurancePolicyNumber,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.insuranceValue,
    this.lowStockThreshold = 0,
    this.imageId,
    this.thumbnailId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.warrantyExpires,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.soldTime,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.deletedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.expiresAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.purchasePrice,
    this.location,
    final List<ItemTagSummary> tags = const <ItemTagSummary>[],
  }) : _tags = tags;

  factory _$ItemTrashOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemTrashOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  @override
  @JsonKey()
  final int quantity;
  @override
  final String? condition;
  @override
  @JsonKey()
  final bool archived;
  @override
  final String? assetId;
  @override
  final String? itemType;
  @override
  @JsonKey()
  final bool insured;
  @override
  final String? insuranceProvider;
  @override
  final String? insurancePolicyNumber;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? insuranceValue;
  @override
  @JsonKey()
  final int lowStockThreshold;
  @override
  final String? imageId;
  @override
  final String? thumbnailId;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? warrantyExpires;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? soldTime;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? deletedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? expiresAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? purchasePrice;
  @override
  final ItemLocationSummary? location;
  final List<ItemTagSummary> _tags;
  @override
  @JsonKey()
  List<ItemTagSummary> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  String toString() {
    return 'ItemTrashOut(id: $id, name: $name, description: $description, quantity: $quantity, condition: $condition, archived: $archived, assetId: $assetId, itemType: $itemType, insured: $insured, insuranceProvider: $insuranceProvider, insurancePolicyNumber: $insurancePolicyNumber, insuranceValue: $insuranceValue, lowStockThreshold: $lowStockThreshold, imageId: $imageId, thumbnailId: $thumbnailId, warrantyExpires: $warrantyExpires, soldTime: $soldTime, deletedAt: $deletedAt, expiresAt: $expiresAt, createdAt: $createdAt, updatedAt: $updatedAt, purchasePrice: $purchasePrice, location: $location, tags: $tags)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemTrashOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.archived, archived) ||
                other.archived == archived) &&
            (identical(other.assetId, assetId) || other.assetId == assetId) &&
            (identical(other.itemType, itemType) ||
                other.itemType == itemType) &&
            (identical(other.insured, insured) || other.insured == insured) &&
            (identical(other.insuranceProvider, insuranceProvider) ||
                other.insuranceProvider == insuranceProvider) &&
            (identical(other.insurancePolicyNumber, insurancePolicyNumber) ||
                other.insurancePolicyNumber == insurancePolicyNumber) &&
            (identical(other.insuranceValue, insuranceValue) ||
                other.insuranceValue == insuranceValue) &&
            (identical(other.lowStockThreshold, lowStockThreshold) ||
                other.lowStockThreshold == lowStockThreshold) &&
            (identical(other.imageId, imageId) || other.imageId == imageId) &&
            (identical(other.thumbnailId, thumbnailId) ||
                other.thumbnailId == thumbnailId) &&
            (identical(other.warrantyExpires, warrantyExpires) ||
                other.warrantyExpires == warrantyExpires) &&
            (identical(other.soldTime, soldTime) ||
                other.soldTime == soldTime) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.purchasePrice, purchasePrice) ||
                other.purchasePrice == purchasePrice) &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality().equals(other._tags, _tags));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    name,
    description,
    quantity,
    condition,
    archived,
    assetId,
    itemType,
    insured,
    insuranceProvider,
    insurancePolicyNumber,
    insuranceValue,
    lowStockThreshold,
    imageId,
    thumbnailId,
    warrantyExpires,
    soldTime,
    deletedAt,
    expiresAt,
    createdAt,
    updatedAt,
    purchasePrice,
    location,
    const DeepCollectionEquality().hash(_tags),
  ]);

  /// Create a copy of ItemTrashOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemTrashOutImplCopyWith<_$ItemTrashOutImpl> get copyWith =>
      __$$ItemTrashOutImplCopyWithImpl<_$ItemTrashOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemTrashOutImplToJson(this);
  }
}

abstract class _ItemTrashOut implements ItemTrashOut {
  const factory _ItemTrashOut({
    required final String id,
    required final String name,
    final String? description,
    final int quantity,
    final String? condition,
    final bool archived,
    final String? assetId,
    final String? itemType,
    final bool insured,
    final String? insuranceProvider,
    final String? insurancePolicyNumber,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? insuranceValue,
    final int lowStockThreshold,
    final String? imageId,
    final String? thumbnailId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? warrantyExpires,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? soldTime,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? deletedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? expiresAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? purchasePrice,
    final ItemLocationSummary? location,
    final List<ItemTagSummary> tags,
  }) = _$ItemTrashOutImpl;

  factory _ItemTrashOut.fromJson(Map<String, dynamic> json) =
      _$ItemTrashOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get description;
  @override
  int get quantity;
  @override
  String? get condition;
  @override
  bool get archived;
  @override
  String? get assetId;
  @override
  String? get itemType;
  @override
  bool get insured;
  @override
  String? get insuranceProvider;
  @override
  String? get insurancePolicyNumber;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get insuranceValue;
  @override
  int get lowStockThreshold;
  @override
  String? get imageId;
  @override
  String? get thumbnailId;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get warrantyExpires;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get soldTime;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get deletedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get expiresAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get purchasePrice;
  @override
  ItemLocationSummary? get location;
  @override
  List<ItemTagSummary> get tags;

  /// Create a copy of ItemTrashOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemTrashOutImplCopyWith<_$ItemTrashOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TrashItemsResult _$TrashItemsResultFromJson(Map<String, dynamic> json) {
  return _TrashItemsResult.fromJson(json);
}

/// @nodoc
mixin _$TrashItemsResult {
  List<ItemTrashOut> get items => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;

  /// Serializes this TrashItemsResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrashItemsResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrashItemsResultCopyWith<TrashItemsResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrashItemsResultCopyWith<$Res> {
  factory $TrashItemsResultCopyWith(
    TrashItemsResult value,
    $Res Function(TrashItemsResult) then,
  ) = _$TrashItemsResultCopyWithImpl<$Res, TrashItemsResult>;
  @useResult
  $Res call({List<ItemTrashOut> items, int page, int pageSize, int total});
}

/// @nodoc
class _$TrashItemsResultCopyWithImpl<$Res, $Val extends TrashItemsResult>
    implements $TrashItemsResultCopyWith<$Res> {
  _$TrashItemsResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrashItemsResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? page = null,
    Object? pageSize = null,
    Object? total = null,
  }) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<ItemTrashOut>,
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            pageSize: null == pageSize
                ? _value.pageSize
                : pageSize // ignore: cast_nullable_to_non_nullable
                      as int,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TrashItemsResultImplCopyWith<$Res>
    implements $TrashItemsResultCopyWith<$Res> {
  factory _$$TrashItemsResultImplCopyWith(
    _$TrashItemsResultImpl value,
    $Res Function(_$TrashItemsResultImpl) then,
  ) = __$$TrashItemsResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ItemTrashOut> items, int page, int pageSize, int total});
}

/// @nodoc
class __$$TrashItemsResultImplCopyWithImpl<$Res>
    extends _$TrashItemsResultCopyWithImpl<$Res, _$TrashItemsResultImpl>
    implements _$$TrashItemsResultImplCopyWith<$Res> {
  __$$TrashItemsResultImplCopyWithImpl(
    _$TrashItemsResultImpl _value,
    $Res Function(_$TrashItemsResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TrashItemsResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? page = null,
    Object? pageSize = null,
    Object? total = null,
  }) {
    return _then(
      _$TrashItemsResultImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<ItemTrashOut>,
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _value.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TrashItemsResultImpl implements _TrashItemsResult {
  const _$TrashItemsResultImpl({
    final List<ItemTrashOut> items = const <ItemTrashOut>[],
    this.page = 1,
    this.pageSize = 0,
    this.total = 0,
  }) : _items = items;

  factory _$TrashItemsResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrashItemsResultImplFromJson(json);

  final List<ItemTrashOut> _items;
  @override
  @JsonKey()
  List<ItemTrashOut> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int pageSize;
  @override
  @JsonKey()
  final int total;

  @override
  String toString() {
    return 'TrashItemsResult(items: $items, page: $page, pageSize: $pageSize, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrashItemsResultImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_items),
    page,
    pageSize,
    total,
  );

  /// Create a copy of TrashItemsResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrashItemsResultImplCopyWith<_$TrashItemsResultImpl> get copyWith =>
      __$$TrashItemsResultImplCopyWithImpl<_$TrashItemsResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TrashItemsResultImplToJson(this);
  }
}

abstract class _TrashItemsResult implements TrashItemsResult {
  const factory _TrashItemsResult({
    final List<ItemTrashOut> items,
    final int page,
    final int pageSize,
    final int total,
  }) = _$TrashItemsResultImpl;

  factory _TrashItemsResult.fromJson(Map<String, dynamic> json) =
      _$TrashItemsResultImpl.fromJson;

  @override
  List<ItemTrashOut> get items;
  @override
  int get page;
  @override
  int get pageSize;
  @override
  int get total;

  /// Create a copy of TrashItemsResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrashItemsResultImplCopyWith<_$TrashItemsResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BarcodeProduct _$BarcodeProductFromJson(Map<String, dynamic> json) {
  return _BarcodeProduct.fromJson(json);
}

/// @nodoc
mixin _$BarcodeProduct {
  String? get barcode => throw _privateConstructorUsedError;
  String? get imageBase64 => throw _privateConstructorUsedError;
  @JsonKey(name: 'imageURL')
  String? get imageUrl => throw _privateConstructorUsedError;
  String? get manufacturer => throw _privateConstructorUsedError;
  String? get modelNumber => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(name: 'search_engine_name')
  String? get searchEngineName => throw _privateConstructorUsedError; // The nested item field matches repo.ItemCreate — modeled as raw map to
  // avoid deep duplication of ItemCreateRequest.
  @JsonKey(includeIfNull: false)
  Map<String, dynamic>? get item => throw _privateConstructorUsedError;

  /// Serializes this BarcodeProduct to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BarcodeProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BarcodeProductCopyWith<BarcodeProduct> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BarcodeProductCopyWith<$Res> {
  factory $BarcodeProductCopyWith(
    BarcodeProduct value,
    $Res Function(BarcodeProduct) then,
  ) = _$BarcodeProductCopyWithImpl<$Res, BarcodeProduct>;
  @useResult
  $Res call({
    String? barcode,
    String? imageBase64,
    @JsonKey(name: 'imageURL') String? imageUrl,
    String? manufacturer,
    String? modelNumber,
    String? notes,
    @JsonKey(name: 'search_engine_name') String? searchEngineName,
    @JsonKey(includeIfNull: false) Map<String, dynamic>? item,
  });
}

/// @nodoc
class _$BarcodeProductCopyWithImpl<$Res, $Val extends BarcodeProduct>
    implements $BarcodeProductCopyWith<$Res> {
  _$BarcodeProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BarcodeProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? barcode = freezed,
    Object? imageBase64 = freezed,
    Object? imageUrl = freezed,
    Object? manufacturer = freezed,
    Object? modelNumber = freezed,
    Object? notes = freezed,
    Object? searchEngineName = freezed,
    Object? item = freezed,
  }) {
    return _then(
      _value.copyWith(
            barcode: freezed == barcode
                ? _value.barcode
                : barcode // ignore: cast_nullable_to_non_nullable
                      as String?,
            imageBase64: freezed == imageBase64
                ? _value.imageBase64
                : imageBase64 // ignore: cast_nullable_to_non_nullable
                      as String?,
            imageUrl: freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            manufacturer: freezed == manufacturer
                ? _value.manufacturer
                : manufacturer // ignore: cast_nullable_to_non_nullable
                      as String?,
            modelNumber: freezed == modelNumber
                ? _value.modelNumber
                : modelNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            searchEngineName: freezed == searchEngineName
                ? _value.searchEngineName
                : searchEngineName // ignore: cast_nullable_to_non_nullable
                      as String?,
            item: freezed == item
                ? _value.item
                : item // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BarcodeProductImplCopyWith<$Res>
    implements $BarcodeProductCopyWith<$Res> {
  factory _$$BarcodeProductImplCopyWith(
    _$BarcodeProductImpl value,
    $Res Function(_$BarcodeProductImpl) then,
  ) = __$$BarcodeProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? barcode,
    String? imageBase64,
    @JsonKey(name: 'imageURL') String? imageUrl,
    String? manufacturer,
    String? modelNumber,
    String? notes,
    @JsonKey(name: 'search_engine_name') String? searchEngineName,
    @JsonKey(includeIfNull: false) Map<String, dynamic>? item,
  });
}

/// @nodoc
class __$$BarcodeProductImplCopyWithImpl<$Res>
    extends _$BarcodeProductCopyWithImpl<$Res, _$BarcodeProductImpl>
    implements _$$BarcodeProductImplCopyWith<$Res> {
  __$$BarcodeProductImplCopyWithImpl(
    _$BarcodeProductImpl _value,
    $Res Function(_$BarcodeProductImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BarcodeProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? barcode = freezed,
    Object? imageBase64 = freezed,
    Object? imageUrl = freezed,
    Object? manufacturer = freezed,
    Object? modelNumber = freezed,
    Object? notes = freezed,
    Object? searchEngineName = freezed,
    Object? item = freezed,
  }) {
    return _then(
      _$BarcodeProductImpl(
        barcode: freezed == barcode
            ? _value.barcode
            : barcode // ignore: cast_nullable_to_non_nullable
                  as String?,
        imageBase64: freezed == imageBase64
            ? _value.imageBase64
            : imageBase64 // ignore: cast_nullable_to_non_nullable
                  as String?,
        imageUrl: freezed == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        manufacturer: freezed == manufacturer
            ? _value.manufacturer
            : manufacturer // ignore: cast_nullable_to_non_nullable
                  as String?,
        modelNumber: freezed == modelNumber
            ? _value.modelNumber
            : modelNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        searchEngineName: freezed == searchEngineName
            ? _value.searchEngineName
            : searchEngineName // ignore: cast_nullable_to_non_nullable
                  as String?,
        item: freezed == item
            ? _value._item
            : item // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BarcodeProductImpl implements _BarcodeProduct {
  const _$BarcodeProductImpl({
    this.barcode,
    this.imageBase64,
    @JsonKey(name: 'imageURL') this.imageUrl,
    this.manufacturer,
    this.modelNumber,
    this.notes,
    @JsonKey(name: 'search_engine_name') this.searchEngineName,
    @JsonKey(includeIfNull: false) final Map<String, dynamic>? item,
  }) : _item = item;

  factory _$BarcodeProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$BarcodeProductImplFromJson(json);

  @override
  final String? barcode;
  @override
  final String? imageBase64;
  @override
  @JsonKey(name: 'imageURL')
  final String? imageUrl;
  @override
  final String? manufacturer;
  @override
  final String? modelNumber;
  @override
  final String? notes;
  @override
  @JsonKey(name: 'search_engine_name')
  final String? searchEngineName;
  // The nested item field matches repo.ItemCreate — modeled as raw map to
  // avoid deep duplication of ItemCreateRequest.
  final Map<String, dynamic>? _item;
  // The nested item field matches repo.ItemCreate — modeled as raw map to
  // avoid deep duplication of ItemCreateRequest.
  @override
  @JsonKey(includeIfNull: false)
  Map<String, dynamic>? get item {
    final value = _item;
    if (value == null) return null;
    if (_item is EqualUnmodifiableMapView) return _item;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'BarcodeProduct(barcode: $barcode, imageBase64: $imageBase64, imageUrl: $imageUrl, manufacturer: $manufacturer, modelNumber: $modelNumber, notes: $notes, searchEngineName: $searchEngineName, item: $item)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BarcodeProductImpl &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.imageBase64, imageBase64) ||
                other.imageBase64 == imageBase64) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.manufacturer, manufacturer) ||
                other.manufacturer == manufacturer) &&
            (identical(other.modelNumber, modelNumber) ||
                other.modelNumber == modelNumber) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.searchEngineName, searchEngineName) ||
                other.searchEngineName == searchEngineName) &&
            const DeepCollectionEquality().equals(other._item, _item));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    barcode,
    imageBase64,
    imageUrl,
    manufacturer,
    modelNumber,
    notes,
    searchEngineName,
    const DeepCollectionEquality().hash(_item),
  );

  /// Create a copy of BarcodeProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BarcodeProductImplCopyWith<_$BarcodeProductImpl> get copyWith =>
      __$$BarcodeProductImplCopyWithImpl<_$BarcodeProductImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BarcodeProductImplToJson(this);
  }
}

abstract class _BarcodeProduct implements BarcodeProduct {
  const factory _BarcodeProduct({
    final String? barcode,
    final String? imageBase64,
    @JsonKey(name: 'imageURL') final String? imageUrl,
    final String? manufacturer,
    final String? modelNumber,
    final String? notes,
    @JsonKey(name: 'search_engine_name') final String? searchEngineName,
    @JsonKey(includeIfNull: false) final Map<String, dynamic>? item,
  }) = _$BarcodeProductImpl;

  factory _BarcodeProduct.fromJson(Map<String, dynamic> json) =
      _$BarcodeProductImpl.fromJson;

  @override
  String? get barcode;
  @override
  String? get imageBase64;
  @override
  @JsonKey(name: 'imageURL')
  String? get imageUrl;
  @override
  String? get manufacturer;
  @override
  String? get modelNumber;
  @override
  String? get notes;
  @override
  @JsonKey(name: 'search_engine_name')
  String? get searchEngineName; // The nested item field matches repo.ItemCreate — modeled as raw map to
  // avoid deep duplication of ItemCreateRequest.
  @override
  @JsonKey(includeIfNull: false)
  Map<String, dynamic>? get item;

  /// Create a copy of BarcodeProduct
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BarcodeProductImplCopyWith<_$BarcodeProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ActiveLendingResponse _$ActiveLendingResponseFromJson(
  Map<String, dynamic> json,
) {
  return _ActiveLendingResponse.fromJson(json);
}

/// @nodoc
mixin _$ActiveLendingResponse {
  int get count => throw _privateConstructorUsedError;
  List<LendingRecord> get items => throw _privateConstructorUsedError;

  /// Serializes this ActiveLendingResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActiveLendingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActiveLendingResponseCopyWith<ActiveLendingResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActiveLendingResponseCopyWith<$Res> {
  factory $ActiveLendingResponseCopyWith(
    ActiveLendingResponse value,
    $Res Function(ActiveLendingResponse) then,
  ) = _$ActiveLendingResponseCopyWithImpl<$Res, ActiveLendingResponse>;
  @useResult
  $Res call({int count, List<LendingRecord> items});
}

/// @nodoc
class _$ActiveLendingResponseCopyWithImpl<
  $Res,
  $Val extends ActiveLendingResponse
>
    implements $ActiveLendingResponseCopyWith<$Res> {
  _$ActiveLendingResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActiveLendingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = null, Object? items = null}) {
    return _then(
      _value.copyWith(
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<LendingRecord>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ActiveLendingResponseImplCopyWith<$Res>
    implements $ActiveLendingResponseCopyWith<$Res> {
  factory _$$ActiveLendingResponseImplCopyWith(
    _$ActiveLendingResponseImpl value,
    $Res Function(_$ActiveLendingResponseImpl) then,
  ) = __$$ActiveLendingResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int count, List<LendingRecord> items});
}

/// @nodoc
class __$$ActiveLendingResponseImplCopyWithImpl<$Res>
    extends
        _$ActiveLendingResponseCopyWithImpl<$Res, _$ActiveLendingResponseImpl>
    implements _$$ActiveLendingResponseImplCopyWith<$Res> {
  __$$ActiveLendingResponseImplCopyWithImpl(
    _$ActiveLendingResponseImpl _value,
    $Res Function(_$ActiveLendingResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActiveLendingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = null, Object? items = null}) {
    return _then(
      _$ActiveLendingResponseImpl(
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<LendingRecord>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ActiveLendingResponseImpl implements _ActiveLendingResponse {
  const _$ActiveLendingResponseImpl({
    this.count = 0,
    final List<LendingRecord> items = const <LendingRecord>[],
  }) : _items = items;

  factory _$ActiveLendingResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActiveLendingResponseImplFromJson(json);

  @override
  @JsonKey()
  final int count;
  final List<LendingRecord> _items;
  @override
  @JsonKey()
  List<LendingRecord> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'ActiveLendingResponse(count: $count, items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActiveLendingResponseImpl &&
            (identical(other.count, count) || other.count == count) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    count,
    const DeepCollectionEquality().hash(_items),
  );

  /// Create a copy of ActiveLendingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActiveLendingResponseImplCopyWith<_$ActiveLendingResponseImpl>
  get copyWith =>
      __$$ActiveLendingResponseImplCopyWithImpl<_$ActiveLendingResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ActiveLendingResponseImplToJson(this);
  }
}

abstract class _ActiveLendingResponse implements ActiveLendingResponse {
  const factory _ActiveLendingResponse({
    final int count,
    final List<LendingRecord> items,
  }) = _$ActiveLendingResponseImpl;

  factory _ActiveLendingResponse.fromJson(Map<String, dynamic> json) =
      _$ActiveLendingResponseImpl.fromJson;

  @override
  int get count;
  @override
  List<LendingRecord> get items;

  /// Create a copy of ActiveLendingResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActiveLendingResponseImplCopyWith<_$ActiveLendingResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
