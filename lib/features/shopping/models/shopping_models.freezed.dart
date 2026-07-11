// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shopping_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ShoppingFoodItemSummary _$ShoppingFoodItemSummaryFromJson(
  Map<String, dynamic> json,
) {
  return _ShoppingFoodItemSummary.fromJson(json);
}

/// @nodoc
mixin _$ShoppingFoodItemSummary {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;

  /// Serializes this ShoppingFoodItemSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingFoodItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingFoodItemSummaryCopyWith<ShoppingFoodItemSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingFoodItemSummaryCopyWith<$Res> {
  factory $ShoppingFoodItemSummaryCopyWith(
    ShoppingFoodItemSummary value,
    $Res Function(ShoppingFoodItemSummary) then,
  ) = _$ShoppingFoodItemSummaryCopyWithImpl<$Res, ShoppingFoodItemSummary>;
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    String unit,
    String? categoryId,
  });
}

/// @nodoc
class _$ShoppingFoodItemSummaryCopyWithImpl<
  $Res,
  $Val extends ShoppingFoodItemSummary
>
    implements $ShoppingFoodItemSummaryCopyWith<$Res> {
  _$ShoppingFoodItemSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingFoodItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? categoryId = freezed,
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
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as num,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingFoodItemSummaryImplCopyWith<$Res>
    implements $ShoppingFoodItemSummaryCopyWith<$Res> {
  factory _$$ShoppingFoodItemSummaryImplCopyWith(
    _$ShoppingFoodItemSummaryImpl value,
    $Res Function(_$ShoppingFoodItemSummaryImpl) then,
  ) = __$$ShoppingFoodItemSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    String unit,
    String? categoryId,
  });
}

/// @nodoc
class __$$ShoppingFoodItemSummaryImplCopyWithImpl<$Res>
    extends
        _$ShoppingFoodItemSummaryCopyWithImpl<
          $Res,
          _$ShoppingFoodItemSummaryImpl
        >
    implements _$$ShoppingFoodItemSummaryImplCopyWith<$Res> {
  __$$ShoppingFoodItemSummaryImplCopyWithImpl(
    _$ShoppingFoodItemSummaryImpl _value,
    $Res Function(_$ShoppingFoodItemSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingFoodItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? categoryId = freezed,
  }) {
    return _then(
      _$ShoppingFoodItemSummaryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as num,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShoppingFoodItemSummaryImpl implements _ShoppingFoodItemSummary {
  const _$ShoppingFoodItemSummaryImpl({
    required this.id,
    required this.name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.quantity,
    required this.unit,
    this.categoryId,
  });

  factory _$ShoppingFoodItemSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingFoodItemSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  final num quantity;
  @override
  final String unit;
  @override
  final String? categoryId;

  @override
  String toString() {
    return 'ShoppingFoodItemSummary(id: $id, name: $name, quantity: $quantity, unit: $unit, categoryId: $categoryId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingFoodItemSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, quantity, unit, categoryId);

  /// Create a copy of ShoppingFoodItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingFoodItemSummaryImplCopyWith<_$ShoppingFoodItemSummaryImpl>
  get copyWith =>
      __$$ShoppingFoodItemSummaryImplCopyWithImpl<
        _$ShoppingFoodItemSummaryImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingFoodItemSummaryImplToJson(this);
  }
}

abstract class _ShoppingFoodItemSummary implements ShoppingFoodItemSummary {
  const factory _ShoppingFoodItemSummary({
    required final String id,
    required final String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    required final num quantity,
    required final String unit,
    final String? categoryId,
  }) = _$ShoppingFoodItemSummaryImpl;

  factory _ShoppingFoodItemSummary.fromJson(Map<String, dynamic> json) =
      _$ShoppingFoodItemSummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity;
  @override
  String get unit;
  @override
  String? get categoryId;

  /// Create a copy of ShoppingFoodItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingFoodItemSummaryImplCopyWith<_$ShoppingFoodItemSummaryImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ShoppingSuppliesItemSummary _$ShoppingSuppliesItemSummaryFromJson(
  Map<String, dynamic> json,
) {
  return _ShoppingSuppliesItemSummary.fromJson(json);
}

/// @nodoc
mixin _$ShoppingSuppliesItemSummary {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;

  /// Serializes this ShoppingSuppliesItemSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingSuppliesItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingSuppliesItemSummaryCopyWith<ShoppingSuppliesItemSummary>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingSuppliesItemSummaryCopyWith<$Res> {
  factory $ShoppingSuppliesItemSummaryCopyWith(
    ShoppingSuppliesItemSummary value,
    $Res Function(ShoppingSuppliesItemSummary) then,
  ) =
      _$ShoppingSuppliesItemSummaryCopyWithImpl<
        $Res,
        ShoppingSuppliesItemSummary
      >;
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    String unit,
    String? categoryId,
  });
}

/// @nodoc
class _$ShoppingSuppliesItemSummaryCopyWithImpl<
  $Res,
  $Val extends ShoppingSuppliesItemSummary
>
    implements $ShoppingSuppliesItemSummaryCopyWith<$Res> {
  _$ShoppingSuppliesItemSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingSuppliesItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? categoryId = freezed,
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
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as num,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingSuppliesItemSummaryImplCopyWith<$Res>
    implements $ShoppingSuppliesItemSummaryCopyWith<$Res> {
  factory _$$ShoppingSuppliesItemSummaryImplCopyWith(
    _$ShoppingSuppliesItemSummaryImpl value,
    $Res Function(_$ShoppingSuppliesItemSummaryImpl) then,
  ) = __$$ShoppingSuppliesItemSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    String unit,
    String? categoryId,
  });
}

/// @nodoc
class __$$ShoppingSuppliesItemSummaryImplCopyWithImpl<$Res>
    extends
        _$ShoppingSuppliesItemSummaryCopyWithImpl<
          $Res,
          _$ShoppingSuppliesItemSummaryImpl
        >
    implements _$$ShoppingSuppliesItemSummaryImplCopyWith<$Res> {
  __$$ShoppingSuppliesItemSummaryImplCopyWithImpl(
    _$ShoppingSuppliesItemSummaryImpl _value,
    $Res Function(_$ShoppingSuppliesItemSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingSuppliesItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? categoryId = freezed,
  }) {
    return _then(
      _$ShoppingSuppliesItemSummaryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as num,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShoppingSuppliesItemSummaryImpl
    implements _ShoppingSuppliesItemSummary {
  const _$ShoppingSuppliesItemSummaryImpl({
    required this.id,
    required this.name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.quantity,
    required this.unit,
    this.categoryId,
  });

  factory _$ShoppingSuppliesItemSummaryImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$ShoppingSuppliesItemSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  final num quantity;
  @override
  final String unit;
  @override
  final String? categoryId;

  @override
  String toString() {
    return 'ShoppingSuppliesItemSummary(id: $id, name: $name, quantity: $quantity, unit: $unit, categoryId: $categoryId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingSuppliesItemSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, quantity, unit, categoryId);

  /// Create a copy of ShoppingSuppliesItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingSuppliesItemSummaryImplCopyWith<_$ShoppingSuppliesItemSummaryImpl>
  get copyWith =>
      __$$ShoppingSuppliesItemSummaryImplCopyWithImpl<
        _$ShoppingSuppliesItemSummaryImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingSuppliesItemSummaryImplToJson(this);
  }
}

abstract class _ShoppingSuppliesItemSummary
    implements ShoppingSuppliesItemSummary {
  const factory _ShoppingSuppliesItemSummary({
    required final String id,
    required final String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    required final num quantity,
    required final String unit,
    final String? categoryId,
  }) = _$ShoppingSuppliesItemSummaryImpl;

  factory _ShoppingSuppliesItemSummary.fromJson(Map<String, dynamic> json) =
      _$ShoppingSuppliesItemSummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity;
  @override
  String get unit;
  @override
  String? get categoryId;

  /// Create a copy of ShoppingSuppliesItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingSuppliesItemSummaryImplCopyWith<_$ShoppingSuppliesItemSummaryImpl>
  get copyWith => throw _privateConstructorUsedError;
}

StoreCreate _$StoreCreateFromJson(Map<String, dynamic> json) {
  return _StoreCreate.fromJson(json);
}

/// @nodoc
mixin _$StoreCreate {
  String get name => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  /// Serializes this StoreCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StoreCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StoreCreateCopyWith<StoreCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoreCreateCopyWith<$Res> {
  factory $StoreCreateCopyWith(
    StoreCreate value,
    $Res Function(StoreCreate) then,
  ) = _$StoreCreateCopyWithImpl<$Res, StoreCreate>;
  @useResult
  $Res call({String name, String address, String? description});
}

/// @nodoc
class _$StoreCreateCopyWithImpl<$Res, $Val extends StoreCreate>
    implements $StoreCreateCopyWith<$Res> {
  _$StoreCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoreCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? address = null,
    Object? description = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StoreCreateImplCopyWith<$Res>
    implements $StoreCreateCopyWith<$Res> {
  factory _$$StoreCreateImplCopyWith(
    _$StoreCreateImpl value,
    $Res Function(_$StoreCreateImpl) then,
  ) = __$$StoreCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String address, String? description});
}

/// @nodoc
class __$$StoreCreateImplCopyWithImpl<$Res>
    extends _$StoreCreateCopyWithImpl<$Res, _$StoreCreateImpl>
    implements _$$StoreCreateImplCopyWith<$Res> {
  __$$StoreCreateImplCopyWithImpl(
    _$StoreCreateImpl _value,
    $Res Function(_$StoreCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoreCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? address = null,
    Object? description = freezed,
  }) {
    return _then(
      _$StoreCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StoreCreateImpl implements _StoreCreate {
  const _$StoreCreateImpl({
    required this.name,
    required this.address,
    this.description,
  });

  factory _$StoreCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoreCreateImplFromJson(json);

  @override
  final String name;
  @override
  final String address;
  @override
  final String? description;

  @override
  String toString() {
    return 'StoreCreate(name: $name, address: $address, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoreCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, address, description);

  /// Create a copy of StoreCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoreCreateImplCopyWith<_$StoreCreateImpl> get copyWith =>
      __$$StoreCreateImplCopyWithImpl<_$StoreCreateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StoreCreateImplToJson(this);
  }
}

abstract class _StoreCreate implements StoreCreate {
  const factory _StoreCreate({
    required final String name,
    required final String address,
    final String? description,
  }) = _$StoreCreateImpl;

  factory _StoreCreate.fromJson(Map<String, dynamic> json) =
      _$StoreCreateImpl.fromJson;

  @override
  String get name;
  @override
  String get address;
  @override
  String? get description;

  /// Create a copy of StoreCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoreCreateImplCopyWith<_$StoreCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StoreUpdate _$StoreUpdateFromJson(Map<String, dynamic> json) {
  return _StoreUpdate.fromJson(json);
}

/// @nodoc
mixin _$StoreUpdate {
  String get name => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  /// Serializes this StoreUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StoreUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StoreUpdateCopyWith<StoreUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoreUpdateCopyWith<$Res> {
  factory $StoreUpdateCopyWith(
    StoreUpdate value,
    $Res Function(StoreUpdate) then,
  ) = _$StoreUpdateCopyWithImpl<$Res, StoreUpdate>;
  @useResult
  $Res call({String name, String address, String? description});
}

/// @nodoc
class _$StoreUpdateCopyWithImpl<$Res, $Val extends StoreUpdate>
    implements $StoreUpdateCopyWith<$Res> {
  _$StoreUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoreUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? address = null,
    Object? description = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StoreUpdateImplCopyWith<$Res>
    implements $StoreUpdateCopyWith<$Res> {
  factory _$$StoreUpdateImplCopyWith(
    _$StoreUpdateImpl value,
    $Res Function(_$StoreUpdateImpl) then,
  ) = __$$StoreUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String address, String? description});
}

/// @nodoc
class __$$StoreUpdateImplCopyWithImpl<$Res>
    extends _$StoreUpdateCopyWithImpl<$Res, _$StoreUpdateImpl>
    implements _$$StoreUpdateImplCopyWith<$Res> {
  __$$StoreUpdateImplCopyWithImpl(
    _$StoreUpdateImpl _value,
    $Res Function(_$StoreUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoreUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? address = null,
    Object? description = freezed,
  }) {
    return _then(
      _$StoreUpdateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StoreUpdateImpl implements _StoreUpdate {
  const _$StoreUpdateImpl({
    required this.name,
    required this.address,
    this.description,
  });

  factory _$StoreUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoreUpdateImplFromJson(json);

  @override
  final String name;
  @override
  final String address;
  @override
  final String? description;

  @override
  String toString() {
    return 'StoreUpdate(name: $name, address: $address, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoreUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, address, description);

  /// Create a copy of StoreUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoreUpdateImplCopyWith<_$StoreUpdateImpl> get copyWith =>
      __$$StoreUpdateImplCopyWithImpl<_$StoreUpdateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StoreUpdateImplToJson(this);
  }
}

abstract class _StoreUpdate implements StoreUpdate {
  const factory _StoreUpdate({
    required final String name,
    required final String address,
    final String? description,
  }) = _$StoreUpdateImpl;

  factory _StoreUpdate.fromJson(Map<String, dynamic> json) =
      _$StoreUpdateImpl.fromJson;

  @override
  String get name;
  @override
  String get address;
  @override
  String? get description;

  /// Create a copy of StoreUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoreUpdateImplCopyWith<_$StoreUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StoreOut _$StoreOutFromJson(Map<String, dynamic> json) {
  return _StoreOut.fromJson(json);
}

/// @nodoc
mixin _$StoreOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  int? get aisleCount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this StoreOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StoreOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StoreOutCopyWith<StoreOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoreOutCopyWith<$Res> {
  factory $StoreOutCopyWith(StoreOut value, $Res Function(StoreOut) then) =
      _$StoreOutCopyWithImpl<$Res, StoreOut>;
  @useResult
  $Res call({
    String id,
    String name,
    String address,
    String? description,
    int? aisleCount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$StoreOutCopyWithImpl<$Res, $Val extends StoreOut>
    implements $StoreOutCopyWith<$Res> {
  _$StoreOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoreOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? address = null,
    Object? description = freezed,
    Object? aisleCount = freezed,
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
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            aisleCount: freezed == aisleCount
                ? _value.aisleCount
                : aisleCount // ignore: cast_nullable_to_non_nullable
                      as int?,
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
abstract class _$$StoreOutImplCopyWith<$Res>
    implements $StoreOutCopyWith<$Res> {
  factory _$$StoreOutImplCopyWith(
    _$StoreOutImpl value,
    $Res Function(_$StoreOutImpl) then,
  ) = __$$StoreOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String address,
    String? description,
    int? aisleCount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$StoreOutImplCopyWithImpl<$Res>
    extends _$StoreOutCopyWithImpl<$Res, _$StoreOutImpl>
    implements _$$StoreOutImplCopyWith<$Res> {
  __$$StoreOutImplCopyWithImpl(
    _$StoreOutImpl _value,
    $Res Function(_$StoreOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoreOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? address = null,
    Object? description = freezed,
    Object? aisleCount = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$StoreOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        aisleCount: freezed == aisleCount
            ? _value.aisleCount
            : aisleCount // ignore: cast_nullable_to_non_nullable
                  as int?,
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
class _$StoreOutImpl implements _StoreOut {
  const _$StoreOutImpl({
    required this.id,
    required this.name,
    required this.address,
    this.description,
    this.aisleCount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.updatedAt,
  });

  factory _$StoreOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoreOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String address;
  @override
  final String? description;
  @override
  final int? aisleCount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'StoreOut(id: $id, name: $name, address: $address, description: $description, aisleCount: $aisleCount, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoreOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.aisleCount, aisleCount) ||
                other.aisleCount == aisleCount) &&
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
    name,
    address,
    description,
    aisleCount,
    createdAt,
    updatedAt,
  );

  /// Create a copy of StoreOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoreOutImplCopyWith<_$StoreOutImpl> get copyWith =>
      __$$StoreOutImplCopyWithImpl<_$StoreOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StoreOutImplToJson(this);
  }
}

abstract class _StoreOut implements StoreOut {
  const factory _StoreOut({
    required final String id,
    required final String name,
    required final String address,
    final String? description,
    final int? aisleCount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? updatedAt,
  }) = _$StoreOutImpl;

  factory _StoreOut.fromJson(Map<String, dynamic> json) =
      _$StoreOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get address;
  @override
  String? get description;
  @override
  int? get aisleCount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt;

  /// Create a copy of StoreOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoreOutImplCopyWith<_$StoreOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AisleCreate _$AisleCreateFromJson(Map<String, dynamic> json) {
  return _AisleCreate.fromJson(json);
}

/// @nodoc
mixin _$AisleCreate {
  String get name => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;

  /// Serializes this AisleCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AisleCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AisleCreateCopyWith<AisleCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AisleCreateCopyWith<$Res> {
  factory $AisleCreateCopyWith(
    AisleCreate value,
    $Res Function(AisleCreate) then,
  ) = _$AisleCreateCopyWithImpl<$Res, AisleCreate>;
  @useResult
  $Res call({String name, int order});
}

/// @nodoc
class _$AisleCreateCopyWithImpl<$Res, $Val extends AisleCreate>
    implements $AisleCreateCopyWith<$Res> {
  _$AisleCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AisleCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? order = null}) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            order: null == order
                ? _value.order
                : order // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AisleCreateImplCopyWith<$Res>
    implements $AisleCreateCopyWith<$Res> {
  factory _$$AisleCreateImplCopyWith(
    _$AisleCreateImpl value,
    $Res Function(_$AisleCreateImpl) then,
  ) = __$$AisleCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, int order});
}

/// @nodoc
class __$$AisleCreateImplCopyWithImpl<$Res>
    extends _$AisleCreateCopyWithImpl<$Res, _$AisleCreateImpl>
    implements _$$AisleCreateImplCopyWith<$Res> {
  __$$AisleCreateImplCopyWithImpl(
    _$AisleCreateImpl _value,
    $Res Function(_$AisleCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AisleCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? order = null}) {
    return _then(
      _$AisleCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        order: null == order
            ? _value.order
            : order // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AisleCreateImpl implements _AisleCreate {
  const _$AisleCreateImpl({required this.name, required this.order});

  factory _$AisleCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$AisleCreateImplFromJson(json);

  @override
  final String name;
  @override
  final int order;

  @override
  String toString() {
    return 'AisleCreate(name: $name, order: $order)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AisleCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.order, order) || other.order == order));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, order);

  /// Create a copy of AisleCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AisleCreateImplCopyWith<_$AisleCreateImpl> get copyWith =>
      __$$AisleCreateImplCopyWithImpl<_$AisleCreateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AisleCreateImplToJson(this);
  }
}

abstract class _AisleCreate implements AisleCreate {
  const factory _AisleCreate({
    required final String name,
    required final int order,
  }) = _$AisleCreateImpl;

  factory _AisleCreate.fromJson(Map<String, dynamic> json) =
      _$AisleCreateImpl.fromJson;

  @override
  String get name;
  @override
  int get order;

  /// Create a copy of AisleCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AisleCreateImplCopyWith<_$AisleCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AisleUpdate _$AisleUpdateFromJson(Map<String, dynamic> json) {
  return _AisleUpdate.fromJson(json);
}

/// @nodoc
mixin _$AisleUpdate {
  String get name => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;

  /// Serializes this AisleUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AisleUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AisleUpdateCopyWith<AisleUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AisleUpdateCopyWith<$Res> {
  factory $AisleUpdateCopyWith(
    AisleUpdate value,
    $Res Function(AisleUpdate) then,
  ) = _$AisleUpdateCopyWithImpl<$Res, AisleUpdate>;
  @useResult
  $Res call({String name, int order});
}

/// @nodoc
class _$AisleUpdateCopyWithImpl<$Res, $Val extends AisleUpdate>
    implements $AisleUpdateCopyWith<$Res> {
  _$AisleUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AisleUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? order = null}) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            order: null == order
                ? _value.order
                : order // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AisleUpdateImplCopyWith<$Res>
    implements $AisleUpdateCopyWith<$Res> {
  factory _$$AisleUpdateImplCopyWith(
    _$AisleUpdateImpl value,
    $Res Function(_$AisleUpdateImpl) then,
  ) = __$$AisleUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, int order});
}

/// @nodoc
class __$$AisleUpdateImplCopyWithImpl<$Res>
    extends _$AisleUpdateCopyWithImpl<$Res, _$AisleUpdateImpl>
    implements _$$AisleUpdateImplCopyWith<$Res> {
  __$$AisleUpdateImplCopyWithImpl(
    _$AisleUpdateImpl _value,
    $Res Function(_$AisleUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AisleUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? order = null}) {
    return _then(
      _$AisleUpdateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        order: null == order
            ? _value.order
            : order // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AisleUpdateImpl implements _AisleUpdate {
  const _$AisleUpdateImpl({required this.name, required this.order});

  factory _$AisleUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$AisleUpdateImplFromJson(json);

  @override
  final String name;
  @override
  final int order;

  @override
  String toString() {
    return 'AisleUpdate(name: $name, order: $order)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AisleUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.order, order) || other.order == order));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, order);

  /// Create a copy of AisleUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AisleUpdateImplCopyWith<_$AisleUpdateImpl> get copyWith =>
      __$$AisleUpdateImplCopyWithImpl<_$AisleUpdateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AisleUpdateImplToJson(this);
  }
}

abstract class _AisleUpdate implements AisleUpdate {
  const factory _AisleUpdate({
    required final String name,
    required final int order,
  }) = _$AisleUpdateImpl;

  factory _AisleUpdate.fromJson(Map<String, dynamic> json) =
      _$AisleUpdateImpl.fromJson;

  @override
  String get name;
  @override
  int get order;

  /// Create a copy of AisleUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AisleUpdateImplCopyWith<_$AisleUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AisleOut _$AisleOutFromJson(Map<String, dynamic> json) {
  return _AisleOut.fromJson(json);
}

/// @nodoc
mixin _$AisleOut {
  String get id => throw _privateConstructorUsedError;
  String get storeId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this AisleOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AisleOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AisleOutCopyWith<AisleOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AisleOutCopyWith<$Res> {
  factory $AisleOutCopyWith(AisleOut value, $Res Function(AisleOut) then) =
      _$AisleOutCopyWithImpl<$Res, AisleOut>;
  @useResult
  $Res call({
    String id,
    String storeId,
    String name,
    int order,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$AisleOutCopyWithImpl<$Res, $Val extends AisleOut>
    implements $AisleOutCopyWith<$Res> {
  _$AisleOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AisleOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? storeId = null,
    Object? name = null,
    Object? order = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            storeId: null == storeId
                ? _value.storeId
                : storeId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            order: null == order
                ? _value.order
                : order // ignore: cast_nullable_to_non_nullable
                      as int,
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
abstract class _$$AisleOutImplCopyWith<$Res>
    implements $AisleOutCopyWith<$Res> {
  factory _$$AisleOutImplCopyWith(
    _$AisleOutImpl value,
    $Res Function(_$AisleOutImpl) then,
  ) = __$$AisleOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String storeId,
    String name,
    int order,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$AisleOutImplCopyWithImpl<$Res>
    extends _$AisleOutCopyWithImpl<$Res, _$AisleOutImpl>
    implements _$$AisleOutImplCopyWith<$Res> {
  __$$AisleOutImplCopyWithImpl(
    _$AisleOutImpl _value,
    $Res Function(_$AisleOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AisleOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? storeId = null,
    Object? name = null,
    Object? order = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$AisleOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        storeId: null == storeId
            ? _value.storeId
            : storeId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        order: null == order
            ? _value.order
            : order // ignore: cast_nullable_to_non_nullable
                  as int,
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
class _$AisleOutImpl implements _AisleOut {
  const _$AisleOutImpl({
    required this.id,
    required this.storeId,
    required this.name,
    required this.order,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.updatedAt,
  });

  factory _$AisleOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$AisleOutImplFromJson(json);

  @override
  final String id;
  @override
  final String storeId;
  @override
  final String name;
  @override
  final int order;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'AisleOut(id: $id, storeId: $storeId, name: $name, order: $order, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AisleOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, storeId, name, order, createdAt, updatedAt);

  /// Create a copy of AisleOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AisleOutImplCopyWith<_$AisleOutImpl> get copyWith =>
      __$$AisleOutImplCopyWithImpl<_$AisleOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AisleOutImplToJson(this);
  }
}

abstract class _AisleOut implements AisleOut {
  const factory _AisleOut({
    required final String id,
    required final String storeId,
    required final String name,
    required final int order,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? updatedAt,
  }) = _$AisleOutImpl;

  factory _AisleOut.fromJson(Map<String, dynamic> json) =
      _$AisleOutImpl.fromJson;

  @override
  String get id;
  @override
  String get storeId;
  @override
  String get name;
  @override
  int get order;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt;

  /// Create a copy of AisleOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AisleOutImplCopyWith<_$AisleOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AisleCategoryEntry _$AisleCategoryEntryFromJson(Map<String, dynamic> json) {
  return _AisleCategoryEntry.fromJson(json);
}

/// @nodoc
mixin _$AisleCategoryEntry {
  String get aisleId => throw _privateConstructorUsedError;
  String get aisleName => throw _privateConstructorUsedError;
  List<String> get categoryIds => throw _privateConstructorUsedError;

  /// Serializes this AisleCategoryEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AisleCategoryEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AisleCategoryEntryCopyWith<AisleCategoryEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AisleCategoryEntryCopyWith<$Res> {
  factory $AisleCategoryEntryCopyWith(
    AisleCategoryEntry value,
    $Res Function(AisleCategoryEntry) then,
  ) = _$AisleCategoryEntryCopyWithImpl<$Res, AisleCategoryEntry>;
  @useResult
  $Res call({String aisleId, String aisleName, List<String> categoryIds});
}

/// @nodoc
class _$AisleCategoryEntryCopyWithImpl<$Res, $Val extends AisleCategoryEntry>
    implements $AisleCategoryEntryCopyWith<$Res> {
  _$AisleCategoryEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AisleCategoryEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? aisleId = null,
    Object? aisleName = null,
    Object? categoryIds = null,
  }) {
    return _then(
      _value.copyWith(
            aisleId: null == aisleId
                ? _value.aisleId
                : aisleId // ignore: cast_nullable_to_non_nullable
                      as String,
            aisleName: null == aisleName
                ? _value.aisleName
                : aisleName // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryIds: null == categoryIds
                ? _value.categoryIds
                : categoryIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AisleCategoryEntryImplCopyWith<$Res>
    implements $AisleCategoryEntryCopyWith<$Res> {
  factory _$$AisleCategoryEntryImplCopyWith(
    _$AisleCategoryEntryImpl value,
    $Res Function(_$AisleCategoryEntryImpl) then,
  ) = __$$AisleCategoryEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String aisleId, String aisleName, List<String> categoryIds});
}

/// @nodoc
class __$$AisleCategoryEntryImplCopyWithImpl<$Res>
    extends _$AisleCategoryEntryCopyWithImpl<$Res, _$AisleCategoryEntryImpl>
    implements _$$AisleCategoryEntryImplCopyWith<$Res> {
  __$$AisleCategoryEntryImplCopyWithImpl(
    _$AisleCategoryEntryImpl _value,
    $Res Function(_$AisleCategoryEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AisleCategoryEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? aisleId = null,
    Object? aisleName = null,
    Object? categoryIds = null,
  }) {
    return _then(
      _$AisleCategoryEntryImpl(
        aisleId: null == aisleId
            ? _value.aisleId
            : aisleId // ignore: cast_nullable_to_non_nullable
                  as String,
        aisleName: null == aisleName
            ? _value.aisleName
            : aisleName // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryIds: null == categoryIds
            ? _value._categoryIds
            : categoryIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AisleCategoryEntryImpl implements _AisleCategoryEntry {
  const _$AisleCategoryEntryImpl({
    required this.aisleId,
    required this.aisleName,
    final List<String> categoryIds = const <String>[],
  }) : _categoryIds = categoryIds;

  factory _$AisleCategoryEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$AisleCategoryEntryImplFromJson(json);

  @override
  final String aisleId;
  @override
  final String aisleName;
  final List<String> _categoryIds;
  @override
  @JsonKey()
  List<String> get categoryIds {
    if (_categoryIds is EqualUnmodifiableListView) return _categoryIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categoryIds);
  }

  @override
  String toString() {
    return 'AisleCategoryEntry(aisleId: $aisleId, aisleName: $aisleName, categoryIds: $categoryIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AisleCategoryEntryImpl &&
            (identical(other.aisleId, aisleId) || other.aisleId == aisleId) &&
            (identical(other.aisleName, aisleName) ||
                other.aisleName == aisleName) &&
            const DeepCollectionEquality().equals(
              other._categoryIds,
              _categoryIds,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    aisleId,
    aisleName,
    const DeepCollectionEquality().hash(_categoryIds),
  );

  /// Create a copy of AisleCategoryEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AisleCategoryEntryImplCopyWith<_$AisleCategoryEntryImpl> get copyWith =>
      __$$AisleCategoryEntryImplCopyWithImpl<_$AisleCategoryEntryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AisleCategoryEntryImplToJson(this);
  }
}

abstract class _AisleCategoryEntry implements AisleCategoryEntry {
  const factory _AisleCategoryEntry({
    required final String aisleId,
    required final String aisleName,
    final List<String> categoryIds,
  }) = _$AisleCategoryEntryImpl;

  factory _AisleCategoryEntry.fromJson(Map<String, dynamic> json) =
      _$AisleCategoryEntryImpl.fromJson;

  @override
  String get aisleId;
  @override
  String get aisleName;
  @override
  List<String> get categoryIds;

  /// Create a copy of AisleCategoryEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AisleCategoryEntryImplCopyWith<_$AisleCategoryEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StoreCategoryMapping _$StoreCategoryMappingFromJson(Map<String, dynamic> json) {
  return _StoreCategoryMapping.fromJson(json);
}

/// @nodoc
mixin _$StoreCategoryMapping {
  String get storeId => throw _privateConstructorUsedError;
  List<AisleCategoryEntry> get mappings => throw _privateConstructorUsedError;

  /// Serializes this StoreCategoryMapping to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StoreCategoryMapping
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StoreCategoryMappingCopyWith<StoreCategoryMapping> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoreCategoryMappingCopyWith<$Res> {
  factory $StoreCategoryMappingCopyWith(
    StoreCategoryMapping value,
    $Res Function(StoreCategoryMapping) then,
  ) = _$StoreCategoryMappingCopyWithImpl<$Res, StoreCategoryMapping>;
  @useResult
  $Res call({String storeId, List<AisleCategoryEntry> mappings});
}

/// @nodoc
class _$StoreCategoryMappingCopyWithImpl<
  $Res,
  $Val extends StoreCategoryMapping
>
    implements $StoreCategoryMappingCopyWith<$Res> {
  _$StoreCategoryMappingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoreCategoryMapping
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? storeId = null, Object? mappings = null}) {
    return _then(
      _value.copyWith(
            storeId: null == storeId
                ? _value.storeId
                : storeId // ignore: cast_nullable_to_non_nullable
                      as String,
            mappings: null == mappings
                ? _value.mappings
                : mappings // ignore: cast_nullable_to_non_nullable
                      as List<AisleCategoryEntry>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StoreCategoryMappingImplCopyWith<$Res>
    implements $StoreCategoryMappingCopyWith<$Res> {
  factory _$$StoreCategoryMappingImplCopyWith(
    _$StoreCategoryMappingImpl value,
    $Res Function(_$StoreCategoryMappingImpl) then,
  ) = __$$StoreCategoryMappingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String storeId, List<AisleCategoryEntry> mappings});
}

/// @nodoc
class __$$StoreCategoryMappingImplCopyWithImpl<$Res>
    extends _$StoreCategoryMappingCopyWithImpl<$Res, _$StoreCategoryMappingImpl>
    implements _$$StoreCategoryMappingImplCopyWith<$Res> {
  __$$StoreCategoryMappingImplCopyWithImpl(
    _$StoreCategoryMappingImpl _value,
    $Res Function(_$StoreCategoryMappingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoreCategoryMapping
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? storeId = null, Object? mappings = null}) {
    return _then(
      _$StoreCategoryMappingImpl(
        storeId: null == storeId
            ? _value.storeId
            : storeId // ignore: cast_nullable_to_non_nullable
                  as String,
        mappings: null == mappings
            ? _value._mappings
            : mappings // ignore: cast_nullable_to_non_nullable
                  as List<AisleCategoryEntry>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$StoreCategoryMappingImpl implements _StoreCategoryMapping {
  const _$StoreCategoryMappingImpl({
    required this.storeId,
    final List<AisleCategoryEntry> mappings = const <AisleCategoryEntry>[],
  }) : _mappings = mappings;

  factory _$StoreCategoryMappingImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoreCategoryMappingImplFromJson(json);

  @override
  final String storeId;
  final List<AisleCategoryEntry> _mappings;
  @override
  @JsonKey()
  List<AisleCategoryEntry> get mappings {
    if (_mappings is EqualUnmodifiableListView) return _mappings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mappings);
  }

  @override
  String toString() {
    return 'StoreCategoryMapping(storeId: $storeId, mappings: $mappings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoreCategoryMappingImpl &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            const DeepCollectionEquality().equals(other._mappings, _mappings));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    storeId,
    const DeepCollectionEquality().hash(_mappings),
  );

  /// Create a copy of StoreCategoryMapping
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoreCategoryMappingImplCopyWith<_$StoreCategoryMappingImpl>
  get copyWith =>
      __$$StoreCategoryMappingImplCopyWithImpl<_$StoreCategoryMappingImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StoreCategoryMappingImplToJson(this);
  }
}

abstract class _StoreCategoryMapping implements StoreCategoryMapping {
  const factory _StoreCategoryMapping({
    required final String storeId,
    final List<AisleCategoryEntry> mappings,
  }) = _$StoreCategoryMappingImpl;

  factory _StoreCategoryMapping.fromJson(Map<String, dynamic> json) =
      _$StoreCategoryMappingImpl.fromJson;

  @override
  String get storeId;
  @override
  List<AisleCategoryEntry> get mappings;

  /// Create a copy of StoreCategoryMapping
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoreCategoryMappingImplCopyWith<_$StoreCategoryMappingImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ShoppingListCreate _$ShoppingListCreateFromJson(Map<String, dynamic> json) {
  return _ShoppingListCreate.fromJson(json);
}

/// @nodoc
mixin _$ShoppingListCreate {
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get storeId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get budget => throw _privateConstructorUsedError;
  String? get templateId => throw _privateConstructorUsedError;
  String? get defaultCategory => throw _privateConstructorUsedError;

  /// Serializes this ShoppingListCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingListCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingListCreateCopyWith<ShoppingListCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingListCreateCopyWith<$Res> {
  factory $ShoppingListCreateCopyWith(
    ShoppingListCreate value,
    $Res Function(ShoppingListCreate) then,
  ) = _$ShoppingListCreateCopyWithImpl<$Res, ShoppingListCreate>;
  @useResult
  $Res call({
    String name,
    String? description,
    String? storeId,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? budget,
    String? templateId,
    String? defaultCategory,
  });
}

/// @nodoc
class _$ShoppingListCreateCopyWithImpl<$Res, $Val extends ShoppingListCreate>
    implements $ShoppingListCreateCopyWith<$Res> {
  _$ShoppingListCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingListCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = freezed,
    Object? storeId = freezed,
    Object? budget = freezed,
    Object? templateId = freezed,
    Object? defaultCategory = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            storeId: freezed == storeId
                ? _value.storeId
                : storeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            budget: freezed == budget
                ? _value.budget
                : budget // ignore: cast_nullable_to_non_nullable
                      as num?,
            templateId: freezed == templateId
                ? _value.templateId
                : templateId // ignore: cast_nullable_to_non_nullable
                      as String?,
            defaultCategory: freezed == defaultCategory
                ? _value.defaultCategory
                : defaultCategory // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingListCreateImplCopyWith<$Res>
    implements $ShoppingListCreateCopyWith<$Res> {
  factory _$$ShoppingListCreateImplCopyWith(
    _$ShoppingListCreateImpl value,
    $Res Function(_$ShoppingListCreateImpl) then,
  ) = __$$ShoppingListCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String? description,
    String? storeId,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? budget,
    String? templateId,
    String? defaultCategory,
  });
}

/// @nodoc
class __$$ShoppingListCreateImplCopyWithImpl<$Res>
    extends _$ShoppingListCreateCopyWithImpl<$Res, _$ShoppingListCreateImpl>
    implements _$$ShoppingListCreateImplCopyWith<$Res> {
  __$$ShoppingListCreateImplCopyWithImpl(
    _$ShoppingListCreateImpl _value,
    $Res Function(_$ShoppingListCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingListCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = freezed,
    Object? storeId = freezed,
    Object? budget = freezed,
    Object? templateId = freezed,
    Object? defaultCategory = freezed,
  }) {
    return _then(
      _$ShoppingListCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        storeId: freezed == storeId
            ? _value.storeId
            : storeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        budget: freezed == budget
            ? _value.budget
            : budget // ignore: cast_nullable_to_non_nullable
                  as num?,
        templateId: freezed == templateId
            ? _value.templateId
            : templateId // ignore: cast_nullable_to_non_nullable
                  as String?,
        defaultCategory: freezed == defaultCategory
            ? _value.defaultCategory
            : defaultCategory // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShoppingListCreateImpl implements _ShoppingListCreate {
  const _$ShoppingListCreateImpl({
    required this.name,
    this.description,
    this.storeId,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.budget,
    this.templateId,
    this.defaultCategory,
  });

  factory _$ShoppingListCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingListCreateImplFromJson(json);

  @override
  final String name;
  @override
  final String? description;
  @override
  final String? storeId;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? budget;
  @override
  final String? templateId;
  @override
  final String? defaultCategory;

  @override
  String toString() {
    return 'ShoppingListCreate(name: $name, description: $description, storeId: $storeId, budget: $budget, templateId: $templateId, defaultCategory: $defaultCategory)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingListCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.budget, budget) || other.budget == budget) &&
            (identical(other.templateId, templateId) ||
                other.templateId == templateId) &&
            (identical(other.defaultCategory, defaultCategory) ||
                other.defaultCategory == defaultCategory));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    description,
    storeId,
    budget,
    templateId,
    defaultCategory,
  );

  /// Create a copy of ShoppingListCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingListCreateImplCopyWith<_$ShoppingListCreateImpl> get copyWith =>
      __$$ShoppingListCreateImplCopyWithImpl<_$ShoppingListCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingListCreateImplToJson(this);
  }
}

abstract class _ShoppingListCreate implements ShoppingListCreate {
  const factory _ShoppingListCreate({
    required final String name,
    final String? description,
    final String? storeId,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? budget,
    final String? templateId,
    final String? defaultCategory,
  }) = _$ShoppingListCreateImpl;

  factory _ShoppingListCreate.fromJson(Map<String, dynamic> json) =
      _$ShoppingListCreateImpl.fromJson;

  @override
  String get name;
  @override
  String? get description;
  @override
  String? get storeId;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get budget;
  @override
  String? get templateId;
  @override
  String? get defaultCategory;

  /// Create a copy of ShoppingListCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingListCreateImplCopyWith<_$ShoppingListCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShoppingListUpdate _$ShoppingListUpdateFromJson(Map<String, dynamic> json) {
  return _ShoppingListUpdate.fromJson(json);
}

/// @nodoc
mixin _$ShoppingListUpdate {
  String? get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get storeId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get budget => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableShoppingListStatusFromJson,
    toJson: _nullableShoppingListStatusToJson,
  )
  ShoppingListStatus? get status => throw _privateConstructorUsedError;

  /// Serializes this ShoppingListUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingListUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingListUpdateCopyWith<ShoppingListUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingListUpdateCopyWith<$Res> {
  factory $ShoppingListUpdateCopyWith(
    ShoppingListUpdate value,
    $Res Function(ShoppingListUpdate) then,
  ) = _$ShoppingListUpdateCopyWithImpl<$Res, ShoppingListUpdate>;
  @useResult
  $Res call({
    String? name,
    String? description,
    String? storeId,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? budget,
    @JsonKey(
      fromJson: _nullableShoppingListStatusFromJson,
      toJson: _nullableShoppingListStatusToJson,
    )
    ShoppingListStatus? status,
  });
}

/// @nodoc
class _$ShoppingListUpdateCopyWithImpl<$Res, $Val extends ShoppingListUpdate>
    implements $ShoppingListUpdateCopyWith<$Res> {
  _$ShoppingListUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingListUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? description = freezed,
    Object? storeId = freezed,
    Object? budget = freezed,
    Object? status = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            storeId: freezed == storeId
                ? _value.storeId
                : storeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            budget: freezed == budget
                ? _value.budget
                : budget // ignore: cast_nullable_to_non_nullable
                      as num?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as ShoppingListStatus?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingListUpdateImplCopyWith<$Res>
    implements $ShoppingListUpdateCopyWith<$Res> {
  factory _$$ShoppingListUpdateImplCopyWith(
    _$ShoppingListUpdateImpl value,
    $Res Function(_$ShoppingListUpdateImpl) then,
  ) = __$$ShoppingListUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    String? description,
    String? storeId,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? budget,
    @JsonKey(
      fromJson: _nullableShoppingListStatusFromJson,
      toJson: _nullableShoppingListStatusToJson,
    )
    ShoppingListStatus? status,
  });
}

/// @nodoc
class __$$ShoppingListUpdateImplCopyWithImpl<$Res>
    extends _$ShoppingListUpdateCopyWithImpl<$Res, _$ShoppingListUpdateImpl>
    implements _$$ShoppingListUpdateImplCopyWith<$Res> {
  __$$ShoppingListUpdateImplCopyWithImpl(
    _$ShoppingListUpdateImpl _value,
    $Res Function(_$ShoppingListUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingListUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? description = freezed,
    Object? storeId = freezed,
    Object? budget = freezed,
    Object? status = freezed,
  }) {
    return _then(
      _$ShoppingListUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        storeId: freezed == storeId
            ? _value.storeId
            : storeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        budget: freezed == budget
            ? _value.budget
            : budget // ignore: cast_nullable_to_non_nullable
                  as num?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ShoppingListStatus?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShoppingListUpdateImpl implements _ShoppingListUpdate {
  const _$ShoppingListUpdateImpl({
    this.name,
    this.description,
    this.storeId,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.budget,
    @JsonKey(
      fromJson: _nullableShoppingListStatusFromJson,
      toJson: _nullableShoppingListStatusToJson,
    )
    this.status,
  });

  factory _$ShoppingListUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingListUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  final String? description;
  @override
  final String? storeId;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? budget;
  @override
  @JsonKey(
    fromJson: _nullableShoppingListStatusFromJson,
    toJson: _nullableShoppingListStatusToJson,
  )
  final ShoppingListStatus? status;

  @override
  String toString() {
    return 'ShoppingListUpdate(name: $name, description: $description, storeId: $storeId, budget: $budget, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingListUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.budget, budget) || other.budget == budget) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, description, storeId, budget, status);

  /// Create a copy of ShoppingListUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingListUpdateImplCopyWith<_$ShoppingListUpdateImpl> get copyWith =>
      __$$ShoppingListUpdateImplCopyWithImpl<_$ShoppingListUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingListUpdateImplToJson(this);
  }
}

abstract class _ShoppingListUpdate implements ShoppingListUpdate {
  const factory _ShoppingListUpdate({
    final String? name,
    final String? description,
    final String? storeId,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? budget,
    @JsonKey(
      fromJson: _nullableShoppingListStatusFromJson,
      toJson: _nullableShoppingListStatusToJson,
    )
    final ShoppingListStatus? status,
  }) = _$ShoppingListUpdateImpl;

  factory _ShoppingListUpdate.fromJson(Map<String, dynamic> json) =
      _$ShoppingListUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  String? get description;
  @override
  String? get storeId;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get budget;
  @override
  @JsonKey(
    fromJson: _nullableShoppingListStatusFromJson,
    toJson: _nullableShoppingListStatusToJson,
  )
  ShoppingListStatus? get status;

  /// Create a copy of ShoppingListUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingListUpdateImplCopyWith<_$ShoppingListUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShoppingListOut _$ShoppingListOutFromJson(Map<String, dynamic> json) {
  return _ShoppingListOut.fromJson(json);
}

/// @nodoc
mixin _$ShoppingListOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: ShoppingListStatus.fromJson,
    toJson: _shoppingListStatusToJson,
  )
  ShoppingListStatus get status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get budget => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get spent => throw _privateConstructorUsedError;
  String? get storeId => throw _privateConstructorUsedError;
  StoreOut? get store => throw _privateConstructorUsedError;
  List<ShoppingItemOut> get items => throw _privateConstructorUsedError;
  int get itemCount => throw _privateConstructorUsedError;
  int get checkedCount => throw _privateConstructorUsedError;
  String? get defaultCategory => throw _privateConstructorUsedError;
  bool get isTemplate => throw _privateConstructorUsedError;
  String? get sourceTemplateId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get estimatedTotal => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get actualTotal => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get completedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ShoppingListOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingListOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingListOutCopyWith<ShoppingListOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingListOutCopyWith<$Res> {
  factory $ShoppingListOutCopyWith(
    ShoppingListOut value,
    $Res Function(ShoppingListOut) then,
  ) = _$ShoppingListOutCopyWithImpl<$Res, ShoppingListOut>;
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    @JsonKey(
      fromJson: ShoppingListStatus.fromJson,
      toJson: _shoppingListStatusToJson,
    )
    ShoppingListStatus status,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? budget,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? spent,
    String? storeId,
    StoreOut? store,
    List<ShoppingItemOut> items,
    int itemCount,
    int checkedCount,
    String? defaultCategory,
    bool isTemplate,
    String? sourceTemplateId,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? estimatedTotal,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? actualTotal,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? completedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  });

  $StoreOutCopyWith<$Res>? get store;
}

/// @nodoc
class _$ShoppingListOutCopyWithImpl<$Res, $Val extends ShoppingListOut>
    implements $ShoppingListOutCopyWith<$Res> {
  _$ShoppingListOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingListOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? status = null,
    Object? budget = freezed,
    Object? spent = freezed,
    Object? storeId = freezed,
    Object? store = freezed,
    Object? items = null,
    Object? itemCount = null,
    Object? checkedCount = null,
    Object? defaultCategory = freezed,
    Object? isTemplate = null,
    Object? sourceTemplateId = freezed,
    Object? estimatedTotal = freezed,
    Object? actualTotal = freezed,
    Object? completedAt = freezed,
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
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as ShoppingListStatus,
            budget: freezed == budget
                ? _value.budget
                : budget // ignore: cast_nullable_to_non_nullable
                      as num?,
            spent: freezed == spent
                ? _value.spent
                : spent // ignore: cast_nullable_to_non_nullable
                      as num?,
            storeId: freezed == storeId
                ? _value.storeId
                : storeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            store: freezed == store
                ? _value.store
                : store // ignore: cast_nullable_to_non_nullable
                      as StoreOut?,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<ShoppingItemOut>,
            itemCount: null == itemCount
                ? _value.itemCount
                : itemCount // ignore: cast_nullable_to_non_nullable
                      as int,
            checkedCount: null == checkedCount
                ? _value.checkedCount
                : checkedCount // ignore: cast_nullable_to_non_nullable
                      as int,
            defaultCategory: freezed == defaultCategory
                ? _value.defaultCategory
                : defaultCategory // ignore: cast_nullable_to_non_nullable
                      as String?,
            isTemplate: null == isTemplate
                ? _value.isTemplate
                : isTemplate // ignore: cast_nullable_to_non_nullable
                      as bool,
            sourceTemplateId: freezed == sourceTemplateId
                ? _value.sourceTemplateId
                : sourceTemplateId // ignore: cast_nullable_to_non_nullable
                      as String?,
            estimatedTotal: freezed == estimatedTotal
                ? _value.estimatedTotal
                : estimatedTotal // ignore: cast_nullable_to_non_nullable
                      as num?,
            actualTotal: freezed == actualTotal
                ? _value.actualTotal
                : actualTotal // ignore: cast_nullable_to_non_nullable
                      as num?,
            completedAt: freezed == completedAt
                ? _value.completedAt
                : completedAt // ignore: cast_nullable_to_non_nullable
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

  /// Create a copy of ShoppingListOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StoreOutCopyWith<$Res>? get store {
    if (_value.store == null) {
      return null;
    }

    return $StoreOutCopyWith<$Res>(_value.store!, (value) {
      return _then(_value.copyWith(store: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ShoppingListOutImplCopyWith<$Res>
    implements $ShoppingListOutCopyWith<$Res> {
  factory _$$ShoppingListOutImplCopyWith(
    _$ShoppingListOutImpl value,
    $Res Function(_$ShoppingListOutImpl) then,
  ) = __$$ShoppingListOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    @JsonKey(
      fromJson: ShoppingListStatus.fromJson,
      toJson: _shoppingListStatusToJson,
    )
    ShoppingListStatus status,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? budget,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? spent,
    String? storeId,
    StoreOut? store,
    List<ShoppingItemOut> items,
    int itemCount,
    int checkedCount,
    String? defaultCategory,
    bool isTemplate,
    String? sourceTemplateId,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? estimatedTotal,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? actualTotal,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? completedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  });

  @override
  $StoreOutCopyWith<$Res>? get store;
}

/// @nodoc
class __$$ShoppingListOutImplCopyWithImpl<$Res>
    extends _$ShoppingListOutCopyWithImpl<$Res, _$ShoppingListOutImpl>
    implements _$$ShoppingListOutImplCopyWith<$Res> {
  __$$ShoppingListOutImplCopyWithImpl(
    _$ShoppingListOutImpl _value,
    $Res Function(_$ShoppingListOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingListOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? status = null,
    Object? budget = freezed,
    Object? spent = freezed,
    Object? storeId = freezed,
    Object? store = freezed,
    Object? items = null,
    Object? itemCount = null,
    Object? checkedCount = null,
    Object? defaultCategory = freezed,
    Object? isTemplate = null,
    Object? sourceTemplateId = freezed,
    Object? estimatedTotal = freezed,
    Object? actualTotal = freezed,
    Object? completedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$ShoppingListOutImpl(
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
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ShoppingListStatus,
        budget: freezed == budget
            ? _value.budget
            : budget // ignore: cast_nullable_to_non_nullable
                  as num?,
        spent: freezed == spent
            ? _value.spent
            : spent // ignore: cast_nullable_to_non_nullable
                  as num?,
        storeId: freezed == storeId
            ? _value.storeId
            : storeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        store: freezed == store
            ? _value.store
            : store // ignore: cast_nullable_to_non_nullable
                  as StoreOut?,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<ShoppingItemOut>,
        itemCount: null == itemCount
            ? _value.itemCount
            : itemCount // ignore: cast_nullable_to_non_nullable
                  as int,
        checkedCount: null == checkedCount
            ? _value.checkedCount
            : checkedCount // ignore: cast_nullable_to_non_nullable
                  as int,
        defaultCategory: freezed == defaultCategory
            ? _value.defaultCategory
            : defaultCategory // ignore: cast_nullable_to_non_nullable
                  as String?,
        isTemplate: null == isTemplate
            ? _value.isTemplate
            : isTemplate // ignore: cast_nullable_to_non_nullable
                  as bool,
        sourceTemplateId: freezed == sourceTemplateId
            ? _value.sourceTemplateId
            : sourceTemplateId // ignore: cast_nullable_to_non_nullable
                  as String?,
        estimatedTotal: freezed == estimatedTotal
            ? _value.estimatedTotal
            : estimatedTotal // ignore: cast_nullable_to_non_nullable
                  as num?,
        actualTotal: freezed == actualTotal
            ? _value.actualTotal
            : actualTotal // ignore: cast_nullable_to_non_nullable
                  as num?,
        completedAt: freezed == completedAt
            ? _value.completedAt
            : completedAt // ignore: cast_nullable_to_non_nullable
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

@JsonSerializable(explicitToJson: true)
class _$ShoppingListOutImpl implements _ShoppingListOut {
  const _$ShoppingListOutImpl({
    required this.id,
    required this.name,
    this.description,
    @JsonKey(
      fromJson: ShoppingListStatus.fromJson,
      toJson: _shoppingListStatusToJson,
    )
    required this.status,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.budget,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.spent,
    this.storeId,
    this.store,
    final List<ShoppingItemOut> items = const <ShoppingItemOut>[],
    this.itemCount = 0,
    this.checkedCount = 0,
    this.defaultCategory,
    this.isTemplate = false,
    this.sourceTemplateId,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.estimatedTotal,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.actualTotal,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.completedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.updatedAt,
  }) : _items = items;

  factory _$ShoppingListOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingListOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  @override
  @JsonKey(
    fromJson: ShoppingListStatus.fromJson,
    toJson: _shoppingListStatusToJson,
  )
  final ShoppingListStatus status;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? budget;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? spent;
  @override
  final String? storeId;
  @override
  final StoreOut? store;
  final List<ShoppingItemOut> _items;
  @override
  @JsonKey()
  List<ShoppingItemOut> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final int itemCount;
  @override
  @JsonKey()
  final int checkedCount;
  @override
  final String? defaultCategory;
  @override
  @JsonKey()
  final bool isTemplate;
  @override
  final String? sourceTemplateId;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? estimatedTotal;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? actualTotal;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? completedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ShoppingListOut(id: $id, name: $name, description: $description, status: $status, budget: $budget, spent: $spent, storeId: $storeId, store: $store, items: $items, itemCount: $itemCount, checkedCount: $checkedCount, defaultCategory: $defaultCategory, isTemplate: $isTemplate, sourceTemplateId: $sourceTemplateId, estimatedTotal: $estimatedTotal, actualTotal: $actualTotal, completedAt: $completedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingListOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.budget, budget) || other.budget == budget) &&
            (identical(other.spent, spent) || other.spent == spent) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.store, store) || other.store == store) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.itemCount, itemCount) ||
                other.itemCount == itemCount) &&
            (identical(other.checkedCount, checkedCount) ||
                other.checkedCount == checkedCount) &&
            (identical(other.defaultCategory, defaultCategory) ||
                other.defaultCategory == defaultCategory) &&
            (identical(other.isTemplate, isTemplate) ||
                other.isTemplate == isTemplate) &&
            (identical(other.sourceTemplateId, sourceTemplateId) ||
                other.sourceTemplateId == sourceTemplateId) &&
            (identical(other.estimatedTotal, estimatedTotal) ||
                other.estimatedTotal == estimatedTotal) &&
            (identical(other.actualTotal, actualTotal) ||
                other.actualTotal == actualTotal) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    name,
    description,
    status,
    budget,
    spent,
    storeId,
    store,
    const DeepCollectionEquality().hash(_items),
    itemCount,
    checkedCount,
    defaultCategory,
    isTemplate,
    sourceTemplateId,
    estimatedTotal,
    actualTotal,
    completedAt,
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of ShoppingListOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingListOutImplCopyWith<_$ShoppingListOutImpl> get copyWith =>
      __$$ShoppingListOutImplCopyWithImpl<_$ShoppingListOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingListOutImplToJson(this);
  }
}

abstract class _ShoppingListOut implements ShoppingListOut {
  const factory _ShoppingListOut({
    required final String id,
    required final String name,
    final String? description,
    @JsonKey(
      fromJson: ShoppingListStatus.fromJson,
      toJson: _shoppingListStatusToJson,
    )
    required final ShoppingListStatus status,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? budget,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? spent,
    final String? storeId,
    final StoreOut? store,
    final List<ShoppingItemOut> items,
    final int itemCount,
    final int checkedCount,
    final String? defaultCategory,
    final bool isTemplate,
    final String? sourceTemplateId,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? estimatedTotal,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? actualTotal,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? completedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? updatedAt,
  }) = _$ShoppingListOutImpl;

  factory _ShoppingListOut.fromJson(Map<String, dynamic> json) =
      _$ShoppingListOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get description;
  @override
  @JsonKey(
    fromJson: ShoppingListStatus.fromJson,
    toJson: _shoppingListStatusToJson,
  )
  ShoppingListStatus get status;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get budget;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get spent;
  @override
  String? get storeId;
  @override
  StoreOut? get store;
  @override
  List<ShoppingItemOut> get items;
  @override
  int get itemCount;
  @override
  int get checkedCount;
  @override
  String? get defaultCategory;
  @override
  bool get isTemplate;
  @override
  String? get sourceTemplateId;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get estimatedTotal;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get actualTotal;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get completedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt;

  /// Create a copy of ShoppingListOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingListOutImplCopyWith<_$ShoppingListOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShoppingListPaginatedResult _$ShoppingListPaginatedResultFromJson(
  Map<String, dynamic> json,
) {
  return _ShoppingListPaginatedResult.fromJson(json);
}

/// @nodoc
mixin _$ShoppingListPaginatedResult {
  List<ShoppingListOut> get items => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;

  /// Serializes this ShoppingListPaginatedResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingListPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingListPaginatedResultCopyWith<ShoppingListPaginatedResult>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingListPaginatedResultCopyWith<$Res> {
  factory $ShoppingListPaginatedResultCopyWith(
    ShoppingListPaginatedResult value,
    $Res Function(ShoppingListPaginatedResult) then,
  ) =
      _$ShoppingListPaginatedResultCopyWithImpl<
        $Res,
        ShoppingListPaginatedResult
      >;
  @useResult
  $Res call({List<ShoppingListOut> items, int total, int page, int pageSize});
}

/// @nodoc
class _$ShoppingListPaginatedResultCopyWithImpl<
  $Res,
  $Val extends ShoppingListPaginatedResult
>
    implements $ShoppingListPaginatedResultCopyWith<$Res> {
  _$ShoppingListPaginatedResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingListPaginatedResult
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
                      as List<ShoppingListOut>,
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
abstract class _$$ShoppingListPaginatedResultImplCopyWith<$Res>
    implements $ShoppingListPaginatedResultCopyWith<$Res> {
  factory _$$ShoppingListPaginatedResultImplCopyWith(
    _$ShoppingListPaginatedResultImpl value,
    $Res Function(_$ShoppingListPaginatedResultImpl) then,
  ) = __$$ShoppingListPaginatedResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ShoppingListOut> items, int total, int page, int pageSize});
}

/// @nodoc
class __$$ShoppingListPaginatedResultImplCopyWithImpl<$Res>
    extends
        _$ShoppingListPaginatedResultCopyWithImpl<
          $Res,
          _$ShoppingListPaginatedResultImpl
        >
    implements _$$ShoppingListPaginatedResultImplCopyWith<$Res> {
  __$$ShoppingListPaginatedResultImplCopyWithImpl(
    _$ShoppingListPaginatedResultImpl _value,
    $Res Function(_$ShoppingListPaginatedResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingListPaginatedResult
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
      _$ShoppingListPaginatedResultImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<ShoppingListOut>,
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

@JsonSerializable(explicitToJson: true)
class _$ShoppingListPaginatedResultImpl
    implements _ShoppingListPaginatedResult {
  const _$ShoppingListPaginatedResultImpl({
    final List<ShoppingListOut> items = const <ShoppingListOut>[],
    required this.total,
    required this.page,
    required this.pageSize,
  }) : _items = items;

  factory _$ShoppingListPaginatedResultImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$ShoppingListPaginatedResultImplFromJson(json);

  final List<ShoppingListOut> _items;
  @override
  @JsonKey()
  List<ShoppingListOut> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int total;
  @override
  final int page;
  @override
  final int pageSize;

  @override
  String toString() {
    return 'ShoppingListPaginatedResult(items: $items, total: $total, page: $page, pageSize: $pageSize)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingListPaginatedResultImpl &&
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

  /// Create a copy of ShoppingListPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingListPaginatedResultImplCopyWith<_$ShoppingListPaginatedResultImpl>
  get copyWith =>
      __$$ShoppingListPaginatedResultImplCopyWithImpl<
        _$ShoppingListPaginatedResultImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingListPaginatedResultImplToJson(this);
  }
}

abstract class _ShoppingListPaginatedResult
    implements ShoppingListPaginatedResult {
  const factory _ShoppingListPaginatedResult({
    final List<ShoppingListOut> items,
    required final int total,
    required final int page,
    required final int pageSize,
  }) = _$ShoppingListPaginatedResultImpl;

  factory _ShoppingListPaginatedResult.fromJson(Map<String, dynamic> json) =
      _$ShoppingListPaginatedResultImpl.fromJson;

  @override
  List<ShoppingListOut> get items;
  @override
  int get total;
  @override
  int get page;
  @override
  int get pageSize;

  /// Create a copy of ShoppingListPaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingListPaginatedResultImplCopyWith<_$ShoppingListPaginatedResultImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ShoppingListQuery _$ShoppingListQueryFromJson(Map<String, dynamic> json) {
  return _ShoppingListQuery.fromJson(json);
}

/// @nodoc
mixin _$ShoppingListQuery {
  @JsonKey(
    fromJson: _nullableShoppingListStatusFromJson,
    toJson: _nullableShoppingListStatusToJson,
  )
  ShoppingListStatus? get status => throw _privateConstructorUsedError;
  String? get search => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;
  int? get pageSize => throw _privateConstructorUsedError;

  /// Serializes this ShoppingListQuery to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingListQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingListQueryCopyWith<ShoppingListQuery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingListQueryCopyWith<$Res> {
  factory $ShoppingListQueryCopyWith(
    ShoppingListQuery value,
    $Res Function(ShoppingListQuery) then,
  ) = _$ShoppingListQueryCopyWithImpl<$Res, ShoppingListQuery>;
  @useResult
  $Res call({
    @JsonKey(
      fromJson: _nullableShoppingListStatusFromJson,
      toJson: _nullableShoppingListStatusToJson,
    )
    ShoppingListStatus? status,
    String? search,
    int? page,
    int? pageSize,
  });
}

/// @nodoc
class _$ShoppingListQueryCopyWithImpl<$Res, $Val extends ShoppingListQuery>
    implements $ShoppingListQueryCopyWith<$Res> {
  _$ShoppingListQueryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingListQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? search = freezed,
    Object? page = freezed,
    Object? pageSize = freezed,
  }) {
    return _then(
      _value.copyWith(
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as ShoppingListStatus?,
            search: freezed == search
                ? _value.search
                : search // ignore: cast_nullable_to_non_nullable
                      as String?,
            page: freezed == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int?,
            pageSize: freezed == pageSize
                ? _value.pageSize
                : pageSize // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingListQueryImplCopyWith<$Res>
    implements $ShoppingListQueryCopyWith<$Res> {
  factory _$$ShoppingListQueryImplCopyWith(
    _$ShoppingListQueryImpl value,
    $Res Function(_$ShoppingListQueryImpl) then,
  ) = __$$ShoppingListQueryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(
      fromJson: _nullableShoppingListStatusFromJson,
      toJson: _nullableShoppingListStatusToJson,
    )
    ShoppingListStatus? status,
    String? search,
    int? page,
    int? pageSize,
  });
}

/// @nodoc
class __$$ShoppingListQueryImplCopyWithImpl<$Res>
    extends _$ShoppingListQueryCopyWithImpl<$Res, _$ShoppingListQueryImpl>
    implements _$$ShoppingListQueryImplCopyWith<$Res> {
  __$$ShoppingListQueryImplCopyWithImpl(
    _$ShoppingListQueryImpl _value,
    $Res Function(_$ShoppingListQueryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingListQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? search = freezed,
    Object? page = freezed,
    Object? pageSize = freezed,
  }) {
    return _then(
      _$ShoppingListQueryImpl(
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ShoppingListStatus?,
        search: freezed == search
            ? _value.search
            : search // ignore: cast_nullable_to_non_nullable
                  as String?,
        page: freezed == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int?,
        pageSize: freezed == pageSize
            ? _value.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShoppingListQueryImpl extends _ShoppingListQuery {
  const _$ShoppingListQueryImpl({
    @JsonKey(
      fromJson: _nullableShoppingListStatusFromJson,
      toJson: _nullableShoppingListStatusToJson,
    )
    this.status,
    this.search,
    this.page,
    this.pageSize,
  }) : super._();

  factory _$ShoppingListQueryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingListQueryImplFromJson(json);

  @override
  @JsonKey(
    fromJson: _nullableShoppingListStatusFromJson,
    toJson: _nullableShoppingListStatusToJson,
  )
  final ShoppingListStatus? status;
  @override
  final String? search;
  @override
  final int? page;
  @override
  final int? pageSize;

  @override
  String toString() {
    return 'ShoppingListQuery(status: $status, search: $search, page: $page, pageSize: $pageSize)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingListQueryImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, search, page, pageSize);

  /// Create a copy of ShoppingListQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingListQueryImplCopyWith<_$ShoppingListQueryImpl> get copyWith =>
      __$$ShoppingListQueryImplCopyWithImpl<_$ShoppingListQueryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingListQueryImplToJson(this);
  }
}

abstract class _ShoppingListQuery extends ShoppingListQuery {
  const factory _ShoppingListQuery({
    @JsonKey(
      fromJson: _nullableShoppingListStatusFromJson,
      toJson: _nullableShoppingListStatusToJson,
    )
    final ShoppingListStatus? status,
    final String? search,
    final int? page,
    final int? pageSize,
  }) = _$ShoppingListQueryImpl;
  const _ShoppingListQuery._() : super._();

  factory _ShoppingListQuery.fromJson(Map<String, dynamic> json) =
      _$ShoppingListQueryImpl.fromJson;

  @override
  @JsonKey(
    fromJson: _nullableShoppingListStatusFromJson,
    toJson: _nullableShoppingListStatusToJson,
  )
  ShoppingListStatus? get status;
  @override
  String? get search;
  @override
  int? get page;
  @override
  int? get pageSize;

  /// Create a copy of ShoppingListQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingListQueryImplCopyWith<_$ShoppingListQueryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShoppingItemCreate _$ShoppingItemCreateFromJson(Map<String, dynamic> json) {
  return _ShoppingItemCreate.fromJson(json);
}

/// @nodoc
mixin _$ShoppingItemCreate {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity => throw _privateConstructorUsedError;
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  PantryUnit get unit => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get linkedFoodItemId => throw _privateConstructorUsedError;
  String? get linkedSupplyItemId => throw _privateConstructorUsedError;
  List<String> get storeIds => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get estimatedPrice => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;

  /// Serializes this ShoppingItemCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingItemCreateCopyWith<ShoppingItemCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingItemCreateCopyWith<$Res> {
  factory $ShoppingItemCreateCopyWith(
    ShoppingItemCreate value,
    $Res Function(ShoppingItemCreate) then,
  ) = _$ShoppingItemCreateCopyWithImpl<$Res, ShoppingItemCreate>;
  @useResult
  $Res call({
    String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    PantryUnit unit,
    String? categoryId,
    String? notes,
    String? linkedFoodItemId,
    String? linkedSupplyItemId,
    List<String> storeIds,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? estimatedPrice,
    String? category,
  });
}

/// @nodoc
class _$ShoppingItemCreateCopyWithImpl<$Res, $Val extends ShoppingItemCreate>
    implements $ShoppingItemCreateCopyWith<$Res> {
  _$ShoppingItemCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? categoryId = freezed,
    Object? notes = freezed,
    Object? linkedFoodItemId = freezed,
    Object? linkedSupplyItemId = freezed,
    Object? storeIds = null,
    Object? estimatedPrice = freezed,
    Object? category = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as num,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as PantryUnit,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            linkedFoodItemId: freezed == linkedFoodItemId
                ? _value.linkedFoodItemId
                : linkedFoodItemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            linkedSupplyItemId: freezed == linkedSupplyItemId
                ? _value.linkedSupplyItemId
                : linkedSupplyItemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            storeIds: null == storeIds
                ? _value.storeIds
                : storeIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            estimatedPrice: freezed == estimatedPrice
                ? _value.estimatedPrice
                : estimatedPrice // ignore: cast_nullable_to_non_nullable
                      as num?,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingItemCreateImplCopyWith<$Res>
    implements $ShoppingItemCreateCopyWith<$Res> {
  factory _$$ShoppingItemCreateImplCopyWith(
    _$ShoppingItemCreateImpl value,
    $Res Function(_$ShoppingItemCreateImpl) then,
  ) = __$$ShoppingItemCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    PantryUnit unit,
    String? categoryId,
    String? notes,
    String? linkedFoodItemId,
    String? linkedSupplyItemId,
    List<String> storeIds,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? estimatedPrice,
    String? category,
  });
}

/// @nodoc
class __$$ShoppingItemCreateImplCopyWithImpl<$Res>
    extends _$ShoppingItemCreateCopyWithImpl<$Res, _$ShoppingItemCreateImpl>
    implements _$$ShoppingItemCreateImplCopyWith<$Res> {
  __$$ShoppingItemCreateImplCopyWithImpl(
    _$ShoppingItemCreateImpl _value,
    $Res Function(_$ShoppingItemCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? categoryId = freezed,
    Object? notes = freezed,
    Object? linkedFoodItemId = freezed,
    Object? linkedSupplyItemId = freezed,
    Object? storeIds = null,
    Object? estimatedPrice = freezed,
    Object? category = freezed,
  }) {
    return _then(
      _$ShoppingItemCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as num,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as PantryUnit,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        linkedFoodItemId: freezed == linkedFoodItemId
            ? _value.linkedFoodItemId
            : linkedFoodItemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        linkedSupplyItemId: freezed == linkedSupplyItemId
            ? _value.linkedSupplyItemId
            : linkedSupplyItemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        storeIds: null == storeIds
            ? _value._storeIds
            : storeIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        estimatedPrice: freezed == estimatedPrice
            ? _value.estimatedPrice
            : estimatedPrice // ignore: cast_nullable_to_non_nullable
                  as num?,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShoppingItemCreateImpl implements _ShoppingItemCreate {
  const _$ShoppingItemCreateImpl({
    required this.name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required this.unit,
    this.categoryId,
    this.notes,
    this.linkedFoodItemId,
    this.linkedSupplyItemId,
    final List<String> storeIds = const <String>[],
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.estimatedPrice,
    this.category,
  }) : _storeIds = storeIds;

  factory _$ShoppingItemCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingItemCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  final num quantity;
  @override
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  final PantryUnit unit;
  @override
  final String? categoryId;
  @override
  final String? notes;
  @override
  final String? linkedFoodItemId;
  @override
  final String? linkedSupplyItemId;
  final List<String> _storeIds;
  @override
  @JsonKey()
  List<String> get storeIds {
    if (_storeIds is EqualUnmodifiableListView) return _storeIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_storeIds);
  }

  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? estimatedPrice;
  @override
  final String? category;

  @override
  String toString() {
    return 'ShoppingItemCreate(name: $name, quantity: $quantity, unit: $unit, categoryId: $categoryId, notes: $notes, linkedFoodItemId: $linkedFoodItemId, linkedSupplyItemId: $linkedSupplyItemId, storeIds: $storeIds, estimatedPrice: $estimatedPrice, category: $category)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingItemCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.linkedFoodItemId, linkedFoodItemId) ||
                other.linkedFoodItemId == linkedFoodItemId) &&
            (identical(other.linkedSupplyItemId, linkedSupplyItemId) ||
                other.linkedSupplyItemId == linkedSupplyItemId) &&
            const DeepCollectionEquality().equals(other._storeIds, _storeIds) &&
            (identical(other.estimatedPrice, estimatedPrice) ||
                other.estimatedPrice == estimatedPrice) &&
            (identical(other.category, category) ||
                other.category == category));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    quantity,
    unit,
    categoryId,
    notes,
    linkedFoodItemId,
    linkedSupplyItemId,
    const DeepCollectionEquality().hash(_storeIds),
    estimatedPrice,
    category,
  );

  /// Create a copy of ShoppingItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingItemCreateImplCopyWith<_$ShoppingItemCreateImpl> get copyWith =>
      __$$ShoppingItemCreateImplCopyWithImpl<_$ShoppingItemCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingItemCreateImplToJson(this);
  }
}

abstract class _ShoppingItemCreate implements ShoppingItemCreate {
  const factory _ShoppingItemCreate({
    required final String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    required final num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required final PantryUnit unit,
    final String? categoryId,
    final String? notes,
    final String? linkedFoodItemId,
    final String? linkedSupplyItemId,
    final List<String> storeIds,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? estimatedPrice,
    final String? category,
  }) = _$ShoppingItemCreateImpl;

  factory _ShoppingItemCreate.fromJson(Map<String, dynamic> json) =
      _$ShoppingItemCreateImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity;
  @override
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  PantryUnit get unit;
  @override
  String? get categoryId;
  @override
  String? get notes;
  @override
  String? get linkedFoodItemId;
  @override
  String? get linkedSupplyItemId;
  @override
  List<String> get storeIds;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get estimatedPrice;
  @override
  String? get category;

  /// Create a copy of ShoppingItemCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingItemCreateImplCopyWith<_$ShoppingItemCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShoppingItemUpdate _$ShoppingItemUpdateFromJson(Map<String, dynamic> json) {
  return _ShoppingItemUpdate.fromJson(json);
}

/// @nodoc
mixin _$ShoppingItemUpdate {
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get quantity => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullablePantryUnitFromJson,
    toJson: _nullablePantryUnitToJson,
  )
  PantryUnit? get unit => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableShoppingItemStatusFromJson,
    toJson: _nullableShoppingItemStatusToJson,
  )
  ShoppingItemStatus? get status => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get linkedFoodItemId => throw _privateConstructorUsedError;
  String? get linkedSupplyItemId => throw _privateConstructorUsedError;
  List<String>? get storeIds => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get estimatedPrice => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get actualPrice => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get actualQuantity => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;

  /// Serializes this ShoppingItemUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingItemUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingItemUpdateCopyWith<ShoppingItemUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingItemUpdateCopyWith<$Res> {
  factory $ShoppingItemUpdateCopyWith(
    ShoppingItemUpdate value,
    $Res Function(ShoppingItemUpdate) then,
  ) = _$ShoppingItemUpdateCopyWithImpl<$Res, ShoppingItemUpdate>;
  @useResult
  $Res call({
    String? name,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? quantity,
    @JsonKey(
      fromJson: _nullablePantryUnitFromJson,
      toJson: _nullablePantryUnitToJson,
    )
    PantryUnit? unit,
    @JsonKey(
      fromJson: _nullableShoppingItemStatusFromJson,
      toJson: _nullableShoppingItemStatusToJson,
    )
    ShoppingItemStatus? status,
    String? notes,
    String? linkedFoodItemId,
    String? linkedSupplyItemId,
    List<String>? storeIds,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? estimatedPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? actualPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? actualQuantity,
    String? category,
  });
}

/// @nodoc
class _$ShoppingItemUpdateCopyWithImpl<$Res, $Val extends ShoppingItemUpdate>
    implements $ShoppingItemUpdateCopyWith<$Res> {
  _$ShoppingItemUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingItemUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? quantity = freezed,
    Object? unit = freezed,
    Object? status = freezed,
    Object? notes = freezed,
    Object? linkedFoodItemId = freezed,
    Object? linkedSupplyItemId = freezed,
    Object? storeIds = freezed,
    Object? estimatedPrice = freezed,
    Object? actualPrice = freezed,
    Object? actualQuantity = freezed,
    Object? category = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            quantity: freezed == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as num?,
            unit: freezed == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as PantryUnit?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as ShoppingItemStatus?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            linkedFoodItemId: freezed == linkedFoodItemId
                ? _value.linkedFoodItemId
                : linkedFoodItemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            linkedSupplyItemId: freezed == linkedSupplyItemId
                ? _value.linkedSupplyItemId
                : linkedSupplyItemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            storeIds: freezed == storeIds
                ? _value.storeIds
                : storeIds // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            estimatedPrice: freezed == estimatedPrice
                ? _value.estimatedPrice
                : estimatedPrice // ignore: cast_nullable_to_non_nullable
                      as num?,
            actualPrice: freezed == actualPrice
                ? _value.actualPrice
                : actualPrice // ignore: cast_nullable_to_non_nullable
                      as num?,
            actualQuantity: freezed == actualQuantity
                ? _value.actualQuantity
                : actualQuantity // ignore: cast_nullable_to_non_nullable
                      as num?,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingItemUpdateImplCopyWith<$Res>
    implements $ShoppingItemUpdateCopyWith<$Res> {
  factory _$$ShoppingItemUpdateImplCopyWith(
    _$ShoppingItemUpdateImpl value,
    $Res Function(_$ShoppingItemUpdateImpl) then,
  ) = __$$ShoppingItemUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? quantity,
    @JsonKey(
      fromJson: _nullablePantryUnitFromJson,
      toJson: _nullablePantryUnitToJson,
    )
    PantryUnit? unit,
    @JsonKey(
      fromJson: _nullableShoppingItemStatusFromJson,
      toJson: _nullableShoppingItemStatusToJson,
    )
    ShoppingItemStatus? status,
    String? notes,
    String? linkedFoodItemId,
    String? linkedSupplyItemId,
    List<String>? storeIds,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? estimatedPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? actualPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? actualQuantity,
    String? category,
  });
}

/// @nodoc
class __$$ShoppingItemUpdateImplCopyWithImpl<$Res>
    extends _$ShoppingItemUpdateCopyWithImpl<$Res, _$ShoppingItemUpdateImpl>
    implements _$$ShoppingItemUpdateImplCopyWith<$Res> {
  __$$ShoppingItemUpdateImplCopyWithImpl(
    _$ShoppingItemUpdateImpl _value,
    $Res Function(_$ShoppingItemUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingItemUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? quantity = freezed,
    Object? unit = freezed,
    Object? status = freezed,
    Object? notes = freezed,
    Object? linkedFoodItemId = freezed,
    Object? linkedSupplyItemId = freezed,
    Object? storeIds = freezed,
    Object? estimatedPrice = freezed,
    Object? actualPrice = freezed,
    Object? actualQuantity = freezed,
    Object? category = freezed,
  }) {
    return _then(
      _$ShoppingItemUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        quantity: freezed == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as num?,
        unit: freezed == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as PantryUnit?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ShoppingItemStatus?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        linkedFoodItemId: freezed == linkedFoodItemId
            ? _value.linkedFoodItemId
            : linkedFoodItemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        linkedSupplyItemId: freezed == linkedSupplyItemId
            ? _value.linkedSupplyItemId
            : linkedSupplyItemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        storeIds: freezed == storeIds
            ? _value._storeIds
            : storeIds // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        estimatedPrice: freezed == estimatedPrice
            ? _value.estimatedPrice
            : estimatedPrice // ignore: cast_nullable_to_non_nullable
                  as num?,
        actualPrice: freezed == actualPrice
            ? _value.actualPrice
            : actualPrice // ignore: cast_nullable_to_non_nullable
                  as num?,
        actualQuantity: freezed == actualQuantity
            ? _value.actualQuantity
            : actualQuantity // ignore: cast_nullable_to_non_nullable
                  as num?,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShoppingItemUpdateImpl implements _ShoppingItemUpdate {
  const _$ShoppingItemUpdateImpl({
    this.name,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.quantity,
    @JsonKey(
      fromJson: _nullablePantryUnitFromJson,
      toJson: _nullablePantryUnitToJson,
    )
    this.unit,
    @JsonKey(
      fromJson: _nullableShoppingItemStatusFromJson,
      toJson: _nullableShoppingItemStatusToJson,
    )
    this.status,
    this.notes,
    this.linkedFoodItemId,
    this.linkedSupplyItemId,
    final List<String>? storeIds,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.estimatedPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.actualPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.actualQuantity,
    this.category,
  }) : _storeIds = storeIds;

  factory _$ShoppingItemUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingItemUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? quantity;
  @override
  @JsonKey(
    fromJson: _nullablePantryUnitFromJson,
    toJson: _nullablePantryUnitToJson,
  )
  final PantryUnit? unit;
  @override
  @JsonKey(
    fromJson: _nullableShoppingItemStatusFromJson,
    toJson: _nullableShoppingItemStatusToJson,
  )
  final ShoppingItemStatus? status;
  @override
  final String? notes;
  @override
  final String? linkedFoodItemId;
  @override
  final String? linkedSupplyItemId;
  final List<String>? _storeIds;
  @override
  List<String>? get storeIds {
    final value = _storeIds;
    if (value == null) return null;
    if (_storeIds is EqualUnmodifiableListView) return _storeIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? estimatedPrice;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? actualPrice;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? actualQuantity;
  @override
  final String? category;

  @override
  String toString() {
    return 'ShoppingItemUpdate(name: $name, quantity: $quantity, unit: $unit, status: $status, notes: $notes, linkedFoodItemId: $linkedFoodItemId, linkedSupplyItemId: $linkedSupplyItemId, storeIds: $storeIds, estimatedPrice: $estimatedPrice, actualPrice: $actualPrice, actualQuantity: $actualQuantity, category: $category)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingItemUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.linkedFoodItemId, linkedFoodItemId) ||
                other.linkedFoodItemId == linkedFoodItemId) &&
            (identical(other.linkedSupplyItemId, linkedSupplyItemId) ||
                other.linkedSupplyItemId == linkedSupplyItemId) &&
            const DeepCollectionEquality().equals(other._storeIds, _storeIds) &&
            (identical(other.estimatedPrice, estimatedPrice) ||
                other.estimatedPrice == estimatedPrice) &&
            (identical(other.actualPrice, actualPrice) ||
                other.actualPrice == actualPrice) &&
            (identical(other.actualQuantity, actualQuantity) ||
                other.actualQuantity == actualQuantity) &&
            (identical(other.category, category) ||
                other.category == category));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    quantity,
    unit,
    status,
    notes,
    linkedFoodItemId,
    linkedSupplyItemId,
    const DeepCollectionEquality().hash(_storeIds),
    estimatedPrice,
    actualPrice,
    actualQuantity,
    category,
  );

  /// Create a copy of ShoppingItemUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingItemUpdateImplCopyWith<_$ShoppingItemUpdateImpl> get copyWith =>
      __$$ShoppingItemUpdateImplCopyWithImpl<_$ShoppingItemUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingItemUpdateImplToJson(this);
  }
}

abstract class _ShoppingItemUpdate implements ShoppingItemUpdate {
  const factory _ShoppingItemUpdate({
    final String? name,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? quantity,
    @JsonKey(
      fromJson: _nullablePantryUnitFromJson,
      toJson: _nullablePantryUnitToJson,
    )
    final PantryUnit? unit,
    @JsonKey(
      fromJson: _nullableShoppingItemStatusFromJson,
      toJson: _nullableShoppingItemStatusToJson,
    )
    final ShoppingItemStatus? status,
    final String? notes,
    final String? linkedFoodItemId,
    final String? linkedSupplyItemId,
    final List<String>? storeIds,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? estimatedPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? actualPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? actualQuantity,
    final String? category,
  }) = _$ShoppingItemUpdateImpl;

  factory _ShoppingItemUpdate.fromJson(Map<String, dynamic> json) =
      _$ShoppingItemUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get quantity;
  @override
  @JsonKey(
    fromJson: _nullablePantryUnitFromJson,
    toJson: _nullablePantryUnitToJson,
  )
  PantryUnit? get unit;
  @override
  @JsonKey(
    fromJson: _nullableShoppingItemStatusFromJson,
    toJson: _nullableShoppingItemStatusToJson,
  )
  ShoppingItemStatus? get status;
  @override
  String? get notes;
  @override
  String? get linkedFoodItemId;
  @override
  String? get linkedSupplyItemId;
  @override
  List<String>? get storeIds;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get estimatedPrice;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get actualPrice;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get actualQuantity;
  @override
  String? get category;

  /// Create a copy of ShoppingItemUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingItemUpdateImplCopyWith<_$ShoppingItemUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShoppingItemOut _$ShoppingItemOutFromJson(Map<String, dynamic> json) {
  return _ShoppingItemOut.fromJson(json);
}

/// @nodoc
mixin _$ShoppingItemOut {
  String get id => throw _privateConstructorUsedError;
  String? get listId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _pantryUnitFromJsonOrPiece, toJson: _pantryUnitToJson)
  PantryUnit get unit => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'checked',
    fromJson: _shoppingItemStatusFromChecked,
    toJson: _shoppingItemStatusCheckedToJson,
  )
  ShoppingItemStatus get status => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get linkedFoodItemId => throw _privateConstructorUsedError;
  String? get linkedSupplyItemId => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  String? get aisleId => throw _privateConstructorUsedError;
  List<StoreOut> get stores => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get estimatedPrice => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get actualPrice => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get actualQuantity => throw _privateConstructorUsedError;
  String? get photoPath => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  String? get origin => throw _privateConstructorUsedError;
  ShoppingFoodItemSummary? get foodItem => throw _privateConstructorUsedError;
  ShoppingSuppliesItemSummary? get suppliesItem =>
      throw _privateConstructorUsedError;
  String? get sourceItemId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ShoppingItemOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingItemOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingItemOutCopyWith<ShoppingItemOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingItemOutCopyWith<$Res> {
  factory $ShoppingItemOutCopyWith(
    ShoppingItemOut value,
    $Res Function(ShoppingItemOut) then,
  ) = _$ShoppingItemOutCopyWithImpl<$Res, ShoppingItemOut>;
  @useResult
  $Res call({
    String id,
    String? listId,
    String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    @JsonKey(fromJson: _pantryUnitFromJsonOrPiece, toJson: _pantryUnitToJson)
    PantryUnit unit,
    @JsonKey(
      name: 'checked',
      fromJson: _shoppingItemStatusFromChecked,
      toJson: _shoppingItemStatusCheckedToJson,
    )
    ShoppingItemStatus status,
    String? notes,
    String? linkedFoodItemId,
    String? linkedSupplyItemId,
    String? categoryId,
    String? aisleId,
    List<StoreOut> stores,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? estimatedPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? actualPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? actualQuantity,
    String? photoPath,
    String? category,
    String? origin,
    ShoppingFoodItemSummary? foodItem,
    ShoppingSuppliesItemSummary? suppliesItem,
    String? sourceItemId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  });

  $ShoppingFoodItemSummaryCopyWith<$Res>? get foodItem;
  $ShoppingSuppliesItemSummaryCopyWith<$Res>? get suppliesItem;
}

/// @nodoc
class _$ShoppingItemOutCopyWithImpl<$Res, $Val extends ShoppingItemOut>
    implements $ShoppingItemOutCopyWith<$Res> {
  _$ShoppingItemOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingItemOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? listId = freezed,
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? status = null,
    Object? notes = freezed,
    Object? linkedFoodItemId = freezed,
    Object? linkedSupplyItemId = freezed,
    Object? categoryId = freezed,
    Object? aisleId = freezed,
    Object? stores = null,
    Object? estimatedPrice = freezed,
    Object? actualPrice = freezed,
    Object? actualQuantity = freezed,
    Object? photoPath = freezed,
    Object? category = freezed,
    Object? origin = freezed,
    Object? foodItem = freezed,
    Object? suppliesItem = freezed,
    Object? sourceItemId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            listId: freezed == listId
                ? _value.listId
                : listId // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as num,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as PantryUnit,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as ShoppingItemStatus,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            linkedFoodItemId: freezed == linkedFoodItemId
                ? _value.linkedFoodItemId
                : linkedFoodItemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            linkedSupplyItemId: freezed == linkedSupplyItemId
                ? _value.linkedSupplyItemId
                : linkedSupplyItemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            aisleId: freezed == aisleId
                ? _value.aisleId
                : aisleId // ignore: cast_nullable_to_non_nullable
                      as String?,
            stores: null == stores
                ? _value.stores
                : stores // ignore: cast_nullable_to_non_nullable
                      as List<StoreOut>,
            estimatedPrice: freezed == estimatedPrice
                ? _value.estimatedPrice
                : estimatedPrice // ignore: cast_nullable_to_non_nullable
                      as num?,
            actualPrice: freezed == actualPrice
                ? _value.actualPrice
                : actualPrice // ignore: cast_nullable_to_non_nullable
                      as num?,
            actualQuantity: freezed == actualQuantity
                ? _value.actualQuantity
                : actualQuantity // ignore: cast_nullable_to_non_nullable
                      as num?,
            photoPath: freezed == photoPath
                ? _value.photoPath
                : photoPath // ignore: cast_nullable_to_non_nullable
                      as String?,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
            origin: freezed == origin
                ? _value.origin
                : origin // ignore: cast_nullable_to_non_nullable
                      as String?,
            foodItem: freezed == foodItem
                ? _value.foodItem
                : foodItem // ignore: cast_nullable_to_non_nullable
                      as ShoppingFoodItemSummary?,
            suppliesItem: freezed == suppliesItem
                ? _value.suppliesItem
                : suppliesItem // ignore: cast_nullable_to_non_nullable
                      as ShoppingSuppliesItemSummary?,
            sourceItemId: freezed == sourceItemId
                ? _value.sourceItemId
                : sourceItemId // ignore: cast_nullable_to_non_nullable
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

  /// Create a copy of ShoppingItemOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ShoppingFoodItemSummaryCopyWith<$Res>? get foodItem {
    if (_value.foodItem == null) {
      return null;
    }

    return $ShoppingFoodItemSummaryCopyWith<$Res>(_value.foodItem!, (value) {
      return _then(_value.copyWith(foodItem: value) as $Val);
    });
  }

  /// Create a copy of ShoppingItemOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ShoppingSuppliesItemSummaryCopyWith<$Res>? get suppliesItem {
    if (_value.suppliesItem == null) {
      return null;
    }

    return $ShoppingSuppliesItemSummaryCopyWith<$Res>(_value.suppliesItem!, (
      value,
    ) {
      return _then(_value.copyWith(suppliesItem: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ShoppingItemOutImplCopyWith<$Res>
    implements $ShoppingItemOutCopyWith<$Res> {
  factory _$$ShoppingItemOutImplCopyWith(
    _$ShoppingItemOutImpl value,
    $Res Function(_$ShoppingItemOutImpl) then,
  ) = __$$ShoppingItemOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? listId,
    String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    @JsonKey(fromJson: _pantryUnitFromJsonOrPiece, toJson: _pantryUnitToJson)
    PantryUnit unit,
    @JsonKey(
      name: 'checked',
      fromJson: _shoppingItemStatusFromChecked,
      toJson: _shoppingItemStatusCheckedToJson,
    )
    ShoppingItemStatus status,
    String? notes,
    String? linkedFoodItemId,
    String? linkedSupplyItemId,
    String? categoryId,
    String? aisleId,
    List<StoreOut> stores,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? estimatedPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? actualPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? actualQuantity,
    String? photoPath,
    String? category,
    String? origin,
    ShoppingFoodItemSummary? foodItem,
    ShoppingSuppliesItemSummary? suppliesItem,
    String? sourceItemId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  });

  @override
  $ShoppingFoodItemSummaryCopyWith<$Res>? get foodItem;
  @override
  $ShoppingSuppliesItemSummaryCopyWith<$Res>? get suppliesItem;
}

/// @nodoc
class __$$ShoppingItemOutImplCopyWithImpl<$Res>
    extends _$ShoppingItemOutCopyWithImpl<$Res, _$ShoppingItemOutImpl>
    implements _$$ShoppingItemOutImplCopyWith<$Res> {
  __$$ShoppingItemOutImplCopyWithImpl(
    _$ShoppingItemOutImpl _value,
    $Res Function(_$ShoppingItemOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingItemOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? listId = freezed,
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? status = null,
    Object? notes = freezed,
    Object? linkedFoodItemId = freezed,
    Object? linkedSupplyItemId = freezed,
    Object? categoryId = freezed,
    Object? aisleId = freezed,
    Object? stores = null,
    Object? estimatedPrice = freezed,
    Object? actualPrice = freezed,
    Object? actualQuantity = freezed,
    Object? photoPath = freezed,
    Object? category = freezed,
    Object? origin = freezed,
    Object? foodItem = freezed,
    Object? suppliesItem = freezed,
    Object? sourceItemId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$ShoppingItemOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        listId: freezed == listId
            ? _value.listId
            : listId // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as num,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as PantryUnit,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ShoppingItemStatus,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        linkedFoodItemId: freezed == linkedFoodItemId
            ? _value.linkedFoodItemId
            : linkedFoodItemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        linkedSupplyItemId: freezed == linkedSupplyItemId
            ? _value.linkedSupplyItemId
            : linkedSupplyItemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        aisleId: freezed == aisleId
            ? _value.aisleId
            : aisleId // ignore: cast_nullable_to_non_nullable
                  as String?,
        stores: null == stores
            ? _value._stores
            : stores // ignore: cast_nullable_to_non_nullable
                  as List<StoreOut>,
        estimatedPrice: freezed == estimatedPrice
            ? _value.estimatedPrice
            : estimatedPrice // ignore: cast_nullable_to_non_nullable
                  as num?,
        actualPrice: freezed == actualPrice
            ? _value.actualPrice
            : actualPrice // ignore: cast_nullable_to_non_nullable
                  as num?,
        actualQuantity: freezed == actualQuantity
            ? _value.actualQuantity
            : actualQuantity // ignore: cast_nullable_to_non_nullable
                  as num?,
        photoPath: freezed == photoPath
            ? _value.photoPath
            : photoPath // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        origin: freezed == origin
            ? _value.origin
            : origin // ignore: cast_nullable_to_non_nullable
                  as String?,
        foodItem: freezed == foodItem
            ? _value.foodItem
            : foodItem // ignore: cast_nullable_to_non_nullable
                  as ShoppingFoodItemSummary?,
        suppliesItem: freezed == suppliesItem
            ? _value.suppliesItem
            : suppliesItem // ignore: cast_nullable_to_non_nullable
                  as ShoppingSuppliesItemSummary?,
        sourceItemId: freezed == sourceItemId
            ? _value.sourceItemId
            : sourceItemId // ignore: cast_nullable_to_non_nullable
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

@JsonSerializable(explicitToJson: true)
class _$ShoppingItemOutImpl implements _ShoppingItemOut {
  const _$ShoppingItemOutImpl({
    required this.id,
    this.listId,
    required this.name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.quantity,
    @JsonKey(fromJson: _pantryUnitFromJsonOrPiece, toJson: _pantryUnitToJson)
    required this.unit,
    @JsonKey(
      name: 'checked',
      fromJson: _shoppingItemStatusFromChecked,
      toJson: _shoppingItemStatusCheckedToJson,
    )
    required this.status,
    this.notes,
    this.linkedFoodItemId,
    this.linkedSupplyItemId,
    this.categoryId,
    this.aisleId,
    final List<StoreOut> stores = const <StoreOut>[],
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.estimatedPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.actualPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.actualQuantity,
    this.photoPath,
    this.category,
    this.origin,
    this.foodItem,
    this.suppliesItem,
    this.sourceItemId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.updatedAt,
  }) : _stores = stores;

  factory _$ShoppingItemOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingItemOutImplFromJson(json);

  @override
  final String id;
  @override
  final String? listId;
  @override
  final String name;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  final num quantity;
  @override
  @JsonKey(fromJson: _pantryUnitFromJsonOrPiece, toJson: _pantryUnitToJson)
  final PantryUnit unit;
  @override
  @JsonKey(
    name: 'checked',
    fromJson: _shoppingItemStatusFromChecked,
    toJson: _shoppingItemStatusCheckedToJson,
  )
  final ShoppingItemStatus status;
  @override
  final String? notes;
  @override
  final String? linkedFoodItemId;
  @override
  final String? linkedSupplyItemId;
  @override
  final String? categoryId;
  @override
  final String? aisleId;
  final List<StoreOut> _stores;
  @override
  @JsonKey()
  List<StoreOut> get stores {
    if (_stores is EqualUnmodifiableListView) return _stores;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stores);
  }

  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? estimatedPrice;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? actualPrice;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? actualQuantity;
  @override
  final String? photoPath;
  @override
  final String? category;
  @override
  final String? origin;
  @override
  final ShoppingFoodItemSummary? foodItem;
  @override
  final ShoppingSuppliesItemSummary? suppliesItem;
  @override
  final String? sourceItemId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ShoppingItemOut(id: $id, listId: $listId, name: $name, quantity: $quantity, unit: $unit, status: $status, notes: $notes, linkedFoodItemId: $linkedFoodItemId, linkedSupplyItemId: $linkedSupplyItemId, categoryId: $categoryId, aisleId: $aisleId, stores: $stores, estimatedPrice: $estimatedPrice, actualPrice: $actualPrice, actualQuantity: $actualQuantity, photoPath: $photoPath, category: $category, origin: $origin, foodItem: $foodItem, suppliesItem: $suppliesItem, sourceItemId: $sourceItemId, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingItemOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.listId, listId) || other.listId == listId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.linkedFoodItemId, linkedFoodItemId) ||
                other.linkedFoodItemId == linkedFoodItemId) &&
            (identical(other.linkedSupplyItemId, linkedSupplyItemId) ||
                other.linkedSupplyItemId == linkedSupplyItemId) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.aisleId, aisleId) || other.aisleId == aisleId) &&
            const DeepCollectionEquality().equals(other._stores, _stores) &&
            (identical(other.estimatedPrice, estimatedPrice) ||
                other.estimatedPrice == estimatedPrice) &&
            (identical(other.actualPrice, actualPrice) ||
                other.actualPrice == actualPrice) &&
            (identical(other.actualQuantity, actualQuantity) ||
                other.actualQuantity == actualQuantity) &&
            (identical(other.photoPath, photoPath) ||
                other.photoPath == photoPath) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.origin, origin) || other.origin == origin) &&
            (identical(other.foodItem, foodItem) ||
                other.foodItem == foodItem) &&
            (identical(other.suppliesItem, suppliesItem) ||
                other.suppliesItem == suppliesItem) &&
            (identical(other.sourceItemId, sourceItemId) ||
                other.sourceItemId == sourceItemId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    listId,
    name,
    quantity,
    unit,
    status,
    notes,
    linkedFoodItemId,
    linkedSupplyItemId,
    categoryId,
    aisleId,
    const DeepCollectionEquality().hash(_stores),
    estimatedPrice,
    actualPrice,
    actualQuantity,
    photoPath,
    category,
    origin,
    foodItem,
    suppliesItem,
    sourceItemId,
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of ShoppingItemOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingItemOutImplCopyWith<_$ShoppingItemOutImpl> get copyWith =>
      __$$ShoppingItemOutImplCopyWithImpl<_$ShoppingItemOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingItemOutImplToJson(this);
  }
}

abstract class _ShoppingItemOut implements ShoppingItemOut {
  const factory _ShoppingItemOut({
    required final String id,
    final String? listId,
    required final String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    required final num quantity,
    @JsonKey(fromJson: _pantryUnitFromJsonOrPiece, toJson: _pantryUnitToJson)
    required final PantryUnit unit,
    @JsonKey(
      name: 'checked',
      fromJson: _shoppingItemStatusFromChecked,
      toJson: _shoppingItemStatusCheckedToJson,
    )
    required final ShoppingItemStatus status,
    final String? notes,
    final String? linkedFoodItemId,
    final String? linkedSupplyItemId,
    final String? categoryId,
    final String? aisleId,
    final List<StoreOut> stores,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? estimatedPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? actualPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? actualQuantity,
    final String? photoPath,
    final String? category,
    final String? origin,
    final ShoppingFoodItemSummary? foodItem,
    final ShoppingSuppliesItemSummary? suppliesItem,
    final String? sourceItemId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? updatedAt,
  }) = _$ShoppingItemOutImpl;

  factory _ShoppingItemOut.fromJson(Map<String, dynamic> json) =
      _$ShoppingItemOutImpl.fromJson;

  @override
  String get id;
  @override
  String? get listId;
  @override
  String get name;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity;
  @override
  @JsonKey(fromJson: _pantryUnitFromJsonOrPiece, toJson: _pantryUnitToJson)
  PantryUnit get unit;
  @override
  @JsonKey(
    name: 'checked',
    fromJson: _shoppingItemStatusFromChecked,
    toJson: _shoppingItemStatusCheckedToJson,
  )
  ShoppingItemStatus get status;
  @override
  String? get notes;
  @override
  String? get linkedFoodItemId;
  @override
  String? get linkedSupplyItemId;
  @override
  String? get categoryId;
  @override
  String? get aisleId;
  @override
  List<StoreOut> get stores;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get estimatedPrice;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get actualPrice;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get actualQuantity;
  @override
  String? get photoPath;
  @override
  String? get category;
  @override
  String? get origin;
  @override
  ShoppingFoodItemSummary? get foodItem;
  @override
  ShoppingSuppliesItemSummary? get suppliesItem;
  @override
  String? get sourceItemId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt;

  /// Create a copy of ShoppingItemOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingItemOutImplCopyWith<_$ShoppingItemOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShoppingTemplateCreate _$ShoppingTemplateCreateFromJson(
  Map<String, dynamic> json,
) {
  return _ShoppingTemplateCreate.fromJson(json);
}

/// @nodoc
mixin _$ShoppingTemplateCreate {
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get storeId => throw _privateConstructorUsedError;

  /// Serializes this ShoppingTemplateCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingTemplateCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingTemplateCreateCopyWith<ShoppingTemplateCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingTemplateCreateCopyWith<$Res> {
  factory $ShoppingTemplateCreateCopyWith(
    ShoppingTemplateCreate value,
    $Res Function(ShoppingTemplateCreate) then,
  ) = _$ShoppingTemplateCreateCopyWithImpl<$Res, ShoppingTemplateCreate>;
  @useResult
  $Res call({String name, String? description, String? storeId});
}

/// @nodoc
class _$ShoppingTemplateCreateCopyWithImpl<
  $Res,
  $Val extends ShoppingTemplateCreate
>
    implements $ShoppingTemplateCreateCopyWith<$Res> {
  _$ShoppingTemplateCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingTemplateCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = freezed,
    Object? storeId = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            storeId: freezed == storeId
                ? _value.storeId
                : storeId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingTemplateCreateImplCopyWith<$Res>
    implements $ShoppingTemplateCreateCopyWith<$Res> {
  factory _$$ShoppingTemplateCreateImplCopyWith(
    _$ShoppingTemplateCreateImpl value,
    $Res Function(_$ShoppingTemplateCreateImpl) then,
  ) = __$$ShoppingTemplateCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String? description, String? storeId});
}

/// @nodoc
class __$$ShoppingTemplateCreateImplCopyWithImpl<$Res>
    extends
        _$ShoppingTemplateCreateCopyWithImpl<$Res, _$ShoppingTemplateCreateImpl>
    implements _$$ShoppingTemplateCreateImplCopyWith<$Res> {
  __$$ShoppingTemplateCreateImplCopyWithImpl(
    _$ShoppingTemplateCreateImpl _value,
    $Res Function(_$ShoppingTemplateCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingTemplateCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = freezed,
    Object? storeId = freezed,
  }) {
    return _then(
      _$ShoppingTemplateCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        storeId: freezed == storeId
            ? _value.storeId
            : storeId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShoppingTemplateCreateImpl implements _ShoppingTemplateCreate {
  const _$ShoppingTemplateCreateImpl({
    required this.name,
    this.description,
    this.storeId,
  });

  factory _$ShoppingTemplateCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingTemplateCreateImplFromJson(json);

  @override
  final String name;
  @override
  final String? description;
  @override
  final String? storeId;

  @override
  String toString() {
    return 'ShoppingTemplateCreate(name: $name, description: $description, storeId: $storeId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingTemplateCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.storeId, storeId) || other.storeId == storeId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, description, storeId);

  /// Create a copy of ShoppingTemplateCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingTemplateCreateImplCopyWith<_$ShoppingTemplateCreateImpl>
  get copyWith =>
      __$$ShoppingTemplateCreateImplCopyWithImpl<_$ShoppingTemplateCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingTemplateCreateImplToJson(this);
  }
}

abstract class _ShoppingTemplateCreate implements ShoppingTemplateCreate {
  const factory _ShoppingTemplateCreate({
    required final String name,
    final String? description,
    final String? storeId,
  }) = _$ShoppingTemplateCreateImpl;

  factory _ShoppingTemplateCreate.fromJson(Map<String, dynamic> json) =
      _$ShoppingTemplateCreateImpl.fromJson;

  @override
  String get name;
  @override
  String? get description;
  @override
  String? get storeId;

  /// Create a copy of ShoppingTemplateCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingTemplateCreateImplCopyWith<_$ShoppingTemplateCreateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ShoppingTemplateUpdate _$ShoppingTemplateUpdateFromJson(
  Map<String, dynamic> json,
) {
  return _ShoppingTemplateUpdate.fromJson(json);
}

/// @nodoc
mixin _$ShoppingTemplateUpdate {
  String? get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get storeId => throw _privateConstructorUsedError;

  /// Serializes this ShoppingTemplateUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingTemplateUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingTemplateUpdateCopyWith<ShoppingTemplateUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingTemplateUpdateCopyWith<$Res> {
  factory $ShoppingTemplateUpdateCopyWith(
    ShoppingTemplateUpdate value,
    $Res Function(ShoppingTemplateUpdate) then,
  ) = _$ShoppingTemplateUpdateCopyWithImpl<$Res, ShoppingTemplateUpdate>;
  @useResult
  $Res call({String? name, String? description, String? storeId});
}

/// @nodoc
class _$ShoppingTemplateUpdateCopyWithImpl<
  $Res,
  $Val extends ShoppingTemplateUpdate
>
    implements $ShoppingTemplateUpdateCopyWith<$Res> {
  _$ShoppingTemplateUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingTemplateUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? description = freezed,
    Object? storeId = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            storeId: freezed == storeId
                ? _value.storeId
                : storeId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingTemplateUpdateImplCopyWith<$Res>
    implements $ShoppingTemplateUpdateCopyWith<$Res> {
  factory _$$ShoppingTemplateUpdateImplCopyWith(
    _$ShoppingTemplateUpdateImpl value,
    $Res Function(_$ShoppingTemplateUpdateImpl) then,
  ) = __$$ShoppingTemplateUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? name, String? description, String? storeId});
}

/// @nodoc
class __$$ShoppingTemplateUpdateImplCopyWithImpl<$Res>
    extends
        _$ShoppingTemplateUpdateCopyWithImpl<$Res, _$ShoppingTemplateUpdateImpl>
    implements _$$ShoppingTemplateUpdateImplCopyWith<$Res> {
  __$$ShoppingTemplateUpdateImplCopyWithImpl(
    _$ShoppingTemplateUpdateImpl _value,
    $Res Function(_$ShoppingTemplateUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingTemplateUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? description = freezed,
    Object? storeId = freezed,
  }) {
    return _then(
      _$ShoppingTemplateUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        storeId: freezed == storeId
            ? _value.storeId
            : storeId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShoppingTemplateUpdateImpl implements _ShoppingTemplateUpdate {
  const _$ShoppingTemplateUpdateImpl({
    this.name,
    this.description,
    this.storeId,
  });

  factory _$ShoppingTemplateUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingTemplateUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  final String? description;
  @override
  final String? storeId;

  @override
  String toString() {
    return 'ShoppingTemplateUpdate(name: $name, description: $description, storeId: $storeId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingTemplateUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.storeId, storeId) || other.storeId == storeId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, description, storeId);

  /// Create a copy of ShoppingTemplateUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingTemplateUpdateImplCopyWith<_$ShoppingTemplateUpdateImpl>
  get copyWith =>
      __$$ShoppingTemplateUpdateImplCopyWithImpl<_$ShoppingTemplateUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingTemplateUpdateImplToJson(this);
  }
}

abstract class _ShoppingTemplateUpdate implements ShoppingTemplateUpdate {
  const factory _ShoppingTemplateUpdate({
    final String? name,
    final String? description,
    final String? storeId,
  }) = _$ShoppingTemplateUpdateImpl;

  factory _ShoppingTemplateUpdate.fromJson(Map<String, dynamic> json) =
      _$ShoppingTemplateUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  String? get description;
  @override
  String? get storeId;

  /// Create a copy of ShoppingTemplateUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingTemplateUpdateImplCopyWith<_$ShoppingTemplateUpdateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ShoppingTemplateOut _$ShoppingTemplateOutFromJson(Map<String, dynamic> json) {
  return _ShoppingTemplateOut.fromJson(json);
}

/// @nodoc
mixin _$ShoppingTemplateOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get storeId => throw _privateConstructorUsedError;
  int get itemCount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ShoppingTemplateOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingTemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingTemplateOutCopyWith<ShoppingTemplateOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingTemplateOutCopyWith<$Res> {
  factory $ShoppingTemplateOutCopyWith(
    ShoppingTemplateOut value,
    $Res Function(ShoppingTemplateOut) then,
  ) = _$ShoppingTemplateOutCopyWithImpl<$Res, ShoppingTemplateOut>;
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    String? storeId,
    int itemCount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$ShoppingTemplateOutCopyWithImpl<$Res, $Val extends ShoppingTemplateOut>
    implements $ShoppingTemplateOutCopyWith<$Res> {
  _$ShoppingTemplateOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingTemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? storeId = freezed,
    Object? itemCount = null,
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
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            storeId: freezed == storeId
                ? _value.storeId
                : storeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            itemCount: null == itemCount
                ? _value.itemCount
                : itemCount // ignore: cast_nullable_to_non_nullable
                      as int,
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
abstract class _$$ShoppingTemplateOutImplCopyWith<$Res>
    implements $ShoppingTemplateOutCopyWith<$Res> {
  factory _$$ShoppingTemplateOutImplCopyWith(
    _$ShoppingTemplateOutImpl value,
    $Res Function(_$ShoppingTemplateOutImpl) then,
  ) = __$$ShoppingTemplateOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    String? storeId,
    int itemCount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$ShoppingTemplateOutImplCopyWithImpl<$Res>
    extends _$ShoppingTemplateOutCopyWithImpl<$Res, _$ShoppingTemplateOutImpl>
    implements _$$ShoppingTemplateOutImplCopyWith<$Res> {
  __$$ShoppingTemplateOutImplCopyWithImpl(
    _$ShoppingTemplateOutImpl _value,
    $Res Function(_$ShoppingTemplateOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingTemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? storeId = freezed,
    Object? itemCount = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$ShoppingTemplateOutImpl(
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
        storeId: freezed == storeId
            ? _value.storeId
            : storeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        itemCount: null == itemCount
            ? _value.itemCount
            : itemCount // ignore: cast_nullable_to_non_nullable
                  as int,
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
class _$ShoppingTemplateOutImpl implements _ShoppingTemplateOut {
  const _$ShoppingTemplateOutImpl({
    required this.id,
    required this.name,
    this.description,
    this.storeId,
    required this.itemCount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.updatedAt,
  });

  factory _$ShoppingTemplateOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingTemplateOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  @override
  final String? storeId;
  @override
  final int itemCount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ShoppingTemplateOut(id: $id, name: $name, description: $description, storeId: $storeId, itemCount: $itemCount, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingTemplateOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.itemCount, itemCount) ||
                other.itemCount == itemCount) &&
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
    name,
    description,
    storeId,
    itemCount,
    createdAt,
    updatedAt,
  );

  /// Create a copy of ShoppingTemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingTemplateOutImplCopyWith<_$ShoppingTemplateOutImpl> get copyWith =>
      __$$ShoppingTemplateOutImplCopyWithImpl<_$ShoppingTemplateOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingTemplateOutImplToJson(this);
  }
}

abstract class _ShoppingTemplateOut implements ShoppingTemplateOut {
  const factory _ShoppingTemplateOut({
    required final String id,
    required final String name,
    final String? description,
    final String? storeId,
    required final int itemCount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? updatedAt,
  }) = _$ShoppingTemplateOutImpl;

  factory _ShoppingTemplateOut.fromJson(Map<String, dynamic> json) =
      _$ShoppingTemplateOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get description;
  @override
  String? get storeId;
  @override
  int get itemCount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt;

  /// Create a copy of ShoppingTemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingTemplateOutImplCopyWith<_$ShoppingTemplateOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShoppingTripItem _$ShoppingTripItemFromJson(Map<String, dynamic> json) {
  return _ShoppingTripItem.fromJson(json);
}

/// @nodoc
mixin _$ShoppingTripItem {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity => throw _privateConstructorUsedError;
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  PantryUnit get unit => throw _privateConstructorUsedError;
  bool get checked => throw _privateConstructorUsedError;
  int get aisleOrder => throw _privateConstructorUsedError;

  /// Serializes this ShoppingTripItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingTripItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingTripItemCopyWith<ShoppingTripItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingTripItemCopyWith<$Res> {
  factory $ShoppingTripItemCopyWith(
    ShoppingTripItem value,
    $Res Function(ShoppingTripItem) then,
  ) = _$ShoppingTripItemCopyWithImpl<$Res, ShoppingTripItem>;
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    PantryUnit unit,
    bool checked,
    int aisleOrder,
  });
}

/// @nodoc
class _$ShoppingTripItemCopyWithImpl<$Res, $Val extends ShoppingTripItem>
    implements $ShoppingTripItemCopyWith<$Res> {
  _$ShoppingTripItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingTripItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? checked = null,
    Object? aisleOrder = null,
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
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as num,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as PantryUnit,
            checked: null == checked
                ? _value.checked
                : checked // ignore: cast_nullable_to_non_nullable
                      as bool,
            aisleOrder: null == aisleOrder
                ? _value.aisleOrder
                : aisleOrder // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingTripItemImplCopyWith<$Res>
    implements $ShoppingTripItemCopyWith<$Res> {
  factory _$$ShoppingTripItemImplCopyWith(
    _$ShoppingTripItemImpl value,
    $Res Function(_$ShoppingTripItemImpl) then,
  ) = __$$ShoppingTripItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    PantryUnit unit,
    bool checked,
    int aisleOrder,
  });
}

/// @nodoc
class __$$ShoppingTripItemImplCopyWithImpl<$Res>
    extends _$ShoppingTripItemCopyWithImpl<$Res, _$ShoppingTripItemImpl>
    implements _$$ShoppingTripItemImplCopyWith<$Res> {
  __$$ShoppingTripItemImplCopyWithImpl(
    _$ShoppingTripItemImpl _value,
    $Res Function(_$ShoppingTripItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingTripItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? checked = null,
    Object? aisleOrder = null,
  }) {
    return _then(
      _$ShoppingTripItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as num,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as PantryUnit,
        checked: null == checked
            ? _value.checked
            : checked // ignore: cast_nullable_to_non_nullable
                  as bool,
        aisleOrder: null == aisleOrder
            ? _value.aisleOrder
            : aisleOrder // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShoppingTripItemImpl implements _ShoppingTripItem {
  const _$ShoppingTripItemImpl({
    required this.id,
    required this.name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required this.unit,
    required this.checked,
    required this.aisleOrder,
  });

  factory _$ShoppingTripItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingTripItemImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  final num quantity;
  @override
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  final PantryUnit unit;
  @override
  final bool checked;
  @override
  final int aisleOrder;

  @override
  String toString() {
    return 'ShoppingTripItem(id: $id, name: $name, quantity: $quantity, unit: $unit, checked: $checked, aisleOrder: $aisleOrder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingTripItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.checked, checked) || other.checked == checked) &&
            (identical(other.aisleOrder, aisleOrder) ||
                other.aisleOrder == aisleOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, quantity, unit, checked, aisleOrder);

  /// Create a copy of ShoppingTripItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingTripItemImplCopyWith<_$ShoppingTripItemImpl> get copyWith =>
      __$$ShoppingTripItemImplCopyWithImpl<_$ShoppingTripItemImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingTripItemImplToJson(this);
  }
}

abstract class _ShoppingTripItem implements ShoppingTripItem {
  const factory _ShoppingTripItem({
    required final String id,
    required final String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    required final num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required final PantryUnit unit,
    required final bool checked,
    required final int aisleOrder,
  }) = _$ShoppingTripItemImpl;

  factory _ShoppingTripItem.fromJson(Map<String, dynamic> json) =
      _$ShoppingTripItemImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get quantity;
  @override
  @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
  PantryUnit get unit;
  @override
  bool get checked;
  @override
  int get aisleOrder;

  /// Create a copy of ShoppingTripItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingTripItemImplCopyWith<_$ShoppingTripItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShoppingTripGroup _$ShoppingTripGroupFromJson(Map<String, dynamic> json) {
  return _ShoppingTripGroup.fromJson(json);
}

/// @nodoc
mixin _$ShoppingTripGroup {
  String get aisleName => throw _privateConstructorUsedError;
  int get aisleOrder => throw _privateConstructorUsedError;
  List<ShoppingTripItem> get items => throw _privateConstructorUsedError;

  /// Serializes this ShoppingTripGroup to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingTripGroup
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingTripGroupCopyWith<ShoppingTripGroup> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingTripGroupCopyWith<$Res> {
  factory $ShoppingTripGroupCopyWith(
    ShoppingTripGroup value,
    $Res Function(ShoppingTripGroup) then,
  ) = _$ShoppingTripGroupCopyWithImpl<$Res, ShoppingTripGroup>;
  @useResult
  $Res call({String aisleName, int aisleOrder, List<ShoppingTripItem> items});
}

/// @nodoc
class _$ShoppingTripGroupCopyWithImpl<$Res, $Val extends ShoppingTripGroup>
    implements $ShoppingTripGroupCopyWith<$Res> {
  _$ShoppingTripGroupCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingTripGroup
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? aisleName = null,
    Object? aisleOrder = null,
    Object? items = null,
  }) {
    return _then(
      _value.copyWith(
            aisleName: null == aisleName
                ? _value.aisleName
                : aisleName // ignore: cast_nullable_to_non_nullable
                      as String,
            aisleOrder: null == aisleOrder
                ? _value.aisleOrder
                : aisleOrder // ignore: cast_nullable_to_non_nullable
                      as int,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<ShoppingTripItem>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingTripGroupImplCopyWith<$Res>
    implements $ShoppingTripGroupCopyWith<$Res> {
  factory _$$ShoppingTripGroupImplCopyWith(
    _$ShoppingTripGroupImpl value,
    $Res Function(_$ShoppingTripGroupImpl) then,
  ) = __$$ShoppingTripGroupImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String aisleName, int aisleOrder, List<ShoppingTripItem> items});
}

/// @nodoc
class __$$ShoppingTripGroupImplCopyWithImpl<$Res>
    extends _$ShoppingTripGroupCopyWithImpl<$Res, _$ShoppingTripGroupImpl>
    implements _$$ShoppingTripGroupImplCopyWith<$Res> {
  __$$ShoppingTripGroupImplCopyWithImpl(
    _$ShoppingTripGroupImpl _value,
    $Res Function(_$ShoppingTripGroupImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingTripGroup
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? aisleName = null,
    Object? aisleOrder = null,
    Object? items = null,
  }) {
    return _then(
      _$ShoppingTripGroupImpl(
        aisleName: null == aisleName
            ? _value.aisleName
            : aisleName // ignore: cast_nullable_to_non_nullable
                  as String,
        aisleOrder: null == aisleOrder
            ? _value.aisleOrder
            : aisleOrder // ignore: cast_nullable_to_non_nullable
                  as int,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<ShoppingTripItem>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ShoppingTripGroupImpl implements _ShoppingTripGroup {
  const _$ShoppingTripGroupImpl({
    required this.aisleName,
    required this.aisleOrder,
    final List<ShoppingTripItem> items = const <ShoppingTripItem>[],
  }) : _items = items;

  factory _$ShoppingTripGroupImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingTripGroupImplFromJson(json);

  @override
  final String aisleName;
  @override
  final int aisleOrder;
  final List<ShoppingTripItem> _items;
  @override
  @JsonKey()
  List<ShoppingTripItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'ShoppingTripGroup(aisleName: $aisleName, aisleOrder: $aisleOrder, items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingTripGroupImpl &&
            (identical(other.aisleName, aisleName) ||
                other.aisleName == aisleName) &&
            (identical(other.aisleOrder, aisleOrder) ||
                other.aisleOrder == aisleOrder) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    aisleName,
    aisleOrder,
    const DeepCollectionEquality().hash(_items),
  );

  /// Create a copy of ShoppingTripGroup
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingTripGroupImplCopyWith<_$ShoppingTripGroupImpl> get copyWith =>
      __$$ShoppingTripGroupImplCopyWithImpl<_$ShoppingTripGroupImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingTripGroupImplToJson(this);
  }
}

abstract class _ShoppingTripGroup implements ShoppingTripGroup {
  const factory _ShoppingTripGroup({
    required final String aisleName,
    required final int aisleOrder,
    final List<ShoppingTripItem> items,
  }) = _$ShoppingTripGroupImpl;

  factory _ShoppingTripGroup.fromJson(Map<String, dynamic> json) =
      _$ShoppingTripGroupImpl.fromJson;

  @override
  String get aisleName;
  @override
  int get aisleOrder;
  @override
  List<ShoppingTripItem> get items;

  /// Create a copy of ShoppingTripGroup
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingTripGroupImplCopyWith<_$ShoppingTripGroupImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShoppingTripOut _$ShoppingTripOutFromJson(Map<String, dynamic> json) {
  return _ShoppingTripOut.fromJson(json);
}

/// @nodoc
mixin _$ShoppingTripOut {
  List<ShoppingTripGroup> get groups => throw _privateConstructorUsedError;

  /// Serializes this ShoppingTripOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingTripOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingTripOutCopyWith<ShoppingTripOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingTripOutCopyWith<$Res> {
  factory $ShoppingTripOutCopyWith(
    ShoppingTripOut value,
    $Res Function(ShoppingTripOut) then,
  ) = _$ShoppingTripOutCopyWithImpl<$Res, ShoppingTripOut>;
  @useResult
  $Res call({List<ShoppingTripGroup> groups});
}

/// @nodoc
class _$ShoppingTripOutCopyWithImpl<$Res, $Val extends ShoppingTripOut>
    implements $ShoppingTripOutCopyWith<$Res> {
  _$ShoppingTripOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingTripOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? groups = null}) {
    return _then(
      _value.copyWith(
            groups: null == groups
                ? _value.groups
                : groups // ignore: cast_nullable_to_non_nullable
                      as List<ShoppingTripGroup>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingTripOutImplCopyWith<$Res>
    implements $ShoppingTripOutCopyWith<$Res> {
  factory _$$ShoppingTripOutImplCopyWith(
    _$ShoppingTripOutImpl value,
    $Res Function(_$ShoppingTripOutImpl) then,
  ) = __$$ShoppingTripOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ShoppingTripGroup> groups});
}

/// @nodoc
class __$$ShoppingTripOutImplCopyWithImpl<$Res>
    extends _$ShoppingTripOutCopyWithImpl<$Res, _$ShoppingTripOutImpl>
    implements _$$ShoppingTripOutImplCopyWith<$Res> {
  __$$ShoppingTripOutImplCopyWithImpl(
    _$ShoppingTripOutImpl _value,
    $Res Function(_$ShoppingTripOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingTripOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? groups = null}) {
    return _then(
      _$ShoppingTripOutImpl(
        groups: null == groups
            ? _value._groups
            : groups // ignore: cast_nullable_to_non_nullable
                  as List<ShoppingTripGroup>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ShoppingTripOutImpl implements _ShoppingTripOut {
  const _$ShoppingTripOutImpl({
    final List<ShoppingTripGroup> groups = const <ShoppingTripGroup>[],
  }) : _groups = groups;

  factory _$ShoppingTripOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingTripOutImplFromJson(json);

  final List<ShoppingTripGroup> _groups;
  @override
  @JsonKey()
  List<ShoppingTripGroup> get groups {
    if (_groups is EqualUnmodifiableListView) return _groups;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_groups);
  }

  @override
  String toString() {
    return 'ShoppingTripOut(groups: $groups)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingTripOutImpl &&
            const DeepCollectionEquality().equals(other._groups, _groups));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_groups));

  /// Create a copy of ShoppingTripOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingTripOutImplCopyWith<_$ShoppingTripOutImpl> get copyWith =>
      __$$ShoppingTripOutImplCopyWithImpl<_$ShoppingTripOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingTripOutImplToJson(this);
  }
}

abstract class _ShoppingTripOut implements ShoppingTripOut {
  const factory _ShoppingTripOut({final List<ShoppingTripGroup> groups}) =
      _$ShoppingTripOutImpl;

  factory _ShoppingTripOut.fromJson(Map<String, dynamic> json) =
      _$ShoppingTripOutImpl.fromJson;

  @override
  List<ShoppingTripGroup> get groups;

  /// Create a copy of ShoppingTripOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingTripOutImplCopyWith<_$ShoppingTripOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SpendingByCategory _$SpendingByCategoryFromJson(Map<String, dynamic> json) {
  return _SpendingByCategory.fromJson(json);
}

/// @nodoc
mixin _$SpendingByCategory {
  String get categoryId => throw _privateConstructorUsedError;
  String get categoryName => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get amount => throw _privateConstructorUsedError;

  /// Serializes this SpendingByCategory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SpendingByCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpendingByCategoryCopyWith<SpendingByCategory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpendingByCategoryCopyWith<$Res> {
  factory $SpendingByCategoryCopyWith(
    SpendingByCategory value,
    $Res Function(SpendingByCategory) then,
  ) = _$SpendingByCategoryCopyWithImpl<$Res, SpendingByCategory>;
  @useResult
  $Res call({
    String categoryId,
    String categoryName,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num amount,
  });
}

/// @nodoc
class _$SpendingByCategoryCopyWithImpl<$Res, $Val extends SpendingByCategory>
    implements $SpendingByCategoryCopyWith<$Res> {
  _$SpendingByCategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpendingByCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = null,
    Object? categoryName = null,
    Object? amount = null,
  }) {
    return _then(
      _value.copyWith(
            categoryId: null == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryName: null == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as num,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SpendingByCategoryImplCopyWith<$Res>
    implements $SpendingByCategoryCopyWith<$Res> {
  factory _$$SpendingByCategoryImplCopyWith(
    _$SpendingByCategoryImpl value,
    $Res Function(_$SpendingByCategoryImpl) then,
  ) = __$$SpendingByCategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String categoryId,
    String categoryName,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num amount,
  });
}

/// @nodoc
class __$$SpendingByCategoryImplCopyWithImpl<$Res>
    extends _$SpendingByCategoryCopyWithImpl<$Res, _$SpendingByCategoryImpl>
    implements _$$SpendingByCategoryImplCopyWith<$Res> {
  __$$SpendingByCategoryImplCopyWithImpl(
    _$SpendingByCategoryImpl _value,
    $Res Function(_$SpendingByCategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SpendingByCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = null,
    Object? categoryName = null,
    Object? amount = null,
  }) {
    return _then(
      _$SpendingByCategoryImpl(
        categoryId: null == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryName: null == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as num,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SpendingByCategoryImpl implements _SpendingByCategory {
  const _$SpendingByCategoryImpl({
    required this.categoryId,
    required this.categoryName,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.amount,
  });

  factory _$SpendingByCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpendingByCategoryImplFromJson(json);

  @override
  final String categoryId;
  @override
  final String categoryName;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  final num amount;

  @override
  String toString() {
    return 'SpendingByCategory(categoryId: $categoryId, categoryName: $categoryName, amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpendingByCategoryImpl &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, categoryId, categoryName, amount);

  /// Create a copy of SpendingByCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpendingByCategoryImplCopyWith<_$SpendingByCategoryImpl> get copyWith =>
      __$$SpendingByCategoryImplCopyWithImpl<_$SpendingByCategoryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SpendingByCategoryImplToJson(this);
  }
}

abstract class _SpendingByCategory implements SpendingByCategory {
  const factory _SpendingByCategory({
    required final String categoryId,
    required final String categoryName,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    required final num amount,
  }) = _$SpendingByCategoryImpl;

  factory _SpendingByCategory.fromJson(Map<String, dynamic> json) =
      _$SpendingByCategoryImpl.fromJson;

  @override
  String get categoryId;
  @override
  String get categoryName;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get amount;

  /// Create a copy of SpendingByCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpendingByCategoryImplCopyWith<_$SpendingByCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SpendingByMonth _$SpendingByMonthFromJson(Map<String, dynamic> json) {
  return _SpendingByMonth.fromJson(json);
}

/// @nodoc
mixin _$SpendingByMonth {
  String get month => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get amount => throw _privateConstructorUsedError;

  /// Serializes this SpendingByMonth to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SpendingByMonth
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpendingByMonthCopyWith<SpendingByMonth> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpendingByMonthCopyWith<$Res> {
  factory $SpendingByMonthCopyWith(
    SpendingByMonth value,
    $Res Function(SpendingByMonth) then,
  ) = _$SpendingByMonthCopyWithImpl<$Res, SpendingByMonth>;
  @useResult
  $Res call({
    String month,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num amount,
  });
}

/// @nodoc
class _$SpendingByMonthCopyWithImpl<$Res, $Val extends SpendingByMonth>
    implements $SpendingByMonthCopyWith<$Res> {
  _$SpendingByMonthCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpendingByMonth
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? month = null, Object? amount = null}) {
    return _then(
      _value.copyWith(
            month: null == month
                ? _value.month
                : month // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as num,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SpendingByMonthImplCopyWith<$Res>
    implements $SpendingByMonthCopyWith<$Res> {
  factory _$$SpendingByMonthImplCopyWith(
    _$SpendingByMonthImpl value,
    $Res Function(_$SpendingByMonthImpl) then,
  ) = __$$SpendingByMonthImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String month,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num amount,
  });
}

/// @nodoc
class __$$SpendingByMonthImplCopyWithImpl<$Res>
    extends _$SpendingByMonthCopyWithImpl<$Res, _$SpendingByMonthImpl>
    implements _$$SpendingByMonthImplCopyWith<$Res> {
  __$$SpendingByMonthImplCopyWithImpl(
    _$SpendingByMonthImpl _value,
    $Res Function(_$SpendingByMonthImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SpendingByMonth
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? month = null, Object? amount = null}) {
    return _then(
      _$SpendingByMonthImpl(
        month: null == month
            ? _value.month
            : month // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as num,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SpendingByMonthImpl implements _SpendingByMonth {
  const _$SpendingByMonthImpl({
    required this.month,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.amount,
  });

  factory _$SpendingByMonthImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpendingByMonthImplFromJson(json);

  @override
  final String month;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  final num amount;

  @override
  String toString() {
    return 'SpendingByMonth(month: $month, amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpendingByMonthImpl &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, month, amount);

  /// Create a copy of SpendingByMonth
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpendingByMonthImplCopyWith<_$SpendingByMonthImpl> get copyWith =>
      __$$SpendingByMonthImplCopyWithImpl<_$SpendingByMonthImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SpendingByMonthImplToJson(this);
  }
}

abstract class _SpendingByMonth implements SpendingByMonth {
  const factory _SpendingByMonth({
    required final String month,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    required final num amount,
  }) = _$SpendingByMonthImpl;

  factory _SpendingByMonth.fromJson(Map<String, dynamic> json) =
      _$SpendingByMonthImpl.fromJson;

  @override
  String get month;
  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get amount;

  /// Create a copy of SpendingByMonth
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpendingByMonthImplCopyWith<_$SpendingByMonthImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShoppingSpendingAnalytics _$ShoppingSpendingAnalyticsFromJson(
  Map<String, dynamic> json,
) {
  return _ShoppingSpendingAnalytics.fromJson(json);
}

/// @nodoc
mixin _$ShoppingSpendingAnalytics {
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get totalSpent => throw _privateConstructorUsedError;
  List<SpendingByCategory> get byCategory => throw _privateConstructorUsedError;
  List<SpendingByMonth> get byMonth => throw _privateConstructorUsedError;

  /// Serializes this ShoppingSpendingAnalytics to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingSpendingAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingSpendingAnalyticsCopyWith<ShoppingSpendingAnalytics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingSpendingAnalyticsCopyWith<$Res> {
  factory $ShoppingSpendingAnalyticsCopyWith(
    ShoppingSpendingAnalytics value,
    $Res Function(ShoppingSpendingAnalytics) then,
  ) = _$ShoppingSpendingAnalyticsCopyWithImpl<$Res, ShoppingSpendingAnalytics>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num totalSpent,
    List<SpendingByCategory> byCategory,
    List<SpendingByMonth> byMonth,
  });
}

/// @nodoc
class _$ShoppingSpendingAnalyticsCopyWithImpl<
  $Res,
  $Val extends ShoppingSpendingAnalytics
>
    implements $ShoppingSpendingAnalyticsCopyWith<$Res> {
  _$ShoppingSpendingAnalyticsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingSpendingAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalSpent = null,
    Object? byCategory = null,
    Object? byMonth = null,
  }) {
    return _then(
      _value.copyWith(
            totalSpent: null == totalSpent
                ? _value.totalSpent
                : totalSpent // ignore: cast_nullable_to_non_nullable
                      as num,
            byCategory: null == byCategory
                ? _value.byCategory
                : byCategory // ignore: cast_nullable_to_non_nullable
                      as List<SpendingByCategory>,
            byMonth: null == byMonth
                ? _value.byMonth
                : byMonth // ignore: cast_nullable_to_non_nullable
                      as List<SpendingByMonth>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingSpendingAnalyticsImplCopyWith<$Res>
    implements $ShoppingSpendingAnalyticsCopyWith<$Res> {
  factory _$$ShoppingSpendingAnalyticsImplCopyWith(
    _$ShoppingSpendingAnalyticsImpl value,
    $Res Function(_$ShoppingSpendingAnalyticsImpl) then,
  ) = __$$ShoppingSpendingAnalyticsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) num totalSpent,
    List<SpendingByCategory> byCategory,
    List<SpendingByMonth> byMonth,
  });
}

/// @nodoc
class __$$ShoppingSpendingAnalyticsImplCopyWithImpl<$Res>
    extends
        _$ShoppingSpendingAnalyticsCopyWithImpl<
          $Res,
          _$ShoppingSpendingAnalyticsImpl
        >
    implements _$$ShoppingSpendingAnalyticsImplCopyWith<$Res> {
  __$$ShoppingSpendingAnalyticsImplCopyWithImpl(
    _$ShoppingSpendingAnalyticsImpl _value,
    $Res Function(_$ShoppingSpendingAnalyticsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingSpendingAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalSpent = null,
    Object? byCategory = null,
    Object? byMonth = null,
  }) {
    return _then(
      _$ShoppingSpendingAnalyticsImpl(
        totalSpent: null == totalSpent
            ? _value.totalSpent
            : totalSpent // ignore: cast_nullable_to_non_nullable
                  as num,
        byCategory: null == byCategory
            ? _value._byCategory
            : byCategory // ignore: cast_nullable_to_non_nullable
                  as List<SpendingByCategory>,
        byMonth: null == byMonth
            ? _value._byMonth
            : byMonth // ignore: cast_nullable_to_non_nullable
                  as List<SpendingByMonth>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ShoppingSpendingAnalyticsImpl implements _ShoppingSpendingAnalytics {
  const _$ShoppingSpendingAnalyticsImpl({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    required this.totalSpent,
    final List<SpendingByCategory> byCategory = const <SpendingByCategory>[],
    final List<SpendingByMonth> byMonth = const <SpendingByMonth>[],
  }) : _byCategory = byCategory,
       _byMonth = byMonth;

  factory _$ShoppingSpendingAnalyticsImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingSpendingAnalyticsImplFromJson(json);

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  final num totalSpent;
  final List<SpendingByCategory> _byCategory;
  @override
  @JsonKey()
  List<SpendingByCategory> get byCategory {
    if (_byCategory is EqualUnmodifiableListView) return _byCategory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_byCategory);
  }

  final List<SpendingByMonth> _byMonth;
  @override
  @JsonKey()
  List<SpendingByMonth> get byMonth {
    if (_byMonth is EqualUnmodifiableListView) return _byMonth;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_byMonth);
  }

  @override
  String toString() {
    return 'ShoppingSpendingAnalytics(totalSpent: $totalSpent, byCategory: $byCategory, byMonth: $byMonth)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingSpendingAnalyticsImpl &&
            (identical(other.totalSpent, totalSpent) ||
                other.totalSpent == totalSpent) &&
            const DeepCollectionEquality().equals(
              other._byCategory,
              _byCategory,
            ) &&
            const DeepCollectionEquality().equals(other._byMonth, _byMonth));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalSpent,
    const DeepCollectionEquality().hash(_byCategory),
    const DeepCollectionEquality().hash(_byMonth),
  );

  /// Create a copy of ShoppingSpendingAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingSpendingAnalyticsImplCopyWith<_$ShoppingSpendingAnalyticsImpl>
  get copyWith =>
      __$$ShoppingSpendingAnalyticsImplCopyWithImpl<
        _$ShoppingSpendingAnalyticsImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingSpendingAnalyticsImplToJson(this);
  }
}

abstract class _ShoppingSpendingAnalytics implements ShoppingSpendingAnalytics {
  const factory _ShoppingSpendingAnalytics({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    required final num totalSpent,
    final List<SpendingByCategory> byCategory,
    final List<SpendingByMonth> byMonth,
  }) = _$ShoppingSpendingAnalyticsImpl;

  factory _ShoppingSpendingAnalytics.fromJson(Map<String, dynamic> json) =
      _$ShoppingSpendingAnalyticsImpl.fromJson;

  @override
  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  num get totalSpent;
  @override
  List<SpendingByCategory> get byCategory;
  @override
  List<SpendingByMonth> get byMonth;

  /// Create a copy of ShoppingSpendingAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingSpendingAnalyticsImplCopyWith<_$ShoppingSpendingAnalyticsImpl>
  get copyWith => throw _privateConstructorUsedError;
}

FrequentItem _$FrequentItemFromJson(Map<String, dynamic> json) {
  return _FrequentItem.fromJson(json);
}

/// @nodoc
mixin _$FrequentItem {
  String get itemName => throw _privateConstructorUsedError;
  int get purchaseCount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get avgIntervalDays => throw _privateConstructorUsedError;

  /// Serializes this FrequentItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FrequentItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FrequentItemCopyWith<FrequentItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FrequentItemCopyWith<$Res> {
  factory $FrequentItemCopyWith(
    FrequentItem value,
    $Res Function(FrequentItem) then,
  ) = _$FrequentItemCopyWithImpl<$Res, FrequentItem>;
  @useResult
  $Res call({
    String itemName,
    int purchaseCount,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? avgIntervalDays,
  });
}

/// @nodoc
class _$FrequentItemCopyWithImpl<$Res, $Val extends FrequentItem>
    implements $FrequentItemCopyWith<$Res> {
  _$FrequentItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FrequentItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemName = null,
    Object? purchaseCount = null,
    Object? avgIntervalDays = freezed,
  }) {
    return _then(
      _value.copyWith(
            itemName: null == itemName
                ? _value.itemName
                : itemName // ignore: cast_nullable_to_non_nullable
                      as String,
            purchaseCount: null == purchaseCount
                ? _value.purchaseCount
                : purchaseCount // ignore: cast_nullable_to_non_nullable
                      as int,
            avgIntervalDays: freezed == avgIntervalDays
                ? _value.avgIntervalDays
                : avgIntervalDays // ignore: cast_nullable_to_non_nullable
                      as num?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FrequentItemImplCopyWith<$Res>
    implements $FrequentItemCopyWith<$Res> {
  factory _$$FrequentItemImplCopyWith(
    _$FrequentItemImpl value,
    $Res Function(_$FrequentItemImpl) then,
  ) = __$$FrequentItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String itemName,
    int purchaseCount,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? avgIntervalDays,
  });
}

/// @nodoc
class __$$FrequentItemImplCopyWithImpl<$Res>
    extends _$FrequentItemCopyWithImpl<$Res, _$FrequentItemImpl>
    implements _$$FrequentItemImplCopyWith<$Res> {
  __$$FrequentItemImplCopyWithImpl(
    _$FrequentItemImpl _value,
    $Res Function(_$FrequentItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FrequentItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemName = null,
    Object? purchaseCount = null,
    Object? avgIntervalDays = freezed,
  }) {
    return _then(
      _$FrequentItemImpl(
        itemName: null == itemName
            ? _value.itemName
            : itemName // ignore: cast_nullable_to_non_nullable
                  as String,
        purchaseCount: null == purchaseCount
            ? _value.purchaseCount
            : purchaseCount // ignore: cast_nullable_to_non_nullable
                  as int,
        avgIntervalDays: freezed == avgIntervalDays
            ? _value.avgIntervalDays
            : avgIntervalDays // ignore: cast_nullable_to_non_nullable
                  as num?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FrequentItemImpl implements _FrequentItem {
  const _$FrequentItemImpl({
    required this.itemName,
    required this.purchaseCount,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.avgIntervalDays,
  });

  factory _$FrequentItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$FrequentItemImplFromJson(json);

  @override
  final String itemName;
  @override
  final int purchaseCount;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? avgIntervalDays;

  @override
  String toString() {
    return 'FrequentItem(itemName: $itemName, purchaseCount: $purchaseCount, avgIntervalDays: $avgIntervalDays)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FrequentItemImpl &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.purchaseCount, purchaseCount) ||
                other.purchaseCount == purchaseCount) &&
            (identical(other.avgIntervalDays, avgIntervalDays) ||
                other.avgIntervalDays == avgIntervalDays));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, itemName, purchaseCount, avgIntervalDays);

  /// Create a copy of FrequentItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FrequentItemImplCopyWith<_$FrequentItemImpl> get copyWith =>
      __$$FrequentItemImplCopyWithImpl<_$FrequentItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FrequentItemImplToJson(this);
  }
}

abstract class _FrequentItem implements FrequentItem {
  const factory _FrequentItem({
    required final String itemName,
    required final int purchaseCount,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? avgIntervalDays,
  }) = _$FrequentItemImpl;

  factory _FrequentItem.fromJson(Map<String, dynamic> json) =
      _$FrequentItemImpl.fromJson;

  @override
  String get itemName;
  @override
  int get purchaseCount;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get avgIntervalDays;

  /// Create a copy of FrequentItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FrequentItemImplCopyWith<_$FrequentItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShoppingFrequencyAnalytics _$ShoppingFrequencyAnalyticsFromJson(
  Map<String, dynamic> json,
) {
  return _ShoppingFrequencyAnalytics.fromJson(json);
}

/// @nodoc
mixin _$ShoppingFrequencyAnalytics {
  List<FrequentItem> get mostPurchased => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get avgReorderIntervalDays => throw _privateConstructorUsedError;

  /// Serializes this ShoppingFrequencyAnalytics to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingFrequencyAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingFrequencyAnalyticsCopyWith<ShoppingFrequencyAnalytics>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingFrequencyAnalyticsCopyWith<$Res> {
  factory $ShoppingFrequencyAnalyticsCopyWith(
    ShoppingFrequencyAnalytics value,
    $Res Function(ShoppingFrequencyAnalytics) then,
  ) =
      _$ShoppingFrequencyAnalyticsCopyWithImpl<
        $Res,
        ShoppingFrequencyAnalytics
      >;
  @useResult
  $Res call({
    List<FrequentItem> mostPurchased,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? avgReorderIntervalDays,
  });
}

/// @nodoc
class _$ShoppingFrequencyAnalyticsCopyWithImpl<
  $Res,
  $Val extends ShoppingFrequencyAnalytics
>
    implements $ShoppingFrequencyAnalyticsCopyWith<$Res> {
  _$ShoppingFrequencyAnalyticsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingFrequencyAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mostPurchased = null,
    Object? avgReorderIntervalDays = freezed,
  }) {
    return _then(
      _value.copyWith(
            mostPurchased: null == mostPurchased
                ? _value.mostPurchased
                : mostPurchased // ignore: cast_nullable_to_non_nullable
                      as List<FrequentItem>,
            avgReorderIntervalDays: freezed == avgReorderIntervalDays
                ? _value.avgReorderIntervalDays
                : avgReorderIntervalDays // ignore: cast_nullable_to_non_nullable
                      as num?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingFrequencyAnalyticsImplCopyWith<$Res>
    implements $ShoppingFrequencyAnalyticsCopyWith<$Res> {
  factory _$$ShoppingFrequencyAnalyticsImplCopyWith(
    _$ShoppingFrequencyAnalyticsImpl value,
    $Res Function(_$ShoppingFrequencyAnalyticsImpl) then,
  ) = __$$ShoppingFrequencyAnalyticsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<FrequentItem> mostPurchased,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? avgReorderIntervalDays,
  });
}

/// @nodoc
class __$$ShoppingFrequencyAnalyticsImplCopyWithImpl<$Res>
    extends
        _$ShoppingFrequencyAnalyticsCopyWithImpl<
          $Res,
          _$ShoppingFrequencyAnalyticsImpl
        >
    implements _$$ShoppingFrequencyAnalyticsImplCopyWith<$Res> {
  __$$ShoppingFrequencyAnalyticsImplCopyWithImpl(
    _$ShoppingFrequencyAnalyticsImpl _value,
    $Res Function(_$ShoppingFrequencyAnalyticsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingFrequencyAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mostPurchased = null,
    Object? avgReorderIntervalDays = freezed,
  }) {
    return _then(
      _$ShoppingFrequencyAnalyticsImpl(
        mostPurchased: null == mostPurchased
            ? _value._mostPurchased
            : mostPurchased // ignore: cast_nullable_to_non_nullable
                  as List<FrequentItem>,
        avgReorderIntervalDays: freezed == avgReorderIntervalDays
            ? _value.avgReorderIntervalDays
            : avgReorderIntervalDays // ignore: cast_nullable_to_non_nullable
                  as num?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ShoppingFrequencyAnalyticsImpl implements _ShoppingFrequencyAnalytics {
  const _$ShoppingFrequencyAnalyticsImpl({
    final List<FrequentItem> mostPurchased = const <FrequentItem>[],
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    this.avgReorderIntervalDays,
  }) : _mostPurchased = mostPurchased;

  factory _$ShoppingFrequencyAnalyticsImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$ShoppingFrequencyAnalyticsImplFromJson(json);

  final List<FrequentItem> _mostPurchased;
  @override
  @JsonKey()
  List<FrequentItem> get mostPurchased {
    if (_mostPurchased is EqualUnmodifiableListView) return _mostPurchased;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mostPurchased);
  }

  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  final num? avgReorderIntervalDays;

  @override
  String toString() {
    return 'ShoppingFrequencyAnalytics(mostPurchased: $mostPurchased, avgReorderIntervalDays: $avgReorderIntervalDays)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingFrequencyAnalyticsImpl &&
            const DeepCollectionEquality().equals(
              other._mostPurchased,
              _mostPurchased,
            ) &&
            (identical(other.avgReorderIntervalDays, avgReorderIntervalDays) ||
                other.avgReorderIntervalDays == avgReorderIntervalDays));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_mostPurchased),
    avgReorderIntervalDays,
  );

  /// Create a copy of ShoppingFrequencyAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingFrequencyAnalyticsImplCopyWith<_$ShoppingFrequencyAnalyticsImpl>
  get copyWith =>
      __$$ShoppingFrequencyAnalyticsImplCopyWithImpl<
        _$ShoppingFrequencyAnalyticsImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingFrequencyAnalyticsImplToJson(this);
  }
}

abstract class _ShoppingFrequencyAnalytics
    implements ShoppingFrequencyAnalytics {
  const factory _ShoppingFrequencyAnalytics({
    final List<FrequentItem> mostPurchased,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    final num? avgReorderIntervalDays,
  }) = _$ShoppingFrequencyAnalyticsImpl;

  factory _ShoppingFrequencyAnalytics.fromJson(Map<String, dynamic> json) =
      _$ShoppingFrequencyAnalyticsImpl.fromJson;

  @override
  List<FrequentItem> get mostPurchased;
  @override
  @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
  num? get avgReorderIntervalDays;

  /// Create a copy of ShoppingFrequencyAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingFrequencyAnalyticsImplCopyWith<_$ShoppingFrequencyAnalyticsImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SeasonalSuggestion _$SeasonalSuggestionFromJson(Map<String, dynamic> json) {
  return _SeasonalSuggestion.fromJson(json);
}

/// @nodoc
mixin _$SeasonalSuggestion {
  String get itemName => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  String get season => throw _privateConstructorUsedError;

  /// Serializes this SeasonalSuggestion to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SeasonalSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SeasonalSuggestionCopyWith<SeasonalSuggestion> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SeasonalSuggestionCopyWith<$Res> {
  factory $SeasonalSuggestionCopyWith(
    SeasonalSuggestion value,
    $Res Function(SeasonalSuggestion) then,
  ) = _$SeasonalSuggestionCopyWithImpl<$Res, SeasonalSuggestion>;
  @useResult
  $Res call({String itemName, String? categoryId, String season});
}

/// @nodoc
class _$SeasonalSuggestionCopyWithImpl<$Res, $Val extends SeasonalSuggestion>
    implements $SeasonalSuggestionCopyWith<$Res> {
  _$SeasonalSuggestionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SeasonalSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemName = null,
    Object? categoryId = freezed,
    Object? season = null,
  }) {
    return _then(
      _value.copyWith(
            itemName: null == itemName
                ? _value.itemName
                : itemName // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            season: null == season
                ? _value.season
                : season // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SeasonalSuggestionImplCopyWith<$Res>
    implements $SeasonalSuggestionCopyWith<$Res> {
  factory _$$SeasonalSuggestionImplCopyWith(
    _$SeasonalSuggestionImpl value,
    $Res Function(_$SeasonalSuggestionImpl) then,
  ) = __$$SeasonalSuggestionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String itemName, String? categoryId, String season});
}

/// @nodoc
class __$$SeasonalSuggestionImplCopyWithImpl<$Res>
    extends _$SeasonalSuggestionCopyWithImpl<$Res, _$SeasonalSuggestionImpl>
    implements _$$SeasonalSuggestionImplCopyWith<$Res> {
  __$$SeasonalSuggestionImplCopyWithImpl(
    _$SeasonalSuggestionImpl _value,
    $Res Function(_$SeasonalSuggestionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SeasonalSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemName = null,
    Object? categoryId = freezed,
    Object? season = null,
  }) {
    return _then(
      _$SeasonalSuggestionImpl(
        itemName: null == itemName
            ? _value.itemName
            : itemName // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        season: null == season
            ? _value.season
            : season // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SeasonalSuggestionImpl implements _SeasonalSuggestion {
  const _$SeasonalSuggestionImpl({
    required this.itemName,
    this.categoryId,
    required this.season,
  });

  factory _$SeasonalSuggestionImpl.fromJson(Map<String, dynamic> json) =>
      _$$SeasonalSuggestionImplFromJson(json);

  @override
  final String itemName;
  @override
  final String? categoryId;
  @override
  final String season;

  @override
  String toString() {
    return 'SeasonalSuggestion(itemName: $itemName, categoryId: $categoryId, season: $season)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SeasonalSuggestionImpl &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.season, season) || other.season == season));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, itemName, categoryId, season);

  /// Create a copy of SeasonalSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SeasonalSuggestionImplCopyWith<_$SeasonalSuggestionImpl> get copyWith =>
      __$$SeasonalSuggestionImplCopyWithImpl<_$SeasonalSuggestionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SeasonalSuggestionImplToJson(this);
  }
}

abstract class _SeasonalSuggestion implements SeasonalSuggestion {
  const factory _SeasonalSuggestion({
    required final String itemName,
    final String? categoryId,
    required final String season,
  }) = _$SeasonalSuggestionImpl;

  factory _SeasonalSuggestion.fromJson(Map<String, dynamic> json) =
      _$SeasonalSuggestionImpl.fromJson;

  @override
  String get itemName;
  @override
  String? get categoryId;
  @override
  String get season;

  /// Create a copy of SeasonalSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SeasonalSuggestionImplCopyWith<_$SeasonalSuggestionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShoppingSeasonalSuggestions _$ShoppingSeasonalSuggestionsFromJson(
  Map<String, dynamic> json,
) {
  return _ShoppingSeasonalSuggestions.fromJson(json);
}

/// @nodoc
mixin _$ShoppingSeasonalSuggestions {
  List<SeasonalSuggestion> get suggestions =>
      throw _privateConstructorUsedError;
  String get currentSeason => throw _privateConstructorUsedError;

  /// Serializes this ShoppingSeasonalSuggestions to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingSeasonalSuggestions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingSeasonalSuggestionsCopyWith<ShoppingSeasonalSuggestions>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingSeasonalSuggestionsCopyWith<$Res> {
  factory $ShoppingSeasonalSuggestionsCopyWith(
    ShoppingSeasonalSuggestions value,
    $Res Function(ShoppingSeasonalSuggestions) then,
  ) =
      _$ShoppingSeasonalSuggestionsCopyWithImpl<
        $Res,
        ShoppingSeasonalSuggestions
      >;
  @useResult
  $Res call({List<SeasonalSuggestion> suggestions, String currentSeason});
}

/// @nodoc
class _$ShoppingSeasonalSuggestionsCopyWithImpl<
  $Res,
  $Val extends ShoppingSeasonalSuggestions
>
    implements $ShoppingSeasonalSuggestionsCopyWith<$Res> {
  _$ShoppingSeasonalSuggestionsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingSeasonalSuggestions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? suggestions = null, Object? currentSeason = null}) {
    return _then(
      _value.copyWith(
            suggestions: null == suggestions
                ? _value.suggestions
                : suggestions // ignore: cast_nullable_to_non_nullable
                      as List<SeasonalSuggestion>,
            currentSeason: null == currentSeason
                ? _value.currentSeason
                : currentSeason // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingSeasonalSuggestionsImplCopyWith<$Res>
    implements $ShoppingSeasonalSuggestionsCopyWith<$Res> {
  factory _$$ShoppingSeasonalSuggestionsImplCopyWith(
    _$ShoppingSeasonalSuggestionsImpl value,
    $Res Function(_$ShoppingSeasonalSuggestionsImpl) then,
  ) = __$$ShoppingSeasonalSuggestionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<SeasonalSuggestion> suggestions, String currentSeason});
}

/// @nodoc
class __$$ShoppingSeasonalSuggestionsImplCopyWithImpl<$Res>
    extends
        _$ShoppingSeasonalSuggestionsCopyWithImpl<
          $Res,
          _$ShoppingSeasonalSuggestionsImpl
        >
    implements _$$ShoppingSeasonalSuggestionsImplCopyWith<$Res> {
  __$$ShoppingSeasonalSuggestionsImplCopyWithImpl(
    _$ShoppingSeasonalSuggestionsImpl _value,
    $Res Function(_$ShoppingSeasonalSuggestionsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingSeasonalSuggestions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? suggestions = null, Object? currentSeason = null}) {
    return _then(
      _$ShoppingSeasonalSuggestionsImpl(
        suggestions: null == suggestions
            ? _value._suggestions
            : suggestions // ignore: cast_nullable_to_non_nullable
                  as List<SeasonalSuggestion>,
        currentSeason: null == currentSeason
            ? _value.currentSeason
            : currentSeason // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ShoppingSeasonalSuggestionsImpl
    implements _ShoppingSeasonalSuggestions {
  const _$ShoppingSeasonalSuggestionsImpl({
    final List<SeasonalSuggestion> suggestions = const <SeasonalSuggestion>[],
    required this.currentSeason,
  }) : _suggestions = suggestions;

  factory _$ShoppingSeasonalSuggestionsImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$ShoppingSeasonalSuggestionsImplFromJson(json);

  final List<SeasonalSuggestion> _suggestions;
  @override
  @JsonKey()
  List<SeasonalSuggestion> get suggestions {
    if (_suggestions is EqualUnmodifiableListView) return _suggestions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_suggestions);
  }

  @override
  final String currentSeason;

  @override
  String toString() {
    return 'ShoppingSeasonalSuggestions(suggestions: $suggestions, currentSeason: $currentSeason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingSeasonalSuggestionsImpl &&
            const DeepCollectionEquality().equals(
              other._suggestions,
              _suggestions,
            ) &&
            (identical(other.currentSeason, currentSeason) ||
                other.currentSeason == currentSeason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_suggestions),
    currentSeason,
  );

  /// Create a copy of ShoppingSeasonalSuggestions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingSeasonalSuggestionsImplCopyWith<_$ShoppingSeasonalSuggestionsImpl>
  get copyWith =>
      __$$ShoppingSeasonalSuggestionsImplCopyWithImpl<
        _$ShoppingSeasonalSuggestionsImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingSeasonalSuggestionsImplToJson(this);
  }
}

abstract class _ShoppingSeasonalSuggestions
    implements ShoppingSeasonalSuggestions {
  const factory _ShoppingSeasonalSuggestions({
    final List<SeasonalSuggestion> suggestions,
    required final String currentSeason,
  }) = _$ShoppingSeasonalSuggestionsImpl;

  factory _ShoppingSeasonalSuggestions.fromJson(Map<String, dynamic> json) =
      _$ShoppingSeasonalSuggestionsImpl.fromJson;

  @override
  List<SeasonalSuggestion> get suggestions;
  @override
  String get currentSeason;

  /// Create a copy of ShoppingSeasonalSuggestions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingSeasonalSuggestionsImplCopyWith<_$ShoppingSeasonalSuggestionsImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ShoppingAnalyticsOut _$ShoppingAnalyticsOutFromJson(Map<String, dynamic> json) {
  return _ShoppingAnalyticsOut.fromJson(json);
}

/// @nodoc
mixin _$ShoppingAnalyticsOut {
  ShoppingSpendingAnalytics? get spending => throw _privateConstructorUsedError;
  ShoppingFrequencyAnalytics? get frequency =>
      throw _privateConstructorUsedError;
  ShoppingSeasonalSuggestions? get seasonal =>
      throw _privateConstructorUsedError;

  /// Serializes this ShoppingAnalyticsOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingAnalyticsOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingAnalyticsOutCopyWith<ShoppingAnalyticsOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingAnalyticsOutCopyWith<$Res> {
  factory $ShoppingAnalyticsOutCopyWith(
    ShoppingAnalyticsOut value,
    $Res Function(ShoppingAnalyticsOut) then,
  ) = _$ShoppingAnalyticsOutCopyWithImpl<$Res, ShoppingAnalyticsOut>;
  @useResult
  $Res call({
    ShoppingSpendingAnalytics? spending,
    ShoppingFrequencyAnalytics? frequency,
    ShoppingSeasonalSuggestions? seasonal,
  });

  $ShoppingSpendingAnalyticsCopyWith<$Res>? get spending;
  $ShoppingFrequencyAnalyticsCopyWith<$Res>? get frequency;
  $ShoppingSeasonalSuggestionsCopyWith<$Res>? get seasonal;
}

/// @nodoc
class _$ShoppingAnalyticsOutCopyWithImpl<
  $Res,
  $Val extends ShoppingAnalyticsOut
>
    implements $ShoppingAnalyticsOutCopyWith<$Res> {
  _$ShoppingAnalyticsOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingAnalyticsOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? spending = freezed,
    Object? frequency = freezed,
    Object? seasonal = freezed,
  }) {
    return _then(
      _value.copyWith(
            spending: freezed == spending
                ? _value.spending
                : spending // ignore: cast_nullable_to_non_nullable
                      as ShoppingSpendingAnalytics?,
            frequency: freezed == frequency
                ? _value.frequency
                : frequency // ignore: cast_nullable_to_non_nullable
                      as ShoppingFrequencyAnalytics?,
            seasonal: freezed == seasonal
                ? _value.seasonal
                : seasonal // ignore: cast_nullable_to_non_nullable
                      as ShoppingSeasonalSuggestions?,
          )
          as $Val,
    );
  }

  /// Create a copy of ShoppingAnalyticsOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ShoppingSpendingAnalyticsCopyWith<$Res>? get spending {
    if (_value.spending == null) {
      return null;
    }

    return $ShoppingSpendingAnalyticsCopyWith<$Res>(_value.spending!, (value) {
      return _then(_value.copyWith(spending: value) as $Val);
    });
  }

  /// Create a copy of ShoppingAnalyticsOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ShoppingFrequencyAnalyticsCopyWith<$Res>? get frequency {
    if (_value.frequency == null) {
      return null;
    }

    return $ShoppingFrequencyAnalyticsCopyWith<$Res>(_value.frequency!, (
      value,
    ) {
      return _then(_value.copyWith(frequency: value) as $Val);
    });
  }

  /// Create a copy of ShoppingAnalyticsOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ShoppingSeasonalSuggestionsCopyWith<$Res>? get seasonal {
    if (_value.seasonal == null) {
      return null;
    }

    return $ShoppingSeasonalSuggestionsCopyWith<$Res>(_value.seasonal!, (
      value,
    ) {
      return _then(_value.copyWith(seasonal: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ShoppingAnalyticsOutImplCopyWith<$Res>
    implements $ShoppingAnalyticsOutCopyWith<$Res> {
  factory _$$ShoppingAnalyticsOutImplCopyWith(
    _$ShoppingAnalyticsOutImpl value,
    $Res Function(_$ShoppingAnalyticsOutImpl) then,
  ) = __$$ShoppingAnalyticsOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    ShoppingSpendingAnalytics? spending,
    ShoppingFrequencyAnalytics? frequency,
    ShoppingSeasonalSuggestions? seasonal,
  });

  @override
  $ShoppingSpendingAnalyticsCopyWith<$Res>? get spending;
  @override
  $ShoppingFrequencyAnalyticsCopyWith<$Res>? get frequency;
  @override
  $ShoppingSeasonalSuggestionsCopyWith<$Res>? get seasonal;
}

/// @nodoc
class __$$ShoppingAnalyticsOutImplCopyWithImpl<$Res>
    extends _$ShoppingAnalyticsOutCopyWithImpl<$Res, _$ShoppingAnalyticsOutImpl>
    implements _$$ShoppingAnalyticsOutImplCopyWith<$Res> {
  __$$ShoppingAnalyticsOutImplCopyWithImpl(
    _$ShoppingAnalyticsOutImpl _value,
    $Res Function(_$ShoppingAnalyticsOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingAnalyticsOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? spending = freezed,
    Object? frequency = freezed,
    Object? seasonal = freezed,
  }) {
    return _then(
      _$ShoppingAnalyticsOutImpl(
        spending: freezed == spending
            ? _value.spending
            : spending // ignore: cast_nullable_to_non_nullable
                  as ShoppingSpendingAnalytics?,
        frequency: freezed == frequency
            ? _value.frequency
            : frequency // ignore: cast_nullable_to_non_nullable
                  as ShoppingFrequencyAnalytics?,
        seasonal: freezed == seasonal
            ? _value.seasonal
            : seasonal // ignore: cast_nullable_to_non_nullable
                  as ShoppingSeasonalSuggestions?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ShoppingAnalyticsOutImpl implements _ShoppingAnalyticsOut {
  const _$ShoppingAnalyticsOutImpl({
    this.spending,
    this.frequency,
    this.seasonal,
  });

  factory _$ShoppingAnalyticsOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingAnalyticsOutImplFromJson(json);

  @override
  final ShoppingSpendingAnalytics? spending;
  @override
  final ShoppingFrequencyAnalytics? frequency;
  @override
  final ShoppingSeasonalSuggestions? seasonal;

  @override
  String toString() {
    return 'ShoppingAnalyticsOut(spending: $spending, frequency: $frequency, seasonal: $seasonal)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingAnalyticsOutImpl &&
            (identical(other.spending, spending) ||
                other.spending == spending) &&
            (identical(other.frequency, frequency) ||
                other.frequency == frequency) &&
            (identical(other.seasonal, seasonal) ||
                other.seasonal == seasonal));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, spending, frequency, seasonal);

  /// Create a copy of ShoppingAnalyticsOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingAnalyticsOutImplCopyWith<_$ShoppingAnalyticsOutImpl>
  get copyWith =>
      __$$ShoppingAnalyticsOutImplCopyWithImpl<_$ShoppingAnalyticsOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingAnalyticsOutImplToJson(this);
  }
}

abstract class _ShoppingAnalyticsOut implements ShoppingAnalyticsOut {
  const factory _ShoppingAnalyticsOut({
    final ShoppingSpendingAnalytics? spending,
    final ShoppingFrequencyAnalytics? frequency,
    final ShoppingSeasonalSuggestions? seasonal,
  }) = _$ShoppingAnalyticsOutImpl;

  factory _ShoppingAnalyticsOut.fromJson(Map<String, dynamic> json) =
      _$ShoppingAnalyticsOutImpl.fromJson;

  @override
  ShoppingSpendingAnalytics? get spending;
  @override
  ShoppingFrequencyAnalytics? get frequency;
  @override
  ShoppingSeasonalSuggestions? get seasonal;

  /// Create a copy of ShoppingAnalyticsOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingAnalyticsOutImplCopyWith<_$ShoppingAnalyticsOutImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ShoppingSSEEvent _$ShoppingSSEEventFromJson(Map<String, dynamic> json) {
  return _ShoppingSSEEvent.fromJson(json);
}

/// @nodoc
mixin _$ShoppingSSEEvent {
  @JsonKey(
    fromJson: ShoppingSSEEventType.fromJson,
    toJson: _shoppingSSEEventTypeToJson,
  )
  ShoppingSSEEventType get type => throw _privateConstructorUsedError;
  ShoppingItemOut? get item => throw _privateConstructorUsedError;
  ShoppingListOut? get list => throw _privateConstructorUsedError;

  /// Serializes this ShoppingSSEEvent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingSSEEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingSSEEventCopyWith<ShoppingSSEEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingSSEEventCopyWith<$Res> {
  factory $ShoppingSSEEventCopyWith(
    ShoppingSSEEvent value,
    $Res Function(ShoppingSSEEvent) then,
  ) = _$ShoppingSSEEventCopyWithImpl<$Res, ShoppingSSEEvent>;
  @useResult
  $Res call({
    @JsonKey(
      fromJson: ShoppingSSEEventType.fromJson,
      toJson: _shoppingSSEEventTypeToJson,
    )
    ShoppingSSEEventType type,
    ShoppingItemOut? item,
    ShoppingListOut? list,
  });

  $ShoppingItemOutCopyWith<$Res>? get item;
  $ShoppingListOutCopyWith<$Res>? get list;
}

/// @nodoc
class _$ShoppingSSEEventCopyWithImpl<$Res, $Val extends ShoppingSSEEvent>
    implements $ShoppingSSEEventCopyWith<$Res> {
  _$ShoppingSSEEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingSSEEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? item = freezed,
    Object? list = freezed,
  }) {
    return _then(
      _value.copyWith(
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as ShoppingSSEEventType,
            item: freezed == item
                ? _value.item
                : item // ignore: cast_nullable_to_non_nullable
                      as ShoppingItemOut?,
            list: freezed == list
                ? _value.list
                : list // ignore: cast_nullable_to_non_nullable
                      as ShoppingListOut?,
          )
          as $Val,
    );
  }

  /// Create a copy of ShoppingSSEEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ShoppingItemOutCopyWith<$Res>? get item {
    if (_value.item == null) {
      return null;
    }

    return $ShoppingItemOutCopyWith<$Res>(_value.item!, (value) {
      return _then(_value.copyWith(item: value) as $Val);
    });
  }

  /// Create a copy of ShoppingSSEEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ShoppingListOutCopyWith<$Res>? get list {
    if (_value.list == null) {
      return null;
    }

    return $ShoppingListOutCopyWith<$Res>(_value.list!, (value) {
      return _then(_value.copyWith(list: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ShoppingSSEEventImplCopyWith<$Res>
    implements $ShoppingSSEEventCopyWith<$Res> {
  factory _$$ShoppingSSEEventImplCopyWith(
    _$ShoppingSSEEventImpl value,
    $Res Function(_$ShoppingSSEEventImpl) then,
  ) = __$$ShoppingSSEEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(
      fromJson: ShoppingSSEEventType.fromJson,
      toJson: _shoppingSSEEventTypeToJson,
    )
    ShoppingSSEEventType type,
    ShoppingItemOut? item,
    ShoppingListOut? list,
  });

  @override
  $ShoppingItemOutCopyWith<$Res>? get item;
  @override
  $ShoppingListOutCopyWith<$Res>? get list;
}

/// @nodoc
class __$$ShoppingSSEEventImplCopyWithImpl<$Res>
    extends _$ShoppingSSEEventCopyWithImpl<$Res, _$ShoppingSSEEventImpl>
    implements _$$ShoppingSSEEventImplCopyWith<$Res> {
  __$$ShoppingSSEEventImplCopyWithImpl(
    _$ShoppingSSEEventImpl _value,
    $Res Function(_$ShoppingSSEEventImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingSSEEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? item = freezed,
    Object? list = freezed,
  }) {
    return _then(
      _$ShoppingSSEEventImpl(
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ShoppingSSEEventType,
        item: freezed == item
            ? _value.item
            : item // ignore: cast_nullable_to_non_nullable
                  as ShoppingItemOut?,
        list: freezed == list
            ? _value.list
            : list // ignore: cast_nullable_to_non_nullable
                  as ShoppingListOut?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ShoppingSSEEventImpl implements _ShoppingSSEEvent {
  const _$ShoppingSSEEventImpl({
    @JsonKey(
      fromJson: ShoppingSSEEventType.fromJson,
      toJson: _shoppingSSEEventTypeToJson,
    )
    required this.type,
    this.item,
    this.list,
  });

  factory _$ShoppingSSEEventImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingSSEEventImplFromJson(json);

  @override
  @JsonKey(
    fromJson: ShoppingSSEEventType.fromJson,
    toJson: _shoppingSSEEventTypeToJson,
  )
  final ShoppingSSEEventType type;
  @override
  final ShoppingItemOut? item;
  @override
  final ShoppingListOut? list;

  @override
  String toString() {
    return 'ShoppingSSEEvent(type: $type, item: $item, list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingSSEEventImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.item, item) || other.item == item) &&
            (identical(other.list, list) || other.list == list));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, item, list);

  /// Create a copy of ShoppingSSEEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingSSEEventImplCopyWith<_$ShoppingSSEEventImpl> get copyWith =>
      __$$ShoppingSSEEventImplCopyWithImpl<_$ShoppingSSEEventImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingSSEEventImplToJson(this);
  }
}

abstract class _ShoppingSSEEvent implements ShoppingSSEEvent {
  const factory _ShoppingSSEEvent({
    @JsonKey(
      fromJson: ShoppingSSEEventType.fromJson,
      toJson: _shoppingSSEEventTypeToJson,
    )
    required final ShoppingSSEEventType type,
    final ShoppingItemOut? item,
    final ShoppingListOut? list,
  }) = _$ShoppingSSEEventImpl;

  factory _ShoppingSSEEvent.fromJson(Map<String, dynamic> json) =
      _$ShoppingSSEEventImpl.fromJson;

  @override
  @JsonKey(
    fromJson: ShoppingSSEEventType.fromJson,
    toJson: _shoppingSSEEventTypeToJson,
  )
  ShoppingSSEEventType get type;
  @override
  ShoppingItemOut? get item;
  @override
  ShoppingListOut? get list;

  /// Create a copy of ShoppingSSEEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingSSEEventImplCopyWith<_$ShoppingSSEEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
