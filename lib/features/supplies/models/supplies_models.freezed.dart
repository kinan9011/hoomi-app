// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'supplies_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SupplyCategoryCreate _$SupplyCategoryCreateFromJson(Map<String, dynamic> json) {
  return _SupplyCategoryCreate.fromJson(json);
}

/// @nodoc
mixin _$SupplyCategoryCreate {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;

  /// Serializes this SupplyCategoryCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplyCategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyCategoryCreateCopyWith<SupplyCategoryCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyCategoryCreateCopyWith<$Res> {
  factory $SupplyCategoryCreateCopyWith(
    SupplyCategoryCreate value,
    $Res Function(SupplyCategoryCreate) then,
  ) = _$SupplyCategoryCreateCopyWithImpl<$Res, SupplyCategoryCreate>;
  @useResult
  $Res call({String name, String description});
}

/// @nodoc
class _$SupplyCategoryCreateCopyWithImpl<
  $Res,
  $Val extends SupplyCategoryCreate
>
    implements $SupplyCategoryCreateCopyWith<$Res> {
  _$SupplyCategoryCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplyCategoryCreate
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
abstract class _$$SupplyCategoryCreateImplCopyWith<$Res>
    implements $SupplyCategoryCreateCopyWith<$Res> {
  factory _$$SupplyCategoryCreateImplCopyWith(
    _$SupplyCategoryCreateImpl value,
    $Res Function(_$SupplyCategoryCreateImpl) then,
  ) = __$$SupplyCategoryCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String description});
}

/// @nodoc
class __$$SupplyCategoryCreateImplCopyWithImpl<$Res>
    extends _$SupplyCategoryCreateCopyWithImpl<$Res, _$SupplyCategoryCreateImpl>
    implements _$$SupplyCategoryCreateImplCopyWith<$Res> {
  __$$SupplyCategoryCreateImplCopyWithImpl(
    _$SupplyCategoryCreateImpl _value,
    $Res Function(_$SupplyCategoryCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplyCategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? description = null}) {
    return _then(
      _$SupplyCategoryCreateImpl(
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
class _$SupplyCategoryCreateImpl implements _SupplyCategoryCreate {
  const _$SupplyCategoryCreateImpl({
    required this.name,
    required this.description,
  });

  factory _$SupplyCategoryCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyCategoryCreateImplFromJson(json);

  @override
  final String name;
  @override
  final String description;

  @override
  String toString() {
    return 'SupplyCategoryCreate(name: $name, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyCategoryCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, description);

  /// Create a copy of SupplyCategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyCategoryCreateImplCopyWith<_$SupplyCategoryCreateImpl>
  get copyWith =>
      __$$SupplyCategoryCreateImplCopyWithImpl<_$SupplyCategoryCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyCategoryCreateImplToJson(this);
  }
}

abstract class _SupplyCategoryCreate implements SupplyCategoryCreate {
  const factory _SupplyCategoryCreate({
    required final String name,
    required final String description,
  }) = _$SupplyCategoryCreateImpl;

  factory _SupplyCategoryCreate.fromJson(Map<String, dynamic> json) =
      _$SupplyCategoryCreateImpl.fromJson;

  @override
  String get name;
  @override
  String get description;

  /// Create a copy of SupplyCategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyCategoryCreateImplCopyWith<_$SupplyCategoryCreateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SupplyCategoryUpdate _$SupplyCategoryUpdateFromJson(Map<String, dynamic> json) {
  return _SupplyCategoryUpdate.fromJson(json);
}

/// @nodoc
mixin _$SupplyCategoryUpdate {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;

  /// Serializes this SupplyCategoryUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplyCategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyCategoryUpdateCopyWith<SupplyCategoryUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyCategoryUpdateCopyWith<$Res> {
  factory $SupplyCategoryUpdateCopyWith(
    SupplyCategoryUpdate value,
    $Res Function(SupplyCategoryUpdate) then,
  ) = _$SupplyCategoryUpdateCopyWithImpl<$Res, SupplyCategoryUpdate>;
  @useResult
  $Res call({String name, String description});
}

/// @nodoc
class _$SupplyCategoryUpdateCopyWithImpl<
  $Res,
  $Val extends SupplyCategoryUpdate
>
    implements $SupplyCategoryUpdateCopyWith<$Res> {
  _$SupplyCategoryUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplyCategoryUpdate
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
abstract class _$$SupplyCategoryUpdateImplCopyWith<$Res>
    implements $SupplyCategoryUpdateCopyWith<$Res> {
  factory _$$SupplyCategoryUpdateImplCopyWith(
    _$SupplyCategoryUpdateImpl value,
    $Res Function(_$SupplyCategoryUpdateImpl) then,
  ) = __$$SupplyCategoryUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String description});
}

/// @nodoc
class __$$SupplyCategoryUpdateImplCopyWithImpl<$Res>
    extends _$SupplyCategoryUpdateCopyWithImpl<$Res, _$SupplyCategoryUpdateImpl>
    implements _$$SupplyCategoryUpdateImplCopyWith<$Res> {
  __$$SupplyCategoryUpdateImplCopyWithImpl(
    _$SupplyCategoryUpdateImpl _value,
    $Res Function(_$SupplyCategoryUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplyCategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? description = null}) {
    return _then(
      _$SupplyCategoryUpdateImpl(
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
class _$SupplyCategoryUpdateImpl implements _SupplyCategoryUpdate {
  const _$SupplyCategoryUpdateImpl({
    required this.name,
    required this.description,
  });

  factory _$SupplyCategoryUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyCategoryUpdateImplFromJson(json);

  @override
  final String name;
  @override
  final String description;

  @override
  String toString() {
    return 'SupplyCategoryUpdate(name: $name, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyCategoryUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, description);

  /// Create a copy of SupplyCategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyCategoryUpdateImplCopyWith<_$SupplyCategoryUpdateImpl>
  get copyWith =>
      __$$SupplyCategoryUpdateImplCopyWithImpl<_$SupplyCategoryUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyCategoryUpdateImplToJson(this);
  }
}

abstract class _SupplyCategoryUpdate implements SupplyCategoryUpdate {
  const factory _SupplyCategoryUpdate({
    required final String name,
    required final String description,
  }) = _$SupplyCategoryUpdateImpl;

  factory _SupplyCategoryUpdate.fromJson(Map<String, dynamic> json) =
      _$SupplyCategoryUpdateImpl.fromJson;

  @override
  String get name;
  @override
  String get description;

  /// Create a copy of SupplyCategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyCategoryUpdateImplCopyWith<_$SupplyCategoryUpdateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SupplyCategoryOut _$SupplyCategoryOutFromJson(Map<String, dynamic> json) {
  return _SupplyCategoryOut.fromJson(json);
}

/// @nodoc
mixin _$SupplyCategoryOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  int get itemCount => throw _privateConstructorUsedError;

  /// Serializes this SupplyCategoryOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplyCategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyCategoryOutCopyWith<SupplyCategoryOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyCategoryOutCopyWith<$Res> {
  factory $SupplyCategoryOutCopyWith(
    SupplyCategoryOut value,
    $Res Function(SupplyCategoryOut) then,
  ) = _$SupplyCategoryOutCopyWithImpl<$Res, SupplyCategoryOut>;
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
class _$SupplyCategoryOutCopyWithImpl<$Res, $Val extends SupplyCategoryOut>
    implements $SupplyCategoryOutCopyWith<$Res> {
  _$SupplyCategoryOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplyCategoryOut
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
abstract class _$$SupplyCategoryOutImplCopyWith<$Res>
    implements $SupplyCategoryOutCopyWith<$Res> {
  factory _$$SupplyCategoryOutImplCopyWith(
    _$SupplyCategoryOutImpl value,
    $Res Function(_$SupplyCategoryOutImpl) then,
  ) = __$$SupplyCategoryOutImplCopyWithImpl<$Res>;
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
class __$$SupplyCategoryOutImplCopyWithImpl<$Res>
    extends _$SupplyCategoryOutCopyWithImpl<$Res, _$SupplyCategoryOutImpl>
    implements _$$SupplyCategoryOutImplCopyWith<$Res> {
  __$$SupplyCategoryOutImplCopyWithImpl(
    _$SupplyCategoryOutImpl _value,
    $Res Function(_$SupplyCategoryOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplyCategoryOut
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
      _$SupplyCategoryOutImpl(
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
class _$SupplyCategoryOutImpl implements _SupplyCategoryOut {
  const _$SupplyCategoryOutImpl({
    required this.id,
    required this.name,
    required this.description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
    required this.itemCount,
  });

  factory _$SupplyCategoryOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyCategoryOutImplFromJson(json);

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
    return 'SupplyCategoryOut(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, itemCount: $itemCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyCategoryOutImpl &&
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

  /// Create a copy of SupplyCategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyCategoryOutImplCopyWith<_$SupplyCategoryOutImpl> get copyWith =>
      __$$SupplyCategoryOutImplCopyWithImpl<_$SupplyCategoryOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyCategoryOutImplToJson(this);
  }
}

abstract class _SupplyCategoryOut implements SupplyCategoryOut {
  const factory _SupplyCategoryOut({
    required final String id,
    required final String name,
    required final String description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
    required final int itemCount,
  }) = _$SupplyCategoryOutImpl;

  factory _SupplyCategoryOut.fromJson(Map<String, dynamic> json) =
      _$SupplyCategoryOutImpl.fromJson;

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

  /// Create a copy of SupplyCategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyCategoryOutImplCopyWith<_$SupplyCategoryOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SupplyItemBatchCreate _$SupplyItemBatchCreateFromJson(
  Map<String, dynamic> json,
) {
  return _SupplyItemBatchCreate.fromJson(json);
}

/// @nodoc
mixin _$SupplyItemBatchCreate {
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  num get quantity => throw _privateConstructorUsedError;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  num? get price => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get expiryDate => throw _privateConstructorUsedError;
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

  /// Serializes this SupplyItemBatchCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplyItemBatchCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyItemBatchCreateCopyWith<SupplyItemBatchCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyItemBatchCreateCopyWith<$Res> {
  factory $SupplyItemBatchCreateCopyWith(
    SupplyItemBatchCreate value,
    $Res Function(SupplyItemBatchCreate) then,
  ) = _$SupplyItemBatchCreateCopyWithImpl<$Res, SupplyItemBatchCreate>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? expiryDate,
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
class _$SupplyItemBatchCreateCopyWithImpl<
  $Res,
  $Val extends SupplyItemBatchCreate
>
    implements $SupplyItemBatchCreateCopyWith<$Res> {
  _$SupplyItemBatchCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplyItemBatchCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = null,
    Object? price = freezed,
    Object? expiryDate = freezed,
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
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as num?,
            expiryDate: freezed == expiryDate
                ? _value.expiryDate
                : expiryDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
abstract class _$$SupplyItemBatchCreateImplCopyWith<$Res>
    implements $SupplyItemBatchCreateCopyWith<$Res> {
  factory _$$SupplyItemBatchCreateImplCopyWith(
    _$SupplyItemBatchCreateImpl value,
    $Res Function(_$SupplyItemBatchCreateImpl) then,
  ) = __$$SupplyItemBatchCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? expiryDate,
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
class __$$SupplyItemBatchCreateImplCopyWithImpl<$Res>
    extends
        _$SupplyItemBatchCreateCopyWithImpl<$Res, _$SupplyItemBatchCreateImpl>
    implements _$$SupplyItemBatchCreateImplCopyWith<$Res> {
  __$$SupplyItemBatchCreateImplCopyWithImpl(
    _$SupplyItemBatchCreateImpl _value,
    $Res Function(_$SupplyItemBatchCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplyItemBatchCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = null,
    Object? price = freezed,
    Object? expiryDate = freezed,
    Object? batchNumber = null,
    Object? lotNumber = null,
    Object? manufacturer = null,
    Object? purchaseDate = freezed,
    Object? notes = null,
  }) {
    return _then(
      _$SupplyItemBatchCreateImpl(
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as num,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as num?,
        expiryDate: freezed == expiryDate
            ? _value.expiryDate
            : expiryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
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
class _$SupplyItemBatchCreateImpl implements _SupplyItemBatchCreate {
  const _$SupplyItemBatchCreateImpl({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    required this.quantity,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.price,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    this.expiryDate,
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

  factory _$SupplyItemBatchCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyItemBatchCreateImplFromJson(json);

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  final num quantity;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  final num? price;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  final DateTime? expiryDate;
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
    return 'SupplyItemBatchCreate(quantity: $quantity, price: $price, expiryDate: $expiryDate, batchNumber: $batchNumber, lotNumber: $lotNumber, manufacturer: $manufacturer, purchaseDate: $purchaseDate, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyItemBatchCreateImpl &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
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
    price,
    expiryDate,
    batchNumber,
    lotNumber,
    manufacturer,
    purchaseDate,
    notes,
  );

  /// Create a copy of SupplyItemBatchCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyItemBatchCreateImplCopyWith<_$SupplyItemBatchCreateImpl>
  get copyWith =>
      __$$SupplyItemBatchCreateImplCopyWithImpl<_$SupplyItemBatchCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyItemBatchCreateImplToJson(this);
  }
}

abstract class _SupplyItemBatchCreate implements SupplyItemBatchCreate {
  const factory _SupplyItemBatchCreate({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    required final num quantity,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) final num? price,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    final DateTime? expiryDate,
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
  }) = _$SupplyItemBatchCreateImpl;

  factory _SupplyItemBatchCreate.fromJson(Map<String, dynamic> json) =
      _$SupplyItemBatchCreateImpl.fromJson;

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  num get quantity;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  num? get price;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateOnlyOrNull,
    includeIfNull: false,
  )
  DateTime? get expiryDate;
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

  /// Create a copy of SupplyItemBatchCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyItemBatchCreateImplCopyWith<_$SupplyItemBatchCreateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SupplyItemBatchUpdate _$SupplyItemBatchUpdateFromJson(
  Map<String, dynamic> json,
) {
  return _SupplyItemBatchUpdate.fromJson(json);
}

/// @nodoc
mixin _$SupplyItemBatchUpdate {
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  num get quantity => throw _privateConstructorUsedError;

  /// Major currency units (e.g. 2.49). The wire value is integer cents;
  /// null goes out as 0 (no price), since an omitted price is "unchanged".
  @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson)
  num? get price => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
  DateTime? get expiryDate => throw _privateConstructorUsedError;
  String get batchNumber => throw _privateConstructorUsedError;
  String get lotNumber => throw _privateConstructorUsedError;
  String get manufacturer => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
  DateTime? get purchaseDate => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;

  /// Serializes this SupplyItemBatchUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplyItemBatchUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyItemBatchUpdateCopyWith<SupplyItemBatchUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyItemBatchUpdateCopyWith<$Res> {
  factory $SupplyItemBatchUpdateCopyWith(
    SupplyItemBatchUpdate value,
    $Res Function(SupplyItemBatchUpdate) then,
  ) = _$SupplyItemBatchUpdateCopyWithImpl<$Res, SupplyItemBatchUpdate>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) num? price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    DateTime? expiryDate,
    String batchNumber,
    String lotNumber,
    String manufacturer,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    DateTime? purchaseDate,
    String notes,
  });
}

/// @nodoc
class _$SupplyItemBatchUpdateCopyWithImpl<
  $Res,
  $Val extends SupplyItemBatchUpdate
>
    implements $SupplyItemBatchUpdateCopyWith<$Res> {
  _$SupplyItemBatchUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplyItemBatchUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = null,
    Object? price = freezed,
    Object? expiryDate = freezed,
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
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as num?,
            expiryDate: freezed == expiryDate
                ? _value.expiryDate
                : expiryDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
abstract class _$$SupplyItemBatchUpdateImplCopyWith<$Res>
    implements $SupplyItemBatchUpdateCopyWith<$Res> {
  factory _$$SupplyItemBatchUpdateImplCopyWith(
    _$SupplyItemBatchUpdateImpl value,
    $Res Function(_$SupplyItemBatchUpdateImpl) then,
  ) = __$$SupplyItemBatchUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) num? price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    DateTime? expiryDate,
    String batchNumber,
    String lotNumber,
    String manufacturer,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    DateTime? purchaseDate,
    String notes,
  });
}

/// @nodoc
class __$$SupplyItemBatchUpdateImplCopyWithImpl<$Res>
    extends
        _$SupplyItemBatchUpdateCopyWithImpl<$Res, _$SupplyItemBatchUpdateImpl>
    implements _$$SupplyItemBatchUpdateImplCopyWith<$Res> {
  __$$SupplyItemBatchUpdateImplCopyWithImpl(
    _$SupplyItemBatchUpdateImpl _value,
    $Res Function(_$SupplyItemBatchUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplyItemBatchUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = null,
    Object? price = freezed,
    Object? expiryDate = freezed,
    Object? batchNumber = null,
    Object? lotNumber = null,
    Object? manufacturer = null,
    Object? purchaseDate = freezed,
    Object? notes = null,
  }) {
    return _then(
      _$SupplyItemBatchUpdateImpl(
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as num,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as num?,
        expiryDate: freezed == expiryDate
            ? _value.expiryDate
            : expiryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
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
class _$SupplyItemBatchUpdateImpl implements _SupplyItemBatchUpdate {
  const _$SupplyItemBatchUpdateImpl({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    required this.quantity,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) this.price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    this.expiryDate,
    required this.batchNumber,
    required this.lotNumber,
    required this.manufacturer,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    this.purchaseDate,
    required this.notes,
  });

  factory _$SupplyItemBatchUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyItemBatchUpdateImplFromJson(json);

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  final num quantity;

  /// Major currency units (e.g. 2.49). The wire value is integer cents;
  /// null goes out as 0 (no price), since an omitted price is "unchanged".
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson)
  final num? price;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
  final DateTime? expiryDate;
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
    return 'SupplyItemBatchUpdate(quantity: $quantity, price: $price, expiryDate: $expiryDate, batchNumber: $batchNumber, lotNumber: $lotNumber, manufacturer: $manufacturer, purchaseDate: $purchaseDate, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyItemBatchUpdateImpl &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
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
    price,
    expiryDate,
    batchNumber,
    lotNumber,
    manufacturer,
    purchaseDate,
    notes,
  );

  /// Create a copy of SupplyItemBatchUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyItemBatchUpdateImplCopyWith<_$SupplyItemBatchUpdateImpl>
  get copyWith =>
      __$$SupplyItemBatchUpdateImplCopyWithImpl<_$SupplyItemBatchUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyItemBatchUpdateImplToJson(this);
  }
}

abstract class _SupplyItemBatchUpdate implements SupplyItemBatchUpdate {
  const factory _SupplyItemBatchUpdate({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    required final num quantity,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson)
    final num? price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    final DateTime? expiryDate,
    required final String batchNumber,
    required final String lotNumber,
    required final String manufacturer,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    final DateTime? purchaseDate,
    required final String notes,
  }) = _$SupplyItemBatchUpdateImpl;

  factory _SupplyItemBatchUpdate.fromJson(Map<String, dynamic> json) =
      _$SupplyItemBatchUpdateImpl.fromJson;

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  num get quantity;

  /// Major currency units (e.g. 2.49). The wire value is integer cents;
  /// null goes out as 0 (no price), since an omitted price is "unchanged".
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson)
  num? get price;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
  DateTime? get expiryDate;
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

  /// Create a copy of SupplyItemBatchUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyItemBatchUpdateImplCopyWith<_$SupplyItemBatchUpdateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SupplyItemBatchOut _$SupplyItemBatchOutFromJson(Map<String, dynamic> json) {
  return _SupplyItemBatchOut.fromJson(json);
}

/// @nodoc
mixin _$SupplyItemBatchOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  num get quantity => throw _privateConstructorUsedError;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  num? get price => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get expiryDate => throw _privateConstructorUsedError;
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

  /// Serializes this SupplyItemBatchOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplyItemBatchOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyItemBatchOutCopyWith<SupplyItemBatchOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyItemBatchOutCopyWith<$Res> {
  factory $SupplyItemBatchOutCopyWith(
    SupplyItemBatchOut value,
    $Res Function(SupplyItemBatchOut) then,
  ) = _$SupplyItemBatchOutCopyWithImpl<$Res, SupplyItemBatchOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? expiryDate,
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
class _$SupplyItemBatchOutCopyWithImpl<$Res, $Val extends SupplyItemBatchOut>
    implements $SupplyItemBatchOutCopyWith<$Res> {
  _$SupplyItemBatchOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplyItemBatchOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? quantity = null,
    Object? price = freezed,
    Object? expiryDate = freezed,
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
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as num?,
            expiryDate: freezed == expiryDate
                ? _value.expiryDate
                : expiryDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
abstract class _$$SupplyItemBatchOutImplCopyWith<$Res>
    implements $SupplyItemBatchOutCopyWith<$Res> {
  factory _$$SupplyItemBatchOutImplCopyWith(
    _$SupplyItemBatchOutImpl value,
    $Res Function(_$SupplyItemBatchOutImpl) then,
  ) = __$$SupplyItemBatchOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? expiryDate,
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
class __$$SupplyItemBatchOutImplCopyWithImpl<$Res>
    extends _$SupplyItemBatchOutCopyWithImpl<$Res, _$SupplyItemBatchOutImpl>
    implements _$$SupplyItemBatchOutImplCopyWith<$Res> {
  __$$SupplyItemBatchOutImplCopyWithImpl(
    _$SupplyItemBatchOutImpl _value,
    $Res Function(_$SupplyItemBatchOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplyItemBatchOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? quantity = null,
    Object? price = freezed,
    Object? expiryDate = freezed,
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
      _$SupplyItemBatchOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as num,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as num?,
        expiryDate: freezed == expiryDate
            ? _value.expiryDate
            : expiryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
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
class _$SupplyItemBatchOutImpl implements _SupplyItemBatchOut {
  const _$SupplyItemBatchOutImpl({
    required this.id,
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    required this.quantity,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    this.expiryDate,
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

  factory _$SupplyItemBatchOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyItemBatchOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  final num quantity;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  final num? price;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? expiryDate;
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
    return 'SupplyItemBatchOut(id: $id, quantity: $quantity, price: $price, expiryDate: $expiryDate, batchNumber: $batchNumber, lotNumber: $lotNumber, manufacturer: $manufacturer, purchaseDate: $purchaseDate, notes: $notes, consumedAt: $consumedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyItemBatchOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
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
    price,
    expiryDate,
    batchNumber,
    lotNumber,
    manufacturer,
    purchaseDate,
    notes,
    consumedAt,
    createdAt,
    updatedAt,
  );

  /// Create a copy of SupplyItemBatchOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyItemBatchOutImplCopyWith<_$SupplyItemBatchOutImpl> get copyWith =>
      __$$SupplyItemBatchOutImplCopyWithImpl<_$SupplyItemBatchOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyItemBatchOutImplToJson(this);
  }
}

abstract class _SupplyItemBatchOut implements SupplyItemBatchOut {
  const factory _SupplyItemBatchOut({
    required final String id,
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    required final num quantity,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) final num? price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? expiryDate,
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
  }) = _$SupplyItemBatchOutImpl;

  factory _SupplyItemBatchOut.fromJson(Map<String, dynamic> json) =
      _$SupplyItemBatchOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  num get quantity;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @override
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  num? get price;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get expiryDate;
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

  /// Create a copy of SupplyItemBatchOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyItemBatchOutImplCopyWith<_$SupplyItemBatchOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SupplyItemCreate _$SupplyItemCreateFromJson(Map<String, dynamic> json) {
  return _SupplyItemCreate.fromJson(json);
}

/// @nodoc
mixin _$SupplyItemCreate {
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

  /// Opening stock, created atomically with the item. Omitted (no batch)
  /// when null.
  @JsonKey(includeIfNull: false)
  SupplyItemBatchCreate? get firstBatch => throw _privateConstructorUsedError;

  /// Serializes this SupplyItemCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplyItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyItemCreateCopyWith<SupplyItemCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyItemCreateCopyWith<$Res> {
  factory $SupplyItemCreateCopyWith(
    SupplyItemCreate value,
    $Res Function(SupplyItemCreate) then,
  ) = _$SupplyItemCreateCopyWithImpl<$Res, SupplyItemCreate>;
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
    @JsonKey(includeIfNull: false) SupplyItemBatchCreate? firstBatch,
  });

  $SupplyItemBatchCreateCopyWith<$Res>? get firstBatch;
}

/// @nodoc
class _$SupplyItemCreateCopyWithImpl<$Res, $Val extends SupplyItemCreate>
    implements $SupplyItemCreateCopyWith<$Res> {
  _$SupplyItemCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplyItemCreate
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
    Object? firstBatch = freezed,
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
            firstBatch: freezed == firstBatch
                ? _value.firstBatch
                : firstBatch // ignore: cast_nullable_to_non_nullable
                      as SupplyItemBatchCreate?,
          )
          as $Val,
    );
  }

  /// Create a copy of SupplyItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SupplyItemBatchCreateCopyWith<$Res>? get firstBatch {
    if (_value.firstBatch == null) {
      return null;
    }

    return $SupplyItemBatchCreateCopyWith<$Res>(_value.firstBatch!, (value) {
      return _then(_value.copyWith(firstBatch: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SupplyItemCreateImplCopyWith<$Res>
    implements $SupplyItemCreateCopyWith<$Res> {
  factory _$$SupplyItemCreateImplCopyWith(
    _$SupplyItemCreateImpl value,
    $Res Function(_$SupplyItemCreateImpl) then,
  ) = __$$SupplyItemCreateImplCopyWithImpl<$Res>;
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
    @JsonKey(includeIfNull: false) SupplyItemBatchCreate? firstBatch,
  });

  @override
  $SupplyItemBatchCreateCopyWith<$Res>? get firstBatch;
}

/// @nodoc
class __$$SupplyItemCreateImplCopyWithImpl<$Res>
    extends _$SupplyItemCreateCopyWithImpl<$Res, _$SupplyItemCreateImpl>
    implements _$$SupplyItemCreateImplCopyWith<$Res> {
  __$$SupplyItemCreateImplCopyWithImpl(
    _$SupplyItemCreateImpl _value,
    $Res Function(_$SupplyItemCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplyItemCreate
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
    Object? firstBatch = freezed,
  }) {
    return _then(
      _$SupplyItemCreateImpl(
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
        firstBatch: freezed == firstBatch
            ? _value.firstBatch
            : firstBatch // ignore: cast_nullable_to_non_nullable
                  as SupplyItemBatchCreate?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$SupplyItemCreateImpl implements _SupplyItemCreate {
  const _$SupplyItemCreateImpl({
    required this.name,
    required this.description,
    this.categoryId,
    this.locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required this.unit,
    required this.lowStockThreshold,
    this.barcode = '',
    required this.notes,
    required this.icon,
    @JsonKey(includeIfNull: false) this.firstBatch,
  });

  factory _$SupplyItemCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyItemCreateImplFromJson(json);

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
  @JsonKey()
  final String barcode;
  @override
  final String notes;
  @override
  final String icon;

  /// Opening stock, created atomically with the item. Omitted (no batch)
  /// when null.
  @override
  @JsonKey(includeIfNull: false)
  final SupplyItemBatchCreate? firstBatch;

  @override
  String toString() {
    return 'SupplyItemCreate(name: $name, description: $description, categoryId: $categoryId, locationId: $locationId, unit: $unit, lowStockThreshold: $lowStockThreshold, barcode: $barcode, notes: $notes, icon: $icon, firstBatch: $firstBatch)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyItemCreateImpl &&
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
            (identical(other.firstBatch, firstBatch) ||
                other.firstBatch == firstBatch));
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
    firstBatch,
  );

  /// Create a copy of SupplyItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyItemCreateImplCopyWith<_$SupplyItemCreateImpl> get copyWith =>
      __$$SupplyItemCreateImplCopyWithImpl<_$SupplyItemCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyItemCreateImplToJson(this);
  }
}

abstract class _SupplyItemCreate implements SupplyItemCreate {
  const factory _SupplyItemCreate({
    required final String name,
    required final String description,
    final String? categoryId,
    final String? locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required final PantryUnit unit,
    required final int lowStockThreshold,
    final String barcode,
    required final String notes,
    required final String icon,
    @JsonKey(includeIfNull: false) final SupplyItemBatchCreate? firstBatch,
  }) = _$SupplyItemCreateImpl;

  factory _SupplyItemCreate.fromJson(Map<String, dynamic> json) =
      _$SupplyItemCreateImpl.fromJson;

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

  /// Opening stock, created atomically with the item. Omitted (no batch)
  /// when null.
  @override
  @JsonKey(includeIfNull: false)
  SupplyItemBatchCreate? get firstBatch;

  /// Create a copy of SupplyItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyItemCreateImplCopyWith<_$SupplyItemCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SupplyItemUpdate _$SupplyItemUpdateFromJson(Map<String, dynamic> json) {
  return _SupplyItemUpdate.fromJson(json);
}

/// @nodoc
mixin _$SupplyItemUpdate {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  PantryUnit get unit => throw _privateConstructorUsedError;
  int get lowStockThreshold => throw _privateConstructorUsedError;

  /// The PUT replaces every field: send the stored barcode back or it is
  /// wiped.
  String get barcode => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;

  /// Serializes this SupplyItemUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplyItemUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyItemUpdateCopyWith<SupplyItemUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyItemUpdateCopyWith<$Res> {
  factory $SupplyItemUpdateCopyWith(
    SupplyItemUpdate value,
    $Res Function(SupplyItemUpdate) then,
  ) = _$SupplyItemUpdateCopyWithImpl<$Res, SupplyItemUpdate>;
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
  });
}

/// @nodoc
class _$SupplyItemUpdateCopyWithImpl<$Res, $Val extends SupplyItemUpdate>
    implements $SupplyItemUpdateCopyWith<$Res> {
  _$SupplyItemUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplyItemUpdate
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SupplyItemUpdateImplCopyWith<$Res>
    implements $SupplyItemUpdateCopyWith<$Res> {
  factory _$$SupplyItemUpdateImplCopyWith(
    _$SupplyItemUpdateImpl value,
    $Res Function(_$SupplyItemUpdateImpl) then,
  ) = __$$SupplyItemUpdateImplCopyWithImpl<$Res>;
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
  });
}

/// @nodoc
class __$$SupplyItemUpdateImplCopyWithImpl<$Res>
    extends _$SupplyItemUpdateCopyWithImpl<$Res, _$SupplyItemUpdateImpl>
    implements _$$SupplyItemUpdateImplCopyWith<$Res> {
  __$$SupplyItemUpdateImplCopyWithImpl(
    _$SupplyItemUpdateImpl _value,
    $Res Function(_$SupplyItemUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplyItemUpdate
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
  }) {
    return _then(
      _$SupplyItemUpdateImpl(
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
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$SupplyItemUpdateImpl implements _SupplyItemUpdate {
  const _$SupplyItemUpdateImpl({
    required this.name,
    required this.description,
    this.categoryId,
    this.locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required this.unit,
    required this.lowStockThreshold,
    this.barcode = '',
    required this.notes,
    required this.icon,
  });

  factory _$SupplyItemUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyItemUpdateImplFromJson(json);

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

  /// The PUT replaces every field: send the stored barcode back or it is
  /// wiped.
  @override
  @JsonKey()
  final String barcode;
  @override
  final String notes;
  @override
  final String icon;

  @override
  String toString() {
    return 'SupplyItemUpdate(name: $name, description: $description, categoryId: $categoryId, locationId: $locationId, unit: $unit, lowStockThreshold: $lowStockThreshold, barcode: $barcode, notes: $notes, icon: $icon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyItemUpdateImpl &&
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
            (identical(other.icon, icon) || other.icon == icon));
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
  );

  /// Create a copy of SupplyItemUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyItemUpdateImplCopyWith<_$SupplyItemUpdateImpl> get copyWith =>
      __$$SupplyItemUpdateImplCopyWithImpl<_$SupplyItemUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyItemUpdateImplToJson(this);
  }
}

abstract class _SupplyItemUpdate implements SupplyItemUpdate {
  const factory _SupplyItemUpdate({
    required final String name,
    required final String description,
    final String? categoryId,
    final String? locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required final PantryUnit unit,
    required final int lowStockThreshold,
    final String barcode,
    required final String notes,
    required final String icon,
  }) = _$SupplyItemUpdateImpl;

  factory _SupplyItemUpdate.fromJson(Map<String, dynamic> json) =
      _$SupplyItemUpdateImpl.fromJson;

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

  /// The PUT replaces every field: send the stored barcode back or it is
  /// wiped.
  @override
  String get barcode;
  @override
  String get notes;
  @override
  String get icon;

  /// Create a copy of SupplyItemUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyItemUpdateImplCopyWith<_$SupplyItemUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SupplyItemOut _$SupplyItemOutFromJson(Map<String, dynamic> json) {
  return _SupplyItemOut.fromJson(json);
}

/// @nodoc
mixin _$SupplyItemOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  num get quantity => throw _privateConstructorUsedError;
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  PantryUnit get unit => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableExpiryFromJson)
  String? get expiryDate => throw _privateConstructorUsedError;
  int get lowStockThreshold => throw _privateConstructorUsedError;

  /// Major currency units (e.g. 2.49). The wire value is integer cents.
  @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)
  num? get price => throw _privateConstructorUsedError;
  String get barcode => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get consumedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  SupplyCategoryOut? get category => throw _privateConstructorUsedError;
  SupplyLocationSummary? get location => throw _privateConstructorUsedError;
  List<SupplyItemBatchOut> get batches => throw _privateConstructorUsedError;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  int? get version => throw _privateConstructorUsedError;

  /// Serializes this SupplyItemOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplyItemOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyItemOutCopyWith<SupplyItemOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyItemOutCopyWith<$Res> {
  factory $SupplyItemOutCopyWith(
    SupplyItemOut value,
    $Res Function(SupplyItemOut) then,
  ) = _$SupplyItemOutCopyWithImpl<$Res, SupplyItemOut>;
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    PantryUnit unit,
    @JsonKey(fromJson: _nullableExpiryFromJson) String? expiryDate,
    int lowStockThreshold,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    String barcode,
    String notes,
    String icon,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? consumedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    String? categoryId,
    SupplyCategoryOut? category,
    SupplyLocationSummary? location,
    List<SupplyItemBatchOut> batches,
    int? version,
  });

  $SupplyCategoryOutCopyWith<$Res>? get category;
  $SupplyLocationSummaryCopyWith<$Res>? get location;
}

/// @nodoc
class _$SupplyItemOutCopyWithImpl<$Res, $Val extends SupplyItemOut>
    implements $SupplyItemOutCopyWith<$Res> {
  _$SupplyItemOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplyItemOut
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
    Object? consumedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? categoryId = freezed,
    Object? category = freezed,
    Object? location = freezed,
    Object? batches = null,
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
                      as String?,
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
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as SupplyCategoryOut?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as SupplyLocationSummary?,
            batches: null == batches
                ? _value.batches
                : batches // ignore: cast_nullable_to_non_nullable
                      as List<SupplyItemBatchOut>,
            version: freezed == version
                ? _value.version
                : version // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }

  /// Create a copy of SupplyItemOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SupplyCategoryOutCopyWith<$Res>? get category {
    if (_value.category == null) {
      return null;
    }

    return $SupplyCategoryOutCopyWith<$Res>(_value.category!, (value) {
      return _then(_value.copyWith(category: value) as $Val);
    });
  }

  /// Create a copy of SupplyItemOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SupplyLocationSummaryCopyWith<$Res>? get location {
    if (_value.location == null) {
      return null;
    }

    return $SupplyLocationSummaryCopyWith<$Res>(_value.location!, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SupplyItemOutImplCopyWith<$Res>
    implements $SupplyItemOutCopyWith<$Res> {
  factory _$$SupplyItemOutImplCopyWith(
    _$SupplyItemOutImpl value,
    $Res Function(_$SupplyItemOutImpl) then,
  ) = __$$SupplyItemOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    PantryUnit unit,
    @JsonKey(fromJson: _nullableExpiryFromJson) String? expiryDate,
    int lowStockThreshold,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    String barcode,
    String notes,
    String icon,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? consumedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    String? categoryId,
    SupplyCategoryOut? category,
    SupplyLocationSummary? location,
    List<SupplyItemBatchOut> batches,
    int? version,
  });

  @override
  $SupplyCategoryOutCopyWith<$Res>? get category;
  @override
  $SupplyLocationSummaryCopyWith<$Res>? get location;
}

/// @nodoc
class __$$SupplyItemOutImplCopyWithImpl<$Res>
    extends _$SupplyItemOutCopyWithImpl<$Res, _$SupplyItemOutImpl>
    implements _$$SupplyItemOutImplCopyWith<$Res> {
  __$$SupplyItemOutImplCopyWithImpl(
    _$SupplyItemOutImpl _value,
    $Res Function(_$SupplyItemOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplyItemOut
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
    Object? consumedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? categoryId = freezed,
    Object? category = freezed,
    Object? location = freezed,
    Object? batches = null,
    Object? version = freezed,
  }) {
    return _then(
      _$SupplyItemOutImpl(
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
                  as String?,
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
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as SupplyCategoryOut?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as SupplyLocationSummary?,
        batches: null == batches
            ? _value._batches
            : batches // ignore: cast_nullable_to_non_nullable
                  as List<SupplyItemBatchOut>,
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
class _$SupplyItemOutImpl implements _SupplyItemOut {
  const _$SupplyItemOutImpl({
    required this.id,
    required this.name,
    required this.description,
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) this.quantity = 0,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required this.unit,
    @JsonKey(fromJson: _nullableExpiryFromJson) this.expiryDate,
    required this.lowStockThreshold,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.price,
    required this.barcode,
    required this.notes,
    required this.icon,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.consumedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
    this.categoryId,
    this.category,
    this.location,
    final List<SupplyItemBatchOut> batches = const <SupplyItemBatchOut>[],
    this.version,
  }) : _batches = batches;

  factory _$SupplyItemOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyItemOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String description;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  final num quantity;
  @override
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  final PantryUnit unit;
  @override
  @JsonKey(fromJson: _nullableExpiryFromJson)
  final String? expiryDate;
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
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? consumedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;
  @override
  final String? categoryId;
  @override
  final SupplyCategoryOut? category;
  @override
  final SupplyLocationSummary? location;
  final List<SupplyItemBatchOut> _batches;
  @override
  @JsonKey()
  List<SupplyItemBatchOut> get batches {
    if (_batches is EqualUnmodifiableListView) return _batches;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_batches);
  }

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  @override
  final int? version;

  @override
  String toString() {
    return 'SupplyItemOut(id: $id, name: $name, description: $description, quantity: $quantity, unit: $unit, expiryDate: $expiryDate, lowStockThreshold: $lowStockThreshold, price: $price, barcode: $barcode, notes: $notes, icon: $icon, consumedAt: $consumedAt, createdAt: $createdAt, updatedAt: $updatedAt, categoryId: $categoryId, category: $category, location: $location, batches: $batches, version: $version)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyItemOutImpl &&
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
            (identical(other.consumedAt, consumedAt) ||
                other.consumedAt == consumedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality().equals(other._batches, _batches) &&
            (identical(other.version, version) || other.version == version));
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
    consumedAt,
    createdAt,
    updatedAt,
    categoryId,
    category,
    location,
    const DeepCollectionEquality().hash(_batches),
    version,
  ]);

  /// Create a copy of SupplyItemOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyItemOutImplCopyWith<_$SupplyItemOutImpl> get copyWith =>
      __$$SupplyItemOutImplCopyWithImpl<_$SupplyItemOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyItemOutImplToJson(this);
  }
}

abstract class _SupplyItemOut implements SupplyItemOut {
  const factory _SupplyItemOut({
    required final String id,
    required final String name,
    required final String description,
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    final num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required final PantryUnit unit,
    @JsonKey(fromJson: _nullableExpiryFromJson) final String? expiryDate,
    required final int lowStockThreshold,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) final num? price,
    required final String barcode,
    required final String notes,
    required final String icon,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? consumedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
    final String? categoryId,
    final SupplyCategoryOut? category,
    final SupplyLocationSummary? location,
    final List<SupplyItemBatchOut> batches,
    final int? version,
  }) = _$SupplyItemOutImpl;

  factory _SupplyItemOut.fromJson(Map<String, dynamic> json) =
      _$SupplyItemOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  num get quantity;
  @override
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  PantryUnit get unit;
  @override
  @JsonKey(fromJson: _nullableExpiryFromJson)
  String? get expiryDate;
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
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get consumedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;
  @override
  String? get categoryId;
  @override
  SupplyCategoryOut? get category;
  @override
  SupplyLocationSummary? get location;
  @override
  List<SupplyItemBatchOut> get batches;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  @override
  int? get version;

  /// Create a copy of SupplyItemOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyItemOutImplCopyWith<_$SupplyItemOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SupplyLocationSummary _$SupplyLocationSummaryFromJson(
  Map<String, dynamic> json,
) {
  return _SupplyLocationSummary.fromJson(json);
}

/// @nodoc
mixin _$SupplyLocationSummary {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this SupplyLocationSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplyLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyLocationSummaryCopyWith<SupplyLocationSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyLocationSummaryCopyWith<$Res> {
  factory $SupplyLocationSummaryCopyWith(
    SupplyLocationSummary value,
    $Res Function(SupplyLocationSummary) then,
  ) = _$SupplyLocationSummaryCopyWithImpl<$Res, SupplyLocationSummary>;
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
class _$SupplyLocationSummaryCopyWithImpl<
  $Res,
  $Val extends SupplyLocationSummary
>
    implements $SupplyLocationSummaryCopyWith<$Res> {
  _$SupplyLocationSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplyLocationSummary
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
abstract class _$$SupplyLocationSummaryImplCopyWith<$Res>
    implements $SupplyLocationSummaryCopyWith<$Res> {
  factory _$$SupplyLocationSummaryImplCopyWith(
    _$SupplyLocationSummaryImpl value,
    $Res Function(_$SupplyLocationSummaryImpl) then,
  ) = __$$SupplyLocationSummaryImplCopyWithImpl<$Res>;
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
class __$$SupplyLocationSummaryImplCopyWithImpl<$Res>
    extends
        _$SupplyLocationSummaryCopyWithImpl<$Res, _$SupplyLocationSummaryImpl>
    implements _$$SupplyLocationSummaryImplCopyWith<$Res> {
  __$$SupplyLocationSummaryImplCopyWithImpl(
    _$SupplyLocationSummaryImpl _value,
    $Res Function(_$SupplyLocationSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplyLocationSummary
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
      _$SupplyLocationSummaryImpl(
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
class _$SupplyLocationSummaryImpl implements _SupplyLocationSummary {
  const _$SupplyLocationSummaryImpl({
    required this.id,
    required this.name,
    required this.description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$SupplyLocationSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyLocationSummaryImplFromJson(json);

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
    return 'SupplyLocationSummary(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyLocationSummaryImpl &&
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

  /// Create a copy of SupplyLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyLocationSummaryImplCopyWith<_$SupplyLocationSummaryImpl>
  get copyWith =>
      __$$SupplyLocationSummaryImplCopyWithImpl<_$SupplyLocationSummaryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyLocationSummaryImplToJson(this);
  }
}

abstract class _SupplyLocationSummary implements SupplyLocationSummary {
  const factory _SupplyLocationSummary({
    required final String id,
    required final String name,
    required final String description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$SupplyLocationSummaryImpl;

  factory _SupplyLocationSummary.fromJson(Map<String, dynamic> json) =
      _$SupplyLocationSummaryImpl.fromJson;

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

  /// Create a copy of SupplyLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyLocationSummaryImplCopyWith<_$SupplyLocationSummaryImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SupplyItemQuery _$SupplyItemQueryFromJson(Map<String, dynamic> json) {
  return _SupplyItemQuery.fromJson(json);
}

/// @nodoc
mixin _$SupplyItemQuery {
  String? get categoryId => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;
  String? get search => throw _privateConstructorUsedError;
  bool? get lowStock => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;
  int? get pageSize => throw _privateConstructorUsedError;

  /// Server-side sort: name (default), quantity, expiry, price, category
  /// or location; [order] is `asc` or `desc`.
  String? get sort => throw _privateConstructorUsedError;
  String? get order => throw _privateConstructorUsedError;

  /// Serializes this SupplyItemQuery to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplyItemQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyItemQueryCopyWith<SupplyItemQuery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyItemQueryCopyWith<$Res> {
  factory $SupplyItemQueryCopyWith(
    SupplyItemQuery value,
    $Res Function(SupplyItemQuery) then,
  ) = _$SupplyItemQueryCopyWithImpl<$Res, SupplyItemQuery>;
  @useResult
  $Res call({
    String? categoryId,
    String? locationId,
    String? search,
    bool? lowStock,
    int? page,
    int? pageSize,
    String? sort,
    String? order,
  });
}

/// @nodoc
class _$SupplyItemQueryCopyWithImpl<$Res, $Val extends SupplyItemQuery>
    implements $SupplyItemQueryCopyWith<$Res> {
  _$SupplyItemQueryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplyItemQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = freezed,
    Object? locationId = freezed,
    Object? search = freezed,
    Object? lowStock = freezed,
    Object? page = freezed,
    Object? pageSize = freezed,
    Object? sort = freezed,
    Object? order = freezed,
  }) {
    return _then(
      _value.copyWith(
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            locationId: freezed == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            search: freezed == search
                ? _value.search
                : search // ignore: cast_nullable_to_non_nullable
                      as String?,
            lowStock: freezed == lowStock
                ? _value.lowStock
                : lowStock // ignore: cast_nullable_to_non_nullable
                      as bool?,
            page: freezed == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int?,
            pageSize: freezed == pageSize
                ? _value.pageSize
                : pageSize // ignore: cast_nullable_to_non_nullable
                      as int?,
            sort: freezed == sort
                ? _value.sort
                : sort // ignore: cast_nullable_to_non_nullable
                      as String?,
            order: freezed == order
                ? _value.order
                : order // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SupplyItemQueryImplCopyWith<$Res>
    implements $SupplyItemQueryCopyWith<$Res> {
  factory _$$SupplyItemQueryImplCopyWith(
    _$SupplyItemQueryImpl value,
    $Res Function(_$SupplyItemQueryImpl) then,
  ) = __$$SupplyItemQueryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? categoryId,
    String? locationId,
    String? search,
    bool? lowStock,
    int? page,
    int? pageSize,
    String? sort,
    String? order,
  });
}

/// @nodoc
class __$$SupplyItemQueryImplCopyWithImpl<$Res>
    extends _$SupplyItemQueryCopyWithImpl<$Res, _$SupplyItemQueryImpl>
    implements _$$SupplyItemQueryImplCopyWith<$Res> {
  __$$SupplyItemQueryImplCopyWithImpl(
    _$SupplyItemQueryImpl _value,
    $Res Function(_$SupplyItemQueryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplyItemQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = freezed,
    Object? locationId = freezed,
    Object? search = freezed,
    Object? lowStock = freezed,
    Object? page = freezed,
    Object? pageSize = freezed,
    Object? sort = freezed,
    Object? order = freezed,
  }) {
    return _then(
      _$SupplyItemQueryImpl(
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        locationId: freezed == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        search: freezed == search
            ? _value.search
            : search // ignore: cast_nullable_to_non_nullable
                  as String?,
        lowStock: freezed == lowStock
            ? _value.lowStock
            : lowStock // ignore: cast_nullable_to_non_nullable
                  as bool?,
        page: freezed == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int?,
        pageSize: freezed == pageSize
            ? _value.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int?,
        sort: freezed == sort
            ? _value.sort
            : sort // ignore: cast_nullable_to_non_nullable
                  as String?,
        order: freezed == order
            ? _value.order
            : order // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SupplyItemQueryImpl extends _SupplyItemQuery {
  const _$SupplyItemQueryImpl({
    this.categoryId,
    this.locationId,
    this.search,
    this.lowStock,
    this.page,
    this.pageSize,
    this.sort,
    this.order,
  }) : super._();

  factory _$SupplyItemQueryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyItemQueryImplFromJson(json);

  @override
  final String? categoryId;
  @override
  final String? locationId;
  @override
  final String? search;
  @override
  final bool? lowStock;
  @override
  final int? page;
  @override
  final int? pageSize;

  /// Server-side sort: name (default), quantity, expiry, price, category
  /// or location; [order] is `asc` or `desc`.
  @override
  final String? sort;
  @override
  final String? order;

  @override
  String toString() {
    return 'SupplyItemQuery(categoryId: $categoryId, locationId: $locationId, search: $search, lowStock: $lowStock, page: $page, pageSize: $pageSize, sort: $sort, order: $order)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyItemQueryImpl &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.lowStock, lowStock) ||
                other.lowStock == lowStock) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.sort, sort) || other.sort == sort) &&
            (identical(other.order, order) || other.order == order));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    categoryId,
    locationId,
    search,
    lowStock,
    page,
    pageSize,
    sort,
    order,
  );

  /// Create a copy of SupplyItemQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyItemQueryImplCopyWith<_$SupplyItemQueryImpl> get copyWith =>
      __$$SupplyItemQueryImplCopyWithImpl<_$SupplyItemQueryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyItemQueryImplToJson(this);
  }
}

abstract class _SupplyItemQuery extends SupplyItemQuery {
  const factory _SupplyItemQuery({
    final String? categoryId,
    final String? locationId,
    final String? search,
    final bool? lowStock,
    final int? page,
    final int? pageSize,
    final String? sort,
    final String? order,
  }) = _$SupplyItemQueryImpl;
  const _SupplyItemQuery._() : super._();

  factory _SupplyItemQuery.fromJson(Map<String, dynamic> json) =
      _$SupplyItemQueryImpl.fromJson;

  @override
  String? get categoryId;
  @override
  String? get locationId;
  @override
  String? get search;
  @override
  bool? get lowStock;
  @override
  int? get page;
  @override
  int? get pageSize;

  /// Server-side sort: name (default), quantity, expiry, price, category
  /// or location; [order] is `asc` or `desc`.
  @override
  String? get sort;
  @override
  String? get order;

  /// Create a copy of SupplyItemQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyItemQueryImplCopyWith<_$SupplyItemQueryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SupplyItemPaginatedResult _$SupplyItemPaginatedResultFromJson(
  Map<String, dynamic> json,
) {
  return _SupplyItemPaginatedResult.fromJson(json);
}

/// @nodoc
mixin _$SupplyItemPaginatedResult {
  List<SupplyItemOut> get items => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;

  /// Serializes this SupplyItemPaginatedResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplyItemPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyItemPaginatedResultCopyWith<SupplyItemPaginatedResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyItemPaginatedResultCopyWith<$Res> {
  factory $SupplyItemPaginatedResultCopyWith(
    SupplyItemPaginatedResult value,
    $Res Function(SupplyItemPaginatedResult) then,
  ) = _$SupplyItemPaginatedResultCopyWithImpl<$Res, SupplyItemPaginatedResult>;
  @useResult
  $Res call({List<SupplyItemOut> items, int total});
}

/// @nodoc
class _$SupplyItemPaginatedResultCopyWithImpl<
  $Res,
  $Val extends SupplyItemPaginatedResult
>
    implements $SupplyItemPaginatedResultCopyWith<$Res> {
  _$SupplyItemPaginatedResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplyItemPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? total = null}) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<SupplyItemOut>,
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
abstract class _$$SupplyItemPaginatedResultImplCopyWith<$Res>
    implements $SupplyItemPaginatedResultCopyWith<$Res> {
  factory _$$SupplyItemPaginatedResultImplCopyWith(
    _$SupplyItemPaginatedResultImpl value,
    $Res Function(_$SupplyItemPaginatedResultImpl) then,
  ) = __$$SupplyItemPaginatedResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<SupplyItemOut> items, int total});
}

/// @nodoc
class __$$SupplyItemPaginatedResultImplCopyWithImpl<$Res>
    extends
        _$SupplyItemPaginatedResultCopyWithImpl<
          $Res,
          _$SupplyItemPaginatedResultImpl
        >
    implements _$$SupplyItemPaginatedResultImplCopyWith<$Res> {
  __$$SupplyItemPaginatedResultImplCopyWithImpl(
    _$SupplyItemPaginatedResultImpl _value,
    $Res Function(_$SupplyItemPaginatedResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplyItemPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? total = null}) {
    return _then(
      _$SupplyItemPaginatedResultImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<SupplyItemOut>,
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
class _$SupplyItemPaginatedResultImpl implements _SupplyItemPaginatedResult {
  const _$SupplyItemPaginatedResultImpl({
    required final List<SupplyItemOut> items,
    required this.total,
  }) : _items = items;

  factory _$SupplyItemPaginatedResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyItemPaginatedResultImplFromJson(json);

  final List<SupplyItemOut> _items;
  @override
  List<SupplyItemOut> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int total;

  @override
  String toString() {
    return 'SupplyItemPaginatedResult(items: $items, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyItemPaginatedResultImpl &&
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

  /// Create a copy of SupplyItemPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyItemPaginatedResultImplCopyWith<_$SupplyItemPaginatedResultImpl>
  get copyWith =>
      __$$SupplyItemPaginatedResultImplCopyWithImpl<
        _$SupplyItemPaginatedResultImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyItemPaginatedResultImplToJson(this);
  }
}

abstract class _SupplyItemPaginatedResult implements SupplyItemPaginatedResult {
  const factory _SupplyItemPaginatedResult({
    required final List<SupplyItemOut> items,
    required final int total,
  }) = _$SupplyItemPaginatedResultImpl;

  factory _SupplyItemPaginatedResult.fromJson(Map<String, dynamic> json) =
      _$SupplyItemPaginatedResultImpl.fromJson;

  @override
  List<SupplyItemOut> get items;
  @override
  int get total;

  /// Create a copy of SupplyItemPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyItemPaginatedResultImplCopyWith<_$SupplyItemPaginatedResultImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SupplyRestockRequest _$SupplyRestockRequestFromJson(Map<String, dynamic> json) {
  return _SupplyRestockRequest.fromJson(json);
}

/// @nodoc
mixin _$SupplyRestockRequest {
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  num get quantity => throw _privateConstructorUsedError;

  /// Serializes this SupplyRestockRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplyRestockRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyRestockRequestCopyWith<SupplyRestockRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyRestockRequestCopyWith<$Res> {
  factory $SupplyRestockRequestCopyWith(
    SupplyRestockRequest value,
    $Res Function(SupplyRestockRequest) then,
  ) = _$SupplyRestockRequestCopyWithImpl<$Res, SupplyRestockRequest>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,
  });
}

/// @nodoc
class _$SupplyRestockRequestCopyWithImpl<
  $Res,
  $Val extends SupplyRestockRequest
>
    implements $SupplyRestockRequestCopyWith<$Res> {
  _$SupplyRestockRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplyRestockRequest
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
abstract class _$$SupplyRestockRequestImplCopyWith<$Res>
    implements $SupplyRestockRequestCopyWith<$Res> {
  factory _$$SupplyRestockRequestImplCopyWith(
    _$SupplyRestockRequestImpl value,
    $Res Function(_$SupplyRestockRequestImpl) then,
  ) = __$$SupplyRestockRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,
  });
}

/// @nodoc
class __$$SupplyRestockRequestImplCopyWithImpl<$Res>
    extends _$SupplyRestockRequestCopyWithImpl<$Res, _$SupplyRestockRequestImpl>
    implements _$$SupplyRestockRequestImplCopyWith<$Res> {
  __$$SupplyRestockRequestImplCopyWithImpl(
    _$SupplyRestockRequestImpl _value,
    $Res Function(_$SupplyRestockRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplyRestockRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? quantity = null}) {
    return _then(
      _$SupplyRestockRequestImpl(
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
class _$SupplyRestockRequestImpl implements _SupplyRestockRequest {
  const _$SupplyRestockRequestImpl({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    required this.quantity,
  });

  factory _$SupplyRestockRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyRestockRequestImplFromJson(json);

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  final num quantity;

  @override
  String toString() {
    return 'SupplyRestockRequest(quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyRestockRequestImpl &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, quantity);

  /// Create a copy of SupplyRestockRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyRestockRequestImplCopyWith<_$SupplyRestockRequestImpl>
  get copyWith =>
      __$$SupplyRestockRequestImplCopyWithImpl<_$SupplyRestockRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyRestockRequestImplToJson(this);
  }
}

abstract class _SupplyRestockRequest implements SupplyRestockRequest {
  const factory _SupplyRestockRequest({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    required final num quantity,
  }) = _$SupplyRestockRequestImpl;

  factory _SupplyRestockRequest.fromJson(Map<String, dynamic> json) =
      _$SupplyRestockRequestImpl.fromJson;

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  num get quantity;

  /// Create a copy of SupplyRestockRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyRestockRequestImplCopyWith<_$SupplyRestockRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SupplyConsumeRequest _$SupplyConsumeRequestFromJson(Map<String, dynamic> json) {
  return _SupplyConsumeRequest.fromJson(json);
}

/// @nodoc
mixin _$SupplyConsumeRequest {
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  num get quantity => throw _privateConstructorUsedError;

  /// Serializes this SupplyConsumeRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplyConsumeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyConsumeRequestCopyWith<SupplyConsumeRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyConsumeRequestCopyWith<$Res> {
  factory $SupplyConsumeRequestCopyWith(
    SupplyConsumeRequest value,
    $Res Function(SupplyConsumeRequest) then,
  ) = _$SupplyConsumeRequestCopyWithImpl<$Res, SupplyConsumeRequest>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,
  });
}

/// @nodoc
class _$SupplyConsumeRequestCopyWithImpl<
  $Res,
  $Val extends SupplyConsumeRequest
>
    implements $SupplyConsumeRequestCopyWith<$Res> {
  _$SupplyConsumeRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplyConsumeRequest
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
abstract class _$$SupplyConsumeRequestImplCopyWith<$Res>
    implements $SupplyConsumeRequestCopyWith<$Res> {
  factory _$$SupplyConsumeRequestImplCopyWith(
    _$SupplyConsumeRequestImpl value,
    $Res Function(_$SupplyConsumeRequestImpl) then,
  ) = __$$SupplyConsumeRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,
  });
}

/// @nodoc
class __$$SupplyConsumeRequestImplCopyWithImpl<$Res>
    extends _$SupplyConsumeRequestCopyWithImpl<$Res, _$SupplyConsumeRequestImpl>
    implements _$$SupplyConsumeRequestImplCopyWith<$Res> {
  __$$SupplyConsumeRequestImplCopyWithImpl(
    _$SupplyConsumeRequestImpl _value,
    $Res Function(_$SupplyConsumeRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplyConsumeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? quantity = null}) {
    return _then(
      _$SupplyConsumeRequestImpl(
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
class _$SupplyConsumeRequestImpl implements _SupplyConsumeRequest {
  const _$SupplyConsumeRequestImpl({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    required this.quantity,
  });

  factory _$SupplyConsumeRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyConsumeRequestImplFromJson(json);

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  final num quantity;

  @override
  String toString() {
    return 'SupplyConsumeRequest(quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyConsumeRequestImpl &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, quantity);

  /// Create a copy of SupplyConsumeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyConsumeRequestImplCopyWith<_$SupplyConsumeRequestImpl>
  get copyWith =>
      __$$SupplyConsumeRequestImplCopyWithImpl<_$SupplyConsumeRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyConsumeRequestImplToJson(this);
  }
}

abstract class _SupplyConsumeRequest implements SupplyConsumeRequest {
  const factory _SupplyConsumeRequest({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    required final num quantity,
  }) = _$SupplyConsumeRequestImpl;

  factory _SupplyConsumeRequest.fromJson(Map<String, dynamic> json) =
      _$SupplyConsumeRequestImpl.fromJson;

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
  num get quantity;

  /// Create a copy of SupplyConsumeRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyConsumeRequestImplCopyWith<_$SupplyConsumeRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SupplyStats _$SupplyStatsFromJson(Map<String, dynamic> json) {
  return _SupplyStats.fromJson(json);
}

/// @nodoc
mixin _$SupplyStats {
  int get totalItems => throw _privateConstructorUsedError;
  int get lowStockCount => throw _privateConstructorUsedError;
  int get categoriesCount => throw _privateConstructorUsedError;

  /// Serializes this SupplyStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplyStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplyStatsCopyWith<SupplyStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplyStatsCopyWith<$Res> {
  factory $SupplyStatsCopyWith(
    SupplyStats value,
    $Res Function(SupplyStats) then,
  ) = _$SupplyStatsCopyWithImpl<$Res, SupplyStats>;
  @useResult
  $Res call({int totalItems, int lowStockCount, int categoriesCount});
}

/// @nodoc
class _$SupplyStatsCopyWithImpl<$Res, $Val extends SupplyStats>
    implements $SupplyStatsCopyWith<$Res> {
  _$SupplyStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplyStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalItems = null,
    Object? lowStockCount = null,
    Object? categoriesCount = null,
  }) {
    return _then(
      _value.copyWith(
            totalItems: null == totalItems
                ? _value.totalItems
                : totalItems // ignore: cast_nullable_to_non_nullable
                      as int,
            lowStockCount: null == lowStockCount
                ? _value.lowStockCount
                : lowStockCount // ignore: cast_nullable_to_non_nullable
                      as int,
            categoriesCount: null == categoriesCount
                ? _value.categoriesCount
                : categoriesCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SupplyStatsImplCopyWith<$Res>
    implements $SupplyStatsCopyWith<$Res> {
  factory _$$SupplyStatsImplCopyWith(
    _$SupplyStatsImpl value,
    $Res Function(_$SupplyStatsImpl) then,
  ) = __$$SupplyStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int totalItems, int lowStockCount, int categoriesCount});
}

/// @nodoc
class __$$SupplyStatsImplCopyWithImpl<$Res>
    extends _$SupplyStatsCopyWithImpl<$Res, _$SupplyStatsImpl>
    implements _$$SupplyStatsImplCopyWith<$Res> {
  __$$SupplyStatsImplCopyWithImpl(
    _$SupplyStatsImpl _value,
    $Res Function(_$SupplyStatsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplyStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalItems = null,
    Object? lowStockCount = null,
    Object? categoriesCount = null,
  }) {
    return _then(
      _$SupplyStatsImpl(
        totalItems: null == totalItems
            ? _value.totalItems
            : totalItems // ignore: cast_nullable_to_non_nullable
                  as int,
        lowStockCount: null == lowStockCount
            ? _value.lowStockCount
            : lowStockCount // ignore: cast_nullable_to_non_nullable
                  as int,
        categoriesCount: null == categoriesCount
            ? _value.categoriesCount
            : categoriesCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SupplyStatsImpl implements _SupplyStats {
  const _$SupplyStatsImpl({
    required this.totalItems,
    required this.lowStockCount,
    required this.categoriesCount,
  });

  factory _$SupplyStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplyStatsImplFromJson(json);

  @override
  final int totalItems;
  @override
  final int lowStockCount;
  @override
  final int categoriesCount;

  @override
  String toString() {
    return 'SupplyStats(totalItems: $totalItems, lowStockCount: $lowStockCount, categoriesCount: $categoriesCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplyStatsImpl &&
            (identical(other.totalItems, totalItems) ||
                other.totalItems == totalItems) &&
            (identical(other.lowStockCount, lowStockCount) ||
                other.lowStockCount == lowStockCount) &&
            (identical(other.categoriesCount, categoriesCount) ||
                other.categoriesCount == categoriesCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, totalItems, lowStockCount, categoriesCount);

  /// Create a copy of SupplyStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplyStatsImplCopyWith<_$SupplyStatsImpl> get copyWith =>
      __$$SupplyStatsImplCopyWithImpl<_$SupplyStatsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplyStatsImplToJson(this);
  }
}

abstract class _SupplyStats implements SupplyStats {
  const factory _SupplyStats({
    required final int totalItems,
    required final int lowStockCount,
    required final int categoriesCount,
  }) = _$SupplyStatsImpl;

  factory _SupplyStats.fromJson(Map<String, dynamic> json) =
      _$SupplyStatsImpl.fromJson;

  @override
  int get totalItems;
  @override
  int get lowStockCount;
  @override
  int get categoriesCount;

  /// Create a copy of SupplyStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplyStatsImplCopyWith<_$SupplyStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
