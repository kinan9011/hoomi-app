// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FoodCategoryCreate _$FoodCategoryCreateFromJson(Map<String, dynamic> json) {
  return _FoodCategoryCreate.fromJson(json);
}

/// @nodoc
mixin _$FoodCategoryCreate {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;

  /// Serializes this FoodCategoryCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodCategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodCategoryCreateCopyWith<FoodCategoryCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodCategoryCreateCopyWith<$Res> {
  factory $FoodCategoryCreateCopyWith(
    FoodCategoryCreate value,
    $Res Function(FoodCategoryCreate) then,
  ) = _$FoodCategoryCreateCopyWithImpl<$Res, FoodCategoryCreate>;
  @useResult
  $Res call({String name, String description});
}

/// @nodoc
class _$FoodCategoryCreateCopyWithImpl<$Res, $Val extends FoodCategoryCreate>
    implements $FoodCategoryCreateCopyWith<$Res> {
  _$FoodCategoryCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodCategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? description = null}) {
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FoodCategoryCreateImplCopyWith<$Res>
    implements $FoodCategoryCreateCopyWith<$Res> {
  factory _$$FoodCategoryCreateImplCopyWith(
    _$FoodCategoryCreateImpl value,
    $Res Function(_$FoodCategoryCreateImpl) then,
  ) = __$$FoodCategoryCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String description});
}

/// @nodoc
class __$$FoodCategoryCreateImplCopyWithImpl<$Res>
    extends _$FoodCategoryCreateCopyWithImpl<$Res, _$FoodCategoryCreateImpl>
    implements _$$FoodCategoryCreateImplCopyWith<$Res> {
  __$$FoodCategoryCreateImplCopyWithImpl(
    _$FoodCategoryCreateImpl _value,
    $Res Function(_$FoodCategoryCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodCategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? description = null}) {
    return _then(
      _$FoodCategoryCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodCategoryCreateImpl implements _FoodCategoryCreate {
  const _$FoodCategoryCreateImpl({
    required this.name,
    required this.description,
  });

  factory _$FoodCategoryCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodCategoryCreateImplFromJson(json);

  @override
  final String name;
  @override
  final String description;

  @override
  String toString() {
    return 'FoodCategoryCreate(name: $name, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodCategoryCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, description);

  /// Create a copy of FoodCategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodCategoryCreateImplCopyWith<_$FoodCategoryCreateImpl> get copyWith =>
      __$$FoodCategoryCreateImplCopyWithImpl<_$FoodCategoryCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodCategoryCreateImplToJson(this);
  }
}

abstract class _FoodCategoryCreate implements FoodCategoryCreate {
  const factory _FoodCategoryCreate({
    required final String name,
    required final String description,
  }) = _$FoodCategoryCreateImpl;

  factory _FoodCategoryCreate.fromJson(Map<String, dynamic> json) =
      _$FoodCategoryCreateImpl.fromJson;

  @override
  String get name;
  @override
  String get description;

  /// Create a copy of FoodCategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodCategoryCreateImplCopyWith<_$FoodCategoryCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodCategoryUpdate _$FoodCategoryUpdateFromJson(Map<String, dynamic> json) {
  return _FoodCategoryUpdate.fromJson(json);
}

/// @nodoc
mixin _$FoodCategoryUpdate {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;

  /// Serializes this FoodCategoryUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodCategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodCategoryUpdateCopyWith<FoodCategoryUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodCategoryUpdateCopyWith<$Res> {
  factory $FoodCategoryUpdateCopyWith(
    FoodCategoryUpdate value,
    $Res Function(FoodCategoryUpdate) then,
  ) = _$FoodCategoryUpdateCopyWithImpl<$Res, FoodCategoryUpdate>;
  @useResult
  $Res call({String name, String description});
}

/// @nodoc
class _$FoodCategoryUpdateCopyWithImpl<$Res, $Val extends FoodCategoryUpdate>
    implements $FoodCategoryUpdateCopyWith<$Res> {
  _$FoodCategoryUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodCategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? description = null}) {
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FoodCategoryUpdateImplCopyWith<$Res>
    implements $FoodCategoryUpdateCopyWith<$Res> {
  factory _$$FoodCategoryUpdateImplCopyWith(
    _$FoodCategoryUpdateImpl value,
    $Res Function(_$FoodCategoryUpdateImpl) then,
  ) = __$$FoodCategoryUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String description});
}

/// @nodoc
class __$$FoodCategoryUpdateImplCopyWithImpl<$Res>
    extends _$FoodCategoryUpdateCopyWithImpl<$Res, _$FoodCategoryUpdateImpl>
    implements _$$FoodCategoryUpdateImplCopyWith<$Res> {
  __$$FoodCategoryUpdateImplCopyWithImpl(
    _$FoodCategoryUpdateImpl _value,
    $Res Function(_$FoodCategoryUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodCategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? description = null}) {
    return _then(
      _$FoodCategoryUpdateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodCategoryUpdateImpl implements _FoodCategoryUpdate {
  const _$FoodCategoryUpdateImpl({
    required this.name,
    required this.description,
  });

  factory _$FoodCategoryUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodCategoryUpdateImplFromJson(json);

  @override
  final String name;
  @override
  final String description;

  @override
  String toString() {
    return 'FoodCategoryUpdate(name: $name, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodCategoryUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, description);

  /// Create a copy of FoodCategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodCategoryUpdateImplCopyWith<_$FoodCategoryUpdateImpl> get copyWith =>
      __$$FoodCategoryUpdateImplCopyWithImpl<_$FoodCategoryUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodCategoryUpdateImplToJson(this);
  }
}

abstract class _FoodCategoryUpdate implements FoodCategoryUpdate {
  const factory _FoodCategoryUpdate({
    required final String name,
    required final String description,
  }) = _$FoodCategoryUpdateImpl;

  factory _FoodCategoryUpdate.fromJson(Map<String, dynamic> json) =
      _$FoodCategoryUpdateImpl.fromJson;

  @override
  String get name;
  @override
  String get description;

  /// Create a copy of FoodCategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodCategoryUpdateImplCopyWith<_$FoodCategoryUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodCategoryOut _$FoodCategoryOutFromJson(Map<String, dynamic> json) {
  return _FoodCategoryOut.fromJson(json);
}

/// @nodoc
mixin _$FoodCategoryOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  int get itemCount => throw _privateConstructorUsedError;

  /// Serializes this FoodCategoryOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodCategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodCategoryOutCopyWith<FoodCategoryOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodCategoryOutCopyWith<$Res> {
  factory $FoodCategoryOutCopyWith(
    FoodCategoryOut value,
    $Res Function(FoodCategoryOut) then,
  ) = _$FoodCategoryOutCopyWithImpl<$Res, FoodCategoryOut>;
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    int itemCount,
  });
}

/// @nodoc
class _$FoodCategoryOutCopyWithImpl<$Res, $Val extends FoodCategoryOut>
    implements $FoodCategoryOutCopyWith<$Res> {
  _$FoodCategoryOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodCategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? itemCount = null,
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
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            itemCount: null == itemCount
                ? _value.itemCount
                : itemCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FoodCategoryOutImplCopyWith<$Res>
    implements $FoodCategoryOutCopyWith<$Res> {
  factory _$$FoodCategoryOutImplCopyWith(
    _$FoodCategoryOutImpl value,
    $Res Function(_$FoodCategoryOutImpl) then,
  ) = __$$FoodCategoryOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    int itemCount,
  });
}

/// @nodoc
class __$$FoodCategoryOutImplCopyWithImpl<$Res>
    extends _$FoodCategoryOutCopyWithImpl<$Res, _$FoodCategoryOutImpl>
    implements _$$FoodCategoryOutImplCopyWith<$Res> {
  __$$FoodCategoryOutImplCopyWithImpl(
    _$FoodCategoryOutImpl _value,
    $Res Function(_$FoodCategoryOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodCategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? itemCount = null,
  }) {
    return _then(
      _$FoodCategoryOutImpl(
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
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        itemCount: null == itemCount
            ? _value.itemCount
            : itemCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodCategoryOutImpl implements _FoodCategoryOut {
  const _$FoodCategoryOutImpl({
    required this.id,
    required this.name,
    required this.description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
    required this.itemCount,
  });

  factory _$FoodCategoryOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodCategoryOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String description;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;
  @override
  final int itemCount;

  @override
  String toString() {
    return 'FoodCategoryOut(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, itemCount: $itemCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodCategoryOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.itemCount, itemCount) ||
                other.itemCount == itemCount));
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
    itemCount,
  );

  /// Create a copy of FoodCategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodCategoryOutImplCopyWith<_$FoodCategoryOutImpl> get copyWith =>
      __$$FoodCategoryOutImplCopyWithImpl<_$FoodCategoryOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodCategoryOutImplToJson(this);
  }
}

abstract class _FoodCategoryOut implements FoodCategoryOut {
  const factory _FoodCategoryOut({
    required final String id,
    required final String name,
    required final String description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
    required final int itemCount,
  }) = _$FoodCategoryOutImpl;

  factory _FoodCategoryOut.fromJson(Map<String, dynamic> json) =
      _$FoodCategoryOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;
  @override
  int get itemCount;

  /// Create a copy of FoodCategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodCategoryOutImplCopyWith<_$FoodCategoryOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodItemBatchCreate _$FoodItemBatchCreateFromJson(Map<String, dynamic> json) {
  return _FoodItemBatchCreate.fromJson(json);
}

/// @nodoc
mixin _$FoodItemBatchCreate {
  @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
  num get quantity => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get expiryDate => throw _privateConstructorUsedError;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  num? get price => throw _privateConstructorUsedError;
  String get batchNumber => throw _privateConstructorUsedError;
  String get lotNumber => throw _privateConstructorUsedError;
  String get manufacturer => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get purchaseDate => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;

  /// Serializes this FoodItemBatchCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodItemBatchCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodItemBatchCreateCopyWith<FoodItemBatchCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodItemBatchCreateCopyWith<$Res> {
  factory $FoodItemBatchCreateCopyWith(
    FoodItemBatchCreate value,
    $Res Function(FoodItemBatchCreate) then,
  ) = _$FoodItemBatchCreateCopyWithImpl<$Res, FoodItemBatchCreate>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) num quantity,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? expiryDate,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    String batchNumber,
    String lotNumber,
    String manufacturer,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? purchaseDate,
    String notes,
  });
}

/// @nodoc
class _$FoodItemBatchCreateCopyWithImpl<$Res, $Val extends FoodItemBatchCreate>
    implements $FoodItemBatchCreateCopyWith<$Res> {
  _$FoodItemBatchCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodItemBatchCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = null,
    Object? expiryDate = freezed,
    Object? price = freezed,
    Object? batchNumber = null,
    Object? lotNumber = null,
    Object? manufacturer = null,
    Object? purchaseDate = freezed,
    Object? notes = null,
  }) {
    return _then(
      _value.copyWith(
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as num,
            expiryDate: freezed == expiryDate
                ? _value.expiryDate
                : expiryDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as num?,
            batchNumber: null == batchNumber
                ? _value.batchNumber
                : batchNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            lotNumber: null == lotNumber
                ? _value.lotNumber
                : lotNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            manufacturer: null == manufacturer
                ? _value.manufacturer
                : manufacturer // ignore: cast_nullable_to_non_nullable
                      as String,
            purchaseDate: freezed == purchaseDate
                ? _value.purchaseDate
                : purchaseDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FoodItemBatchCreateImplCopyWith<$Res>
    implements $FoodItemBatchCreateCopyWith<$Res> {
  factory _$$FoodItemBatchCreateImplCopyWith(
    _$FoodItemBatchCreateImpl value,
    $Res Function(_$FoodItemBatchCreateImpl) then,
  ) = __$$FoodItemBatchCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) num quantity,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? expiryDate,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    String batchNumber,
    String lotNumber,
    String manufacturer,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? purchaseDate,
    String notes,
  });
}

/// @nodoc
class __$$FoodItemBatchCreateImplCopyWithImpl<$Res>
    extends _$FoodItemBatchCreateCopyWithImpl<$Res, _$FoodItemBatchCreateImpl>
    implements _$$FoodItemBatchCreateImplCopyWith<$Res> {
  __$$FoodItemBatchCreateImplCopyWithImpl(
    _$FoodItemBatchCreateImpl _value,
    $Res Function(_$FoodItemBatchCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodItemBatchCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = null,
    Object? expiryDate = freezed,
    Object? price = freezed,
    Object? batchNumber = null,
    Object? lotNumber = null,
    Object? manufacturer = null,
    Object? purchaseDate = freezed,
    Object? notes = null,
  }) {
    return _then(
      _$FoodItemBatchCreateImpl(
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as num,
        expiryDate: freezed == expiryDate
            ? _value.expiryDate
            : expiryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as num?,
        batchNumber: null == batchNumber
            ? _value.batchNumber
            : batchNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        lotNumber: null == lotNumber
            ? _value.lotNumber
            : lotNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        manufacturer: null == manufacturer
            ? _value.manufacturer
            : manufacturer // ignore: cast_nullable_to_non_nullable
                  as String,
        purchaseDate: freezed == purchaseDate
            ? _value.purchaseDate
            : purchaseDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$FoodItemBatchCreateImpl implements _FoodItemBatchCreate {
  const _$FoodItemBatchCreateImpl({
    @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
    required this.quantity,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    this.expiryDate,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.price,
    required this.batchNumber,
    required this.lotNumber,
    required this.manufacturer,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    this.purchaseDate,
    required this.notes,
  });

  factory _$FoodItemBatchCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodItemBatchCreateImplFromJson(json);

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
  final num quantity;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  final DateTime? expiryDate;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  final num? price;
  @override
  final String batchNumber;
  @override
  final String lotNumber;
  @override
  final String manufacturer;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  final DateTime? purchaseDate;
  @override
  final String notes;

  @override
  String toString() {
    return 'FoodItemBatchCreate(quantity: $quantity, expiryDate: $expiryDate, price: $price, batchNumber: $batchNumber, lotNumber: $lotNumber, manufacturer: $manufacturer, purchaseDate: $purchaseDate, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodItemBatchCreateImpl &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.batchNumber, batchNumber) ||
                other.batchNumber == batchNumber) &&
            (identical(other.lotNumber, lotNumber) ||
                other.lotNumber == lotNumber) &&
            (identical(other.manufacturer, manufacturer) ||
                other.manufacturer == manufacturer) &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    quantity,
    expiryDate,
    price,
    batchNumber,
    lotNumber,
    manufacturer,
    purchaseDate,
    notes,
  );

  /// Create a copy of FoodItemBatchCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodItemBatchCreateImplCopyWith<_$FoodItemBatchCreateImpl> get copyWith =>
      __$$FoodItemBatchCreateImplCopyWithImpl<_$FoodItemBatchCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodItemBatchCreateImplToJson(this);
  }
}

abstract class _FoodItemBatchCreate implements FoodItemBatchCreate {
  const factory _FoodItemBatchCreate({
    @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
    required final num quantity,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    final DateTime? expiryDate,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) final num? price,
    required final String batchNumber,
    required final String lotNumber,
    required final String manufacturer,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    final DateTime? purchaseDate,
    required final String notes,
  }) = _$FoodItemBatchCreateImpl;

  factory _FoodItemBatchCreate.fromJson(Map<String, dynamic> json) =
      _$FoodItemBatchCreateImpl.fromJson;

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
  num get quantity;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get expiryDate;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  num? get price;
  @override
  String get batchNumber;
  @override
  String get lotNumber;
  @override
  String get manufacturer;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get purchaseDate;
  @override
  String get notes;

  /// Create a copy of FoodItemBatchCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodItemBatchCreateImplCopyWith<_$FoodItemBatchCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodItemBatchUpdate _$FoodItemBatchUpdateFromJson(Map<String, dynamic> json) {
  return _FoodItemBatchUpdate.fromJson(json);
}

/// @nodoc
mixin _$FoodItemBatchUpdate {
  @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
  num get quantity => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
  DateTime? get expiryDate => throw _privateConstructorUsedError;

  /// Major currency units (e.g. 2.49). The wire value is integer cents;
  /// null goes out as 0 (no price), since an omitted price is "unchanged".
  @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson)
  num? get price => throw _privateConstructorUsedError;
  String get batchNumber => throw _privateConstructorUsedError;
  String get lotNumber => throw _privateConstructorUsedError;
  String get manufacturer => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
  DateTime? get purchaseDate => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;

  /// Serializes this FoodItemBatchUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodItemBatchUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodItemBatchUpdateCopyWith<FoodItemBatchUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodItemBatchUpdateCopyWith<$Res> {
  factory $FoodItemBatchUpdateCopyWith(
    FoodItemBatchUpdate value,
    $Res Function(FoodItemBatchUpdate) then,
  ) = _$FoodItemBatchUpdateCopyWithImpl<$Res, FoodItemBatchUpdate>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) num quantity,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    DateTime? expiryDate,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) num? price,
    String batchNumber,
    String lotNumber,
    String manufacturer,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    DateTime? purchaseDate,
    String notes,
  });
}

/// @nodoc
class _$FoodItemBatchUpdateCopyWithImpl<$Res, $Val extends FoodItemBatchUpdate>
    implements $FoodItemBatchUpdateCopyWith<$Res> {
  _$FoodItemBatchUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodItemBatchUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = null,
    Object? expiryDate = freezed,
    Object? price = freezed,
    Object? batchNumber = null,
    Object? lotNumber = null,
    Object? manufacturer = null,
    Object? purchaseDate = freezed,
    Object? notes = null,
  }) {
    return _then(
      _value.copyWith(
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as num,
            expiryDate: freezed == expiryDate
                ? _value.expiryDate
                : expiryDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as num?,
            batchNumber: null == batchNumber
                ? _value.batchNumber
                : batchNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            lotNumber: null == lotNumber
                ? _value.lotNumber
                : lotNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            manufacturer: null == manufacturer
                ? _value.manufacturer
                : manufacturer // ignore: cast_nullable_to_non_nullable
                      as String,
            purchaseDate: freezed == purchaseDate
                ? _value.purchaseDate
                : purchaseDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FoodItemBatchUpdateImplCopyWith<$Res>
    implements $FoodItemBatchUpdateCopyWith<$Res> {
  factory _$$FoodItemBatchUpdateImplCopyWith(
    _$FoodItemBatchUpdateImpl value,
    $Res Function(_$FoodItemBatchUpdateImpl) then,
  ) = __$$FoodItemBatchUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) num quantity,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    DateTime? expiryDate,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) num? price,
    String batchNumber,
    String lotNumber,
    String manufacturer,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    DateTime? purchaseDate,
    String notes,
  });
}

/// @nodoc
class __$$FoodItemBatchUpdateImplCopyWithImpl<$Res>
    extends _$FoodItemBatchUpdateCopyWithImpl<$Res, _$FoodItemBatchUpdateImpl>
    implements _$$FoodItemBatchUpdateImplCopyWith<$Res> {
  __$$FoodItemBatchUpdateImplCopyWithImpl(
    _$FoodItemBatchUpdateImpl _value,
    $Res Function(_$FoodItemBatchUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodItemBatchUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = null,
    Object? expiryDate = freezed,
    Object? price = freezed,
    Object? batchNumber = null,
    Object? lotNumber = null,
    Object? manufacturer = null,
    Object? purchaseDate = freezed,
    Object? notes = null,
  }) {
    return _then(
      _$FoodItemBatchUpdateImpl(
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as num,
        expiryDate: freezed == expiryDate
            ? _value.expiryDate
            : expiryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as num?,
        batchNumber: null == batchNumber
            ? _value.batchNumber
            : batchNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        lotNumber: null == lotNumber
            ? _value.lotNumber
            : lotNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        manufacturer: null == manufacturer
            ? _value.manufacturer
            : manufacturer // ignore: cast_nullable_to_non_nullable
                  as String,
        purchaseDate: freezed == purchaseDate
            ? _value.purchaseDate
            : purchaseDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$FoodItemBatchUpdateImpl implements _FoodItemBatchUpdate {
  const _$FoodItemBatchUpdateImpl({
    @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
    required this.quantity,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    this.expiryDate,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) this.price,
    required this.batchNumber,
    required this.lotNumber,
    required this.manufacturer,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    this.purchaseDate,
    required this.notes,
  });

  factory _$FoodItemBatchUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodItemBatchUpdateImplFromJson(json);

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
  final num quantity;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
  final DateTime? expiryDate;

  /// Major currency units (e.g. 2.49). The wire value is integer cents;
  /// null goes out as 0 (no price), since an omitted price is "unchanged".
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson)
  final num? price;
  @override
  final String batchNumber;
  @override
  final String lotNumber;
  @override
  final String manufacturer;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
  final DateTime? purchaseDate;
  @override
  final String notes;

  @override
  String toString() {
    return 'FoodItemBatchUpdate(quantity: $quantity, expiryDate: $expiryDate, price: $price, batchNumber: $batchNumber, lotNumber: $lotNumber, manufacturer: $manufacturer, purchaseDate: $purchaseDate, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodItemBatchUpdateImpl &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.batchNumber, batchNumber) ||
                other.batchNumber == batchNumber) &&
            (identical(other.lotNumber, lotNumber) ||
                other.lotNumber == lotNumber) &&
            (identical(other.manufacturer, manufacturer) ||
                other.manufacturer == manufacturer) &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    quantity,
    expiryDate,
    price,
    batchNumber,
    lotNumber,
    manufacturer,
    purchaseDate,
    notes,
  );

  /// Create a copy of FoodItemBatchUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodItemBatchUpdateImplCopyWith<_$FoodItemBatchUpdateImpl> get copyWith =>
      __$$FoodItemBatchUpdateImplCopyWithImpl<_$FoodItemBatchUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodItemBatchUpdateImplToJson(this);
  }
}

abstract class _FoodItemBatchUpdate implements FoodItemBatchUpdate {
  const factory _FoodItemBatchUpdate({
    @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
    required final num quantity,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    final DateTime? expiryDate,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson)
    final num? price,
    required final String batchNumber,
    required final String lotNumber,
    required final String manufacturer,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    final DateTime? purchaseDate,
    required final String notes,
  }) = _$FoodItemBatchUpdateImpl;

  factory _FoodItemBatchUpdate.fromJson(Map<String, dynamic> json) =
      _$FoodItemBatchUpdateImpl.fromJson;

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
  num get quantity;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
  DateTime? get expiryDate;

  /// Major currency units (e.g. 2.49). The wire value is integer cents;
  /// null goes out as 0 (no price), since an omitted price is "unchanged".
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson)
  num? get price;
  @override
  String get batchNumber;
  @override
  String get lotNumber;
  @override
  String get manufacturer;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
  DateTime? get purchaseDate;
  @override
  String get notes;

  /// Create a copy of FoodItemBatchUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodItemBatchUpdateImplCopyWith<_$FoodItemBatchUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodItemBatchOut _$FoodItemBatchOutFromJson(Map<String, dynamic> json) {
  return _FoodItemBatchOut.fromJson(json);
}

/// @nodoc
mixin _$FoodItemBatchOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get expiryDate => throw _privateConstructorUsedError;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  num? get price => throw _privateConstructorUsedError;
  String get batchNumber => throw _privateConstructorUsedError;
  String get lotNumber => throw _privateConstructorUsedError;
  String get manufacturer => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get purchaseDate => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get consumedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this FoodItemBatchOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodItemBatchOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodItemBatchOutCopyWith<FoodItemBatchOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodItemBatchOutCopyWith<$Res> {
  factory $FoodItemBatchOutCopyWith(
    FoodItemBatchOut value,
    $Res Function(FoodItemBatchOut) then,
  ) = _$FoodItemBatchOutCopyWithImpl<$Res, FoodItemBatchOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? expiryDate,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    String batchNumber,
    String lotNumber,
    String manufacturer,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? purchaseDate,
    String notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? consumedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$FoodItemBatchOutCopyWithImpl<$Res, $Val extends FoodItemBatchOut>
    implements $FoodItemBatchOutCopyWith<$Res> {
  _$FoodItemBatchOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodItemBatchOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? quantity = null,
    Object? expiryDate = freezed,
    Object? price = freezed,
    Object? batchNumber = null,
    Object? lotNumber = null,
    Object? manufacturer = null,
    Object? purchaseDate = freezed,
    Object? notes = null,
    Object? consumedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as num,
            expiryDate: freezed == expiryDate
                ? _value.expiryDate
                : expiryDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as num?,
            batchNumber: null == batchNumber
                ? _value.batchNumber
                : batchNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            lotNumber: null == lotNumber
                ? _value.lotNumber
                : lotNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            manufacturer: null == manufacturer
                ? _value.manufacturer
                : manufacturer // ignore: cast_nullable_to_non_nullable
                      as String,
            purchaseDate: freezed == purchaseDate
                ? _value.purchaseDate
                : purchaseDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            consumedAt: freezed == consumedAt
                ? _value.consumedAt
                : consumedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
abstract class _$$FoodItemBatchOutImplCopyWith<$Res>
    implements $FoodItemBatchOutCopyWith<$Res> {
  factory _$$FoodItemBatchOutImplCopyWith(
    _$FoodItemBatchOutImpl value,
    $Res Function(_$FoodItemBatchOutImpl) then,
  ) = __$$FoodItemBatchOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? expiryDate,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    String batchNumber,
    String lotNumber,
    String manufacturer,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? purchaseDate,
    String notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? consumedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$FoodItemBatchOutImplCopyWithImpl<$Res>
    extends _$FoodItemBatchOutCopyWithImpl<$Res, _$FoodItemBatchOutImpl>
    implements _$$FoodItemBatchOutImplCopyWith<$Res> {
  __$$FoodItemBatchOutImplCopyWithImpl(
    _$FoodItemBatchOutImpl _value,
    $Res Function(_$FoodItemBatchOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodItemBatchOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? quantity = null,
    Object? expiryDate = freezed,
    Object? price = freezed,
    Object? batchNumber = null,
    Object? lotNumber = null,
    Object? manufacturer = null,
    Object? purchaseDate = freezed,
    Object? notes = null,
    Object? consumedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$FoodItemBatchOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as num,
        expiryDate: freezed == expiryDate
            ? _value.expiryDate
            : expiryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as num?,
        batchNumber: null == batchNumber
            ? _value.batchNumber
            : batchNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        lotNumber: null == lotNumber
            ? _value.lotNumber
            : lotNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        manufacturer: null == manufacturer
            ? _value.manufacturer
            : manufacturer // ignore: cast_nullable_to_non_nullable
                  as String,
        purchaseDate: freezed == purchaseDate
            ? _value.purchaseDate
            : purchaseDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        consumedAt: freezed == consumedAt
            ? _value.consumedAt
            : consumedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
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
class _$FoodItemBatchOutImpl implements _FoodItemBatchOut {
  const _$FoodItemBatchOutImpl({
    required this.id,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.quantity,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    this.expiryDate,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.price,
    required this.batchNumber,
    required this.lotNumber,
    required this.manufacturer,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    this.purchaseDate,
    required this.notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.consumedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$FoodItemBatchOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodItemBatchOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  final num quantity;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? expiryDate;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  final num? price;
  @override
  final String batchNumber;
  @override
  final String lotNumber;
  @override
  final String manufacturer;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? purchaseDate;
  @override
  final String notes;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? consumedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'FoodItemBatchOut(id: $id, quantity: $quantity, expiryDate: $expiryDate, price: $price, batchNumber: $batchNumber, lotNumber: $lotNumber, manufacturer: $manufacturer, purchaseDate: $purchaseDate, notes: $notes, consumedAt: $consumedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodItemBatchOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.batchNumber, batchNumber) ||
                other.batchNumber == batchNumber) &&
            (identical(other.lotNumber, lotNumber) ||
                other.lotNumber == lotNumber) &&
            (identical(other.manufacturer, manufacturer) ||
                other.manufacturer == manufacturer) &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.consumedAt, consumedAt) ||
                other.consumedAt == consumedAt) &&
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
    quantity,
    expiryDate,
    price,
    batchNumber,
    lotNumber,
    manufacturer,
    purchaseDate,
    notes,
    consumedAt,
    createdAt,
    updatedAt,
  );

  /// Create a copy of FoodItemBatchOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodItemBatchOutImplCopyWith<_$FoodItemBatchOutImpl> get copyWith =>
      __$$FoodItemBatchOutImplCopyWithImpl<_$FoodItemBatchOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodItemBatchOutImplToJson(this);
  }
}

abstract class _FoodItemBatchOut implements FoodItemBatchOut {
  const factory _FoodItemBatchOut({
    required final String id,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    required final num quantity,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? expiryDate,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) final num? price,
    required final String batchNumber,
    required final String lotNumber,
    required final String manufacturer,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? purchaseDate,
    required final String notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? consumedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$FoodItemBatchOutImpl;

  factory _FoodItemBatchOut.fromJson(Map<String, dynamic> json) =
      _$FoodItemBatchOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get expiryDate;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  num? get price;
  @override
  String get batchNumber;
  @override
  String get lotNumber;
  @override
  String get manufacturer;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get purchaseDate;
  @override
  String get notes;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get consumedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of FoodItemBatchOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodItemBatchOutImplCopyWith<_$FoodItemBatchOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodItemCreate _$FoodItemCreateFromJson(Map<String, dynamic> json) {
  return _FoodItemCreate.fromJson(json);
}

/// @nodoc
mixin _$FoodItemCreate {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  PantryUnit get unit => throw _privateConstructorUsedError;
  int get lowStockThreshold => throw _privateConstructorUsedError;
  String get barcode => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;
  String get imageURL => throw _privateConstructorUsedError;
  FoodItemBatchCreate get firstBatch => throw _privateConstructorUsedError;

  /// Product facts (FB3), usually copied from a barcode lookup.
  String get brand => throw _privateConstructorUsedError;
  String get packageSize => throw _privateConstructorUsedError;
  List<String> get allergens => throw _privateConstructorUsedError;
  String get nutriScore => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  FoodNutriments? get nutrimentsPer100g => throw _privateConstructorUsedError;

  /// Serializes this FoodItemCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodItemCreateCopyWith<FoodItemCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodItemCreateCopyWith<$Res> {
  factory $FoodItemCreateCopyWith(
    FoodItemCreate value,
    $Res Function(FoodItemCreate) then,
  ) = _$FoodItemCreateCopyWithImpl<$Res, FoodItemCreate>;
  @useResult
  $Res call({
    String name,
    String description,
    String? categoryId,
    String? locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    PantryUnit unit,
    int lowStockThreshold,
    String barcode,
    String notes,
    String icon,
    String imageURL,
    FoodItemBatchCreate firstBatch,
    String brand,
    String packageSize,
    List<String> allergens,
    String nutriScore,
    @JsonKey(includeIfNull: false) FoodNutriments? nutrimentsPer100g,
  });

  $FoodItemBatchCreateCopyWith<$Res> get firstBatch;
  $FoodNutrimentsCopyWith<$Res>? get nutrimentsPer100g;
}

/// @nodoc
class _$FoodItemCreateCopyWithImpl<$Res, $Val extends FoodItemCreate>
    implements $FoodItemCreateCopyWith<$Res> {
  _$FoodItemCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? categoryId = freezed,
    Object? locationId = freezed,
    Object? unit = null,
    Object? lowStockThreshold = null,
    Object? barcode = null,
    Object? notes = null,
    Object? icon = null,
    Object? imageURL = null,
    Object? firstBatch = null,
    Object? brand = null,
    Object? packageSize = null,
    Object? allergens = null,
    Object? nutriScore = null,
    Object? nutrimentsPer100g = freezed,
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
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            locationId: freezed == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as PantryUnit,
            lowStockThreshold: null == lowStockThreshold
                ? _value.lowStockThreshold
                : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                      as int,
            barcode: null == barcode
                ? _value.barcode
                : barcode // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String,
            imageURL: null == imageURL
                ? _value.imageURL
                : imageURL // ignore: cast_nullable_to_non_nullable
                      as String,
            firstBatch: null == firstBatch
                ? _value.firstBatch
                : firstBatch // ignore: cast_nullable_to_non_nullable
                      as FoodItemBatchCreate,
            brand: null == brand
                ? _value.brand
                : brand // ignore: cast_nullable_to_non_nullable
                      as String,
            packageSize: null == packageSize
                ? _value.packageSize
                : packageSize // ignore: cast_nullable_to_non_nullable
                      as String,
            allergens: null == allergens
                ? _value.allergens
                : allergens // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            nutriScore: null == nutriScore
                ? _value.nutriScore
                : nutriScore // ignore: cast_nullable_to_non_nullable
                      as String,
            nutrimentsPer100g: freezed == nutrimentsPer100g
                ? _value.nutrimentsPer100g
                : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
                      as FoodNutriments?,
          )
          as $Val,
    );
  }

  /// Create a copy of FoodItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FoodItemBatchCreateCopyWith<$Res> get firstBatch {
    return $FoodItemBatchCreateCopyWith<$Res>(_value.firstBatch, (value) {
      return _then(_value.copyWith(firstBatch: value) as $Val);
    });
  }

  /// Create a copy of FoodItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FoodNutrimentsCopyWith<$Res>? get nutrimentsPer100g {
    if (_value.nutrimentsPer100g == null) {
      return null;
    }

    return $FoodNutrimentsCopyWith<$Res>(_value.nutrimentsPer100g!, (value) {
      return _then(_value.copyWith(nutrimentsPer100g: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FoodItemCreateImplCopyWith<$Res>
    implements $FoodItemCreateCopyWith<$Res> {
  factory _$$FoodItemCreateImplCopyWith(
    _$FoodItemCreateImpl value,
    $Res Function(_$FoodItemCreateImpl) then,
  ) = __$$FoodItemCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String description,
    String? categoryId,
    String? locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    PantryUnit unit,
    int lowStockThreshold,
    String barcode,
    String notes,
    String icon,
    String imageURL,
    FoodItemBatchCreate firstBatch,
    String brand,
    String packageSize,
    List<String> allergens,
    String nutriScore,
    @JsonKey(includeIfNull: false) FoodNutriments? nutrimentsPer100g,
  });

  @override
  $FoodItemBatchCreateCopyWith<$Res> get firstBatch;
  @override
  $FoodNutrimentsCopyWith<$Res>? get nutrimentsPer100g;
}

/// @nodoc
class __$$FoodItemCreateImplCopyWithImpl<$Res>
    extends _$FoodItemCreateCopyWithImpl<$Res, _$FoodItemCreateImpl>
    implements _$$FoodItemCreateImplCopyWith<$Res> {
  __$$FoodItemCreateImplCopyWithImpl(
    _$FoodItemCreateImpl _value,
    $Res Function(_$FoodItemCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? categoryId = freezed,
    Object? locationId = freezed,
    Object? unit = null,
    Object? lowStockThreshold = null,
    Object? barcode = null,
    Object? notes = null,
    Object? icon = null,
    Object? imageURL = null,
    Object? firstBatch = null,
    Object? brand = null,
    Object? packageSize = null,
    Object? allergens = null,
    Object? nutriScore = null,
    Object? nutrimentsPer100g = freezed,
  }) {
    return _then(
      _$FoodItemCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        locationId: freezed == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as PantryUnit,
        lowStockThreshold: null == lowStockThreshold
            ? _value.lowStockThreshold
            : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                  as int,
        barcode: null == barcode
            ? _value.barcode
            : barcode // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String,
        imageURL: null == imageURL
            ? _value.imageURL
            : imageURL // ignore: cast_nullable_to_non_nullable
                  as String,
        firstBatch: null == firstBatch
            ? _value.firstBatch
            : firstBatch // ignore: cast_nullable_to_non_nullable
                  as FoodItemBatchCreate,
        brand: null == brand
            ? _value.brand
            : brand // ignore: cast_nullable_to_non_nullable
                  as String,
        packageSize: null == packageSize
            ? _value.packageSize
            : packageSize // ignore: cast_nullable_to_non_nullable
                  as String,
        allergens: null == allergens
            ? _value._allergens
            : allergens // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        nutriScore: null == nutriScore
            ? _value.nutriScore
            : nutriScore // ignore: cast_nullable_to_non_nullable
                  as String,
        nutrimentsPer100g: freezed == nutrimentsPer100g
            ? _value.nutrimentsPer100g
            : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
                  as FoodNutriments?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$FoodItemCreateImpl implements _FoodItemCreate {
  const _$FoodItemCreateImpl({
    required this.name,
    required this.description,
    this.categoryId,
    this.locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required this.unit,
    required this.lowStockThreshold,
    required this.barcode,
    required this.notes,
    required this.icon,
    required this.imageURL,
    required this.firstBatch,
    this.brand = '',
    this.packageSize = '',
    final List<String> allergens = const <String>[],
    this.nutriScore = '',
    @JsonKey(includeIfNull: false) this.nutrimentsPer100g,
  }) : _allergens = allergens;

  factory _$FoodItemCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodItemCreateImplFromJson(json);

  @override
  final String name;
  @override
  final String description;
  @override
  final String? categoryId;
  @override
  final String? locationId;
  @override
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  final PantryUnit unit;
  @override
  final int lowStockThreshold;
  @override
  final String barcode;
  @override
  final String notes;
  @override
  final String icon;
  @override
  final String imageURL;
  @override
  final FoodItemBatchCreate firstBatch;

  /// Product facts (FB3), usually copied from a barcode lookup.
  @override
  @JsonKey()
  final String brand;
  @override
  @JsonKey()
  final String packageSize;
  final List<String> _allergens;
  @override
  @JsonKey()
  List<String> get allergens {
    if (_allergens is EqualUnmodifiableListView) return _allergens;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allergens);
  }

  @override
  @JsonKey()
  final String nutriScore;
  @override
  @JsonKey(includeIfNull: false)
  final FoodNutriments? nutrimentsPer100g;

  @override
  String toString() {
    return 'FoodItemCreate(name: $name, description: $description, categoryId: $categoryId, locationId: $locationId, unit: $unit, lowStockThreshold: $lowStockThreshold, barcode: $barcode, notes: $notes, icon: $icon, imageURL: $imageURL, firstBatch: $firstBatch, brand: $brand, packageSize: $packageSize, allergens: $allergens, nutriScore: $nutriScore, nutrimentsPer100g: $nutrimentsPer100g)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodItemCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.lowStockThreshold, lowStockThreshold) ||
                other.lowStockThreshold == lowStockThreshold) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.imageURL, imageURL) ||
                other.imageURL == imageURL) &&
            (identical(other.firstBatch, firstBatch) ||
                other.firstBatch == firstBatch) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.packageSize, packageSize) ||
                other.packageSize == packageSize) &&
            const DeepCollectionEquality().equals(
              other._allergens,
              _allergens,
            ) &&
            (identical(other.nutriScore, nutriScore) ||
                other.nutriScore == nutriScore) &&
            (identical(other.nutrimentsPer100g, nutrimentsPer100g) ||
                other.nutrimentsPer100g == nutrimentsPer100g));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    description,
    categoryId,
    locationId,
    unit,
    lowStockThreshold,
    barcode,
    notes,
    icon,
    imageURL,
    firstBatch,
    brand,
    packageSize,
    const DeepCollectionEquality().hash(_allergens),
    nutriScore,
    nutrimentsPer100g,
  );

  /// Create a copy of FoodItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodItemCreateImplCopyWith<_$FoodItemCreateImpl> get copyWith =>
      __$$FoodItemCreateImplCopyWithImpl<_$FoodItemCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodItemCreateImplToJson(this);
  }
}

abstract class _FoodItemCreate implements FoodItemCreate {
  const factory _FoodItemCreate({
    required final String name,
    required final String description,
    final String? categoryId,
    final String? locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required final PantryUnit unit,
    required final int lowStockThreshold,
    required final String barcode,
    required final String notes,
    required final String icon,
    required final String imageURL,
    required final FoodItemBatchCreate firstBatch,
    final String brand,
    final String packageSize,
    final List<String> allergens,
    final String nutriScore,
    @JsonKey(includeIfNull: false) final FoodNutriments? nutrimentsPer100g,
  }) = _$FoodItemCreateImpl;

  factory _FoodItemCreate.fromJson(Map<String, dynamic> json) =
      _$FoodItemCreateImpl.fromJson;

  @override
  String get name;
  @override
  String get description;
  @override
  String? get categoryId;
  @override
  String? get locationId;
  @override
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  PantryUnit get unit;
  @override
  int get lowStockThreshold;
  @override
  String get barcode;
  @override
  String get notes;
  @override
  String get icon;
  @override
  String get imageURL;
  @override
  FoodItemBatchCreate get firstBatch;

  /// Product facts (FB3), usually copied from a barcode lookup.
  @override
  String get brand;
  @override
  String get packageSize;
  @override
  List<String> get allergens;
  @override
  String get nutriScore;
  @override
  @JsonKey(includeIfNull: false)
  FoodNutriments? get nutrimentsPer100g;

  /// Create a copy of FoodItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodItemCreateImplCopyWith<_$FoodItemCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodItemUpdate _$FoodItemUpdateFromJson(Map<String, dynamic> json) {
  return _FoodItemUpdate.fromJson(json);
}

/// @nodoc
mixin _$FoodItemUpdate {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  PantryUnit get unit => throw _privateConstructorUsedError;
  int get lowStockThreshold => throw _privateConstructorUsedError;
  String get barcode => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;
  String get imageURL => throw _privateConstructorUsedError;

  /// Product facts (FB3). Unlike the fields above these are not replaced
  /// by the PUT: null is omitted and keeps the stored value; `""` / `[]`
  /// / an empty [FoodNutriments] clears it.
  @JsonKey(includeIfNull: false)
  String? get brand => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get packageSize => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  List<String>? get allergens => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get nutriScore => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  FoodNutriments? get nutrimentsPer100g => throw _privateConstructorUsedError;

  /// Serializes this FoodItemUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodItemUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodItemUpdateCopyWith<FoodItemUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodItemUpdateCopyWith<$Res> {
  factory $FoodItemUpdateCopyWith(
    FoodItemUpdate value,
    $Res Function(FoodItemUpdate) then,
  ) = _$FoodItemUpdateCopyWithImpl<$Res, FoodItemUpdate>;
  @useResult
  $Res call({
    String name,
    String description,
    String? categoryId,
    String? locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    PantryUnit unit,
    int lowStockThreshold,
    String barcode,
    String notes,
    String icon,
    String imageURL,
    @JsonKey(includeIfNull: false) String? brand,
    @JsonKey(includeIfNull: false) String? packageSize,
    @JsonKey(includeIfNull: false) List<String>? allergens,
    @JsonKey(includeIfNull: false) String? nutriScore,
    @JsonKey(includeIfNull: false) FoodNutriments? nutrimentsPer100g,
  });

  $FoodNutrimentsCopyWith<$Res>? get nutrimentsPer100g;
}

/// @nodoc
class _$FoodItemUpdateCopyWithImpl<$Res, $Val extends FoodItemUpdate>
    implements $FoodItemUpdateCopyWith<$Res> {
  _$FoodItemUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodItemUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? categoryId = freezed,
    Object? locationId = freezed,
    Object? unit = null,
    Object? lowStockThreshold = null,
    Object? barcode = null,
    Object? notes = null,
    Object? icon = null,
    Object? imageURL = null,
    Object? brand = freezed,
    Object? packageSize = freezed,
    Object? allergens = freezed,
    Object? nutriScore = freezed,
    Object? nutrimentsPer100g = freezed,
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
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            locationId: freezed == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as PantryUnit,
            lowStockThreshold: null == lowStockThreshold
                ? _value.lowStockThreshold
                : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                      as int,
            barcode: null == barcode
                ? _value.barcode
                : barcode // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String,
            imageURL: null == imageURL
                ? _value.imageURL
                : imageURL // ignore: cast_nullable_to_non_nullable
                      as String,
            brand: freezed == brand
                ? _value.brand
                : brand // ignore: cast_nullable_to_non_nullable
                      as String?,
            packageSize: freezed == packageSize
                ? _value.packageSize
                : packageSize // ignore: cast_nullable_to_non_nullable
                      as String?,
            allergens: freezed == allergens
                ? _value.allergens
                : allergens // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            nutriScore: freezed == nutriScore
                ? _value.nutriScore
                : nutriScore // ignore: cast_nullable_to_non_nullable
                      as String?,
            nutrimentsPer100g: freezed == nutrimentsPer100g
                ? _value.nutrimentsPer100g
                : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
                      as FoodNutriments?,
          )
          as $Val,
    );
  }

  /// Create a copy of FoodItemUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FoodNutrimentsCopyWith<$Res>? get nutrimentsPer100g {
    if (_value.nutrimentsPer100g == null) {
      return null;
    }

    return $FoodNutrimentsCopyWith<$Res>(_value.nutrimentsPer100g!, (value) {
      return _then(_value.copyWith(nutrimentsPer100g: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FoodItemUpdateImplCopyWith<$Res>
    implements $FoodItemUpdateCopyWith<$Res> {
  factory _$$FoodItemUpdateImplCopyWith(
    _$FoodItemUpdateImpl value,
    $Res Function(_$FoodItemUpdateImpl) then,
  ) = __$$FoodItemUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String description,
    String? categoryId,
    String? locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    PantryUnit unit,
    int lowStockThreshold,
    String barcode,
    String notes,
    String icon,
    String imageURL,
    @JsonKey(includeIfNull: false) String? brand,
    @JsonKey(includeIfNull: false) String? packageSize,
    @JsonKey(includeIfNull: false) List<String>? allergens,
    @JsonKey(includeIfNull: false) String? nutriScore,
    @JsonKey(includeIfNull: false) FoodNutriments? nutrimentsPer100g,
  });

  @override
  $FoodNutrimentsCopyWith<$Res>? get nutrimentsPer100g;
}

/// @nodoc
class __$$FoodItemUpdateImplCopyWithImpl<$Res>
    extends _$FoodItemUpdateCopyWithImpl<$Res, _$FoodItemUpdateImpl>
    implements _$$FoodItemUpdateImplCopyWith<$Res> {
  __$$FoodItemUpdateImplCopyWithImpl(
    _$FoodItemUpdateImpl _value,
    $Res Function(_$FoodItemUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodItemUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? categoryId = freezed,
    Object? locationId = freezed,
    Object? unit = null,
    Object? lowStockThreshold = null,
    Object? barcode = null,
    Object? notes = null,
    Object? icon = null,
    Object? imageURL = null,
    Object? brand = freezed,
    Object? packageSize = freezed,
    Object? allergens = freezed,
    Object? nutriScore = freezed,
    Object? nutrimentsPer100g = freezed,
  }) {
    return _then(
      _$FoodItemUpdateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        locationId: freezed == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as PantryUnit,
        lowStockThreshold: null == lowStockThreshold
            ? _value.lowStockThreshold
            : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                  as int,
        barcode: null == barcode
            ? _value.barcode
            : barcode // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String,
        imageURL: null == imageURL
            ? _value.imageURL
            : imageURL // ignore: cast_nullable_to_non_nullable
                  as String,
        brand: freezed == brand
            ? _value.brand
            : brand // ignore: cast_nullable_to_non_nullable
                  as String?,
        packageSize: freezed == packageSize
            ? _value.packageSize
            : packageSize // ignore: cast_nullable_to_non_nullable
                  as String?,
        allergens: freezed == allergens
            ? _value._allergens
            : allergens // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        nutriScore: freezed == nutriScore
            ? _value.nutriScore
            : nutriScore // ignore: cast_nullable_to_non_nullable
                  as String?,
        nutrimentsPer100g: freezed == nutrimentsPer100g
            ? _value.nutrimentsPer100g
            : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
                  as FoodNutriments?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$FoodItemUpdateImpl implements _FoodItemUpdate {
  const _$FoodItemUpdateImpl({
    required this.name,
    required this.description,
    this.categoryId,
    this.locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required this.unit,
    required this.lowStockThreshold,
    required this.barcode,
    required this.notes,
    required this.icon,
    required this.imageURL,
    @JsonKey(includeIfNull: false) this.brand,
    @JsonKey(includeIfNull: false) this.packageSize,
    @JsonKey(includeIfNull: false) final List<String>? allergens,
    @JsonKey(includeIfNull: false) this.nutriScore,
    @JsonKey(includeIfNull: false) this.nutrimentsPer100g,
  }) : _allergens = allergens;

  factory _$FoodItemUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodItemUpdateImplFromJson(json);

  @override
  final String name;
  @override
  final String description;
  @override
  final String? categoryId;
  @override
  final String? locationId;
  @override
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  final PantryUnit unit;
  @override
  final int lowStockThreshold;
  @override
  final String barcode;
  @override
  final String notes;
  @override
  final String icon;
  @override
  final String imageURL;

  /// Product facts (FB3). Unlike the fields above these are not replaced
  /// by the PUT: null is omitted and keeps the stored value; `""` / `[]`
  /// / an empty [FoodNutriments] clears it.
  @override
  @JsonKey(includeIfNull: false)
  final String? brand;
  @override
  @JsonKey(includeIfNull: false)
  final String? packageSize;
  final List<String>? _allergens;
  @override
  @JsonKey(includeIfNull: false)
  List<String>? get allergens {
    final value = _allergens;
    if (value == null) return null;
    if (_allergens is EqualUnmodifiableListView) return _allergens;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(includeIfNull: false)
  final String? nutriScore;
  @override
  @JsonKey(includeIfNull: false)
  final FoodNutriments? nutrimentsPer100g;

  @override
  String toString() {
    return 'FoodItemUpdate(name: $name, description: $description, categoryId: $categoryId, locationId: $locationId, unit: $unit, lowStockThreshold: $lowStockThreshold, barcode: $barcode, notes: $notes, icon: $icon, imageURL: $imageURL, brand: $brand, packageSize: $packageSize, allergens: $allergens, nutriScore: $nutriScore, nutrimentsPer100g: $nutrimentsPer100g)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodItemUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.lowStockThreshold, lowStockThreshold) ||
                other.lowStockThreshold == lowStockThreshold) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.imageURL, imageURL) ||
                other.imageURL == imageURL) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.packageSize, packageSize) ||
                other.packageSize == packageSize) &&
            const DeepCollectionEquality().equals(
              other._allergens,
              _allergens,
            ) &&
            (identical(other.nutriScore, nutriScore) ||
                other.nutriScore == nutriScore) &&
            (identical(other.nutrimentsPer100g, nutrimentsPer100g) ||
                other.nutrimentsPer100g == nutrimentsPer100g));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    description,
    categoryId,
    locationId,
    unit,
    lowStockThreshold,
    barcode,
    notes,
    icon,
    imageURL,
    brand,
    packageSize,
    const DeepCollectionEquality().hash(_allergens),
    nutriScore,
    nutrimentsPer100g,
  );

  /// Create a copy of FoodItemUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodItemUpdateImplCopyWith<_$FoodItemUpdateImpl> get copyWith =>
      __$$FoodItemUpdateImplCopyWithImpl<_$FoodItemUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodItemUpdateImplToJson(this);
  }
}

abstract class _FoodItemUpdate implements FoodItemUpdate {
  const factory _FoodItemUpdate({
    required final String name,
    required final String description,
    final String? categoryId,
    final String? locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required final PantryUnit unit,
    required final int lowStockThreshold,
    required final String barcode,
    required final String notes,
    required final String icon,
    required final String imageURL,
    @JsonKey(includeIfNull: false) final String? brand,
    @JsonKey(includeIfNull: false) final String? packageSize,
    @JsonKey(includeIfNull: false) final List<String>? allergens,
    @JsonKey(includeIfNull: false) final String? nutriScore,
    @JsonKey(includeIfNull: false) final FoodNutriments? nutrimentsPer100g,
  }) = _$FoodItemUpdateImpl;

  factory _FoodItemUpdate.fromJson(Map<String, dynamic> json) =
      _$FoodItemUpdateImpl.fromJson;

  @override
  String get name;
  @override
  String get description;
  @override
  String? get categoryId;
  @override
  String? get locationId;
  @override
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  PantryUnit get unit;
  @override
  int get lowStockThreshold;
  @override
  String get barcode;
  @override
  String get notes;
  @override
  String get icon;
  @override
  String get imageURL;

  /// Product facts (FB3). Unlike the fields above these are not replaced
  /// by the PUT: null is omitted and keeps the stored value; `""` / `[]`
  /// / an empty [FoodNutriments] clears it.
  @override
  @JsonKey(includeIfNull: false)
  String? get brand;
  @override
  @JsonKey(includeIfNull: false)
  String? get packageSize;
  @override
  @JsonKey(includeIfNull: false)
  List<String>? get allergens;
  @override
  @JsonKey(includeIfNull: false)
  String? get nutriScore;
  @override
  @JsonKey(includeIfNull: false)
  FoodNutriments? get nutrimentsPer100g;

  /// Create a copy of FoodItemUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodItemUpdateImplCopyWith<_$FoodItemUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodItemOut _$FoodItemOutFromJson(Map<String, dynamic> json) {
  return _FoodItemOut.fromJson(json);
}

/// @nodoc
mixin _$FoodItemOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity => throw _privateConstructorUsedError;
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  PantryUnit get unit => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get expiryDate => throw _privateConstructorUsedError;
  int get lowStockThreshold => throw _privateConstructorUsedError;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  num? get price => throw _privateConstructorUsedError;
  String get barcode => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;
  String get imageURL => throw _privateConstructorUsedError;
  String get brand => throw _privateConstructorUsedError;

  /// Package size text from the label, e.g. "400 g" — not stock quantity.
  String get packageSize => throw _privateConstructorUsedError;
  List<String> get allergens => throw _privateConstructorUsedError;

  /// `a`–`e`, or `""` when unknown.
  String get nutriScore => throw _privateConstructorUsedError;
  FoodNutriments get nutrimentsPer100g => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get consumedAt => throw _privateConstructorUsedError;
  List<int> get firedReminders => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  FoodCategoryOut? get category => throw _privateConstructorUsedError;
  FoodLocationSummary? get location => throw _privateConstructorUsedError;
  List<FoodWarningOut> get warnings => throw _privateConstructorUsedError;
  List<FoodItemBatchOut> get batches => throw _privateConstructorUsedError;

  /// Serializes this FoodItemOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodItemOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodItemOutCopyWith<FoodItemOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodItemOutCopyWith<$Res> {
  factory $FoodItemOutCopyWith(
    FoodItemOut value,
    $Res Function(FoodItemOut) then,
  ) = _$FoodItemOutCopyWithImpl<$Res, FoodItemOut>;
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    PantryUnit unit,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? expiryDate,
    int lowStockThreshold,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    String barcode,
    String notes,
    String icon,
    String imageURL,
    String brand,
    String packageSize,
    List<String> allergens,
    String nutriScore,
    FoodNutriments nutrimentsPer100g,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? consumedAt,
    List<int> firedReminders,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    FoodCategoryOut? category,
    FoodLocationSummary? location,
    List<FoodWarningOut> warnings,
    List<FoodItemBatchOut> batches,
  });

  $FoodNutrimentsCopyWith<$Res> get nutrimentsPer100g;
  $FoodCategoryOutCopyWith<$Res>? get category;
  $FoodLocationSummaryCopyWith<$Res>? get location;
}

/// @nodoc
class _$FoodItemOutCopyWithImpl<$Res, $Val extends FoodItemOut>
    implements $FoodItemOutCopyWith<$Res> {
  _$FoodItemOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodItemOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? quantity = null,
    Object? unit = null,
    Object? expiryDate = freezed,
    Object? lowStockThreshold = null,
    Object? price = freezed,
    Object? barcode = null,
    Object? notes = null,
    Object? icon = null,
    Object? imageURL = null,
    Object? brand = null,
    Object? packageSize = null,
    Object? allergens = null,
    Object? nutriScore = null,
    Object? nutrimentsPer100g = null,
    Object? consumedAt = freezed,
    Object? firedReminders = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? category = freezed,
    Object? location = freezed,
    Object? warnings = null,
    Object? batches = null,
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
                      as num,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as PantryUnit,
            expiryDate: freezed == expiryDate
                ? _value.expiryDate
                : expiryDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            lowStockThreshold: null == lowStockThreshold
                ? _value.lowStockThreshold
                : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                      as int,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as num?,
            barcode: null == barcode
                ? _value.barcode
                : barcode // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String,
            imageURL: null == imageURL
                ? _value.imageURL
                : imageURL // ignore: cast_nullable_to_non_nullable
                      as String,
            brand: null == brand
                ? _value.brand
                : brand // ignore: cast_nullable_to_non_nullable
                      as String,
            packageSize: null == packageSize
                ? _value.packageSize
                : packageSize // ignore: cast_nullable_to_non_nullable
                      as String,
            allergens: null == allergens
                ? _value.allergens
                : allergens // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            nutriScore: null == nutriScore
                ? _value.nutriScore
                : nutriScore // ignore: cast_nullable_to_non_nullable
                      as String,
            nutrimentsPer100g: null == nutrimentsPer100g
                ? _value.nutrimentsPer100g
                : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
                      as FoodNutriments,
            consumedAt: freezed == consumedAt
                ? _value.consumedAt
                : consumedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            firedReminders: null == firedReminders
                ? _value.firedReminders
                : firedReminders // ignore: cast_nullable_to_non_nullable
                      as List<int>,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as FoodCategoryOut?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as FoodLocationSummary?,
            warnings: null == warnings
                ? _value.warnings
                : warnings // ignore: cast_nullable_to_non_nullable
                      as List<FoodWarningOut>,
            batches: null == batches
                ? _value.batches
                : batches // ignore: cast_nullable_to_non_nullable
                      as List<FoodItemBatchOut>,
          )
          as $Val,
    );
  }

  /// Create a copy of FoodItemOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FoodNutrimentsCopyWith<$Res> get nutrimentsPer100g {
    return $FoodNutrimentsCopyWith<$Res>(_value.nutrimentsPer100g, (value) {
      return _then(_value.copyWith(nutrimentsPer100g: value) as $Val);
    });
  }

  /// Create a copy of FoodItemOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FoodCategoryOutCopyWith<$Res>? get category {
    if (_value.category == null) {
      return null;
    }

    return $FoodCategoryOutCopyWith<$Res>(_value.category!, (value) {
      return _then(_value.copyWith(category: value) as $Val);
    });
  }

  /// Create a copy of FoodItemOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FoodLocationSummaryCopyWith<$Res>? get location {
    if (_value.location == null) {
      return null;
    }

    return $FoodLocationSummaryCopyWith<$Res>(_value.location!, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FoodItemOutImplCopyWith<$Res>
    implements $FoodItemOutCopyWith<$Res> {
  factory _$$FoodItemOutImplCopyWith(
    _$FoodItemOutImpl value,
    $Res Function(_$FoodItemOutImpl) then,
  ) = __$$FoodItemOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    PantryUnit unit,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? expiryDate,
    int lowStockThreshold,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    String barcode,
    String notes,
    String icon,
    String imageURL,
    String brand,
    String packageSize,
    List<String> allergens,
    String nutriScore,
    FoodNutriments nutrimentsPer100g,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? consumedAt,
    List<int> firedReminders,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    FoodCategoryOut? category,
    FoodLocationSummary? location,
    List<FoodWarningOut> warnings,
    List<FoodItemBatchOut> batches,
  });

  @override
  $FoodNutrimentsCopyWith<$Res> get nutrimentsPer100g;
  @override
  $FoodCategoryOutCopyWith<$Res>? get category;
  @override
  $FoodLocationSummaryCopyWith<$Res>? get location;
}

/// @nodoc
class __$$FoodItemOutImplCopyWithImpl<$Res>
    extends _$FoodItemOutCopyWithImpl<$Res, _$FoodItemOutImpl>
    implements _$$FoodItemOutImplCopyWith<$Res> {
  __$$FoodItemOutImplCopyWithImpl(
    _$FoodItemOutImpl _value,
    $Res Function(_$FoodItemOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodItemOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? quantity = null,
    Object? unit = null,
    Object? expiryDate = freezed,
    Object? lowStockThreshold = null,
    Object? price = freezed,
    Object? barcode = null,
    Object? notes = null,
    Object? icon = null,
    Object? imageURL = null,
    Object? brand = null,
    Object? packageSize = null,
    Object? allergens = null,
    Object? nutriScore = null,
    Object? nutrimentsPer100g = null,
    Object? consumedAt = freezed,
    Object? firedReminders = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? category = freezed,
    Object? location = freezed,
    Object? warnings = null,
    Object? batches = null,
  }) {
    return _then(
      _$FoodItemOutImpl(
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
                  as num,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as PantryUnit,
        expiryDate: freezed == expiryDate
            ? _value.expiryDate
            : expiryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        lowStockThreshold: null == lowStockThreshold
            ? _value.lowStockThreshold
            : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                  as int,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as num?,
        barcode: null == barcode
            ? _value.barcode
            : barcode // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String,
        imageURL: null == imageURL
            ? _value.imageURL
            : imageURL // ignore: cast_nullable_to_non_nullable
                  as String,
        brand: null == brand
            ? _value.brand
            : brand // ignore: cast_nullable_to_non_nullable
                  as String,
        packageSize: null == packageSize
            ? _value.packageSize
            : packageSize // ignore: cast_nullable_to_non_nullable
                  as String,
        allergens: null == allergens
            ? _value._allergens
            : allergens // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        nutriScore: null == nutriScore
            ? _value.nutriScore
            : nutriScore // ignore: cast_nullable_to_non_nullable
                  as String,
        nutrimentsPer100g: null == nutrimentsPer100g
            ? _value.nutrimentsPer100g
            : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
                  as FoodNutriments,
        consumedAt: freezed == consumedAt
            ? _value.consumedAt
            : consumedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        firedReminders: null == firedReminders
            ? _value._firedReminders
            : firedReminders // ignore: cast_nullable_to_non_nullable
                  as List<int>,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as FoodCategoryOut?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as FoodLocationSummary?,
        warnings: null == warnings
            ? _value._warnings
            : warnings // ignore: cast_nullable_to_non_nullable
                  as List<FoodWarningOut>,
        batches: null == batches
            ? _value._batches
            : batches // ignore: cast_nullable_to_non_nullable
                  as List<FoodItemBatchOut>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodItemOutImpl implements _FoodItemOut {
  const _$FoodItemOutImpl({
    required this.id,
    required this.name,
    required this.description,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) this.quantity = 0,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required this.unit,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    this.expiryDate,
    required this.lowStockThreshold,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.price,
    required this.barcode,
    required this.notes,
    required this.icon,
    required this.imageURL,
    this.brand = '',
    this.packageSize = '',
    final List<String> allergens = const <String>[],
    this.nutriScore = '',
    this.nutrimentsPer100g = const FoodNutriments(),
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.consumedAt,
    final List<int> firedReminders = const <int>[],
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
    this.category,
    this.location,
    final List<FoodWarningOut> warnings = const <FoodWarningOut>[],
    final List<FoodItemBatchOut> batches = const <FoodItemBatchOut>[],
  }) : _allergens = allergens,
       _firedReminders = firedReminders,
       _warnings = warnings,
       _batches = batches;

  factory _$FoodItemOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodItemOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String description;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  final num quantity;
  @override
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  final PantryUnit unit;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? expiryDate;
  @override
  final int lowStockThreshold;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  final num? price;
  @override
  final String barcode;
  @override
  final String notes;
  @override
  final String icon;
  @override
  final String imageURL;
  @override
  @JsonKey()
  final String brand;

  /// Package size text from the label, e.g. "400 g" — not stock quantity.
  @override
  @JsonKey()
  final String packageSize;
  final List<String> _allergens;
  @override
  @JsonKey()
  List<String> get allergens {
    if (_allergens is EqualUnmodifiableListView) return _allergens;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allergens);
  }

  /// `a`–`e`, or `""` when unknown.
  @override
  @JsonKey()
  final String nutriScore;
  @override
  @JsonKey()
  final FoodNutriments nutrimentsPer100g;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? consumedAt;
  final List<int> _firedReminders;
  @override
  @JsonKey()
  List<int> get firedReminders {
    if (_firedReminders is EqualUnmodifiableListView) return _firedReminders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_firedReminders);
  }

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;
  @override
  final FoodCategoryOut? category;
  @override
  final FoodLocationSummary? location;
  final List<FoodWarningOut> _warnings;
  @override
  @JsonKey()
  List<FoodWarningOut> get warnings {
    if (_warnings is EqualUnmodifiableListView) return _warnings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_warnings);
  }

  final List<FoodItemBatchOut> _batches;
  @override
  @JsonKey()
  List<FoodItemBatchOut> get batches {
    if (_batches is EqualUnmodifiableListView) return _batches;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_batches);
  }

  @override
  String toString() {
    return 'FoodItemOut(id: $id, name: $name, description: $description, quantity: $quantity, unit: $unit, expiryDate: $expiryDate, lowStockThreshold: $lowStockThreshold, price: $price, barcode: $barcode, notes: $notes, icon: $icon, imageURL: $imageURL, brand: $brand, packageSize: $packageSize, allergens: $allergens, nutriScore: $nutriScore, nutrimentsPer100g: $nutrimentsPer100g, consumedAt: $consumedAt, firedReminders: $firedReminders, createdAt: $createdAt, updatedAt: $updatedAt, category: $category, location: $location, warnings: $warnings, batches: $batches)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodItemOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
            (identical(other.lowStockThreshold, lowStockThreshold) ||
                other.lowStockThreshold == lowStockThreshold) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.imageURL, imageURL) ||
                other.imageURL == imageURL) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.packageSize, packageSize) ||
                other.packageSize == packageSize) &&
            const DeepCollectionEquality().equals(
              other._allergens,
              _allergens,
            ) &&
            (identical(other.nutriScore, nutriScore) ||
                other.nutriScore == nutriScore) &&
            (identical(other.nutrimentsPer100g, nutrimentsPer100g) ||
                other.nutrimentsPer100g == nutrimentsPer100g) &&
            (identical(other.consumedAt, consumedAt) ||
                other.consumedAt == consumedAt) &&
            const DeepCollectionEquality().equals(
              other._firedReminders,
              _firedReminders,
            ) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality().equals(other._warnings, _warnings) &&
            const DeepCollectionEquality().equals(other._batches, _batches));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    name,
    description,
    quantity,
    unit,
    expiryDate,
    lowStockThreshold,
    price,
    barcode,
    notes,
    icon,
    imageURL,
    brand,
    packageSize,
    const DeepCollectionEquality().hash(_allergens),
    nutriScore,
    nutrimentsPer100g,
    consumedAt,
    const DeepCollectionEquality().hash(_firedReminders),
    createdAt,
    updatedAt,
    category,
    location,
    const DeepCollectionEquality().hash(_warnings),
    const DeepCollectionEquality().hash(_batches),
  ]);

  /// Create a copy of FoodItemOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodItemOutImplCopyWith<_$FoodItemOutImpl> get copyWith =>
      __$$FoodItemOutImplCopyWithImpl<_$FoodItemOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodItemOutImplToJson(this);
  }
}

abstract class _FoodItemOut implements FoodItemOut {
  const factory _FoodItemOut({
    required final String id,
    required final String name,
    required final String description,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) final num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required final PantryUnit unit,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? expiryDate,
    required final int lowStockThreshold,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) final num? price,
    required final String barcode,
    required final String notes,
    required final String icon,
    required final String imageURL,
    final String brand,
    final String packageSize,
    final List<String> allergens,
    final String nutriScore,
    final FoodNutriments nutrimentsPer100g,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? consumedAt,
    final List<int> firedReminders,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
    final FoodCategoryOut? category,
    final FoodLocationSummary? location,
    final List<FoodWarningOut> warnings,
    final List<FoodItemBatchOut> batches,
  }) = _$FoodItemOutImpl;

  factory _FoodItemOut.fromJson(Map<String, dynamic> json) =
      _$FoodItemOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity;
  @override
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  PantryUnit get unit;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get expiryDate;
  @override
  int get lowStockThreshold;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  num? get price;
  @override
  String get barcode;
  @override
  String get notes;
  @override
  String get icon;
  @override
  String get imageURL;
  @override
  String get brand;

  /// Package size text from the label, e.g. "400 g" — not stock quantity.
  @override
  String get packageSize;
  @override
  List<String> get allergens;

  /// `a`–`e`, or `""` when unknown.
  @override
  String get nutriScore;
  @override
  FoodNutriments get nutrimentsPer100g;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get consumedAt;
  @override
  List<int> get firedReminders;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;
  @override
  FoodCategoryOut? get category;
  @override
  FoodLocationSummary? get location;
  @override
  List<FoodWarningOut> get warnings;
  @override
  List<FoodItemBatchOut> get batches;

  /// Create a copy of FoodItemOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodItemOutImplCopyWith<_$FoodItemOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodItemQuery _$FoodItemQueryFromJson(Map<String, dynamic> json) {
  return _FoodItemQuery.fromJson(json);
}

/// @nodoc
mixin _$FoodItemQuery {
  String? get q => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  bool? get expired => throw _privateConstructorUsedError;
  bool? get expiringSoon => throw _privateConstructorUsedError;
  bool? get lowStock => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;
  int? get limit => throw _privateConstructorUsedError;
  int? get offset => throw _privateConstructorUsedError;
  String? get sort => throw _privateConstructorUsedError;
  String? get order => throw _privateConstructorUsedError;
  int? get expiresWithinDays => throw _privateConstructorUsedError;
  bool? get includeConsumed => throw _privateConstructorUsedError;

  /// Serializes this FoodItemQuery to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodItemQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodItemQueryCopyWith<FoodItemQuery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodItemQueryCopyWith<$Res> {
  factory $FoodItemQueryCopyWith(
    FoodItemQuery value,
    $Res Function(FoodItemQuery) then,
  ) = _$FoodItemQueryCopyWithImpl<$Res, FoodItemQuery>;
  @useResult
  $Res call({
    String? q,
    String? name,
    String? categoryId,
    bool? expired,
    bool? expiringSoon,
    bool? lowStock,
    String? locationId,
    int? limit,
    int? offset,
    String? sort,
    String? order,
    int? expiresWithinDays,
    bool? includeConsumed,
  });
}

/// @nodoc
class _$FoodItemQueryCopyWithImpl<$Res, $Val extends FoodItemQuery>
    implements $FoodItemQueryCopyWith<$Res> {
  _$FoodItemQueryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodItemQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? q = freezed,
    Object? name = freezed,
    Object? categoryId = freezed,
    Object? expired = freezed,
    Object? expiringSoon = freezed,
    Object? lowStock = freezed,
    Object? locationId = freezed,
    Object? limit = freezed,
    Object? offset = freezed,
    Object? sort = freezed,
    Object? order = freezed,
    Object? expiresWithinDays = freezed,
    Object? includeConsumed = freezed,
  }) {
    return _then(
      _value.copyWith(
            q: freezed == q
                ? _value.q
                : q // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            expired: freezed == expired
                ? _value.expired
                : expired // ignore: cast_nullable_to_non_nullable
                      as bool?,
            expiringSoon: freezed == expiringSoon
                ? _value.expiringSoon
                : expiringSoon // ignore: cast_nullable_to_non_nullable
                      as bool?,
            lowStock: freezed == lowStock
                ? _value.lowStock
                : lowStock // ignore: cast_nullable_to_non_nullable
                      as bool?,
            locationId: freezed == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            limit: freezed == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as int?,
            offset: freezed == offset
                ? _value.offset
                : offset // ignore: cast_nullable_to_non_nullable
                      as int?,
            sort: freezed == sort
                ? _value.sort
                : sort // ignore: cast_nullable_to_non_nullable
                      as String?,
            order: freezed == order
                ? _value.order
                : order // ignore: cast_nullable_to_non_nullable
                      as String?,
            expiresWithinDays: freezed == expiresWithinDays
                ? _value.expiresWithinDays
                : expiresWithinDays // ignore: cast_nullable_to_non_nullable
                      as int?,
            includeConsumed: freezed == includeConsumed
                ? _value.includeConsumed
                : includeConsumed // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FoodItemQueryImplCopyWith<$Res>
    implements $FoodItemQueryCopyWith<$Res> {
  factory _$$FoodItemQueryImplCopyWith(
    _$FoodItemQueryImpl value,
    $Res Function(_$FoodItemQueryImpl) then,
  ) = __$$FoodItemQueryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? q,
    String? name,
    String? categoryId,
    bool? expired,
    bool? expiringSoon,
    bool? lowStock,
    String? locationId,
    int? limit,
    int? offset,
    String? sort,
    String? order,
    int? expiresWithinDays,
    bool? includeConsumed,
  });
}

/// @nodoc
class __$$FoodItemQueryImplCopyWithImpl<$Res>
    extends _$FoodItemQueryCopyWithImpl<$Res, _$FoodItemQueryImpl>
    implements _$$FoodItemQueryImplCopyWith<$Res> {
  __$$FoodItemQueryImplCopyWithImpl(
    _$FoodItemQueryImpl _value,
    $Res Function(_$FoodItemQueryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodItemQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? q = freezed,
    Object? name = freezed,
    Object? categoryId = freezed,
    Object? expired = freezed,
    Object? expiringSoon = freezed,
    Object? lowStock = freezed,
    Object? locationId = freezed,
    Object? limit = freezed,
    Object? offset = freezed,
    Object? sort = freezed,
    Object? order = freezed,
    Object? expiresWithinDays = freezed,
    Object? includeConsumed = freezed,
  }) {
    return _then(
      _$FoodItemQueryImpl(
        q: freezed == q
            ? _value.q
            : q // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        expired: freezed == expired
            ? _value.expired
            : expired // ignore: cast_nullable_to_non_nullable
                  as bool?,
        expiringSoon: freezed == expiringSoon
            ? _value.expiringSoon
            : expiringSoon // ignore: cast_nullable_to_non_nullable
                  as bool?,
        lowStock: freezed == lowStock
            ? _value.lowStock
            : lowStock // ignore: cast_nullable_to_non_nullable
                  as bool?,
        locationId: freezed == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        limit: freezed == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as int?,
        offset: freezed == offset
            ? _value.offset
            : offset // ignore: cast_nullable_to_non_nullable
                  as int?,
        sort: freezed == sort
            ? _value.sort
            : sort // ignore: cast_nullable_to_non_nullable
                  as String?,
        order: freezed == order
            ? _value.order
            : order // ignore: cast_nullable_to_non_nullable
                  as String?,
        expiresWithinDays: freezed == expiresWithinDays
            ? _value.expiresWithinDays
            : expiresWithinDays // ignore: cast_nullable_to_non_nullable
                  as int?,
        includeConsumed: freezed == includeConsumed
            ? _value.includeConsumed
            : includeConsumed // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodItemQueryImpl extends _FoodItemQuery {
  const _$FoodItemQueryImpl({
    this.q,
    this.name,
    this.categoryId,
    this.expired,
    this.expiringSoon,
    this.lowStock,
    this.locationId,
    this.limit,
    this.offset,
    this.sort,
    this.order,
    this.expiresWithinDays,
    this.includeConsumed,
  }) : super._();

  factory _$FoodItemQueryImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodItemQueryImplFromJson(json);

  @override
  final String? q;
  @override
  final String? name;
  @override
  final String? categoryId;
  @override
  final bool? expired;
  @override
  final bool? expiringSoon;
  @override
  final bool? lowStock;
  @override
  final String? locationId;
  @override
  final int? limit;
  @override
  final int? offset;
  @override
  final String? sort;
  @override
  final String? order;
  @override
  final int? expiresWithinDays;
  @override
  final bool? includeConsumed;

  @override
  String toString() {
    return 'FoodItemQuery(q: $q, name: $name, categoryId: $categoryId, expired: $expired, expiringSoon: $expiringSoon, lowStock: $lowStock, locationId: $locationId, limit: $limit, offset: $offset, sort: $sort, order: $order, expiresWithinDays: $expiresWithinDays, includeConsumed: $includeConsumed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodItemQueryImpl &&
            (identical(other.q, q) || other.q == q) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.expired, expired) || other.expired == expired) &&
            (identical(other.expiringSoon, expiringSoon) ||
                other.expiringSoon == expiringSoon) &&
            (identical(other.lowStock, lowStock) ||
                other.lowStock == lowStock) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.offset, offset) || other.offset == offset) &&
            (identical(other.sort, sort) || other.sort == sort) &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.expiresWithinDays, expiresWithinDays) ||
                other.expiresWithinDays == expiresWithinDays) &&
            (identical(other.includeConsumed, includeConsumed) ||
                other.includeConsumed == includeConsumed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    q,
    name,
    categoryId,
    expired,
    expiringSoon,
    lowStock,
    locationId,
    limit,
    offset,
    sort,
    order,
    expiresWithinDays,
    includeConsumed,
  );

  /// Create a copy of FoodItemQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodItemQueryImplCopyWith<_$FoodItemQueryImpl> get copyWith =>
      __$$FoodItemQueryImplCopyWithImpl<_$FoodItemQueryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodItemQueryImplToJson(this);
  }
}

abstract class _FoodItemQuery extends FoodItemQuery {
  const factory _FoodItemQuery({
    final String? q,
    final String? name,
    final String? categoryId,
    final bool? expired,
    final bool? expiringSoon,
    final bool? lowStock,
    final String? locationId,
    final int? limit,
    final int? offset,
    final String? sort,
    final String? order,
    final int? expiresWithinDays,
    final bool? includeConsumed,
  }) = _$FoodItemQueryImpl;
  const _FoodItemQuery._() : super._();

  factory _FoodItemQuery.fromJson(Map<String, dynamic> json) =
      _$FoodItemQueryImpl.fromJson;

  @override
  String? get q;
  @override
  String? get name;
  @override
  String? get categoryId;
  @override
  bool? get expired;
  @override
  bool? get expiringSoon;
  @override
  bool? get lowStock;
  @override
  String? get locationId;
  @override
  int? get limit;
  @override
  int? get offset;
  @override
  String? get sort;
  @override
  String? get order;
  @override
  int? get expiresWithinDays;
  @override
  bool? get includeConsumed;

  /// Create a copy of FoodItemQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodItemQueryImplCopyWith<_$FoodItemQueryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodItemPaginatedResult _$FoodItemPaginatedResultFromJson(
  Map<String, dynamic> json,
) {
  return _FoodItemPaginatedResult.fromJson(json);
}

/// @nodoc
mixin _$FoodItemPaginatedResult {
  List<FoodItemOut> get items => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;

  /// Serializes this FoodItemPaginatedResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodItemPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodItemPaginatedResultCopyWith<FoodItemPaginatedResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodItemPaginatedResultCopyWith<$Res> {
  factory $FoodItemPaginatedResultCopyWith(
    FoodItemPaginatedResult value,
    $Res Function(FoodItemPaginatedResult) then,
  ) = _$FoodItemPaginatedResultCopyWithImpl<$Res, FoodItemPaginatedResult>;
  @useResult
  $Res call({List<FoodItemOut> items, int total});
}

/// @nodoc
class _$FoodItemPaginatedResultCopyWithImpl<
  $Res,
  $Val extends FoodItemPaginatedResult
>
    implements $FoodItemPaginatedResultCopyWith<$Res> {
  _$FoodItemPaginatedResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodItemPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? total = null}) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<FoodItemOut>,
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
abstract class _$$FoodItemPaginatedResultImplCopyWith<$Res>
    implements $FoodItemPaginatedResultCopyWith<$Res> {
  factory _$$FoodItemPaginatedResultImplCopyWith(
    _$FoodItemPaginatedResultImpl value,
    $Res Function(_$FoodItemPaginatedResultImpl) then,
  ) = __$$FoodItemPaginatedResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<FoodItemOut> items, int total});
}

/// @nodoc
class __$$FoodItemPaginatedResultImplCopyWithImpl<$Res>
    extends
        _$FoodItemPaginatedResultCopyWithImpl<
          $Res,
          _$FoodItemPaginatedResultImpl
        >
    implements _$$FoodItemPaginatedResultImplCopyWith<$Res> {
  __$$FoodItemPaginatedResultImplCopyWithImpl(
    _$FoodItemPaginatedResultImpl _value,
    $Res Function(_$FoodItemPaginatedResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodItemPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? total = null}) {
    return _then(
      _$FoodItemPaginatedResultImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<FoodItemOut>,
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
class _$FoodItemPaginatedResultImpl implements _FoodItemPaginatedResult {
  const _$FoodItemPaginatedResultImpl({
    required final List<FoodItemOut> items,
    required this.total,
  }) : _items = items;

  factory _$FoodItemPaginatedResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodItemPaginatedResultImplFromJson(json);

  final List<FoodItemOut> _items;
  @override
  List<FoodItemOut> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int total;

  @override
  String toString() {
    return 'FoodItemPaginatedResult(items: $items, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodItemPaginatedResultImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_items),
    total,
  );

  /// Create a copy of FoodItemPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodItemPaginatedResultImplCopyWith<_$FoodItemPaginatedResultImpl>
  get copyWith =>
      __$$FoodItemPaginatedResultImplCopyWithImpl<
        _$FoodItemPaginatedResultImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodItemPaginatedResultImplToJson(this);
  }
}

abstract class _FoodItemPaginatedResult implements FoodItemPaginatedResult {
  const factory _FoodItemPaginatedResult({
    required final List<FoodItemOut> items,
    required final int total,
  }) = _$FoodItemPaginatedResultImpl;

  factory _FoodItemPaginatedResult.fromJson(Map<String, dynamic> json) =
      _$FoodItemPaginatedResultImpl.fromJson;

  @override
  List<FoodItemOut> get items;
  @override
  int get total;

  /// Create a copy of FoodItemPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodItemPaginatedResultImplCopyWith<_$FoodItemPaginatedResultImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ConsumeRequest _$ConsumeRequestFromJson(Map<String, dynamic> json) {
  return _ConsumeRequest.fromJson(json);
}

/// @nodoc
mixin _$ConsumeRequest {
  @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
  num get quantity => throw _privateConstructorUsedError;

  /// Serializes this ConsumeRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ConsumeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ConsumeRequestCopyWith<ConsumeRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConsumeRequestCopyWith<$Res> {
  factory $ConsumeRequestCopyWith(
    ConsumeRequest value,
    $Res Function(ConsumeRequest) then,
  ) = _$ConsumeRequestCopyWithImpl<$Res, ConsumeRequest>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) num quantity,
  });
}

/// @nodoc
class _$ConsumeRequestCopyWithImpl<$Res, $Val extends ConsumeRequest>
    implements $ConsumeRequestCopyWith<$Res> {
  _$ConsumeRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConsumeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? quantity = null}) {
    return _then(
      _value.copyWith(
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as num,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ConsumeRequestImplCopyWith<$Res>
    implements $ConsumeRequestCopyWith<$Res> {
  factory _$$ConsumeRequestImplCopyWith(
    _$ConsumeRequestImpl value,
    $Res Function(_$ConsumeRequestImpl) then,
  ) = __$$ConsumeRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) num quantity,
  });
}

/// @nodoc
class __$$ConsumeRequestImplCopyWithImpl<$Res>
    extends _$ConsumeRequestCopyWithImpl<$Res, _$ConsumeRequestImpl>
    implements _$$ConsumeRequestImplCopyWith<$Res> {
  __$$ConsumeRequestImplCopyWithImpl(
    _$ConsumeRequestImpl _value,
    $Res Function(_$ConsumeRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConsumeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? quantity = null}) {
    return _then(
      _$ConsumeRequestImpl(
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as num,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ConsumeRequestImpl implements _ConsumeRequest {
  const _$ConsumeRequestImpl({
    @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
    required this.quantity,
  });

  factory _$ConsumeRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConsumeRequestImplFromJson(json);

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
  final num quantity;

  @override
  String toString() {
    return 'ConsumeRequest(quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConsumeRequestImpl &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, quantity);

  /// Create a copy of ConsumeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConsumeRequestImplCopyWith<_$ConsumeRequestImpl> get copyWith =>
      __$$ConsumeRequestImplCopyWithImpl<_$ConsumeRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ConsumeRequestImplToJson(this);
  }
}

abstract class _ConsumeRequest implements ConsumeRequest {
  const factory _ConsumeRequest({
    @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
    required final num quantity,
  }) = _$ConsumeRequestImpl;

  factory _ConsumeRequest.fromJson(Map<String, dynamic> json) =
      _$ConsumeRequestImpl.fromJson;

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
  num get quantity;

  /// Create a copy of ConsumeRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConsumeRequestImplCopyWith<_$ConsumeRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodWarningOut _$FoodWarningOutFromJson(Map<String, dynamic> json) {
  return _FoodWarningOut.fromJson(json);
}

/// @nodoc
mixin _$FoodWarningOut {
  String get id => throw _privateConstructorUsedError;
  String get warningId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get publishedDate => throw _privateConstructorUsedError;
  String get detailUrl => throw _privateConstructorUsedError;

  /// Serializes this FoodWarningOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodWarningOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodWarningOutCopyWith<FoodWarningOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodWarningOutCopyWith<$Res> {
  factory $FoodWarningOutCopyWith(
    FoodWarningOut value,
    $Res Function(FoodWarningOut) then,
  ) = _$FoodWarningOutCopyWithImpl<$Res, FoodWarningOut>;
  @useResult
  $Res call({
    String id,
    String warningId,
    String title,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? publishedDate,
    String detailUrl,
  });
}

/// @nodoc
class _$FoodWarningOutCopyWithImpl<$Res, $Val extends FoodWarningOut>
    implements $FoodWarningOutCopyWith<$Res> {
  _$FoodWarningOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodWarningOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? warningId = null,
    Object? title = null,
    Object? publishedDate = freezed,
    Object? detailUrl = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            warningId: null == warningId
                ? _value.warningId
                : warningId // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            publishedDate: freezed == publishedDate
                ? _value.publishedDate
                : publishedDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            detailUrl: null == detailUrl
                ? _value.detailUrl
                : detailUrl // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FoodWarningOutImplCopyWith<$Res>
    implements $FoodWarningOutCopyWith<$Res> {
  factory _$$FoodWarningOutImplCopyWith(
    _$FoodWarningOutImpl value,
    $Res Function(_$FoodWarningOutImpl) then,
  ) = __$$FoodWarningOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String warningId,
    String title,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? publishedDate,
    String detailUrl,
  });
}

/// @nodoc
class __$$FoodWarningOutImplCopyWithImpl<$Res>
    extends _$FoodWarningOutCopyWithImpl<$Res, _$FoodWarningOutImpl>
    implements _$$FoodWarningOutImplCopyWith<$Res> {
  __$$FoodWarningOutImplCopyWithImpl(
    _$FoodWarningOutImpl _value,
    $Res Function(_$FoodWarningOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodWarningOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? warningId = null,
    Object? title = null,
    Object? publishedDate = freezed,
    Object? detailUrl = null,
  }) {
    return _then(
      _$FoodWarningOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        warningId: null == warningId
            ? _value.warningId
            : warningId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        publishedDate: freezed == publishedDate
            ? _value.publishedDate
            : publishedDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        detailUrl: null == detailUrl
            ? _value.detailUrl
            : detailUrl // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodWarningOutImpl implements _FoodWarningOut {
  const _$FoodWarningOutImpl({
    required this.id,
    required this.warningId,
    required this.title,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    this.publishedDate,
    required this.detailUrl,
  });

  factory _$FoodWarningOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodWarningOutImplFromJson(json);

  @override
  final String id;
  @override
  final String warningId;
  @override
  final String title;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? publishedDate;
  @override
  final String detailUrl;

  @override
  String toString() {
    return 'FoodWarningOut(id: $id, warningId: $warningId, title: $title, publishedDate: $publishedDate, detailUrl: $detailUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodWarningOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.warningId, warningId) ||
                other.warningId == warningId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.publishedDate, publishedDate) ||
                other.publishedDate == publishedDate) &&
            (identical(other.detailUrl, detailUrl) ||
                other.detailUrl == detailUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, warningId, title, publishedDate, detailUrl);

  /// Create a copy of FoodWarningOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodWarningOutImplCopyWith<_$FoodWarningOutImpl> get copyWith =>
      __$$FoodWarningOutImplCopyWithImpl<_$FoodWarningOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodWarningOutImplToJson(this);
  }
}

abstract class _FoodWarningOut implements FoodWarningOut {
  const factory _FoodWarningOut({
    required final String id,
    required final String warningId,
    required final String title,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? publishedDate,
    required final String detailUrl,
  }) = _$FoodWarningOutImpl;

  factory _FoodWarningOut.fromJson(Map<String, dynamic> json) =
      _$FoodWarningOutImpl.fromJson;

  @override
  String get id;
  @override
  String get warningId;
  @override
  String get title;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get publishedDate;
  @override
  String get detailUrl;

  /// Create a copy of FoodWarningOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodWarningOutImplCopyWith<_$FoodWarningOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodStats _$FoodStatsFromJson(Map<String, dynamic> json) {
  return _FoodStats.fromJson(json);
}

/// @nodoc
mixin _$FoodStats {
  int get totalItems => throw _privateConstructorUsedError;
  int get expiringSoon => throw _privateConstructorUsedError;

  /// Sum of active batch prices in major currency units (wire: cents).
  @JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson)
  num get stockValue => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get healthScore => throw _privateConstructorUsedError;

  /// Serializes this FoodStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodStatsCopyWith<FoodStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodStatsCopyWith<$Res> {
  factory $FoodStatsCopyWith(FoodStats value, $Res Function(FoodStats) then) =
      _$FoodStatsCopyWithImpl<$Res, FoodStats>;
  @useResult
  $Res call({
    int totalItems,
    int expiringSoon,
    @JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson)
    num stockValue,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num healthScore,
  });
}

/// @nodoc
class _$FoodStatsCopyWithImpl<$Res, $Val extends FoodStats>
    implements $FoodStatsCopyWith<$Res> {
  _$FoodStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalItems = null,
    Object? expiringSoon = null,
    Object? stockValue = null,
    Object? healthScore = null,
  }) {
    return _then(
      _value.copyWith(
            totalItems: null == totalItems
                ? _value.totalItems
                : totalItems // ignore: cast_nullable_to_non_nullable
                      as int,
            expiringSoon: null == expiringSoon
                ? _value.expiringSoon
                : expiringSoon // ignore: cast_nullable_to_non_nullable
                      as int,
            stockValue: null == stockValue
                ? _value.stockValue
                : stockValue // ignore: cast_nullable_to_non_nullable
                      as num,
            healthScore: null == healthScore
                ? _value.healthScore
                : healthScore // ignore: cast_nullable_to_non_nullable
                      as num,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FoodStatsImplCopyWith<$Res>
    implements $FoodStatsCopyWith<$Res> {
  factory _$$FoodStatsImplCopyWith(
    _$FoodStatsImpl value,
    $Res Function(_$FoodStatsImpl) then,
  ) = __$$FoodStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int totalItems,
    int expiringSoon,
    @JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson)
    num stockValue,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num healthScore,
  });
}

/// @nodoc
class __$$FoodStatsImplCopyWithImpl<$Res>
    extends _$FoodStatsCopyWithImpl<$Res, _$FoodStatsImpl>
    implements _$$FoodStatsImplCopyWith<$Res> {
  __$$FoodStatsImplCopyWithImpl(
    _$FoodStatsImpl _value,
    $Res Function(_$FoodStatsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalItems = null,
    Object? expiringSoon = null,
    Object? stockValue = null,
    Object? healthScore = null,
  }) {
    return _then(
      _$FoodStatsImpl(
        totalItems: null == totalItems
            ? _value.totalItems
            : totalItems // ignore: cast_nullable_to_non_nullable
                  as int,
        expiringSoon: null == expiringSoon
            ? _value.expiringSoon
            : expiringSoon // ignore: cast_nullable_to_non_nullable
                  as int,
        stockValue: null == stockValue
            ? _value.stockValue
            : stockValue // ignore: cast_nullable_to_non_nullable
                  as num,
        healthScore: null == healthScore
            ? _value.healthScore
            : healthScore // ignore: cast_nullable_to_non_nullable
                  as num,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodStatsImpl implements _FoodStats {
  const _$FoodStatsImpl({
    required this.totalItems,
    required this.expiringSoon,
    @JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson)
    this.stockValue = 0,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) this.healthScore = 0,
  });

  factory _$FoodStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodStatsImplFromJson(json);

  @override
  final int totalItems;
  @override
  final int expiringSoon;

  /// Sum of active batch prices in major currency units (wire: cents).
  @override
  @JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson)
  final num stockValue;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  final num healthScore;

  @override
  String toString() {
    return 'FoodStats(totalItems: $totalItems, expiringSoon: $expiringSoon, stockValue: $stockValue, healthScore: $healthScore)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodStatsImpl &&
            (identical(other.totalItems, totalItems) ||
                other.totalItems == totalItems) &&
            (identical(other.expiringSoon, expiringSoon) ||
                other.expiringSoon == expiringSoon) &&
            (identical(other.stockValue, stockValue) ||
                other.stockValue == stockValue) &&
            (identical(other.healthScore, healthScore) ||
                other.healthScore == healthScore));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalItems,
    expiringSoon,
    stockValue,
    healthScore,
  );

  /// Create a copy of FoodStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodStatsImplCopyWith<_$FoodStatsImpl> get copyWith =>
      __$$FoodStatsImplCopyWithImpl<_$FoodStatsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodStatsImplToJson(this);
  }
}

abstract class _FoodStats implements FoodStats {
  const factory _FoodStats({
    required final int totalItems,
    required final int expiringSoon,
    @JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson)
    final num stockValue,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) final num healthScore,
  }) = _$FoodStatsImpl;

  factory _FoodStats.fromJson(Map<String, dynamic> json) =
      _$FoodStatsImpl.fromJson;

  @override
  int get totalItems;
  @override
  int get expiringSoon;

  /// Sum of active batch prices in major currency units (wire: cents).
  @override
  @JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson)
  num get stockValue;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get healthScore;

  /// Create a copy of FoodStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodStatsImplCopyWith<_$FoodStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodExpiryStats _$FoodExpiryStatsFromJson(Map<String, dynamic> json) {
  return _FoodExpiryStats.fromJson(json);
}

/// @nodoc
mixin _$FoodExpiryStats {
  int get expiredCount => throw _privateConstructorUsedError;
  int get expiringSoonCount => throw _privateConstructorUsedError;

  /// Serializes this FoodExpiryStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodExpiryStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodExpiryStatsCopyWith<FoodExpiryStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodExpiryStatsCopyWith<$Res> {
  factory $FoodExpiryStatsCopyWith(
    FoodExpiryStats value,
    $Res Function(FoodExpiryStats) then,
  ) = _$FoodExpiryStatsCopyWithImpl<$Res, FoodExpiryStats>;
  @useResult
  $Res call({int expiredCount, int expiringSoonCount});
}

/// @nodoc
class _$FoodExpiryStatsCopyWithImpl<$Res, $Val extends FoodExpiryStats>
    implements $FoodExpiryStatsCopyWith<$Res> {
  _$FoodExpiryStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodExpiryStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? expiredCount = null, Object? expiringSoonCount = null}) {
    return _then(
      _value.copyWith(
            expiredCount: null == expiredCount
                ? _value.expiredCount
                : expiredCount // ignore: cast_nullable_to_non_nullable
                      as int,
            expiringSoonCount: null == expiringSoonCount
                ? _value.expiringSoonCount
                : expiringSoonCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FoodExpiryStatsImplCopyWith<$Res>
    implements $FoodExpiryStatsCopyWith<$Res> {
  factory _$$FoodExpiryStatsImplCopyWith(
    _$FoodExpiryStatsImpl value,
    $Res Function(_$FoodExpiryStatsImpl) then,
  ) = __$$FoodExpiryStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int expiredCount, int expiringSoonCount});
}

/// @nodoc
class __$$FoodExpiryStatsImplCopyWithImpl<$Res>
    extends _$FoodExpiryStatsCopyWithImpl<$Res, _$FoodExpiryStatsImpl>
    implements _$$FoodExpiryStatsImplCopyWith<$Res> {
  __$$FoodExpiryStatsImplCopyWithImpl(
    _$FoodExpiryStatsImpl _value,
    $Res Function(_$FoodExpiryStatsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodExpiryStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? expiredCount = null, Object? expiringSoonCount = null}) {
    return _then(
      _$FoodExpiryStatsImpl(
        expiredCount: null == expiredCount
            ? _value.expiredCount
            : expiredCount // ignore: cast_nullable_to_non_nullable
                  as int,
        expiringSoonCount: null == expiringSoonCount
            ? _value.expiringSoonCount
            : expiringSoonCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodExpiryStatsImpl implements _FoodExpiryStats {
  const _$FoodExpiryStatsImpl({
    this.expiredCount = 0,
    this.expiringSoonCount = 0,
  });

  factory _$FoodExpiryStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodExpiryStatsImplFromJson(json);

  @override
  @JsonKey()
  final int expiredCount;
  @override
  @JsonKey()
  final int expiringSoonCount;

  @override
  String toString() {
    return 'FoodExpiryStats(expiredCount: $expiredCount, expiringSoonCount: $expiringSoonCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodExpiryStatsImpl &&
            (identical(other.expiredCount, expiredCount) ||
                other.expiredCount == expiredCount) &&
            (identical(other.expiringSoonCount, expiringSoonCount) ||
                other.expiringSoonCount == expiringSoonCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, expiredCount, expiringSoonCount);

  /// Create a copy of FoodExpiryStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodExpiryStatsImplCopyWith<_$FoodExpiryStatsImpl> get copyWith =>
      __$$FoodExpiryStatsImplCopyWithImpl<_$FoodExpiryStatsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodExpiryStatsImplToJson(this);
  }
}

abstract class _FoodExpiryStats implements FoodExpiryStats {
  const factory _FoodExpiryStats({
    final int expiredCount,
    final int expiringSoonCount,
  }) = _$FoodExpiryStatsImpl;

  factory _FoodExpiryStats.fromJson(Map<String, dynamic> json) =
      _$FoodExpiryStatsImpl.fromJson;

  @override
  int get expiredCount;
  @override
  int get expiringSoonCount;

  /// Create a copy of FoodExpiryStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodExpiryStatsImplCopyWith<_$FoodExpiryStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocationCount _$LocationCountFromJson(Map<String, dynamic> json) {
  return _LocationCount.fromJson(json);
}

/// @nodoc
mixin _$LocationCount {
  String get locationId => throw _privateConstructorUsedError;
  String get locationName => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;

  /// Serializes this LocationCount to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocationCount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationCountCopyWith<LocationCount> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationCountCopyWith<$Res> {
  factory $LocationCountCopyWith(
    LocationCount value,
    $Res Function(LocationCount) then,
  ) = _$LocationCountCopyWithImpl<$Res, LocationCount>;
  @useResult
  $Res call({String locationId, String locationName, int count});
}

/// @nodoc
class _$LocationCountCopyWithImpl<$Res, $Val extends LocationCount>
    implements $LocationCountCopyWith<$Res> {
  _$LocationCountCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationCount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locationId = null,
    Object? locationName = null,
    Object? count = null,
  }) {
    return _then(
      _value.copyWith(
            locationId: null == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String,
            locationName: null == locationName
                ? _value.locationName
                : locationName // ignore: cast_nullable_to_non_nullable
                      as String,
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LocationCountImplCopyWith<$Res>
    implements $LocationCountCopyWith<$Res> {
  factory _$$LocationCountImplCopyWith(
    _$LocationCountImpl value,
    $Res Function(_$LocationCountImpl) then,
  ) = __$$LocationCountImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String locationId, String locationName, int count});
}

/// @nodoc
class __$$LocationCountImplCopyWithImpl<$Res>
    extends _$LocationCountCopyWithImpl<$Res, _$LocationCountImpl>
    implements _$$LocationCountImplCopyWith<$Res> {
  __$$LocationCountImplCopyWithImpl(
    _$LocationCountImpl _value,
    $Res Function(_$LocationCountImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LocationCount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locationId = null,
    Object? locationName = null,
    Object? count = null,
  }) {
    return _then(
      _$LocationCountImpl(
        locationId: null == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String,
        locationName: null == locationName
            ? _value.locationName
            : locationName // ignore: cast_nullable_to_non_nullable
                  as String,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationCountImpl implements _LocationCount {
  const _$LocationCountImpl({
    required this.locationId,
    required this.locationName,
    required this.count,
  });

  factory _$LocationCountImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationCountImplFromJson(json);

  @override
  final String locationId;
  @override
  final String locationName;
  @override
  final int count;

  @override
  String toString() {
    return 'LocationCount(locationId: $locationId, locationName: $locationName, count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationCountImpl &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, locationId, locationName, count);

  /// Create a copy of LocationCount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationCountImplCopyWith<_$LocationCountImpl> get copyWith =>
      __$$LocationCountImplCopyWithImpl<_$LocationCountImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationCountImplToJson(this);
  }
}

abstract class _LocationCount implements LocationCount {
  const factory _LocationCount({
    required final String locationId,
    required final String locationName,
    required final int count,
  }) = _$LocationCountImpl;

  factory _LocationCount.fromJson(Map<String, dynamic> json) =
      _$LocationCountImpl.fromJson;

  @override
  String get locationId;
  @override
  String get locationName;
  @override
  int get count;

  /// Create a copy of LocationCount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationCountImplCopyWith<_$LocationCountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodLocationSummary _$FoodLocationSummaryFromJson(Map<String, dynamic> json) {
  return _FoodLocationSummary.fromJson(json);
}

/// @nodoc
mixin _$FoodLocationSummary {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this FoodLocationSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodLocationSummaryCopyWith<FoodLocationSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodLocationSummaryCopyWith<$Res> {
  factory $FoodLocationSummaryCopyWith(
    FoodLocationSummary value,
    $Res Function(FoodLocationSummary) then,
  ) = _$FoodLocationSummaryCopyWithImpl<$Res, FoodLocationSummary>;
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$FoodLocationSummaryCopyWithImpl<$Res, $Val extends FoodLocationSummary>
    implements $FoodLocationSummaryCopyWith<$Res> {
  _$FoodLocationSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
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
abstract class _$$FoodLocationSummaryImplCopyWith<$Res>
    implements $FoodLocationSummaryCopyWith<$Res> {
  factory _$$FoodLocationSummaryImplCopyWith(
    _$FoodLocationSummaryImpl value,
    $Res Function(_$FoodLocationSummaryImpl) then,
  ) = __$$FoodLocationSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$FoodLocationSummaryImplCopyWithImpl<$Res>
    extends _$FoodLocationSummaryCopyWithImpl<$Res, _$FoodLocationSummaryImpl>
    implements _$$FoodLocationSummaryImplCopyWith<$Res> {
  __$$FoodLocationSummaryImplCopyWithImpl(
    _$FoodLocationSummaryImpl _value,
    $Res Function(_$FoodLocationSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$FoodLocationSummaryImpl(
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
class _$FoodLocationSummaryImpl implements _FoodLocationSummary {
  const _$FoodLocationSummaryImpl({
    required this.id,
    required this.name,
    required this.description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$FoodLocationSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodLocationSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String description;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'FoodLocationSummary(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodLocationSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, description, createdAt, updatedAt);

  /// Create a copy of FoodLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodLocationSummaryImplCopyWith<_$FoodLocationSummaryImpl> get copyWith =>
      __$$FoodLocationSummaryImplCopyWithImpl<_$FoodLocationSummaryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodLocationSummaryImplToJson(this);
  }
}

abstract class _FoodLocationSummary implements FoodLocationSummary {
  const factory _FoodLocationSummary({
    required final String id,
    required final String name,
    required final String description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$FoodLocationSummaryImpl;

  factory _FoodLocationSummary.fromJson(Map<String, dynamic> json) =
      _$FoodLocationSummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of FoodLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodLocationSummaryImplCopyWith<_$FoodLocationSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodPriceHistoryOut _$FoodPriceHistoryOutFromJson(Map<String, dynamic> json) {
  return _FoodPriceHistoryOut.fromJson(json);
}

/// @nodoc
mixin _$FoodPriceHistoryOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  num? get price => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  num? get previousPrice => throw _privateConstructorUsedError;

  /// Serializes this FoodPriceHistoryOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodPriceHistoryOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodPriceHistoryOutCopyWith<FoodPriceHistoryOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodPriceHistoryOutCopyWith<$Res> {
  factory $FoodPriceHistoryOutCopyWith(
    FoodPriceHistoryOut value,
    $Res Function(FoodPriceHistoryOut) then,
  ) = _$FoodPriceHistoryOutCopyWithImpl<$Res, FoodPriceHistoryOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? previousPrice,
  });
}

/// @nodoc
class _$FoodPriceHistoryOutCopyWithImpl<$Res, $Val extends FoodPriceHistoryOut>
    implements $FoodPriceHistoryOutCopyWith<$Res> {
  _$FoodPriceHistoryOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodPriceHistoryOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = freezed,
    Object? price = freezed,
    Object? previousPrice = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as num?,
            previousPrice: freezed == previousPrice
                ? _value.previousPrice
                : previousPrice // ignore: cast_nullable_to_non_nullable
                      as num?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FoodPriceHistoryOutImplCopyWith<$Res>
    implements $FoodPriceHistoryOutCopyWith<$Res> {
  factory _$$FoodPriceHistoryOutImplCopyWith(
    _$FoodPriceHistoryOutImpl value,
    $Res Function(_$FoodPriceHistoryOutImpl) then,
  ) = __$$FoodPriceHistoryOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? previousPrice,
  });
}

/// @nodoc
class __$$FoodPriceHistoryOutImplCopyWithImpl<$Res>
    extends _$FoodPriceHistoryOutCopyWithImpl<$Res, _$FoodPriceHistoryOutImpl>
    implements _$$FoodPriceHistoryOutImplCopyWith<$Res> {
  __$$FoodPriceHistoryOutImplCopyWithImpl(
    _$FoodPriceHistoryOutImpl _value,
    $Res Function(_$FoodPriceHistoryOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodPriceHistoryOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = freezed,
    Object? price = freezed,
    Object? previousPrice = freezed,
  }) {
    return _then(
      _$FoodPriceHistoryOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as num?,
        previousPrice: freezed == previousPrice
            ? _value.previousPrice
            : previousPrice // ignore: cast_nullable_to_non_nullable
                  as num?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodPriceHistoryOutImpl implements _FoodPriceHistoryOut {
  const _$FoodPriceHistoryOutImpl({
    required this.id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.price,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.previousPrice,
  });

  factory _$FoodPriceHistoryOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodPriceHistoryOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  final num? price;
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  final num? previousPrice;

  @override
  String toString() {
    return 'FoodPriceHistoryOut(id: $id, createdAt: $createdAt, price: $price, previousPrice: $previousPrice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodPriceHistoryOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.previousPrice, previousPrice) ||
                other.previousPrice == previousPrice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, createdAt, price, previousPrice);

  /// Create a copy of FoodPriceHistoryOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodPriceHistoryOutImplCopyWith<_$FoodPriceHistoryOutImpl> get copyWith =>
      __$$FoodPriceHistoryOutImplCopyWithImpl<_$FoodPriceHistoryOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodPriceHistoryOutImplToJson(this);
  }
}

abstract class _FoodPriceHistoryOut implements FoodPriceHistoryOut {
  const factory _FoodPriceHistoryOut({
    required final String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) final num? price,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
    final num? previousPrice,
  }) = _$FoodPriceHistoryOutImpl;

  factory _FoodPriceHistoryOut.fromJson(Map<String, dynamic> json) =
      _$FoodPriceHistoryOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  num? get price;
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  num? get previousPrice;

  /// Create a copy of FoodPriceHistoryOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodPriceHistoryOutImplCopyWith<_$FoodPriceHistoryOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodAuditLogOut _$FoodAuditLogOutFromJson(Map<String, dynamic> json) {
  return _FoodAuditLogOut.fromJson(json);
}

/// @nodoc
mixin _$FoodAuditLogOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  String? get foodItemId => throw _privateConstructorUsedError;
  String get itemName => throw _privateConstructorUsedError;
  String get categoryName => throw _privateConstructorUsedError;
  String get locationName => throw _privateConstructorUsedError;
  String get action => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity => throw _privateConstructorUsedError;
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  PantryUnit get unit => throw _privateConstructorUsedError;

  /// Serializes this FoodAuditLogOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodAuditLogOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodAuditLogOutCopyWith<FoodAuditLogOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodAuditLogOutCopyWith<$Res> {
  factory $FoodAuditLogOutCopyWith(
    FoodAuditLogOut value,
    $Res Function(FoodAuditLogOut) then,
  ) = _$FoodAuditLogOutCopyWithImpl<$Res, FoodAuditLogOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    String? foodItemId,
    String itemName,
    String categoryName,
    String locationName,
    String action,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    PantryUnit unit,
  });
}

/// @nodoc
class _$FoodAuditLogOutCopyWithImpl<$Res, $Val extends FoodAuditLogOut>
    implements $FoodAuditLogOutCopyWith<$Res> {
  _$FoodAuditLogOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodAuditLogOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = freezed,
    Object? foodItemId = freezed,
    Object? itemName = null,
    Object? categoryName = null,
    Object? locationName = null,
    Object? action = null,
    Object? quantity = null,
    Object? unit = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            foodItemId: freezed == foodItemId
                ? _value.foodItemId
                : foodItemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            itemName: null == itemName
                ? _value.itemName
                : itemName // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryName: null == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String,
            locationName: null == locationName
                ? _value.locationName
                : locationName // ignore: cast_nullable_to_non_nullable
                      as String,
            action: null == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as num,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as PantryUnit,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FoodAuditLogOutImplCopyWith<$Res>
    implements $FoodAuditLogOutCopyWith<$Res> {
  factory _$$FoodAuditLogOutImplCopyWith(
    _$FoodAuditLogOutImpl value,
    $Res Function(_$FoodAuditLogOutImpl) then,
  ) = __$$FoodAuditLogOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    String? foodItemId,
    String itemName,
    String categoryName,
    String locationName,
    String action,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    PantryUnit unit,
  });
}

/// @nodoc
class __$$FoodAuditLogOutImplCopyWithImpl<$Res>
    extends _$FoodAuditLogOutCopyWithImpl<$Res, _$FoodAuditLogOutImpl>
    implements _$$FoodAuditLogOutImplCopyWith<$Res> {
  __$$FoodAuditLogOutImplCopyWithImpl(
    _$FoodAuditLogOutImpl _value,
    $Res Function(_$FoodAuditLogOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodAuditLogOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = freezed,
    Object? foodItemId = freezed,
    Object? itemName = null,
    Object? categoryName = null,
    Object? locationName = null,
    Object? action = null,
    Object? quantity = null,
    Object? unit = null,
  }) {
    return _then(
      _$FoodAuditLogOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        foodItemId: freezed == foodItemId
            ? _value.foodItemId
            : foodItemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        itemName: null == itemName
            ? _value.itemName
            : itemName // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryName: null == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String,
        locationName: null == locationName
            ? _value.locationName
            : locationName // ignore: cast_nullable_to_non_nullable
                  as String,
        action: null == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as num,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as PantryUnit,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodAuditLogOutImpl implements _FoodAuditLogOut {
  const _$FoodAuditLogOutImpl({
    required this.id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    this.foodItemId,
    required this.itemName,
    required this.categoryName,
    required this.locationName,
    required this.action,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) this.quantity = 0,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required this.unit,
  });

  factory _$FoodAuditLogOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodAuditLogOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  final String? foodItemId;
  @override
  final String itemName;
  @override
  final String categoryName;
  @override
  final String locationName;
  @override
  final String action;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  final num quantity;
  @override
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  final PantryUnit unit;

  @override
  String toString() {
    return 'FoodAuditLogOut(id: $id, createdAt: $createdAt, foodItemId: $foodItemId, itemName: $itemName, categoryName: $categoryName, locationName: $locationName, action: $action, quantity: $quantity, unit: $unit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodAuditLogOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.foodItemId, foodItemId) ||
                other.foodItemId == foodItemId) &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    createdAt,
    foodItemId,
    itemName,
    categoryName,
    locationName,
    action,
    quantity,
    unit,
  );

  /// Create a copy of FoodAuditLogOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodAuditLogOutImplCopyWith<_$FoodAuditLogOutImpl> get copyWith =>
      __$$FoodAuditLogOutImplCopyWithImpl<_$FoodAuditLogOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodAuditLogOutImplToJson(this);
  }
}

abstract class _FoodAuditLogOut implements FoodAuditLogOut {
  const factory _FoodAuditLogOut({
    required final String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    final String? foodItemId,
    required final String itemName,
    required final String categoryName,
    required final String locationName,
    required final String action,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) final num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required final PantryUnit unit,
  }) = _$FoodAuditLogOutImpl;

  factory _FoodAuditLogOut.fromJson(Map<String, dynamic> json) =
      _$FoodAuditLogOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  String? get foodItemId;
  @override
  String get itemName;
  @override
  String get categoryName;
  @override
  String get locationName;
  @override
  String get action;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity;
  @override
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  PantryUnit get unit;

  /// Create a copy of FoodAuditLogOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodAuditLogOutImplCopyWith<_$FoodAuditLogOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodAuditLogPaginatedResult _$FoodAuditLogPaginatedResultFromJson(
  Map<String, dynamic> json,
) {
  return _FoodAuditLogPaginatedResult.fromJson(json);
}

/// @nodoc
mixin _$FoodAuditLogPaginatedResult {
  List<FoodAuditLogOut> get entries => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;

  /// Serializes this FoodAuditLogPaginatedResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodAuditLogPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodAuditLogPaginatedResultCopyWith<FoodAuditLogPaginatedResult>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodAuditLogPaginatedResultCopyWith<$Res> {
  factory $FoodAuditLogPaginatedResultCopyWith(
    FoodAuditLogPaginatedResult value,
    $Res Function(FoodAuditLogPaginatedResult) then,
  ) =
      _$FoodAuditLogPaginatedResultCopyWithImpl<
        $Res,
        FoodAuditLogPaginatedResult
      >;
  @useResult
  $Res call({List<FoodAuditLogOut> entries, int total});
}

/// @nodoc
class _$FoodAuditLogPaginatedResultCopyWithImpl<
  $Res,
  $Val extends FoodAuditLogPaginatedResult
>
    implements $FoodAuditLogPaginatedResultCopyWith<$Res> {
  _$FoodAuditLogPaginatedResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodAuditLogPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? entries = null, Object? total = null}) {
    return _then(
      _value.copyWith(
            entries: null == entries
                ? _value.entries
                : entries // ignore: cast_nullable_to_non_nullable
                      as List<FoodAuditLogOut>,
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
abstract class _$$FoodAuditLogPaginatedResultImplCopyWith<$Res>
    implements $FoodAuditLogPaginatedResultCopyWith<$Res> {
  factory _$$FoodAuditLogPaginatedResultImplCopyWith(
    _$FoodAuditLogPaginatedResultImpl value,
    $Res Function(_$FoodAuditLogPaginatedResultImpl) then,
  ) = __$$FoodAuditLogPaginatedResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<FoodAuditLogOut> entries, int total});
}

/// @nodoc
class __$$FoodAuditLogPaginatedResultImplCopyWithImpl<$Res>
    extends
        _$FoodAuditLogPaginatedResultCopyWithImpl<
          $Res,
          _$FoodAuditLogPaginatedResultImpl
        >
    implements _$$FoodAuditLogPaginatedResultImplCopyWith<$Res> {
  __$$FoodAuditLogPaginatedResultImplCopyWithImpl(
    _$FoodAuditLogPaginatedResultImpl _value,
    $Res Function(_$FoodAuditLogPaginatedResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodAuditLogPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? entries = null, Object? total = null}) {
    return _then(
      _$FoodAuditLogPaginatedResultImpl(
        entries: null == entries
            ? _value._entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<FoodAuditLogOut>,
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
class _$FoodAuditLogPaginatedResultImpl
    implements _FoodAuditLogPaginatedResult {
  const _$FoodAuditLogPaginatedResultImpl({
    required final List<FoodAuditLogOut> entries,
    required this.total,
  }) : _entries = entries;

  factory _$FoodAuditLogPaginatedResultImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$FoodAuditLogPaginatedResultImplFromJson(json);

  final List<FoodAuditLogOut> _entries;
  @override
  List<FoodAuditLogOut> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  final int total;

  @override
  String toString() {
    return 'FoodAuditLogPaginatedResult(entries: $entries, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodAuditLogPaginatedResultImpl &&
            const DeepCollectionEquality().equals(other._entries, _entries) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_entries),
    total,
  );

  /// Create a copy of FoodAuditLogPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodAuditLogPaginatedResultImplCopyWith<_$FoodAuditLogPaginatedResultImpl>
  get copyWith =>
      __$$FoodAuditLogPaginatedResultImplCopyWithImpl<
        _$FoodAuditLogPaginatedResultImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodAuditLogPaginatedResultImplToJson(this);
  }
}

abstract class _FoodAuditLogPaginatedResult
    implements FoodAuditLogPaginatedResult {
  const factory _FoodAuditLogPaginatedResult({
    required final List<FoodAuditLogOut> entries,
    required final int total,
  }) = _$FoodAuditLogPaginatedResultImpl;

  factory _FoodAuditLogPaginatedResult.fromJson(Map<String, dynamic> json) =
      _$FoodAuditLogPaginatedResultImpl.fromJson;

  @override
  List<FoodAuditLogOut> get entries;
  @override
  int get total;

  /// Create a copy of FoodAuditLogPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodAuditLogPaginatedResultImplCopyWith<_$FoodAuditLogPaginatedResultImpl>
  get copyWith => throw _privateConstructorUsedError;
}

FoodAuditLogQuery _$FoodAuditLogQueryFromJson(Map<String, dynamic> json) {
  return _FoodAuditLogQuery.fromJson(json);
}

/// @nodoc
mixin _$FoodAuditLogQuery {
  String? get foodItemId => throw _privateConstructorUsedError;
  String? get action => throw _privateConstructorUsedError;
  String? get from => throw _privateConstructorUsedError;
  int? get limit => throw _privateConstructorUsedError;
  int? get offset => throw _privateConstructorUsedError;

  /// Serializes this FoodAuditLogQuery to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodAuditLogQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodAuditLogQueryCopyWith<FoodAuditLogQuery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodAuditLogQueryCopyWith<$Res> {
  factory $FoodAuditLogQueryCopyWith(
    FoodAuditLogQuery value,
    $Res Function(FoodAuditLogQuery) then,
  ) = _$FoodAuditLogQueryCopyWithImpl<$Res, FoodAuditLogQuery>;
  @useResult
  $Res call({
    String? foodItemId,
    String? action,
    String? from,
    int? limit,
    int? offset,
  });
}

/// @nodoc
class _$FoodAuditLogQueryCopyWithImpl<$Res, $Val extends FoodAuditLogQuery>
    implements $FoodAuditLogQueryCopyWith<$Res> {
  _$FoodAuditLogQueryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodAuditLogQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? foodItemId = freezed,
    Object? action = freezed,
    Object? from = freezed,
    Object? limit = freezed,
    Object? offset = freezed,
  }) {
    return _then(
      _value.copyWith(
            foodItemId: freezed == foodItemId
                ? _value.foodItemId
                : foodItemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            action: freezed == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as String?,
            from: freezed == from
                ? _value.from
                : from // ignore: cast_nullable_to_non_nullable
                      as String?,
            limit: freezed == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as int?,
            offset: freezed == offset
                ? _value.offset
                : offset // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FoodAuditLogQueryImplCopyWith<$Res>
    implements $FoodAuditLogQueryCopyWith<$Res> {
  factory _$$FoodAuditLogQueryImplCopyWith(
    _$FoodAuditLogQueryImpl value,
    $Res Function(_$FoodAuditLogQueryImpl) then,
  ) = __$$FoodAuditLogQueryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? foodItemId,
    String? action,
    String? from,
    int? limit,
    int? offset,
  });
}

/// @nodoc
class __$$FoodAuditLogQueryImplCopyWithImpl<$Res>
    extends _$FoodAuditLogQueryCopyWithImpl<$Res, _$FoodAuditLogQueryImpl>
    implements _$$FoodAuditLogQueryImplCopyWith<$Res> {
  __$$FoodAuditLogQueryImplCopyWithImpl(
    _$FoodAuditLogQueryImpl _value,
    $Res Function(_$FoodAuditLogQueryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodAuditLogQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? foodItemId = freezed,
    Object? action = freezed,
    Object? from = freezed,
    Object? limit = freezed,
    Object? offset = freezed,
  }) {
    return _then(
      _$FoodAuditLogQueryImpl(
        foodItemId: freezed == foodItemId
            ? _value.foodItemId
            : foodItemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        action: freezed == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String?,
        from: freezed == from
            ? _value.from
            : from // ignore: cast_nullable_to_non_nullable
                  as String?,
        limit: freezed == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as int?,
        offset: freezed == offset
            ? _value.offset
            : offset // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodAuditLogQueryImpl extends _FoodAuditLogQuery {
  const _$FoodAuditLogQueryImpl({
    this.foodItemId,
    this.action,
    this.from,
    this.limit,
    this.offset,
  }) : super._();

  factory _$FoodAuditLogQueryImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodAuditLogQueryImplFromJson(json);

  @override
  final String? foodItemId;
  @override
  final String? action;
  @override
  final String? from;
  @override
  final int? limit;
  @override
  final int? offset;

  @override
  String toString() {
    return 'FoodAuditLogQuery(foodItemId: $foodItemId, action: $action, from: $from, limit: $limit, offset: $offset)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodAuditLogQueryImpl &&
            (identical(other.foodItemId, foodItemId) ||
                other.foodItemId == foodItemId) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.offset, offset) || other.offset == offset));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, foodItemId, action, from, limit, offset);

  /// Create a copy of FoodAuditLogQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodAuditLogQueryImplCopyWith<_$FoodAuditLogQueryImpl> get copyWith =>
      __$$FoodAuditLogQueryImplCopyWithImpl<_$FoodAuditLogQueryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodAuditLogQueryImplToJson(this);
  }
}

abstract class _FoodAuditLogQuery extends FoodAuditLogQuery {
  const factory _FoodAuditLogQuery({
    final String? foodItemId,
    final String? action,
    final String? from,
    final int? limit,
    final int? offset,
  }) = _$FoodAuditLogQueryImpl;
  const _FoodAuditLogQuery._() : super._();

  factory _FoodAuditLogQuery.fromJson(Map<String, dynamic> json) =
      _$FoodAuditLogQueryImpl.fromJson;

  @override
  String? get foodItemId;
  @override
  String? get action;
  @override
  String? get from;
  @override
  int? get limit;
  @override
  int? get offset;

  /// Create a copy of FoodAuditLogQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodAuditLogQueryImplCopyWith<_$FoodAuditLogQueryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodBarcodeResult _$FoodBarcodeResultFromJson(Map<String, dynamic> json) {
  return _FoodBarcodeResult.fromJson(json);
}

/// @nodoc
mixin _$FoodBarcodeResult {
  String get barcode => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get brand => throw _privateConstructorUsedError;

  /// Package size text, e.g. "400 g" — not stock quantity.
  String get quantity => throw _privateConstructorUsedError;
  String get imageURL => throw _privateConstructorUsedError;
  String get categories => throw _privateConstructorUsedError;
  String get ingredients => throw _privateConstructorUsedError;
  List<String> get allergens => throw _privateConstructorUsedError;
  String get labels => throw _privateConstructorUsedError;

  /// `a`–`e`, or `""` when unknown.
  String get nutriScore => throw _privateConstructorUsedError;

  /// NOVA 1–4, 0 when unknown. Not stored on food items.
  int get novaGroup => throw _privateConstructorUsedError;
  String get servingSize => throw _privateConstructorUsedError;
  FoodNutriments get nutrimentsPer100g => throw _privateConstructorUsedError;

  /// Serializes this FoodBarcodeResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodBarcodeResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodBarcodeResultCopyWith<FoodBarcodeResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodBarcodeResultCopyWith<$Res> {
  factory $FoodBarcodeResultCopyWith(
    FoodBarcodeResult value,
    $Res Function(FoodBarcodeResult) then,
  ) = _$FoodBarcodeResultCopyWithImpl<$Res, FoodBarcodeResult>;
  @useResult
  $Res call({
    String barcode,
    String name,
    String description,
    String brand,
    String quantity,
    String imageURL,
    String categories,
    String ingredients,
    List<String> allergens,
    String labels,
    String nutriScore,
    int novaGroup,
    String servingSize,
    FoodNutriments nutrimentsPer100g,
  });

  $FoodNutrimentsCopyWith<$Res> get nutrimentsPer100g;
}

/// @nodoc
class _$FoodBarcodeResultCopyWithImpl<$Res, $Val extends FoodBarcodeResult>
    implements $FoodBarcodeResultCopyWith<$Res> {
  _$FoodBarcodeResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodBarcodeResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? barcode = null,
    Object? name = null,
    Object? description = null,
    Object? brand = null,
    Object? quantity = null,
    Object? imageURL = null,
    Object? categories = null,
    Object? ingredients = null,
    Object? allergens = null,
    Object? labels = null,
    Object? nutriScore = null,
    Object? novaGroup = null,
    Object? servingSize = null,
    Object? nutrimentsPer100g = null,
  }) {
    return _then(
      _value.copyWith(
            barcode: null == barcode
                ? _value.barcode
                : barcode // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            brand: null == brand
                ? _value.brand
                : brand // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as String,
            imageURL: null == imageURL
                ? _value.imageURL
                : imageURL // ignore: cast_nullable_to_non_nullable
                      as String,
            categories: null == categories
                ? _value.categories
                : categories // ignore: cast_nullable_to_non_nullable
                      as String,
            ingredients: null == ingredients
                ? _value.ingredients
                : ingredients // ignore: cast_nullable_to_non_nullable
                      as String,
            allergens: null == allergens
                ? _value.allergens
                : allergens // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            labels: null == labels
                ? _value.labels
                : labels // ignore: cast_nullable_to_non_nullable
                      as String,
            nutriScore: null == nutriScore
                ? _value.nutriScore
                : nutriScore // ignore: cast_nullable_to_non_nullable
                      as String,
            novaGroup: null == novaGroup
                ? _value.novaGroup
                : novaGroup // ignore: cast_nullable_to_non_nullable
                      as int,
            servingSize: null == servingSize
                ? _value.servingSize
                : servingSize // ignore: cast_nullable_to_non_nullable
                      as String,
            nutrimentsPer100g: null == nutrimentsPer100g
                ? _value.nutrimentsPer100g
                : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
                      as FoodNutriments,
          )
          as $Val,
    );
  }

  /// Create a copy of FoodBarcodeResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FoodNutrimentsCopyWith<$Res> get nutrimentsPer100g {
    return $FoodNutrimentsCopyWith<$Res>(_value.nutrimentsPer100g, (value) {
      return _then(_value.copyWith(nutrimentsPer100g: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FoodBarcodeResultImplCopyWith<$Res>
    implements $FoodBarcodeResultCopyWith<$Res> {
  factory _$$FoodBarcodeResultImplCopyWith(
    _$FoodBarcodeResultImpl value,
    $Res Function(_$FoodBarcodeResultImpl) then,
  ) = __$$FoodBarcodeResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String barcode,
    String name,
    String description,
    String brand,
    String quantity,
    String imageURL,
    String categories,
    String ingredients,
    List<String> allergens,
    String labels,
    String nutriScore,
    int novaGroup,
    String servingSize,
    FoodNutriments nutrimentsPer100g,
  });

  @override
  $FoodNutrimentsCopyWith<$Res> get nutrimentsPer100g;
}

/// @nodoc
class __$$FoodBarcodeResultImplCopyWithImpl<$Res>
    extends _$FoodBarcodeResultCopyWithImpl<$Res, _$FoodBarcodeResultImpl>
    implements _$$FoodBarcodeResultImplCopyWith<$Res> {
  __$$FoodBarcodeResultImplCopyWithImpl(
    _$FoodBarcodeResultImpl _value,
    $Res Function(_$FoodBarcodeResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodBarcodeResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? barcode = null,
    Object? name = null,
    Object? description = null,
    Object? brand = null,
    Object? quantity = null,
    Object? imageURL = null,
    Object? categories = null,
    Object? ingredients = null,
    Object? allergens = null,
    Object? labels = null,
    Object? nutriScore = null,
    Object? novaGroup = null,
    Object? servingSize = null,
    Object? nutrimentsPer100g = null,
  }) {
    return _then(
      _$FoodBarcodeResultImpl(
        barcode: null == barcode
            ? _value.barcode
            : barcode // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        brand: null == brand
            ? _value.brand
            : brand // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as String,
        imageURL: null == imageURL
            ? _value.imageURL
            : imageURL // ignore: cast_nullable_to_non_nullable
                  as String,
        categories: null == categories
            ? _value.categories
            : categories // ignore: cast_nullable_to_non_nullable
                  as String,
        ingredients: null == ingredients
            ? _value.ingredients
            : ingredients // ignore: cast_nullable_to_non_nullable
                  as String,
        allergens: null == allergens
            ? _value._allergens
            : allergens // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        labels: null == labels
            ? _value.labels
            : labels // ignore: cast_nullable_to_non_nullable
                  as String,
        nutriScore: null == nutriScore
            ? _value.nutriScore
            : nutriScore // ignore: cast_nullable_to_non_nullable
                  as String,
        novaGroup: null == novaGroup
            ? _value.novaGroup
            : novaGroup // ignore: cast_nullable_to_non_nullable
                  as int,
        servingSize: null == servingSize
            ? _value.servingSize
            : servingSize // ignore: cast_nullable_to_non_nullable
                  as String,
        nutrimentsPer100g: null == nutrimentsPer100g
            ? _value.nutrimentsPer100g
            : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
                  as FoodNutriments,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodBarcodeResultImpl implements _FoodBarcodeResult {
  const _$FoodBarcodeResultImpl({
    required this.barcode,
    required this.name,
    required this.description,
    required this.brand,
    required this.quantity,
    required this.imageURL,
    this.categories = '',
    this.ingredients = '',
    final List<String> allergens = const <String>[],
    this.labels = '',
    this.nutriScore = '',
    this.novaGroup = 0,
    this.servingSize = '',
    this.nutrimentsPer100g = const FoodNutriments(),
  }) : _allergens = allergens;

  factory _$FoodBarcodeResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodBarcodeResultImplFromJson(json);

  @override
  final String barcode;
  @override
  final String name;
  @override
  final String description;
  @override
  final String brand;

  /// Package size text, e.g. "400 g" — not stock quantity.
  @override
  final String quantity;
  @override
  final String imageURL;
  @override
  @JsonKey()
  final String categories;
  @override
  @JsonKey()
  final String ingredients;
  final List<String> _allergens;
  @override
  @JsonKey()
  List<String> get allergens {
    if (_allergens is EqualUnmodifiableListView) return _allergens;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allergens);
  }

  @override
  @JsonKey()
  final String labels;

  /// `a`–`e`, or `""` when unknown.
  @override
  @JsonKey()
  final String nutriScore;

  /// NOVA 1–4, 0 when unknown. Not stored on food items.
  @override
  @JsonKey()
  final int novaGroup;
  @override
  @JsonKey()
  final String servingSize;
  @override
  @JsonKey()
  final FoodNutriments nutrimentsPer100g;

  @override
  String toString() {
    return 'FoodBarcodeResult(barcode: $barcode, name: $name, description: $description, brand: $brand, quantity: $quantity, imageURL: $imageURL, categories: $categories, ingredients: $ingredients, allergens: $allergens, labels: $labels, nutriScore: $nutriScore, novaGroup: $novaGroup, servingSize: $servingSize, nutrimentsPer100g: $nutrimentsPer100g)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodBarcodeResultImpl &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.imageURL, imageURL) ||
                other.imageURL == imageURL) &&
            (identical(other.categories, categories) ||
                other.categories == categories) &&
            (identical(other.ingredients, ingredients) ||
                other.ingredients == ingredients) &&
            const DeepCollectionEquality().equals(
              other._allergens,
              _allergens,
            ) &&
            (identical(other.labels, labels) || other.labels == labels) &&
            (identical(other.nutriScore, nutriScore) ||
                other.nutriScore == nutriScore) &&
            (identical(other.novaGroup, novaGroup) ||
                other.novaGroup == novaGroup) &&
            (identical(other.servingSize, servingSize) ||
                other.servingSize == servingSize) &&
            (identical(other.nutrimentsPer100g, nutrimentsPer100g) ||
                other.nutrimentsPer100g == nutrimentsPer100g));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    barcode,
    name,
    description,
    brand,
    quantity,
    imageURL,
    categories,
    ingredients,
    const DeepCollectionEquality().hash(_allergens),
    labels,
    nutriScore,
    novaGroup,
    servingSize,
    nutrimentsPer100g,
  );

  /// Create a copy of FoodBarcodeResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodBarcodeResultImplCopyWith<_$FoodBarcodeResultImpl> get copyWith =>
      __$$FoodBarcodeResultImplCopyWithImpl<_$FoodBarcodeResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodBarcodeResultImplToJson(this);
  }
}

abstract class _FoodBarcodeResult implements FoodBarcodeResult {
  const factory _FoodBarcodeResult({
    required final String barcode,
    required final String name,
    required final String description,
    required final String brand,
    required final String quantity,
    required final String imageURL,
    final String categories,
    final String ingredients,
    final List<String> allergens,
    final String labels,
    final String nutriScore,
    final int novaGroup,
    final String servingSize,
    final FoodNutriments nutrimentsPer100g,
  }) = _$FoodBarcodeResultImpl;

  factory _FoodBarcodeResult.fromJson(Map<String, dynamic> json) =
      _$FoodBarcodeResultImpl.fromJson;

  @override
  String get barcode;
  @override
  String get name;
  @override
  String get description;
  @override
  String get brand;

  /// Package size text, e.g. "400 g" — not stock quantity.
  @override
  String get quantity;
  @override
  String get imageURL;
  @override
  String get categories;
  @override
  String get ingredients;
  @override
  List<String> get allergens;
  @override
  String get labels;

  /// `a`–`e`, or `""` when unknown.
  @override
  String get nutriScore;

  /// NOVA 1–4, 0 when unknown. Not stored on food items.
  @override
  int get novaGroup;
  @override
  String get servingSize;
  @override
  FoodNutriments get nutrimentsPer100g;

  /// Create a copy of FoodBarcodeResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodBarcodeResultImplCopyWith<_$FoodBarcodeResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FoodNutriments _$FoodNutrimentsFromJson(Map<String, dynamic> json) {
  return _FoodNutriments.fromJson(json);
}

/// @nodoc
mixin _$FoodNutriments {
  double? get energyKcal => throw _privateConstructorUsedError;
  double? get fat => throw _privateConstructorUsedError;
  double? get saturatedFat => throw _privateConstructorUsedError;
  double? get carbohydrates => throw _privateConstructorUsedError;
  double? get sugars => throw _privateConstructorUsedError;
  double? get fiber => throw _privateConstructorUsedError;
  double? get proteins => throw _privateConstructorUsedError;
  double? get salt => throw _privateConstructorUsedError;

  /// Serializes this FoodNutriments to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodNutriments
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodNutrimentsCopyWith<FoodNutriments> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodNutrimentsCopyWith<$Res> {
  factory $FoodNutrimentsCopyWith(
    FoodNutriments value,
    $Res Function(FoodNutriments) then,
  ) = _$FoodNutrimentsCopyWithImpl<$Res, FoodNutriments>;
  @useResult
  $Res call({
    double? energyKcal,
    double? fat,
    double? saturatedFat,
    double? carbohydrates,
    double? sugars,
    double? fiber,
    double? proteins,
    double? salt,
  });
}

/// @nodoc
class _$FoodNutrimentsCopyWithImpl<$Res, $Val extends FoodNutriments>
    implements $FoodNutrimentsCopyWith<$Res> {
  _$FoodNutrimentsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodNutriments
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? energyKcal = freezed,
    Object? fat = freezed,
    Object? saturatedFat = freezed,
    Object? carbohydrates = freezed,
    Object? sugars = freezed,
    Object? fiber = freezed,
    Object? proteins = freezed,
    Object? salt = freezed,
  }) {
    return _then(
      _value.copyWith(
            energyKcal: freezed == energyKcal
                ? _value.energyKcal
                : energyKcal // ignore: cast_nullable_to_non_nullable
                      as double?,
            fat: freezed == fat
                ? _value.fat
                : fat // ignore: cast_nullable_to_non_nullable
                      as double?,
            saturatedFat: freezed == saturatedFat
                ? _value.saturatedFat
                : saturatedFat // ignore: cast_nullable_to_non_nullable
                      as double?,
            carbohydrates: freezed == carbohydrates
                ? _value.carbohydrates
                : carbohydrates // ignore: cast_nullable_to_non_nullable
                      as double?,
            sugars: freezed == sugars
                ? _value.sugars
                : sugars // ignore: cast_nullable_to_non_nullable
                      as double?,
            fiber: freezed == fiber
                ? _value.fiber
                : fiber // ignore: cast_nullable_to_non_nullable
                      as double?,
            proteins: freezed == proteins
                ? _value.proteins
                : proteins // ignore: cast_nullable_to_non_nullable
                      as double?,
            salt: freezed == salt
                ? _value.salt
                : salt // ignore: cast_nullable_to_non_nullable
                      as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FoodNutrimentsImplCopyWith<$Res>
    implements $FoodNutrimentsCopyWith<$Res> {
  factory _$$FoodNutrimentsImplCopyWith(
    _$FoodNutrimentsImpl value,
    $Res Function(_$FoodNutrimentsImpl) then,
  ) = __$$FoodNutrimentsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double? energyKcal,
    double? fat,
    double? saturatedFat,
    double? carbohydrates,
    double? sugars,
    double? fiber,
    double? proteins,
    double? salt,
  });
}

/// @nodoc
class __$$FoodNutrimentsImplCopyWithImpl<$Res>
    extends _$FoodNutrimentsCopyWithImpl<$Res, _$FoodNutrimentsImpl>
    implements _$$FoodNutrimentsImplCopyWith<$Res> {
  __$$FoodNutrimentsImplCopyWithImpl(
    _$FoodNutrimentsImpl _value,
    $Res Function(_$FoodNutrimentsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodNutriments
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? energyKcal = freezed,
    Object? fat = freezed,
    Object? saturatedFat = freezed,
    Object? carbohydrates = freezed,
    Object? sugars = freezed,
    Object? fiber = freezed,
    Object? proteins = freezed,
    Object? salt = freezed,
  }) {
    return _then(
      _$FoodNutrimentsImpl(
        energyKcal: freezed == energyKcal
            ? _value.energyKcal
            : energyKcal // ignore: cast_nullable_to_non_nullable
                  as double?,
        fat: freezed == fat
            ? _value.fat
            : fat // ignore: cast_nullable_to_non_nullable
                  as double?,
        saturatedFat: freezed == saturatedFat
            ? _value.saturatedFat
            : saturatedFat // ignore: cast_nullable_to_non_nullable
                  as double?,
        carbohydrates: freezed == carbohydrates
            ? _value.carbohydrates
            : carbohydrates // ignore: cast_nullable_to_non_nullable
                  as double?,
        sugars: freezed == sugars
            ? _value.sugars
            : sugars // ignore: cast_nullable_to_non_nullable
                  as double?,
        fiber: freezed == fiber
            ? _value.fiber
            : fiber // ignore: cast_nullable_to_non_nullable
                  as double?,
        proteins: freezed == proteins
            ? _value.proteins
            : proteins // ignore: cast_nullable_to_non_nullable
                  as double?,
        salt: freezed == salt
            ? _value.salt
            : salt // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodNutrimentsImpl extends _FoodNutriments {
  const _$FoodNutrimentsImpl({
    this.energyKcal,
    this.fat,
    this.saturatedFat,
    this.carbohydrates,
    this.sugars,
    this.fiber,
    this.proteins,
    this.salt,
  }) : super._();

  factory _$FoodNutrimentsImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodNutrimentsImplFromJson(json);

  @override
  final double? energyKcal;
  @override
  final double? fat;
  @override
  final double? saturatedFat;
  @override
  final double? carbohydrates;
  @override
  final double? sugars;
  @override
  final double? fiber;
  @override
  final double? proteins;
  @override
  final double? salt;

  @override
  String toString() {
    return 'FoodNutriments(energyKcal: $energyKcal, fat: $fat, saturatedFat: $saturatedFat, carbohydrates: $carbohydrates, sugars: $sugars, fiber: $fiber, proteins: $proteins, salt: $salt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodNutrimentsImpl &&
            (identical(other.energyKcal, energyKcal) ||
                other.energyKcal == energyKcal) &&
            (identical(other.fat, fat) || other.fat == fat) &&
            (identical(other.saturatedFat, saturatedFat) ||
                other.saturatedFat == saturatedFat) &&
            (identical(other.carbohydrates, carbohydrates) ||
                other.carbohydrates == carbohydrates) &&
            (identical(other.sugars, sugars) || other.sugars == sugars) &&
            (identical(other.fiber, fiber) || other.fiber == fiber) &&
            (identical(other.proteins, proteins) ||
                other.proteins == proteins) &&
            (identical(other.salt, salt) || other.salt == salt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    energyKcal,
    fat,
    saturatedFat,
    carbohydrates,
    sugars,
    fiber,
    proteins,
    salt,
  );

  /// Create a copy of FoodNutriments
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodNutrimentsImplCopyWith<_$FoodNutrimentsImpl> get copyWith =>
      __$$FoodNutrimentsImplCopyWithImpl<_$FoodNutrimentsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodNutrimentsImplToJson(this);
  }
}

abstract class _FoodNutriments extends FoodNutriments {
  const factory _FoodNutriments({
    final double? energyKcal,
    final double? fat,
    final double? saturatedFat,
    final double? carbohydrates,
    final double? sugars,
    final double? fiber,
    final double? proteins,
    final double? salt,
  }) = _$FoodNutrimentsImpl;
  const _FoodNutriments._() : super._();

  factory _FoodNutriments.fromJson(Map<String, dynamic> json) =
      _$FoodNutrimentsImpl.fromJson;

  @override
  double? get energyKcal;
  @override
  double? get fat;
  @override
  double? get saturatedFat;
  @override
  double? get carbohydrates;
  @override
  double? get sugars;
  @override
  double? get fiber;
  @override
  double? get proteins;
  @override
  double? get salt;

  /// Create a copy of FoodNutriments
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodNutrimentsImplCopyWith<_$FoodNutrimentsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
