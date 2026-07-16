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
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get quantity => throw _privateConstructorUsedError;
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity,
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
                      as int,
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity,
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
                  as int,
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.quantity,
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
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int quantity;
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required final int quantity,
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
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get quantity;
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
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get quantity => throw _privateConstructorUsedError;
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity,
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
                      as int,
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity,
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
                  as int,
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.quantity,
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
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int quantity;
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required final int quantity,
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
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get quantity;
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

StoreAisle _$StoreAisleFromJson(Map<String, dynamic> json) {
  return _StoreAisle.fromJson(json);
}

/// @nodoc
mixin _$StoreAisle {
  String? get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get position => throw _privateConstructorUsedError;

  /// Serializes this StoreAisle to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StoreAisle
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StoreAisleCopyWith<StoreAisle> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoreAisleCopyWith<$Res> {
  factory $StoreAisleCopyWith(
    StoreAisle value,
    $Res Function(StoreAisle) then,
  ) = _$StoreAisleCopyWithImpl<$Res, StoreAisle>;
  @useResult
  $Res call({String? id, String name, int position});
}

/// @nodoc
class _$StoreAisleCopyWithImpl<$Res, $Val extends StoreAisle>
    implements $StoreAisleCopyWith<$Res> {
  _$StoreAisleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoreAisle
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = null,
    Object? position = null,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            position: null == position
                ? _value.position
                : position // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StoreAisleImplCopyWith<$Res>
    implements $StoreAisleCopyWith<$Res> {
  factory _$$StoreAisleImplCopyWith(
    _$StoreAisleImpl value,
    $Res Function(_$StoreAisleImpl) then,
  ) = __$$StoreAisleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? id, String name, int position});
}

/// @nodoc
class __$$StoreAisleImplCopyWithImpl<$Res>
    extends _$StoreAisleCopyWithImpl<$Res, _$StoreAisleImpl>
    implements _$$StoreAisleImplCopyWith<$Res> {
  __$$StoreAisleImplCopyWithImpl(
    _$StoreAisleImpl _value,
    $Res Function(_$StoreAisleImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoreAisle
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = null,
    Object? position = null,
  }) {
    return _then(
      _$StoreAisleImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        position: null == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StoreAisleImpl implements _StoreAisle {
  const _$StoreAisleImpl({this.id, required this.name, required this.position});

  factory _$StoreAisleImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoreAisleImplFromJson(json);

  @override
  final String? id;
  @override
  final String name;
  @override
  final int position;

  @override
  String toString() {
    return 'StoreAisle(id: $id, name: $name, position: $position)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoreAisleImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.position, position) ||
                other.position == position));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, position);

  /// Create a copy of StoreAisle
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoreAisleImplCopyWith<_$StoreAisleImpl> get copyWith =>
      __$$StoreAisleImplCopyWithImpl<_$StoreAisleImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StoreAisleImplToJson(this);
  }
}

abstract class _StoreAisle implements StoreAisle {
  const factory _StoreAisle({
    final String? id,
    required final String name,
    required final int position,
  }) = _$StoreAisleImpl;

  factory _StoreAisle.fromJson(Map<String, dynamic> json) =
      _$StoreAisleImpl.fromJson;

  @override
  String? get id;
  @override
  String get name;
  @override
  int get position;

  /// Create a copy of StoreAisle
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoreAisleImplCopyWith<_$StoreAisleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StoreCreate _$StoreCreateFromJson(Map<String, dynamic> json) {
  return _StoreCreate.fromJson(json);
}

/// @nodoc
mixin _$StoreCreate {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  List<StoreAisle> get aisles => throw _privateConstructorUsedError;
  Map<String, List<String>> get aisleCategoryMap =>
      throw _privateConstructorUsedError;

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
  $Res call({
    String name,
    String description,
    String address,
    String color,
    List<StoreAisle> aisles,
    Map<String, List<String>> aisleCategoryMap,
  });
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
    Object? description = null,
    Object? address = null,
    Object? color = null,
    Object? aisles = null,
    Object? aisleCategoryMap = null,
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
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
            aisles: null == aisles
                ? _value.aisles
                : aisles // ignore: cast_nullable_to_non_nullable
                      as List<StoreAisle>,
            aisleCategoryMap: null == aisleCategoryMap
                ? _value.aisleCategoryMap
                : aisleCategoryMap // ignore: cast_nullable_to_non_nullable
                      as Map<String, List<String>>,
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
  $Res call({
    String name,
    String description,
    String address,
    String color,
    List<StoreAisle> aisles,
    Map<String, List<String>> aisleCategoryMap,
  });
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
    Object? description = null,
    Object? address = null,
    Object? color = null,
    Object? aisles = null,
    Object? aisleCategoryMap = null,
  }) {
    return _then(
      _$StoreCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
        aisles: null == aisles
            ? _value._aisles
            : aisles // ignore: cast_nullable_to_non_nullable
                  as List<StoreAisle>,
        aisleCategoryMap: null == aisleCategoryMap
            ? _value._aisleCategoryMap
            : aisleCategoryMap // ignore: cast_nullable_to_non_nullable
                  as Map<String, List<String>>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StoreCreateImpl implements _StoreCreate {
  const _$StoreCreateImpl({
    required this.name,
    this.description = '',
    this.address = '',
    this.color = '#000000',
    final List<StoreAisle> aisles = const <StoreAisle>[],
    final Map<String, List<String>> aisleCategoryMap =
        const <String, List<String>>{},
  }) : _aisles = aisles,
       _aisleCategoryMap = aisleCategoryMap;

  factory _$StoreCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoreCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String address;
  @override
  @JsonKey()
  final String color;
  final List<StoreAisle> _aisles;
  @override
  @JsonKey()
  List<StoreAisle> get aisles {
    if (_aisles is EqualUnmodifiableListView) return _aisles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_aisles);
  }

  final Map<String, List<String>> _aisleCategoryMap;
  @override
  @JsonKey()
  Map<String, List<String>> get aisleCategoryMap {
    if (_aisleCategoryMap is EqualUnmodifiableMapView) return _aisleCategoryMap;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_aisleCategoryMap);
  }

  @override
  String toString() {
    return 'StoreCreate(name: $name, description: $description, address: $address, color: $color, aisles: $aisles, aisleCategoryMap: $aisleCategoryMap)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoreCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.color, color) || other.color == color) &&
            const DeepCollectionEquality().equals(other._aisles, _aisles) &&
            const DeepCollectionEquality().equals(
              other._aisleCategoryMap,
              _aisleCategoryMap,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    description,
    address,
    color,
    const DeepCollectionEquality().hash(_aisles),
    const DeepCollectionEquality().hash(_aisleCategoryMap),
  );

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
    final String description,
    final String address,
    final String color,
    final List<StoreAisle> aisles,
    final Map<String, List<String>> aisleCategoryMap,
  }) = _$StoreCreateImpl;

  factory _StoreCreate.fromJson(Map<String, dynamic> json) =
      _$StoreCreateImpl.fromJson;

  @override
  String get name;
  @override
  String get description;
  @override
  String get address;
  @override
  String get color;
  @override
  List<StoreAisle> get aisles;
  @override
  Map<String, List<String>> get aisleCategoryMap;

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
  String get description => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  List<StoreAisle> get aisles => throw _privateConstructorUsedError;
  Map<String, List<String>> get aisleCategoryMap =>
      throw _privateConstructorUsedError;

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
  $Res call({
    String name,
    String description,
    String address,
    String color,
    List<StoreAisle> aisles,
    Map<String, List<String>> aisleCategoryMap,
  });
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
    Object? description = null,
    Object? address = null,
    Object? color = null,
    Object? aisles = null,
    Object? aisleCategoryMap = null,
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
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
            aisles: null == aisles
                ? _value.aisles
                : aisles // ignore: cast_nullable_to_non_nullable
                      as List<StoreAisle>,
            aisleCategoryMap: null == aisleCategoryMap
                ? _value.aisleCategoryMap
                : aisleCategoryMap // ignore: cast_nullable_to_non_nullable
                      as Map<String, List<String>>,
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
  $Res call({
    String name,
    String description,
    String address,
    String color,
    List<StoreAisle> aisles,
    Map<String, List<String>> aisleCategoryMap,
  });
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
    Object? description = null,
    Object? address = null,
    Object? color = null,
    Object? aisles = null,
    Object? aisleCategoryMap = null,
  }) {
    return _then(
      _$StoreUpdateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
        aisles: null == aisles
            ? _value._aisles
            : aisles // ignore: cast_nullable_to_non_nullable
                  as List<StoreAisle>,
        aisleCategoryMap: null == aisleCategoryMap
            ? _value._aisleCategoryMap
            : aisleCategoryMap // ignore: cast_nullable_to_non_nullable
                  as Map<String, List<String>>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StoreUpdateImpl implements _StoreUpdate {
  const _$StoreUpdateImpl({
    required this.name,
    this.description = '',
    this.address = '',
    this.color = '#000000',
    final List<StoreAisle> aisles = const <StoreAisle>[],
    final Map<String, List<String>> aisleCategoryMap =
        const <String, List<String>>{},
  }) : _aisles = aisles,
       _aisleCategoryMap = aisleCategoryMap;

  factory _$StoreUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoreUpdateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String address;
  @override
  @JsonKey()
  final String color;
  final List<StoreAisle> _aisles;
  @override
  @JsonKey()
  List<StoreAisle> get aisles {
    if (_aisles is EqualUnmodifiableListView) return _aisles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_aisles);
  }

  final Map<String, List<String>> _aisleCategoryMap;
  @override
  @JsonKey()
  Map<String, List<String>> get aisleCategoryMap {
    if (_aisleCategoryMap is EqualUnmodifiableMapView) return _aisleCategoryMap;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_aisleCategoryMap);
  }

  @override
  String toString() {
    return 'StoreUpdate(name: $name, description: $description, address: $address, color: $color, aisles: $aisles, aisleCategoryMap: $aisleCategoryMap)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoreUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.color, color) || other.color == color) &&
            const DeepCollectionEquality().equals(other._aisles, _aisles) &&
            const DeepCollectionEquality().equals(
              other._aisleCategoryMap,
              _aisleCategoryMap,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    description,
    address,
    color,
    const DeepCollectionEquality().hash(_aisles),
    const DeepCollectionEquality().hash(_aisleCategoryMap),
  );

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
    final String description,
    final String address,
    final String color,
    final List<StoreAisle> aisles,
    final Map<String, List<String>> aisleCategoryMap,
  }) = _$StoreUpdateImpl;

  factory _StoreUpdate.fromJson(Map<String, dynamic> json) =
      _$StoreUpdateImpl.fromJson;

  @override
  String get name;
  @override
  String get description;
  @override
  String get address;
  @override
  String get color;
  @override
  List<StoreAisle> get aisles;
  @override
  Map<String, List<String>> get aisleCategoryMap;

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
  String get description => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  String get logoPath => throw _privateConstructorUsedError;
  List<StoreAisle> get aisles => throw _privateConstructorUsedError;
  Map<String, List<String>> get aisleCategoryMap =>
      throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
    String description,
    String address,
    String color,
    String logoPath,
    List<StoreAisle> aisles,
    Map<String, List<String>> aisleCategoryMap,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
    Object? description = null,
    Object? address = null,
    Object? color = null,
    Object? logoPath = null,
    Object? aisles = null,
    Object? aisleCategoryMap = null,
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
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
            logoPath: null == logoPath
                ? _value.logoPath
                : logoPath // ignore: cast_nullable_to_non_nullable
                      as String,
            aisles: null == aisles
                ? _value.aisles
                : aisles // ignore: cast_nullable_to_non_nullable
                      as List<StoreAisle>,
            aisleCategoryMap: null == aisleCategoryMap
                ? _value.aisleCategoryMap
                : aisleCategoryMap // ignore: cast_nullable_to_non_nullable
                      as Map<String, List<String>>,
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
    String description,
    String address,
    String color,
    String logoPath,
    List<StoreAisle> aisles,
    Map<String, List<String>> aisleCategoryMap,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
    Object? description = null,
    Object? address = null,
    Object? color = null,
    Object? logoPath = null,
    Object? aisles = null,
    Object? aisleCategoryMap = null,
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
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
        logoPath: null == logoPath
            ? _value.logoPath
            : logoPath // ignore: cast_nullable_to_non_nullable
                  as String,
        aisles: null == aisles
            ? _value._aisles
            : aisles // ignore: cast_nullable_to_non_nullable
                  as List<StoreAisle>,
        aisleCategoryMap: null == aisleCategoryMap
            ? _value._aisleCategoryMap
            : aisleCategoryMap // ignore: cast_nullable_to_non_nullable
                  as Map<String, List<String>>,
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
class _$StoreOutImpl implements _StoreOut {
  const _$StoreOutImpl({
    required this.id,
    required this.name,
    this.description = '',
    this.address = '',
    this.color = '#000000',
    this.logoPath = '',
    final List<StoreAisle> aisles = const <StoreAisle>[],
    final Map<String, List<String>> aisleCategoryMap =
        const <String, List<String>>{},
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  }) : _aisles = aisles,
       _aisleCategoryMap = aisleCategoryMap;

  factory _$StoreOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoreOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String address;
  @override
  @JsonKey()
  final String color;
  @override
  @JsonKey()
  final String logoPath;
  final List<StoreAisle> _aisles;
  @override
  @JsonKey()
  List<StoreAisle> get aisles {
    if (_aisles is EqualUnmodifiableListView) return _aisles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_aisles);
  }

  final Map<String, List<String>> _aisleCategoryMap;
  @override
  @JsonKey()
  Map<String, List<String>> get aisleCategoryMap {
    if (_aisleCategoryMap is EqualUnmodifiableMapView) return _aisleCategoryMap;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_aisleCategoryMap);
  }

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'StoreOut(id: $id, name: $name, description: $description, address: $address, color: $color, logoPath: $logoPath, aisles: $aisles, aisleCategoryMap: $aisleCategoryMap, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoreOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.logoPath, logoPath) ||
                other.logoPath == logoPath) &&
            const DeepCollectionEquality().equals(other._aisles, _aisles) &&
            const DeepCollectionEquality().equals(
              other._aisleCategoryMap,
              _aisleCategoryMap,
            ) &&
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
    address,
    color,
    logoPath,
    const DeepCollectionEquality().hash(_aisles),
    const DeepCollectionEquality().hash(_aisleCategoryMap),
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
    final String description,
    final String address,
    final String color,
    final String logoPath,
    final List<StoreAisle> aisles,
    final Map<String, List<String>> aisleCategoryMap,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$StoreOutImpl;

  factory _StoreOut.fromJson(Map<String, dynamic> json) =
      _$StoreOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  String get address;
  @override
  String get color;
  @override
  String get logoPath;
  @override
  List<StoreAisle> get aisles;
  @override
  Map<String, List<String>> get aisleCategoryMap;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
  int get position => throw _privateConstructorUsedError;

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
  $Res call({String name, int position});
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
  $Res call({Object? name = null, Object? position = null}) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            position: null == position
                ? _value.position
                : position // ignore: cast_nullable_to_non_nullable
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
  $Res call({String name, int position});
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
  $Res call({Object? name = null, Object? position = null}) {
    return _then(
      _$AisleCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        position: null == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AisleCreateImpl implements _AisleCreate {
  const _$AisleCreateImpl({required this.name, required this.position});

  factory _$AisleCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$AisleCreateImplFromJson(json);

  @override
  final String name;
  @override
  final int position;

  @override
  String toString() {
    return 'AisleCreate(name: $name, position: $position)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AisleCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.position, position) ||
                other.position == position));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, position);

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
    required final int position,
  }) = _$AisleCreateImpl;

  factory _AisleCreate.fromJson(Map<String, dynamic> json) =
      _$AisleCreateImpl.fromJson;

  @override
  String get name;
  @override
  int get position;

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
  int get position => throw _privateConstructorUsedError;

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
  $Res call({String name, int position});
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
  $Res call({Object? name = null, Object? position = null}) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            position: null == position
                ? _value.position
                : position // ignore: cast_nullable_to_non_nullable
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
  $Res call({String name, int position});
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
  $Res call({Object? name = null, Object? position = null}) {
    return _then(
      _$AisleUpdateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        position: null == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AisleUpdateImpl implements _AisleUpdate {
  const _$AisleUpdateImpl({required this.name, required this.position});

  factory _$AisleUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$AisleUpdateImplFromJson(json);

  @override
  final String name;
  @override
  final int position;

  @override
  String toString() {
    return 'AisleUpdate(name: $name, position: $position)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AisleUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.position, position) ||
                other.position == position));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, position);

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
    required final int position,
  }) = _$AisleUpdateImpl;

  factory _AisleUpdate.fromJson(Map<String, dynamic> json) =
      _$AisleUpdateImpl.fromJson;

  @override
  String get name;
  @override
  int get position;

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
  int get position => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
    int position,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
    Object? position = null,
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
            position: null == position
                ? _value.position
                : position // ignore: cast_nullable_to_non_nullable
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
    int position,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
    Object? position = null,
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
        position: null == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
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

@JsonSerializable(explicitToJson: true)
class _$AisleOutImpl implements _AisleOut {
  const _$AisleOutImpl({
    required this.id,
    required this.storeId,
    required this.name,
    required this.position,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
  final int position;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'AisleOut(id: $id, storeId: $storeId, name: $name, position: $position, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AisleOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.position, position) ||
                other.position == position) &&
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
    storeId,
    name,
    position,
    createdAt,
    updatedAt,
  );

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
    required final int position,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
  int get position;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
  String get description => throw _privateConstructorUsedError;
  String get defaultCategory => throw _privateConstructorUsedError;
  bool get isTemplate => throw _privateConstructorUsedError;
  String? get sourceTemplateId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get budget => throw _privateConstructorUsedError;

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
    String description,
    String defaultCategory,
    bool isTemplate,
    String? sourceTemplateId,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int budget,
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
    Object? description = null,
    Object? defaultCategory = null,
    Object? isTemplate = null,
    Object? sourceTemplateId = freezed,
    Object? budget = null,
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
            defaultCategory: null == defaultCategory
                ? _value.defaultCategory
                : defaultCategory // ignore: cast_nullable_to_non_nullable
                      as String,
            isTemplate: null == isTemplate
                ? _value.isTemplate
                : isTemplate // ignore: cast_nullable_to_non_nullable
                      as bool,
            sourceTemplateId: freezed == sourceTemplateId
                ? _value.sourceTemplateId
                : sourceTemplateId // ignore: cast_nullable_to_non_nullable
                      as String?,
            budget: null == budget
                ? _value.budget
                : budget // ignore: cast_nullable_to_non_nullable
                      as int,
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
    String description,
    String defaultCategory,
    bool isTemplate,
    String? sourceTemplateId,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int budget,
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
    Object? description = null,
    Object? defaultCategory = null,
    Object? isTemplate = null,
    Object? sourceTemplateId = freezed,
    Object? budget = null,
  }) {
    return _then(
      _$ShoppingListCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        defaultCategory: null == defaultCategory
            ? _value.defaultCategory
            : defaultCategory // ignore: cast_nullable_to_non_nullable
                  as String,
        isTemplate: null == isTemplate
            ? _value.isTemplate
            : isTemplate // ignore: cast_nullable_to_non_nullable
                  as bool,
        sourceTemplateId: freezed == sourceTemplateId
            ? _value.sourceTemplateId
            : sourceTemplateId // ignore: cast_nullable_to_non_nullable
                  as String?,
        budget: null == budget
            ? _value.budget
            : budget // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShoppingListCreateImpl implements _ShoppingListCreate {
  const _$ShoppingListCreateImpl({
    required this.name,
    this.description = '',
    this.defaultCategory = '',
    this.isTemplate = false,
    this.sourceTemplateId,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) this.budget = 0,
  });

  factory _$ShoppingListCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingListCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String defaultCategory;
  @override
  @JsonKey()
  final bool isTemplate;
  @override
  final String? sourceTemplateId;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int budget;

  @override
  String toString() {
    return 'ShoppingListCreate(name: $name, description: $description, defaultCategory: $defaultCategory, isTemplate: $isTemplate, sourceTemplateId: $sourceTemplateId, budget: $budget)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingListCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.defaultCategory, defaultCategory) ||
                other.defaultCategory == defaultCategory) &&
            (identical(other.isTemplate, isTemplate) ||
                other.isTemplate == isTemplate) &&
            (identical(other.sourceTemplateId, sourceTemplateId) ||
                other.sourceTemplateId == sourceTemplateId) &&
            (identical(other.budget, budget) || other.budget == budget));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    description,
    defaultCategory,
    isTemplate,
    sourceTemplateId,
    budget,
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
    final String description,
    final String defaultCategory,
    final bool isTemplate,
    final String? sourceTemplateId,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) final int budget,
  }) = _$ShoppingListCreateImpl;

  factory _ShoppingListCreate.fromJson(Map<String, dynamic> json) =
      _$ShoppingListCreateImpl.fromJson;

  @override
  String get name;
  @override
  String get description;
  @override
  String get defaultCategory;
  @override
  bool get isTemplate;
  @override
  String? get sourceTemplateId;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get budget;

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
  String? get defaultCategory => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get budget => throw _privateConstructorUsedError;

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
    String? defaultCategory,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? budget,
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
    Object? defaultCategory = freezed,
    Object? budget = freezed,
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
            defaultCategory: freezed == defaultCategory
                ? _value.defaultCategory
                : defaultCategory // ignore: cast_nullable_to_non_nullable
                      as String?,
            budget: freezed == budget
                ? _value.budget
                : budget // ignore: cast_nullable_to_non_nullable
                      as int?,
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
    String? defaultCategory,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? budget,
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
    Object? defaultCategory = freezed,
    Object? budget = freezed,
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
        defaultCategory: freezed == defaultCategory
            ? _value.defaultCategory
            : defaultCategory // ignore: cast_nullable_to_non_nullable
                  as String?,
        budget: freezed == budget
            ? _value.budget
            : budget // ignore: cast_nullable_to_non_nullable
                  as int?,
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
    this.defaultCategory,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    this.budget,
  });

  factory _$ShoppingListUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingListUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  final String? description;
  @override
  final String? defaultCategory;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  final int? budget;

  @override
  String toString() {
    return 'ShoppingListUpdate(name: $name, description: $description, defaultCategory: $defaultCategory, budget: $budget)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingListUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.defaultCategory, defaultCategory) ||
                other.defaultCategory == defaultCategory) &&
            (identical(other.budget, budget) || other.budget == budget));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, description, defaultCategory, budget);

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
    final String? defaultCategory,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    final int? budget,
  }) = _$ShoppingListUpdateImpl;

  factory _ShoppingListUpdate.fromJson(Map<String, dynamic> json) =
      _$ShoppingListUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  String? get description;
  @override
  String? get defaultCategory;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get budget;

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
  String get description => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: ShoppingListStatus.fromJson,
    toJson: _shoppingListStatusToJson,
  )
  ShoppingListStatus get status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get completedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  int get itemCount => throw _privateConstructorUsedError;
  int get checkedCount => throw _privateConstructorUsedError;
  String get defaultCategory => throw _privateConstructorUsedError;
  bool get isTemplate => throw _privateConstructorUsedError;
  String? get sourceTemplateId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get budget => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get estimatedTotal => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get actualTotal => throw _privateConstructorUsedError;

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
    String description,
    @JsonKey(
      fromJson: ShoppingListStatus.fromJson,
      toJson: _shoppingListStatusToJson,
    )
    ShoppingListStatus status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? completedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    int itemCount,
    int checkedCount,
    String defaultCategory,
    bool isTemplate,
    String? sourceTemplateId,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int budget,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int estimatedTotal,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int actualTotal,
  });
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
    Object? description = null,
    Object? status = null,
    Object? completedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? itemCount = null,
    Object? checkedCount = null,
    Object? defaultCategory = null,
    Object? isTemplate = null,
    Object? sourceTemplateId = freezed,
    Object? budget = null,
    Object? estimatedTotal = null,
    Object? actualTotal = null,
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
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as ShoppingListStatus,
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
            itemCount: null == itemCount
                ? _value.itemCount
                : itemCount // ignore: cast_nullable_to_non_nullable
                      as int,
            checkedCount: null == checkedCount
                ? _value.checkedCount
                : checkedCount // ignore: cast_nullable_to_non_nullable
                      as int,
            defaultCategory: null == defaultCategory
                ? _value.defaultCategory
                : defaultCategory // ignore: cast_nullable_to_non_nullable
                      as String,
            isTemplate: null == isTemplate
                ? _value.isTemplate
                : isTemplate // ignore: cast_nullable_to_non_nullable
                      as bool,
            sourceTemplateId: freezed == sourceTemplateId
                ? _value.sourceTemplateId
                : sourceTemplateId // ignore: cast_nullable_to_non_nullable
                      as String?,
            budget: null == budget
                ? _value.budget
                : budget // ignore: cast_nullable_to_non_nullable
                      as int,
            estimatedTotal: null == estimatedTotal
                ? _value.estimatedTotal
                : estimatedTotal // ignore: cast_nullable_to_non_nullable
                      as int,
            actualTotal: null == actualTotal
                ? _value.actualTotal
                : actualTotal // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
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
    String description,
    @JsonKey(
      fromJson: ShoppingListStatus.fromJson,
      toJson: _shoppingListStatusToJson,
    )
    ShoppingListStatus status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? completedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    int itemCount,
    int checkedCount,
    String defaultCategory,
    bool isTemplate,
    String? sourceTemplateId,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int budget,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int estimatedTotal,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int actualTotal,
  });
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
    Object? description = null,
    Object? status = null,
    Object? completedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? itemCount = null,
    Object? checkedCount = null,
    Object? defaultCategory = null,
    Object? isTemplate = null,
    Object? sourceTemplateId = freezed,
    Object? budget = null,
    Object? estimatedTotal = null,
    Object? actualTotal = null,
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
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ShoppingListStatus,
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
        itemCount: null == itemCount
            ? _value.itemCount
            : itemCount // ignore: cast_nullable_to_non_nullable
                  as int,
        checkedCount: null == checkedCount
            ? _value.checkedCount
            : checkedCount // ignore: cast_nullable_to_non_nullable
                  as int,
        defaultCategory: null == defaultCategory
            ? _value.defaultCategory
            : defaultCategory // ignore: cast_nullable_to_non_nullable
                  as String,
        isTemplate: null == isTemplate
            ? _value.isTemplate
            : isTemplate // ignore: cast_nullable_to_non_nullable
                  as bool,
        sourceTemplateId: freezed == sourceTemplateId
            ? _value.sourceTemplateId
            : sourceTemplateId // ignore: cast_nullable_to_non_nullable
                  as String?,
        budget: null == budget
            ? _value.budget
            : budget // ignore: cast_nullable_to_non_nullable
                  as int,
        estimatedTotal: null == estimatedTotal
            ? _value.estimatedTotal
            : estimatedTotal // ignore: cast_nullable_to_non_nullable
                  as int,
        actualTotal: null == actualTotal
            ? _value.actualTotal
            : actualTotal // ignore: cast_nullable_to_non_nullable
                  as int,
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
    this.description = '',
    @JsonKey(
      fromJson: ShoppingListStatus.fromJson,
      toJson: _shoppingListStatusToJson,
    )
    required this.status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.completedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
    this.itemCount = 0,
    this.checkedCount = 0,
    this.defaultCategory = '',
    this.isTemplate = false,
    this.sourceTemplateId,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) this.budget = 0,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    this.estimatedTotal = 0,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) this.actualTotal = 0,
  });

  factory _$ShoppingListOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingListOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey(
    fromJson: ShoppingListStatus.fromJson,
    toJson: _shoppingListStatusToJson,
  )
  final ShoppingListStatus status;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? completedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;
  @override
  @JsonKey()
  final int itemCount;
  @override
  @JsonKey()
  final int checkedCount;
  @override
  @JsonKey()
  final String defaultCategory;
  @override
  @JsonKey()
  final bool isTemplate;
  @override
  final String? sourceTemplateId;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int budget;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int estimatedTotal;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int actualTotal;

  @override
  String toString() {
    return 'ShoppingListOut(id: $id, name: $name, description: $description, status: $status, completedAt: $completedAt, createdAt: $createdAt, updatedAt: $updatedAt, itemCount: $itemCount, checkedCount: $checkedCount, defaultCategory: $defaultCategory, isTemplate: $isTemplate, sourceTemplateId: $sourceTemplateId, budget: $budget, estimatedTotal: $estimatedTotal, actualTotal: $actualTotal)';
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
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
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
            (identical(other.budget, budget) || other.budget == budget) &&
            (identical(other.estimatedTotal, estimatedTotal) ||
                other.estimatedTotal == estimatedTotal) &&
            (identical(other.actualTotal, actualTotal) ||
                other.actualTotal == actualTotal));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    status,
    completedAt,
    createdAt,
    updatedAt,
    itemCount,
    checkedCount,
    defaultCategory,
    isTemplate,
    sourceTemplateId,
    budget,
    estimatedTotal,
    actualTotal,
  );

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
    final String description,
    @JsonKey(
      fromJson: ShoppingListStatus.fromJson,
      toJson: _shoppingListStatusToJson,
    )
    required final ShoppingListStatus status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? completedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
    final int itemCount,
    final int checkedCount,
    final String defaultCategory,
    final bool isTemplate,
    final String? sourceTemplateId,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) final int budget,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    final int estimatedTotal,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) final int actualTotal,
  }) = _$ShoppingListOutImpl;

  factory _ShoppingListOut.fromJson(Map<String, dynamic> json) =
      _$ShoppingListOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  @JsonKey(
    fromJson: ShoppingListStatus.fromJson,
    toJson: _shoppingListStatusToJson,
  )
  ShoppingListStatus get status;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get completedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;
  @override
  int get itemCount;
  @override
  int get checkedCount;
  @override
  String get defaultCategory;
  @override
  bool get isTemplate;
  @override
  String? get sourceTemplateId;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get budget;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get estimatedTotal;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get actualTotal;

  /// Create a copy of ShoppingListOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingListOutImplCopyWith<_$ShoppingListOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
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
  @JsonKey(name: 'isTemplate')
  bool? get isTemplate => throw _privateConstructorUsedError;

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
    @JsonKey(name: 'isTemplate') bool? isTemplate,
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
  $Res call({Object? status = freezed, Object? isTemplate = freezed}) {
    return _then(
      _value.copyWith(
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as ShoppingListStatus?,
            isTemplate: freezed == isTemplate
                ? _value.isTemplate
                : isTemplate // ignore: cast_nullable_to_non_nullable
                      as bool?,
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
    @JsonKey(name: 'isTemplate') bool? isTemplate,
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
  $Res call({Object? status = freezed, Object? isTemplate = freezed}) {
    return _then(
      _$ShoppingListQueryImpl(
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ShoppingListStatus?,
        isTemplate: freezed == isTemplate
            ? _value.isTemplate
            : isTemplate // ignore: cast_nullable_to_non_nullable
                  as bool?,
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
    @JsonKey(name: 'isTemplate') this.isTemplate,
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
  @JsonKey(name: 'isTemplate')
  final bool? isTemplate;

  @override
  String toString() {
    return 'ShoppingListQuery(status: $status, isTemplate: $isTemplate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingListQueryImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isTemplate, isTemplate) ||
                other.isTemplate == isTemplate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, isTemplate);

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
    @JsonKey(name: 'isTemplate') final bool? isTemplate,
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
  @JsonKey(name: 'isTemplate')
  bool? get isTemplate;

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
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String? get foodItemId => throw _privateConstructorUsedError;
  String? get suppliesItemId => throw _privateConstructorUsedError;
  List<String> get storeIds => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get estimatedPrice => throw _privateConstructorUsedError;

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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity,
    String unit,
    String notes,
    String category,
    String? foodItemId,
    String? suppliesItemId,
    List<String> storeIds,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? estimatedPrice,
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
    Object? notes = null,
    Object? category = null,
    Object? foodItemId = freezed,
    Object? suppliesItemId = freezed,
    Object? storeIds = null,
    Object? estimatedPrice = freezed,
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
                      as int,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            foodItemId: freezed == foodItemId
                ? _value.foodItemId
                : foodItemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            suppliesItemId: freezed == suppliesItemId
                ? _value.suppliesItemId
                : suppliesItemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            storeIds: null == storeIds
                ? _value.storeIds
                : storeIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            estimatedPrice: freezed == estimatedPrice
                ? _value.estimatedPrice
                : estimatedPrice // ignore: cast_nullable_to_non_nullable
                      as int?,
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity,
    String unit,
    String notes,
    String category,
    String? foodItemId,
    String? suppliesItemId,
    List<String> storeIds,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? estimatedPrice,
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
    Object? notes = null,
    Object? category = null,
    Object? foodItemId = freezed,
    Object? suppliesItemId = freezed,
    Object? storeIds = null,
    Object? estimatedPrice = freezed,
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
                  as int,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        foodItemId: freezed == foodItemId
            ? _value.foodItemId
            : foodItemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        suppliesItemId: freezed == suppliesItemId
            ? _value.suppliesItemId
            : suppliesItemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        storeIds: null == storeIds
            ? _value._storeIds
            : storeIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        estimatedPrice: freezed == estimatedPrice
            ? _value.estimatedPrice
            : estimatedPrice // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShoppingItemCreateImpl implements _ShoppingItemCreate {
  const _$ShoppingItemCreateImpl({
    required this.name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.quantity,
    required this.unit,
    this.notes = '',
    this.category = 'food',
    this.foodItemId,
    this.suppliesItemId,
    final List<String> storeIds = const <String>[],
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    this.estimatedPrice,
  }) : _storeIds = storeIds;

  factory _$ShoppingItemCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingItemCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int quantity;
  @override
  final String unit;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey()
  final String category;
  @override
  final String? foodItemId;
  @override
  final String? suppliesItemId;
  final List<String> _storeIds;
  @override
  @JsonKey()
  List<String> get storeIds {
    if (_storeIds is EqualUnmodifiableListView) return _storeIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_storeIds);
  }

  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  final int? estimatedPrice;

  @override
  String toString() {
    return 'ShoppingItemCreate(name: $name, quantity: $quantity, unit: $unit, notes: $notes, category: $category, foodItemId: $foodItemId, suppliesItemId: $suppliesItemId, storeIds: $storeIds, estimatedPrice: $estimatedPrice)';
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
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.foodItemId, foodItemId) ||
                other.foodItemId == foodItemId) &&
            (identical(other.suppliesItemId, suppliesItemId) ||
                other.suppliesItemId == suppliesItemId) &&
            const DeepCollectionEquality().equals(other._storeIds, _storeIds) &&
            (identical(other.estimatedPrice, estimatedPrice) ||
                other.estimatedPrice == estimatedPrice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    quantity,
    unit,
    notes,
    category,
    foodItemId,
    suppliesItemId,
    const DeepCollectionEquality().hash(_storeIds),
    estimatedPrice,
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required final int quantity,
    required final String unit,
    final String notes,
    final String category,
    final String? foodItemId,
    final String? suppliesItemId,
    final List<String> storeIds,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    final int? estimatedPrice,
  }) = _$ShoppingItemCreateImpl;

  factory _ShoppingItemCreate.fromJson(Map<String, dynamic> json) =
      _$ShoppingItemCreateImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get quantity;
  @override
  String get unit;
  @override
  String get notes;
  @override
  String get category;
  @override
  String? get foodItemId;
  @override
  String? get suppliesItemId;
  @override
  List<String> get storeIds;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get estimatedPrice;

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
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get quantity => throw _privateConstructorUsedError;
  String? get unit => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  String? get foodItemId => throw _privateConstructorUsedError;
  String? get suppliesItemId => throw _privateConstructorUsedError;
  List<String>? get storeIds => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get estimatedPrice => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get actualPrice => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get actualQuantity => throw _privateConstructorUsedError;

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
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? quantity,
    String? unit,
    String? notes,
    String? category,
    String? foodItemId,
    String? suppliesItemId,
    List<String>? storeIds,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? estimatedPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualQuantity,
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
    Object? notes = freezed,
    Object? category = freezed,
    Object? foodItemId = freezed,
    Object? suppliesItemId = freezed,
    Object? storeIds = freezed,
    Object? estimatedPrice = freezed,
    Object? actualPrice = freezed,
    Object? actualQuantity = freezed,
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
                      as int?,
            unit: freezed == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
            foodItemId: freezed == foodItemId
                ? _value.foodItemId
                : foodItemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            suppliesItemId: freezed == suppliesItemId
                ? _value.suppliesItemId
                : suppliesItemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            storeIds: freezed == storeIds
                ? _value.storeIds
                : storeIds // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            estimatedPrice: freezed == estimatedPrice
                ? _value.estimatedPrice
                : estimatedPrice // ignore: cast_nullable_to_non_nullable
                      as int?,
            actualPrice: freezed == actualPrice
                ? _value.actualPrice
                : actualPrice // ignore: cast_nullable_to_non_nullable
                      as int?,
            actualQuantity: freezed == actualQuantity
                ? _value.actualQuantity
                : actualQuantity // ignore: cast_nullable_to_non_nullable
                      as int?,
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
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? quantity,
    String? unit,
    String? notes,
    String? category,
    String? foodItemId,
    String? suppliesItemId,
    List<String>? storeIds,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? estimatedPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualQuantity,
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
    Object? notes = freezed,
    Object? category = freezed,
    Object? foodItemId = freezed,
    Object? suppliesItemId = freezed,
    Object? storeIds = freezed,
    Object? estimatedPrice = freezed,
    Object? actualPrice = freezed,
    Object? actualQuantity = freezed,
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
                  as int?,
        unit: freezed == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        foodItemId: freezed == foodItemId
            ? _value.foodItemId
            : foodItemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        suppliesItemId: freezed == suppliesItemId
            ? _value.suppliesItemId
            : suppliesItemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        storeIds: freezed == storeIds
            ? _value._storeIds
            : storeIds // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        estimatedPrice: freezed == estimatedPrice
            ? _value.estimatedPrice
            : estimatedPrice // ignore: cast_nullable_to_non_nullable
                  as int?,
        actualPrice: freezed == actualPrice
            ? _value.actualPrice
            : actualPrice // ignore: cast_nullable_to_non_nullable
                  as int?,
        actualQuantity: freezed == actualQuantity
            ? _value.actualQuantity
            : actualQuantity // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShoppingItemUpdateImpl implements _ShoppingItemUpdate {
  const _$ShoppingItemUpdateImpl({
    this.name,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    this.quantity,
    this.unit,
    this.notes,
    this.category,
    this.foodItemId,
    this.suppliesItemId,
    final List<String>? storeIds,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    this.estimatedPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    this.actualPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    this.actualQuantity,
  }) : _storeIds = storeIds;

  factory _$ShoppingItemUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingItemUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  final int? quantity;
  @override
  final String? unit;
  @override
  final String? notes;
  @override
  final String? category;
  @override
  final String? foodItemId;
  @override
  final String? suppliesItemId;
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
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  final int? estimatedPrice;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  final int? actualPrice;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  final int? actualQuantity;

  @override
  String toString() {
    return 'ShoppingItemUpdate(name: $name, quantity: $quantity, unit: $unit, notes: $notes, category: $category, foodItemId: $foodItemId, suppliesItemId: $suppliesItemId, storeIds: $storeIds, estimatedPrice: $estimatedPrice, actualPrice: $actualPrice, actualQuantity: $actualQuantity)';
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
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.foodItemId, foodItemId) ||
                other.foodItemId == foodItemId) &&
            (identical(other.suppliesItemId, suppliesItemId) ||
                other.suppliesItemId == suppliesItemId) &&
            const DeepCollectionEquality().equals(other._storeIds, _storeIds) &&
            (identical(other.estimatedPrice, estimatedPrice) ||
                other.estimatedPrice == estimatedPrice) &&
            (identical(other.actualPrice, actualPrice) ||
                other.actualPrice == actualPrice) &&
            (identical(other.actualQuantity, actualQuantity) ||
                other.actualQuantity == actualQuantity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    quantity,
    unit,
    notes,
    category,
    foodItemId,
    suppliesItemId,
    const DeepCollectionEquality().hash(_storeIds),
    estimatedPrice,
    actualPrice,
    actualQuantity,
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
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    final int? quantity,
    final String? unit,
    final String? notes,
    final String? category,
    final String? foodItemId,
    final String? suppliesItemId,
    final List<String>? storeIds,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    final int? estimatedPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    final int? actualPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    final int? actualQuantity,
  }) = _$ShoppingItemUpdateImpl;

  factory _ShoppingItemUpdate.fromJson(Map<String, dynamic> json) =
      _$ShoppingItemUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get quantity;
  @override
  String? get unit;
  @override
  String? get notes;
  @override
  String? get category;
  @override
  String? get foodItemId;
  @override
  String? get suppliesItemId;
  @override
  List<String>? get storeIds;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get estimatedPrice;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get actualPrice;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get actualQuantity;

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
  String get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  bool get checked => throw _privateConstructorUsedError;
  String get origin => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String? get sourceItemId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  ShoppingFoodItemSummary? get foodItem => throw _privateConstructorUsedError;
  ShoppingSuppliesItemSummary? get suppliesItem =>
      throw _privateConstructorUsedError;
  List<StoreOut> get stores => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get estimatedPrice => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get actualPrice => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get actualQuantity => throw _privateConstructorUsedError;
  String get photoPath => throw _privateConstructorUsedError;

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
    String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity,
    String unit,
    bool checked,
    String origin,
    String notes,
    String category,
    String? sourceItemId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    ShoppingFoodItemSummary? foodItem,
    ShoppingSuppliesItemSummary? suppliesItem,
    List<StoreOut> stores,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int estimatedPrice,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int actualPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualQuantity,
    String photoPath,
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
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? checked = null,
    Object? origin = null,
    Object? notes = null,
    Object? category = null,
    Object? sourceItemId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? foodItem = freezed,
    Object? suppliesItem = freezed,
    Object? stores = null,
    Object? estimatedPrice = null,
    Object? actualPrice = null,
    Object? actualQuantity = freezed,
    Object? photoPath = null,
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
                      as int,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String,
            checked: null == checked
                ? _value.checked
                : checked // ignore: cast_nullable_to_non_nullable
                      as bool,
            origin: null == origin
                ? _value.origin
                : origin // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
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
            foodItem: freezed == foodItem
                ? _value.foodItem
                : foodItem // ignore: cast_nullable_to_non_nullable
                      as ShoppingFoodItemSummary?,
            suppliesItem: freezed == suppliesItem
                ? _value.suppliesItem
                : suppliesItem // ignore: cast_nullable_to_non_nullable
                      as ShoppingSuppliesItemSummary?,
            stores: null == stores
                ? _value.stores
                : stores // ignore: cast_nullable_to_non_nullable
                      as List<StoreOut>,
            estimatedPrice: null == estimatedPrice
                ? _value.estimatedPrice
                : estimatedPrice // ignore: cast_nullable_to_non_nullable
                      as int,
            actualPrice: null == actualPrice
                ? _value.actualPrice
                : actualPrice // ignore: cast_nullable_to_non_nullable
                      as int,
            actualQuantity: freezed == actualQuantity
                ? _value.actualQuantity
                : actualQuantity // ignore: cast_nullable_to_non_nullable
                      as int?,
            photoPath: null == photoPath
                ? _value.photoPath
                : photoPath // ignore: cast_nullable_to_non_nullable
                      as String,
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
    String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity,
    String unit,
    bool checked,
    String origin,
    String notes,
    String category,
    String? sourceItemId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    ShoppingFoodItemSummary? foodItem,
    ShoppingSuppliesItemSummary? suppliesItem,
    List<StoreOut> stores,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int estimatedPrice,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int actualPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualQuantity,
    String photoPath,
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
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? checked = null,
    Object? origin = null,
    Object? notes = null,
    Object? category = null,
    Object? sourceItemId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? foodItem = freezed,
    Object? suppliesItem = freezed,
    Object? stores = null,
    Object? estimatedPrice = null,
    Object? actualPrice = null,
    Object? actualQuantity = freezed,
    Object? photoPath = null,
  }) {
    return _then(
      _$ShoppingItemOutImpl(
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
                  as int,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String,
        checked: null == checked
            ? _value.checked
            : checked // ignore: cast_nullable_to_non_nullable
                  as bool,
        origin: null == origin
            ? _value.origin
            : origin // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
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
        foodItem: freezed == foodItem
            ? _value.foodItem
            : foodItem // ignore: cast_nullable_to_non_nullable
                  as ShoppingFoodItemSummary?,
        suppliesItem: freezed == suppliesItem
            ? _value.suppliesItem
            : suppliesItem // ignore: cast_nullable_to_non_nullable
                  as ShoppingSuppliesItemSummary?,
        stores: null == stores
            ? _value._stores
            : stores // ignore: cast_nullable_to_non_nullable
                  as List<StoreOut>,
        estimatedPrice: null == estimatedPrice
            ? _value.estimatedPrice
            : estimatedPrice // ignore: cast_nullable_to_non_nullable
                  as int,
        actualPrice: null == actualPrice
            ? _value.actualPrice
            : actualPrice // ignore: cast_nullable_to_non_nullable
                  as int,
        actualQuantity: freezed == actualQuantity
            ? _value.actualQuantity
            : actualQuantity // ignore: cast_nullable_to_non_nullable
                  as int?,
        photoPath: null == photoPath
            ? _value.photoPath
            : photoPath // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ShoppingItemOutImpl implements _ShoppingItemOut {
  const _$ShoppingItemOutImpl({
    required this.id,
    required this.name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.quantity,
    required this.unit,
    required this.checked,
    this.origin = '',
    this.notes = '',
    this.category = 'food',
    this.sourceItemId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
    this.foodItem,
    this.suppliesItem,
    final List<StoreOut> stores = const <StoreOut>[],
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    this.estimatedPrice = 0,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) this.actualPrice = 0,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    this.actualQuantity,
    this.photoPath = '',
  }) : _stores = stores;

  factory _$ShoppingItemOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingItemOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int quantity;
  @override
  final String unit;
  @override
  final bool checked;
  @override
  @JsonKey()
  final String origin;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey()
  final String category;
  @override
  final String? sourceItemId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;
  @override
  final ShoppingFoodItemSummary? foodItem;
  @override
  final ShoppingSuppliesItemSummary? suppliesItem;
  final List<StoreOut> _stores;
  @override
  @JsonKey()
  List<StoreOut> get stores {
    if (_stores is EqualUnmodifiableListView) return _stores;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stores);
  }

  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int estimatedPrice;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int actualPrice;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  final int? actualQuantity;
  @override
  @JsonKey()
  final String photoPath;

  @override
  String toString() {
    return 'ShoppingItemOut(id: $id, name: $name, quantity: $quantity, unit: $unit, checked: $checked, origin: $origin, notes: $notes, category: $category, sourceItemId: $sourceItemId, createdAt: $createdAt, updatedAt: $updatedAt, foodItem: $foodItem, suppliesItem: $suppliesItem, stores: $stores, estimatedPrice: $estimatedPrice, actualPrice: $actualPrice, actualQuantity: $actualQuantity, photoPath: $photoPath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingItemOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.checked, checked) || other.checked == checked) &&
            (identical(other.origin, origin) || other.origin == origin) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.sourceItemId, sourceItemId) ||
                other.sourceItemId == sourceItemId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.foodItem, foodItem) ||
                other.foodItem == foodItem) &&
            (identical(other.suppliesItem, suppliesItem) ||
                other.suppliesItem == suppliesItem) &&
            const DeepCollectionEquality().equals(other._stores, _stores) &&
            (identical(other.estimatedPrice, estimatedPrice) ||
                other.estimatedPrice == estimatedPrice) &&
            (identical(other.actualPrice, actualPrice) ||
                other.actualPrice == actualPrice) &&
            (identical(other.actualQuantity, actualQuantity) ||
                other.actualQuantity == actualQuantity) &&
            (identical(other.photoPath, photoPath) ||
                other.photoPath == photoPath));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    quantity,
    unit,
    checked,
    origin,
    notes,
    category,
    sourceItemId,
    createdAt,
    updatedAt,
    foodItem,
    suppliesItem,
    const DeepCollectionEquality().hash(_stores),
    estimatedPrice,
    actualPrice,
    actualQuantity,
    photoPath,
  );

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
    required final String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required final int quantity,
    required final String unit,
    required final bool checked,
    final String origin,
    final String notes,
    final String category,
    final String? sourceItemId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
    final ShoppingFoodItemSummary? foodItem,
    final ShoppingSuppliesItemSummary? suppliesItem,
    final List<StoreOut> stores,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    final int estimatedPrice,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) final int actualPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    final int? actualQuantity,
    final String photoPath,
  }) = _$ShoppingItemOutImpl;

  factory _ShoppingItemOut.fromJson(Map<String, dynamic> json) =
      _$ShoppingItemOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get quantity;
  @override
  String get unit;
  @override
  bool get checked;
  @override
  String get origin;
  @override
  String get notes;
  @override
  String get category;
  @override
  String? get sourceItemId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;
  @override
  ShoppingFoodItemSummary? get foodItem;
  @override
  ShoppingSuppliesItemSummary? get suppliesItem;
  @override
  List<StoreOut> get stores;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get estimatedPrice;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get actualPrice;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get actualQuantity;
  @override
  String get photoPath;

  /// Create a copy of ShoppingItemOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingItemOutImplCopyWith<_$ShoppingItemOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CompleteItemAction _$CompleteItemActionFromJson(Map<String, dynamic> json) {
  return _CompleteItemAction.fromJson(json);
}

/// @nodoc
mixin _$CompleteItemAction {
  String get shoppingItemId => throw _privateConstructorUsedError;
  String get action => throw _privateConstructorUsedError;
  String? get linkToId => throw _privateConstructorUsedError;

  /// Serializes this CompleteItemAction to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CompleteItemAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CompleteItemActionCopyWith<CompleteItemAction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompleteItemActionCopyWith<$Res> {
  factory $CompleteItemActionCopyWith(
    CompleteItemAction value,
    $Res Function(CompleteItemAction) then,
  ) = _$CompleteItemActionCopyWithImpl<$Res, CompleteItemAction>;
  @useResult
  $Res call({String shoppingItemId, String action, String? linkToId});
}

/// @nodoc
class _$CompleteItemActionCopyWithImpl<$Res, $Val extends CompleteItemAction>
    implements $CompleteItemActionCopyWith<$Res> {
  _$CompleteItemActionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CompleteItemAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? shoppingItemId = null,
    Object? action = null,
    Object? linkToId = freezed,
  }) {
    return _then(
      _value.copyWith(
            shoppingItemId: null == shoppingItemId
                ? _value.shoppingItemId
                : shoppingItemId // ignore: cast_nullable_to_non_nullable
                      as String,
            action: null == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as String,
            linkToId: freezed == linkToId
                ? _value.linkToId
                : linkToId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CompleteItemActionImplCopyWith<$Res>
    implements $CompleteItemActionCopyWith<$Res> {
  factory _$$CompleteItemActionImplCopyWith(
    _$CompleteItemActionImpl value,
    $Res Function(_$CompleteItemActionImpl) then,
  ) = __$$CompleteItemActionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String shoppingItemId, String action, String? linkToId});
}

/// @nodoc
class __$$CompleteItemActionImplCopyWithImpl<$Res>
    extends _$CompleteItemActionCopyWithImpl<$Res, _$CompleteItemActionImpl>
    implements _$$CompleteItemActionImplCopyWith<$Res> {
  __$$CompleteItemActionImplCopyWithImpl(
    _$CompleteItemActionImpl _value,
    $Res Function(_$CompleteItemActionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CompleteItemAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? shoppingItemId = null,
    Object? action = null,
    Object? linkToId = freezed,
  }) {
    return _then(
      _$CompleteItemActionImpl(
        shoppingItemId: null == shoppingItemId
            ? _value.shoppingItemId
            : shoppingItemId // ignore: cast_nullable_to_non_nullable
                  as String,
        action: null == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String,
        linkToId: freezed == linkToId
            ? _value.linkToId
            : linkToId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CompleteItemActionImpl implements _CompleteItemAction {
  const _$CompleteItemActionImpl({
    required this.shoppingItemId,
    required this.action,
    this.linkToId,
  });

  factory _$CompleteItemActionImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompleteItemActionImplFromJson(json);

  @override
  final String shoppingItemId;
  @override
  final String action;
  @override
  final String? linkToId;

  @override
  String toString() {
    return 'CompleteItemAction(shoppingItemId: $shoppingItemId, action: $action, linkToId: $linkToId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompleteItemActionImpl &&
            (identical(other.shoppingItemId, shoppingItemId) ||
                other.shoppingItemId == shoppingItemId) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.linkToId, linkToId) ||
                other.linkToId == linkToId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, shoppingItemId, action, linkToId);

  /// Create a copy of CompleteItemAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CompleteItemActionImplCopyWith<_$CompleteItemActionImpl> get copyWith =>
      __$$CompleteItemActionImplCopyWithImpl<_$CompleteItemActionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CompleteItemActionImplToJson(this);
  }
}

abstract class _CompleteItemAction implements CompleteItemAction {
  const factory _CompleteItemAction({
    required final String shoppingItemId,
    required final String action,
    final String? linkToId,
  }) = _$CompleteItemActionImpl;

  factory _CompleteItemAction.fromJson(Map<String, dynamic> json) =
      _$CompleteItemActionImpl.fromJson;

  @override
  String get shoppingItemId;
  @override
  String get action;
  @override
  String? get linkToId;

  /// Create a copy of CompleteItemAction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CompleteItemActionImplCopyWith<_$CompleteItemActionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CompleteListRequest _$CompleteListRequestFromJson(Map<String, dynamic> json) {
  return _CompleteListRequest.fromJson(json);
}

/// @nodoc
mixin _$CompleteListRequest {
  List<CompleteItemAction> get itemActions =>
      throw _privateConstructorUsedError;

  /// Serializes this CompleteListRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CompleteListRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CompleteListRequestCopyWith<CompleteListRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompleteListRequestCopyWith<$Res> {
  factory $CompleteListRequestCopyWith(
    CompleteListRequest value,
    $Res Function(CompleteListRequest) then,
  ) = _$CompleteListRequestCopyWithImpl<$Res, CompleteListRequest>;
  @useResult
  $Res call({List<CompleteItemAction> itemActions});
}

/// @nodoc
class _$CompleteListRequestCopyWithImpl<$Res, $Val extends CompleteListRequest>
    implements $CompleteListRequestCopyWith<$Res> {
  _$CompleteListRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CompleteListRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? itemActions = null}) {
    return _then(
      _value.copyWith(
            itemActions: null == itemActions
                ? _value.itemActions
                : itemActions // ignore: cast_nullable_to_non_nullable
                      as List<CompleteItemAction>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CompleteListRequestImplCopyWith<$Res>
    implements $CompleteListRequestCopyWith<$Res> {
  factory _$$CompleteListRequestImplCopyWith(
    _$CompleteListRequestImpl value,
    $Res Function(_$CompleteListRequestImpl) then,
  ) = __$$CompleteListRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<CompleteItemAction> itemActions});
}

/// @nodoc
class __$$CompleteListRequestImplCopyWithImpl<$Res>
    extends _$CompleteListRequestCopyWithImpl<$Res, _$CompleteListRequestImpl>
    implements _$$CompleteListRequestImplCopyWith<$Res> {
  __$$CompleteListRequestImplCopyWithImpl(
    _$CompleteListRequestImpl _value,
    $Res Function(_$CompleteListRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CompleteListRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? itemActions = null}) {
    return _then(
      _$CompleteListRequestImpl(
        itemActions: null == itemActions
            ? _value._itemActions
            : itemActions // ignore: cast_nullable_to_non_nullable
                  as List<CompleteItemAction>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CompleteListRequestImpl implements _CompleteListRequest {
  const _$CompleteListRequestImpl({
    final List<CompleteItemAction> itemActions = const <CompleteItemAction>[],
  }) : _itemActions = itemActions;

  factory _$CompleteListRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompleteListRequestImplFromJson(json);

  final List<CompleteItemAction> _itemActions;
  @override
  @JsonKey()
  List<CompleteItemAction> get itemActions {
    if (_itemActions is EqualUnmodifiableListView) return _itemActions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_itemActions);
  }

  @override
  String toString() {
    return 'CompleteListRequest(itemActions: $itemActions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompleteListRequestImpl &&
            const DeepCollectionEquality().equals(
              other._itemActions,
              _itemActions,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_itemActions),
  );

  /// Create a copy of CompleteListRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CompleteListRequestImplCopyWith<_$CompleteListRequestImpl> get copyWith =>
      __$$CompleteListRequestImplCopyWithImpl<_$CompleteListRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CompleteListRequestImplToJson(this);
  }
}

abstract class _CompleteListRequest implements CompleteListRequest {
  const factory _CompleteListRequest({
    final List<CompleteItemAction> itemActions,
  }) = _$CompleteListRequestImpl;

  factory _CompleteListRequest.fromJson(Map<String, dynamic> json) =
      _$CompleteListRequestImpl.fromJson;

  @override
  List<CompleteItemAction> get itemActions;

  /// Create a copy of CompleteListRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CompleteListRequestImplCopyWith<_$CompleteListRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ToggleItemRequest _$ToggleItemRequestFromJson(Map<String, dynamic> json) {
  return _ToggleItemRequest.fromJson(json);
}

/// @nodoc
mixin _$ToggleItemRequest {
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get actualQuantity => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get actualPrice => throw _privateConstructorUsedError;

  /// Serializes this ToggleItemRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ToggleItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ToggleItemRequestCopyWith<ToggleItemRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ToggleItemRequestCopyWith<$Res> {
  factory $ToggleItemRequestCopyWith(
    ToggleItemRequest value,
    $Res Function(ToggleItemRequest) then,
  ) = _$ToggleItemRequestCopyWithImpl<$Res, ToggleItemRequest>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualQuantity,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualPrice,
  });
}

/// @nodoc
class _$ToggleItemRequestCopyWithImpl<$Res, $Val extends ToggleItemRequest>
    implements $ToggleItemRequestCopyWith<$Res> {
  _$ToggleItemRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ToggleItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? actualQuantity = freezed, Object? actualPrice = freezed}) {
    return _then(
      _value.copyWith(
            actualQuantity: freezed == actualQuantity
                ? _value.actualQuantity
                : actualQuantity // ignore: cast_nullable_to_non_nullable
                      as int?,
            actualPrice: freezed == actualPrice
                ? _value.actualPrice
                : actualPrice // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ToggleItemRequestImplCopyWith<$Res>
    implements $ToggleItemRequestCopyWith<$Res> {
  factory _$$ToggleItemRequestImplCopyWith(
    _$ToggleItemRequestImpl value,
    $Res Function(_$ToggleItemRequestImpl) then,
  ) = __$$ToggleItemRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualQuantity,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualPrice,
  });
}

/// @nodoc
class __$$ToggleItemRequestImplCopyWithImpl<$Res>
    extends _$ToggleItemRequestCopyWithImpl<$Res, _$ToggleItemRequestImpl>
    implements _$$ToggleItemRequestImplCopyWith<$Res> {
  __$$ToggleItemRequestImplCopyWithImpl(
    _$ToggleItemRequestImpl _value,
    $Res Function(_$ToggleItemRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ToggleItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? actualQuantity = freezed, Object? actualPrice = freezed}) {
    return _then(
      _$ToggleItemRequestImpl(
        actualQuantity: freezed == actualQuantity
            ? _value.actualQuantity
            : actualQuantity // ignore: cast_nullable_to_non_nullable
                  as int?,
        actualPrice: freezed == actualPrice
            ? _value.actualPrice
            : actualPrice // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ToggleItemRequestImpl implements _ToggleItemRequest {
  const _$ToggleItemRequestImpl({
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    this.actualQuantity,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    this.actualPrice,
  });

  factory _$ToggleItemRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ToggleItemRequestImplFromJson(json);

  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  final int? actualQuantity;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  final int? actualPrice;

  @override
  String toString() {
    return 'ToggleItemRequest(actualQuantity: $actualQuantity, actualPrice: $actualPrice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToggleItemRequestImpl &&
            (identical(other.actualQuantity, actualQuantity) ||
                other.actualQuantity == actualQuantity) &&
            (identical(other.actualPrice, actualPrice) ||
                other.actualPrice == actualPrice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, actualQuantity, actualPrice);

  /// Create a copy of ToggleItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ToggleItemRequestImplCopyWith<_$ToggleItemRequestImpl> get copyWith =>
      __$$ToggleItemRequestImplCopyWithImpl<_$ToggleItemRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ToggleItemRequestImplToJson(this);
  }
}

abstract class _ToggleItemRequest implements ToggleItemRequest {
  const factory _ToggleItemRequest({
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    final int? actualQuantity,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    final int? actualPrice,
  }) = _$ToggleItemRequestImpl;

  factory _ToggleItemRequest.fromJson(Map<String, dynamic> json) =
      _$ToggleItemRequestImpl.fromJson;

  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get actualQuantity;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get actualPrice;

  /// Create a copy of ToggleItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ToggleItemRequestImplCopyWith<_$ToggleItemRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SyncItemsRequest _$SyncItemsRequestFromJson(Map<String, dynamic> json) {
  return _SyncItemsRequest.fromJson(json);
}

/// @nodoc
mixin _$SyncItemsRequest {
  List<String> get itemIds => throw _privateConstructorUsedError;

  /// Serializes this SyncItemsRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SyncItemsRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SyncItemsRequestCopyWith<SyncItemsRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SyncItemsRequestCopyWith<$Res> {
  factory $SyncItemsRequestCopyWith(
    SyncItemsRequest value,
    $Res Function(SyncItemsRequest) then,
  ) = _$SyncItemsRequestCopyWithImpl<$Res, SyncItemsRequest>;
  @useResult
  $Res call({List<String> itemIds});
}

/// @nodoc
class _$SyncItemsRequestCopyWithImpl<$Res, $Val extends SyncItemsRequest>
    implements $SyncItemsRequestCopyWith<$Res> {
  _$SyncItemsRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SyncItemsRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? itemIds = null}) {
    return _then(
      _value.copyWith(
            itemIds: null == itemIds
                ? _value.itemIds
                : itemIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SyncItemsRequestImplCopyWith<$Res>
    implements $SyncItemsRequestCopyWith<$Res> {
  factory _$$SyncItemsRequestImplCopyWith(
    _$SyncItemsRequestImpl value,
    $Res Function(_$SyncItemsRequestImpl) then,
  ) = __$$SyncItemsRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<String> itemIds});
}

/// @nodoc
class __$$SyncItemsRequestImplCopyWithImpl<$Res>
    extends _$SyncItemsRequestCopyWithImpl<$Res, _$SyncItemsRequestImpl>
    implements _$$SyncItemsRequestImplCopyWith<$Res> {
  __$$SyncItemsRequestImplCopyWithImpl(
    _$SyncItemsRequestImpl _value,
    $Res Function(_$SyncItemsRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SyncItemsRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? itemIds = null}) {
    return _then(
      _$SyncItemsRequestImpl(
        itemIds: null == itemIds
            ? _value._itemIds
            : itemIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SyncItemsRequestImpl implements _SyncItemsRequest {
  const _$SyncItemsRequestImpl({required final List<String> itemIds})
    : _itemIds = itemIds;

  factory _$SyncItemsRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SyncItemsRequestImplFromJson(json);

  final List<String> _itemIds;
  @override
  List<String> get itemIds {
    if (_itemIds is EqualUnmodifiableListView) return _itemIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_itemIds);
  }

  @override
  String toString() {
    return 'SyncItemsRequest(itemIds: $itemIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SyncItemsRequestImpl &&
            const DeepCollectionEquality().equals(other._itemIds, _itemIds));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_itemIds));

  /// Create a copy of SyncItemsRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SyncItemsRequestImplCopyWith<_$SyncItemsRequestImpl> get copyWith =>
      __$$SyncItemsRequestImplCopyWithImpl<_$SyncItemsRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SyncItemsRequestImplToJson(this);
  }
}

abstract class _SyncItemsRequest implements SyncItemsRequest {
  const factory _SyncItemsRequest({required final List<String> itemIds}) =
      _$SyncItemsRequestImpl;

  factory _SyncItemsRequest.fromJson(Map<String, dynamic> json) =
      _$SyncItemsRequestImpl.fromJson;

  @override
  List<String> get itemIds;

  /// Create a copy of SyncItemsRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SyncItemsRequestImplCopyWith<_$SyncItemsRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShoppingPriceHistoryOut _$ShoppingPriceHistoryOutFromJson(
  Map<String, dynamic> json,
) {
  return _ShoppingPriceHistoryOut.fromJson(json);
}

/// @nodoc
mixin _$ShoppingPriceHistoryOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get price => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get purchasedAt => throw _privateConstructorUsedError;
  String? get storeId => throw _privateConstructorUsedError;
  String? get storeName => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this ShoppingPriceHistoryOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingPriceHistoryOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingPriceHistoryOutCopyWith<ShoppingPriceHistoryOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingPriceHistoryOutCopyWith<$Res> {
  factory $ShoppingPriceHistoryOutCopyWith(
    ShoppingPriceHistoryOut value,
    $Res Function(ShoppingPriceHistoryOut) then,
  ) = _$ShoppingPriceHistoryOutCopyWithImpl<$Res, ShoppingPriceHistoryOut>;
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int price,
    int quantity,
    String unit,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? purchasedAt,
    String? storeId,
    String? storeName,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  });
}

/// @nodoc
class _$ShoppingPriceHistoryOutCopyWithImpl<
  $Res,
  $Val extends ShoppingPriceHistoryOut
>
    implements $ShoppingPriceHistoryOutCopyWith<$Res> {
  _$ShoppingPriceHistoryOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingPriceHistoryOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? price = null,
    Object? quantity = null,
    Object? unit = null,
    Object? purchasedAt = freezed,
    Object? storeId = freezed,
    Object? storeName = freezed,
    Object? createdAt = freezed,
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
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as int,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String,
            purchasedAt: freezed == purchasedAt
                ? _value.purchasedAt
                : purchasedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            storeId: freezed == storeId
                ? _value.storeId
                : storeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            storeName: freezed == storeName
                ? _value.storeName
                : storeName // ignore: cast_nullable_to_non_nullable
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
abstract class _$$ShoppingPriceHistoryOutImplCopyWith<$Res>
    implements $ShoppingPriceHistoryOutCopyWith<$Res> {
  factory _$$ShoppingPriceHistoryOutImplCopyWith(
    _$ShoppingPriceHistoryOutImpl value,
    $Res Function(_$ShoppingPriceHistoryOutImpl) then,
  ) = __$$ShoppingPriceHistoryOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int price,
    int quantity,
    String unit,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? purchasedAt,
    String? storeId,
    String? storeName,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$ShoppingPriceHistoryOutImplCopyWithImpl<$Res>
    extends
        _$ShoppingPriceHistoryOutCopyWithImpl<
          $Res,
          _$ShoppingPriceHistoryOutImpl
        >
    implements _$$ShoppingPriceHistoryOutImplCopyWith<$Res> {
  __$$ShoppingPriceHistoryOutImplCopyWithImpl(
    _$ShoppingPriceHistoryOutImpl _value,
    $Res Function(_$ShoppingPriceHistoryOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingPriceHistoryOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? price = null,
    Object? quantity = null,
    Object? unit = null,
    Object? purchasedAt = freezed,
    Object? storeId = freezed,
    Object? storeName = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$ShoppingPriceHistoryOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as int,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String,
        purchasedAt: freezed == purchasedAt
            ? _value.purchasedAt
            : purchasedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        storeId: freezed == storeId
            ? _value.storeId
            : storeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        storeName: freezed == storeName
            ? _value.storeName
            : storeName // ignore: cast_nullable_to_non_nullable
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
class _$ShoppingPriceHistoryOutImpl implements _ShoppingPriceHistoryOut {
  const _$ShoppingPriceHistoryOutImpl({
    required this.id,
    required this.name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.price,
    required this.quantity,
    required this.unit,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.purchasedAt,
    this.storeId,
    this.storeName,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
  });

  factory _$ShoppingPriceHistoryOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingPriceHistoryOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int price;
  @override
  final int quantity;
  @override
  final String unit;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? purchasedAt;
  @override
  final String? storeId;
  @override
  final String? storeName;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;

  @override
  String toString() {
    return 'ShoppingPriceHistoryOut(id: $id, name: $name, price: $price, quantity: $quantity, unit: $unit, purchasedAt: $purchasedAt, storeId: $storeId, storeName: $storeName, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingPriceHistoryOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.purchasedAt, purchasedAt) ||
                other.purchasedAt == purchasedAt) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.storeName, storeName) ||
                other.storeName == storeName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    price,
    quantity,
    unit,
    purchasedAt,
    storeId,
    storeName,
    createdAt,
  );

  /// Create a copy of ShoppingPriceHistoryOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingPriceHistoryOutImplCopyWith<_$ShoppingPriceHistoryOutImpl>
  get copyWith =>
      __$$ShoppingPriceHistoryOutImplCopyWithImpl<
        _$ShoppingPriceHistoryOutImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingPriceHistoryOutImplToJson(this);
  }
}

abstract class _ShoppingPriceHistoryOut implements ShoppingPriceHistoryOut {
  const factory _ShoppingPriceHistoryOut({
    required final String id,
    required final String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required final int price,
    required final int quantity,
    required final String unit,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? purchasedAt,
    final String? storeId,
    final String? storeName,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
  }) = _$ShoppingPriceHistoryOutImpl;

  factory _ShoppingPriceHistoryOut.fromJson(Map<String, dynamic> json) =
      _$ShoppingPriceHistoryOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get price;
  @override
  int get quantity;
  @override
  String get unit;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get purchasedAt;
  @override
  String? get storeId;
  @override
  String? get storeName;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;

  /// Create a copy of ShoppingPriceHistoryOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingPriceHistoryOutImplCopyWith<_$ShoppingPriceHistoryOutImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SpendingPeriod _$SpendingPeriodFromJson(Map<String, dynamic> json) {
  return _SpendingPeriod.fromJson(json);
}

/// @nodoc
mixin _$SpendingPeriod {
  String get period => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get total => throw _privateConstructorUsedError;
  int get itemCount => throw _privateConstructorUsedError;

  /// Serializes this SpendingPeriod to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SpendingPeriod
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpendingPeriodCopyWith<SpendingPeriod> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpendingPeriodCopyWith<$Res> {
  factory $SpendingPeriodCopyWith(
    SpendingPeriod value,
    $Res Function(SpendingPeriod) then,
  ) = _$SpendingPeriodCopyWithImpl<$Res, SpendingPeriod>;
  @useResult
  $Res call({
    String period,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int total,
    int itemCount,
  });
}

/// @nodoc
class _$SpendingPeriodCopyWithImpl<$Res, $Val extends SpendingPeriod>
    implements $SpendingPeriodCopyWith<$Res> {
  _$SpendingPeriodCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpendingPeriod
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? period = null,
    Object? total = null,
    Object? itemCount = null,
  }) {
    return _then(
      _value.copyWith(
            period: null == period
                ? _value.period
                : period // ignore: cast_nullable_to_non_nullable
                      as String,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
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
abstract class _$$SpendingPeriodImplCopyWith<$Res>
    implements $SpendingPeriodCopyWith<$Res> {
  factory _$$SpendingPeriodImplCopyWith(
    _$SpendingPeriodImpl value,
    $Res Function(_$SpendingPeriodImpl) then,
  ) = __$$SpendingPeriodImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String period,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int total,
    int itemCount,
  });
}

/// @nodoc
class __$$SpendingPeriodImplCopyWithImpl<$Res>
    extends _$SpendingPeriodCopyWithImpl<$Res, _$SpendingPeriodImpl>
    implements _$$SpendingPeriodImplCopyWith<$Res> {
  __$$SpendingPeriodImplCopyWithImpl(
    _$SpendingPeriodImpl _value,
    $Res Function(_$SpendingPeriodImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SpendingPeriod
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? period = null,
    Object? total = null,
    Object? itemCount = null,
  }) {
    return _then(
      _$SpendingPeriodImpl(
        period: null == period
            ? _value.period
            : period // ignore: cast_nullable_to_non_nullable
                  as String,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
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
class _$SpendingPeriodImpl implements _SpendingPeriod {
  const _$SpendingPeriodImpl({
    required this.period,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.total,
    this.itemCount = 0,
  });

  factory _$SpendingPeriodImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpendingPeriodImplFromJson(json);

  @override
  final String period;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int total;
  @override
  @JsonKey()
  final int itemCount;

  @override
  String toString() {
    return 'SpendingPeriod(period: $period, total: $total, itemCount: $itemCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpendingPeriodImpl &&
            (identical(other.period, period) || other.period == period) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.itemCount, itemCount) ||
                other.itemCount == itemCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, period, total, itemCount);

  /// Create a copy of SpendingPeriod
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpendingPeriodImplCopyWith<_$SpendingPeriodImpl> get copyWith =>
      __$$SpendingPeriodImplCopyWithImpl<_$SpendingPeriodImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SpendingPeriodImplToJson(this);
  }
}

abstract class _SpendingPeriod implements SpendingPeriod {
  const factory _SpendingPeriod({
    required final String period,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required final int total,
    final int itemCount,
  }) = _$SpendingPeriodImpl;

  factory _SpendingPeriod.fromJson(Map<String, dynamic> json) =
      _$SpendingPeriodImpl.fromJson;

  @override
  String get period;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get total;
  @override
  int get itemCount;

  /// Create a copy of SpendingPeriod
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpendingPeriodImplCopyWith<_$SpendingPeriodImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StoreSpending _$StoreSpendingFromJson(Map<String, dynamic> json) {
  return _StoreSpending.fromJson(json);
}

/// @nodoc
mixin _$StoreSpending {
  String? get storeId => throw _privateConstructorUsedError;
  String get storeName => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get total => throw _privateConstructorUsedError;

  /// Serializes this StoreSpending to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StoreSpending
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StoreSpendingCopyWith<StoreSpending> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoreSpendingCopyWith<$Res> {
  factory $StoreSpendingCopyWith(
    StoreSpending value,
    $Res Function(StoreSpending) then,
  ) = _$StoreSpendingCopyWithImpl<$Res, StoreSpending>;
  @useResult
  $Res call({
    String? storeId,
    String storeName,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int total,
  });
}

/// @nodoc
class _$StoreSpendingCopyWithImpl<$Res, $Val extends StoreSpending>
    implements $StoreSpendingCopyWith<$Res> {
  _$StoreSpendingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoreSpending
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? storeId = freezed,
    Object? storeName = null,
    Object? total = null,
  }) {
    return _then(
      _value.copyWith(
            storeId: freezed == storeId
                ? _value.storeId
                : storeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            storeName: null == storeName
                ? _value.storeName
                : storeName // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$StoreSpendingImplCopyWith<$Res>
    implements $StoreSpendingCopyWith<$Res> {
  factory _$$StoreSpendingImplCopyWith(
    _$StoreSpendingImpl value,
    $Res Function(_$StoreSpendingImpl) then,
  ) = __$$StoreSpendingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? storeId,
    String storeName,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int total,
  });
}

/// @nodoc
class __$$StoreSpendingImplCopyWithImpl<$Res>
    extends _$StoreSpendingCopyWithImpl<$Res, _$StoreSpendingImpl>
    implements _$$StoreSpendingImplCopyWith<$Res> {
  __$$StoreSpendingImplCopyWithImpl(
    _$StoreSpendingImpl _value,
    $Res Function(_$StoreSpendingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoreSpending
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? storeId = freezed,
    Object? storeName = null,
    Object? total = null,
  }) {
    return _then(
      _$StoreSpendingImpl(
        storeId: freezed == storeId
            ? _value.storeId
            : storeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        storeName: null == storeName
            ? _value.storeName
            : storeName // ignore: cast_nullable_to_non_nullable
                  as String,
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
class _$StoreSpendingImpl implements _StoreSpending {
  const _$StoreSpendingImpl({
    this.storeId,
    required this.storeName,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.total,
  });

  factory _$StoreSpendingImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoreSpendingImplFromJson(json);

  @override
  final String? storeId;
  @override
  final String storeName;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int total;

  @override
  String toString() {
    return 'StoreSpending(storeId: $storeId, storeName: $storeName, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoreSpendingImpl &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.storeName, storeName) ||
                other.storeName == storeName) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, storeId, storeName, total);

  /// Create a copy of StoreSpending
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoreSpendingImplCopyWith<_$StoreSpendingImpl> get copyWith =>
      __$$StoreSpendingImplCopyWithImpl<_$StoreSpendingImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StoreSpendingImplToJson(this);
  }
}

abstract class _StoreSpending implements StoreSpending {
  const factory _StoreSpending({
    final String? storeId,
    required final String storeName,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required final int total,
  }) = _$StoreSpendingImpl;

  factory _StoreSpending.fromJson(Map<String, dynamic> json) =
      _$StoreSpendingImpl.fromJson;

  @override
  String? get storeId;
  @override
  String get storeName;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get total;

  /// Create a copy of StoreSpending
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoreSpendingImplCopyWith<_$StoreSpendingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TopItem _$TopItemFromJson(Map<String, dynamic> json) {
  return _TopItem.fromJson(json);
}

/// @nodoc
mixin _$TopItem {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get total => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;

  /// Serializes this TopItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TopItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TopItemCopyWith<TopItem> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TopItemCopyWith<$Res> {
  factory $TopItemCopyWith(TopItem value, $Res Function(TopItem) then) =
      _$TopItemCopyWithImpl<$Res, TopItem>;
  @useResult
  $Res call({
    String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int total,
    int count,
  });
}

/// @nodoc
class _$TopItemCopyWithImpl<$Res, $Val extends TopItem>
    implements $TopItemCopyWith<$Res> {
  _$TopItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TopItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? total = null, Object? count = null}) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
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
abstract class _$$TopItemImplCopyWith<$Res> implements $TopItemCopyWith<$Res> {
  factory _$$TopItemImplCopyWith(
    _$TopItemImpl value,
    $Res Function(_$TopItemImpl) then,
  ) = __$$TopItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int total,
    int count,
  });
}

/// @nodoc
class __$$TopItemImplCopyWithImpl<$Res>
    extends _$TopItemCopyWithImpl<$Res, _$TopItemImpl>
    implements _$$TopItemImplCopyWith<$Res> {
  __$$TopItemImplCopyWithImpl(
    _$TopItemImpl _value,
    $Res Function(_$TopItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TopItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? total = null, Object? count = null}) {
    return _then(
      _$TopItemImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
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
class _$TopItemImpl implements _TopItem {
  const _$TopItemImpl({
    required this.name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.total,
    this.count = 0,
  });

  factory _$TopItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$TopItemImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int total;
  @override
  @JsonKey()
  final int count;

  @override
  String toString() {
    return 'TopItem(name: $name, total: $total, count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TopItemImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, total, count);

  /// Create a copy of TopItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TopItemImplCopyWith<_$TopItemImpl> get copyWith =>
      __$$TopItemImplCopyWithImpl<_$TopItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TopItemImplToJson(this);
  }
}

abstract class _TopItem implements TopItem {
  const factory _TopItem({
    required final String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required final int total,
    final int count,
  }) = _$TopItemImpl;

  factory _TopItem.fromJson(Map<String, dynamic> json) = _$TopItemImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get total;
  @override
  int get count;

  /// Create a copy of TopItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TopItemImplCopyWith<_$TopItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SpendingOverview _$SpendingOverviewFromJson(Map<String, dynamic> json) {
  return _SpendingOverview.fromJson(json);
}

/// @nodoc
mixin _$SpendingOverview {
  List<SpendingPeriod> get totals => throw _privateConstructorUsedError;
  List<StoreSpending> get byStore => throw _privateConstructorUsedError;
  List<TopItem> get topItems => throw _privateConstructorUsedError;

  /// Serializes this SpendingOverview to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SpendingOverview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpendingOverviewCopyWith<SpendingOverview> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpendingOverviewCopyWith<$Res> {
  factory $SpendingOverviewCopyWith(
    SpendingOverview value,
    $Res Function(SpendingOverview) then,
  ) = _$SpendingOverviewCopyWithImpl<$Res, SpendingOverview>;
  @useResult
  $Res call({
    List<SpendingPeriod> totals,
    List<StoreSpending> byStore,
    List<TopItem> topItems,
  });
}

/// @nodoc
class _$SpendingOverviewCopyWithImpl<$Res, $Val extends SpendingOverview>
    implements $SpendingOverviewCopyWith<$Res> {
  _$SpendingOverviewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpendingOverview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totals = null,
    Object? byStore = null,
    Object? topItems = null,
  }) {
    return _then(
      _value.copyWith(
            totals: null == totals
                ? _value.totals
                : totals // ignore: cast_nullable_to_non_nullable
                      as List<SpendingPeriod>,
            byStore: null == byStore
                ? _value.byStore
                : byStore // ignore: cast_nullable_to_non_nullable
                      as List<StoreSpending>,
            topItems: null == topItems
                ? _value.topItems
                : topItems // ignore: cast_nullable_to_non_nullable
                      as List<TopItem>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SpendingOverviewImplCopyWith<$Res>
    implements $SpendingOverviewCopyWith<$Res> {
  factory _$$SpendingOverviewImplCopyWith(
    _$SpendingOverviewImpl value,
    $Res Function(_$SpendingOverviewImpl) then,
  ) = __$$SpendingOverviewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<SpendingPeriod> totals,
    List<StoreSpending> byStore,
    List<TopItem> topItems,
  });
}

/// @nodoc
class __$$SpendingOverviewImplCopyWithImpl<$Res>
    extends _$SpendingOverviewCopyWithImpl<$Res, _$SpendingOverviewImpl>
    implements _$$SpendingOverviewImplCopyWith<$Res> {
  __$$SpendingOverviewImplCopyWithImpl(
    _$SpendingOverviewImpl _value,
    $Res Function(_$SpendingOverviewImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SpendingOverview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totals = null,
    Object? byStore = null,
    Object? topItems = null,
  }) {
    return _then(
      _$SpendingOverviewImpl(
        totals: null == totals
            ? _value._totals
            : totals // ignore: cast_nullable_to_non_nullable
                  as List<SpendingPeriod>,
        byStore: null == byStore
            ? _value._byStore
            : byStore // ignore: cast_nullable_to_non_nullable
                  as List<StoreSpending>,
        topItems: null == topItems
            ? _value._topItems
            : topItems // ignore: cast_nullable_to_non_nullable
                  as List<TopItem>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$SpendingOverviewImpl implements _SpendingOverview {
  const _$SpendingOverviewImpl({
    final List<SpendingPeriod> totals = const <SpendingPeriod>[],
    final List<StoreSpending> byStore = const <StoreSpending>[],
    final List<TopItem> topItems = const <TopItem>[],
  }) : _totals = totals,
       _byStore = byStore,
       _topItems = topItems;

  factory _$SpendingOverviewImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpendingOverviewImplFromJson(json);

  final List<SpendingPeriod> _totals;
  @override
  @JsonKey()
  List<SpendingPeriod> get totals {
    if (_totals is EqualUnmodifiableListView) return _totals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_totals);
  }

  final List<StoreSpending> _byStore;
  @override
  @JsonKey()
  List<StoreSpending> get byStore {
    if (_byStore is EqualUnmodifiableListView) return _byStore;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_byStore);
  }

  final List<TopItem> _topItems;
  @override
  @JsonKey()
  List<TopItem> get topItems {
    if (_topItems is EqualUnmodifiableListView) return _topItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topItems);
  }

  @override
  String toString() {
    return 'SpendingOverview(totals: $totals, byStore: $byStore, topItems: $topItems)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpendingOverviewImpl &&
            const DeepCollectionEquality().equals(other._totals, _totals) &&
            const DeepCollectionEquality().equals(other._byStore, _byStore) &&
            const DeepCollectionEquality().equals(other._topItems, _topItems));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_totals),
    const DeepCollectionEquality().hash(_byStore),
    const DeepCollectionEquality().hash(_topItems),
  );

  /// Create a copy of SpendingOverview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpendingOverviewImplCopyWith<_$SpendingOverviewImpl> get copyWith =>
      __$$SpendingOverviewImplCopyWithImpl<_$SpendingOverviewImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SpendingOverviewImplToJson(this);
  }
}

abstract class _SpendingOverview implements SpendingOverview {
  const factory _SpendingOverview({
    final List<SpendingPeriod> totals,
    final List<StoreSpending> byStore,
    final List<TopItem> topItems,
  }) = _$SpendingOverviewImpl;

  factory _SpendingOverview.fromJson(Map<String, dynamic> json) =
      _$SpendingOverviewImpl.fromJson;

  @override
  List<SpendingPeriod> get totals;
  @override
  List<StoreSpending> get byStore;
  @override
  List<TopItem> get topItems;

  /// Create a copy of SpendingOverview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpendingOverviewImplCopyWith<_$SpendingOverviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FrequencyItem _$FrequencyItemFromJson(Map<String, dynamic> json) {
  return _FrequencyItem.fromJson(json);
}

/// @nodoc
mixin _$FrequencyItem {
  String get name => throw _privateConstructorUsedError;
  int get purchaseCount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get avgIntervalDays => throw _privateConstructorUsedError;

  /// Serializes this FrequencyItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FrequencyItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FrequencyItemCopyWith<FrequencyItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FrequencyItemCopyWith<$Res> {
  factory $FrequencyItemCopyWith(
    FrequencyItem value,
    $Res Function(FrequencyItem) then,
  ) = _$FrequencyItemCopyWithImpl<$Res, FrequencyItem>;
  @useResult
  $Res call({
    String name,
    int purchaseCount,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? avgIntervalDays,
  });
}

/// @nodoc
class _$FrequencyItemCopyWithImpl<$Res, $Val extends FrequencyItem>
    implements $FrequencyItemCopyWith<$Res> {
  _$FrequencyItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FrequencyItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? purchaseCount = null,
    Object? avgIntervalDays = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            purchaseCount: null == purchaseCount
                ? _value.purchaseCount
                : purchaseCount // ignore: cast_nullable_to_non_nullable
                      as int,
            avgIntervalDays: freezed == avgIntervalDays
                ? _value.avgIntervalDays
                : avgIntervalDays // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FrequencyItemImplCopyWith<$Res>
    implements $FrequencyItemCopyWith<$Res> {
  factory _$$FrequencyItemImplCopyWith(
    _$FrequencyItemImpl value,
    $Res Function(_$FrequencyItemImpl) then,
  ) = __$$FrequencyItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    int purchaseCount,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? avgIntervalDays,
  });
}

/// @nodoc
class __$$FrequencyItemImplCopyWithImpl<$Res>
    extends _$FrequencyItemCopyWithImpl<$Res, _$FrequencyItemImpl>
    implements _$$FrequencyItemImplCopyWith<$Res> {
  __$$FrequencyItemImplCopyWithImpl(
    _$FrequencyItemImpl _value,
    $Res Function(_$FrequencyItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FrequencyItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? purchaseCount = null,
    Object? avgIntervalDays = freezed,
  }) {
    return _then(
      _$FrequencyItemImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        purchaseCount: null == purchaseCount
            ? _value.purchaseCount
            : purchaseCount // ignore: cast_nullable_to_non_nullable
                  as int,
        avgIntervalDays: freezed == avgIntervalDays
            ? _value.avgIntervalDays
            : avgIntervalDays // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FrequencyItemImpl implements _FrequencyItem {
  const _$FrequencyItemImpl({
    required this.name,
    this.purchaseCount = 0,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    this.avgIntervalDays,
  });

  factory _$FrequencyItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$FrequencyItemImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final int purchaseCount;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  final int? avgIntervalDays;

  @override
  String toString() {
    return 'FrequencyItem(name: $name, purchaseCount: $purchaseCount, avgIntervalDays: $avgIntervalDays)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FrequencyItemImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.purchaseCount, purchaseCount) ||
                other.purchaseCount == purchaseCount) &&
            (identical(other.avgIntervalDays, avgIntervalDays) ||
                other.avgIntervalDays == avgIntervalDays));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, purchaseCount, avgIntervalDays);

  /// Create a copy of FrequencyItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FrequencyItemImplCopyWith<_$FrequencyItemImpl> get copyWith =>
      __$$FrequencyItemImplCopyWithImpl<_$FrequencyItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FrequencyItemImplToJson(this);
  }
}

abstract class _FrequencyItem implements FrequencyItem {
  const factory _FrequencyItem({
    required final String name,
    final int purchaseCount,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    final int? avgIntervalDays,
  }) = _$FrequencyItemImpl;

  factory _FrequencyItem.fromJson(Map<String, dynamic> json) =
      _$FrequencyItemImpl.fromJson;

  @override
  String get name;
  @override
  int get purchaseCount;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get avgIntervalDays;

  /// Create a copy of FrequencyItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FrequencyItemImplCopyWith<_$FrequencyItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FrequencyResult _$FrequencyResultFromJson(Map<String, dynamic> json) {
  return _FrequencyResult.fromJson(json);
}

/// @nodoc
mixin _$FrequencyResult {
  List<FrequencyItem> get items => throw _privateConstructorUsedError;

  /// Serializes this FrequencyResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FrequencyResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FrequencyResultCopyWith<FrequencyResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FrequencyResultCopyWith<$Res> {
  factory $FrequencyResultCopyWith(
    FrequencyResult value,
    $Res Function(FrequencyResult) then,
  ) = _$FrequencyResultCopyWithImpl<$Res, FrequencyResult>;
  @useResult
  $Res call({List<FrequencyItem> items});
}

/// @nodoc
class _$FrequencyResultCopyWithImpl<$Res, $Val extends FrequencyResult>
    implements $FrequencyResultCopyWith<$Res> {
  _$FrequencyResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FrequencyResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null}) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<FrequencyItem>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FrequencyResultImplCopyWith<$Res>
    implements $FrequencyResultCopyWith<$Res> {
  factory _$$FrequencyResultImplCopyWith(
    _$FrequencyResultImpl value,
    $Res Function(_$FrequencyResultImpl) then,
  ) = __$$FrequencyResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<FrequencyItem> items});
}

/// @nodoc
class __$$FrequencyResultImplCopyWithImpl<$Res>
    extends _$FrequencyResultCopyWithImpl<$Res, _$FrequencyResultImpl>
    implements _$$FrequencyResultImplCopyWith<$Res> {
  __$$FrequencyResultImplCopyWithImpl(
    _$FrequencyResultImpl _value,
    $Res Function(_$FrequencyResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FrequencyResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null}) {
    return _then(
      _$FrequencyResultImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<FrequencyItem>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$FrequencyResultImpl implements _FrequencyResult {
  const _$FrequencyResultImpl({
    final List<FrequencyItem> items = const <FrequencyItem>[],
  }) : _items = items;

  factory _$FrequencyResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$FrequencyResultImplFromJson(json);

  final List<FrequencyItem> _items;
  @override
  @JsonKey()
  List<FrequencyItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'FrequencyResult(items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FrequencyResultImpl &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  /// Create a copy of FrequencyResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FrequencyResultImplCopyWith<_$FrequencyResultImpl> get copyWith =>
      __$$FrequencyResultImplCopyWithImpl<_$FrequencyResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FrequencyResultImplToJson(this);
  }
}

abstract class _FrequencyResult implements FrequencyResult {
  const factory _FrequencyResult({final List<FrequencyItem> items}) =
      _$FrequencyResultImpl;

  factory _FrequencyResult.fromJson(Map<String, dynamic> json) =
      _$FrequencyResultImpl.fromJson;

  @override
  List<FrequencyItem> get items;

  /// Create a copy of FrequencyResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FrequencyResultImplCopyWith<_$FrequencyResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SeasonalItem _$SeasonalItemFromJson(Map<String, dynamic> json) {
  return _SeasonalItem.fromJson(json);
}

/// @nodoc
mixin _$SeasonalItem {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get lastBought => throw _privateConstructorUsedError;
  int get yearsBought => throw _privateConstructorUsedError;

  /// Serializes this SeasonalItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SeasonalItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SeasonalItemCopyWith<SeasonalItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SeasonalItemCopyWith<$Res> {
  factory $SeasonalItemCopyWith(
    SeasonalItem value,
    $Res Function(SeasonalItem) then,
  ) = _$SeasonalItemCopyWithImpl<$Res, SeasonalItem>;
  @useResult
  $Res call({
    String name,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? lastBought,
    int yearsBought,
  });
}

/// @nodoc
class _$SeasonalItemCopyWithImpl<$Res, $Val extends SeasonalItem>
    implements $SeasonalItemCopyWith<$Res> {
  _$SeasonalItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SeasonalItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? lastBought = freezed,
    Object? yearsBought = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            lastBought: freezed == lastBought
                ? _value.lastBought
                : lastBought // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            yearsBought: null == yearsBought
                ? _value.yearsBought
                : yearsBought // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SeasonalItemImplCopyWith<$Res>
    implements $SeasonalItemCopyWith<$Res> {
  factory _$$SeasonalItemImplCopyWith(
    _$SeasonalItemImpl value,
    $Res Function(_$SeasonalItemImpl) then,
  ) = __$$SeasonalItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? lastBought,
    int yearsBought,
  });
}

/// @nodoc
class __$$SeasonalItemImplCopyWithImpl<$Res>
    extends _$SeasonalItemCopyWithImpl<$Res, _$SeasonalItemImpl>
    implements _$$SeasonalItemImplCopyWith<$Res> {
  __$$SeasonalItemImplCopyWithImpl(
    _$SeasonalItemImpl _value,
    $Res Function(_$SeasonalItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SeasonalItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? lastBought = freezed,
    Object? yearsBought = null,
  }) {
    return _then(
      _$SeasonalItemImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        lastBought: freezed == lastBought
            ? _value.lastBought
            : lastBought // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        yearsBought: null == yearsBought
            ? _value.yearsBought
            : yearsBought // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SeasonalItemImpl implements _SeasonalItem {
  const _$SeasonalItemImpl({
    required this.name,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.lastBought,
    this.yearsBought = 0,
  });

  factory _$SeasonalItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$SeasonalItemImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? lastBought;
  @override
  @JsonKey()
  final int yearsBought;

  @override
  String toString() {
    return 'SeasonalItem(name: $name, lastBought: $lastBought, yearsBought: $yearsBought)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SeasonalItemImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.lastBought, lastBought) ||
                other.lastBought == lastBought) &&
            (identical(other.yearsBought, yearsBought) ||
                other.yearsBought == yearsBought));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, lastBought, yearsBought);

  /// Create a copy of SeasonalItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SeasonalItemImplCopyWith<_$SeasonalItemImpl> get copyWith =>
      __$$SeasonalItemImplCopyWithImpl<_$SeasonalItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SeasonalItemImplToJson(this);
  }
}

abstract class _SeasonalItem implements SeasonalItem {
  const factory _SeasonalItem({
    required final String name,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? lastBought,
    final int yearsBought,
  }) = _$SeasonalItemImpl;

  factory _SeasonalItem.fromJson(Map<String, dynamic> json) =
      _$SeasonalItemImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get lastBought;
  @override
  int get yearsBought;

  /// Create a copy of SeasonalItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SeasonalItemImplCopyWith<_$SeasonalItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SeasonalResult _$SeasonalResultFromJson(Map<String, dynamic> json) {
  return _SeasonalResult.fromJson(json);
}

/// @nodoc
mixin _$SeasonalResult {
  List<SeasonalItem> get suggestions => throw _privateConstructorUsedError;

  /// Serializes this SeasonalResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SeasonalResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SeasonalResultCopyWith<SeasonalResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SeasonalResultCopyWith<$Res> {
  factory $SeasonalResultCopyWith(
    SeasonalResult value,
    $Res Function(SeasonalResult) then,
  ) = _$SeasonalResultCopyWithImpl<$Res, SeasonalResult>;
  @useResult
  $Res call({List<SeasonalItem> suggestions});
}

/// @nodoc
class _$SeasonalResultCopyWithImpl<$Res, $Val extends SeasonalResult>
    implements $SeasonalResultCopyWith<$Res> {
  _$SeasonalResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SeasonalResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? suggestions = null}) {
    return _then(
      _value.copyWith(
            suggestions: null == suggestions
                ? _value.suggestions
                : suggestions // ignore: cast_nullable_to_non_nullable
                      as List<SeasonalItem>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SeasonalResultImplCopyWith<$Res>
    implements $SeasonalResultCopyWith<$Res> {
  factory _$$SeasonalResultImplCopyWith(
    _$SeasonalResultImpl value,
    $Res Function(_$SeasonalResultImpl) then,
  ) = __$$SeasonalResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<SeasonalItem> suggestions});
}

/// @nodoc
class __$$SeasonalResultImplCopyWithImpl<$Res>
    extends _$SeasonalResultCopyWithImpl<$Res, _$SeasonalResultImpl>
    implements _$$SeasonalResultImplCopyWith<$Res> {
  __$$SeasonalResultImplCopyWithImpl(
    _$SeasonalResultImpl _value,
    $Res Function(_$SeasonalResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SeasonalResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? suggestions = null}) {
    return _then(
      _$SeasonalResultImpl(
        suggestions: null == suggestions
            ? _value._suggestions
            : suggestions // ignore: cast_nullable_to_non_nullable
                  as List<SeasonalItem>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$SeasonalResultImpl implements _SeasonalResult {
  const _$SeasonalResultImpl({
    final List<SeasonalItem> suggestions = const <SeasonalItem>[],
  }) : _suggestions = suggestions;

  factory _$SeasonalResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$SeasonalResultImplFromJson(json);

  final List<SeasonalItem> _suggestions;
  @override
  @JsonKey()
  List<SeasonalItem> get suggestions {
    if (_suggestions is EqualUnmodifiableListView) return _suggestions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_suggestions);
  }

  @override
  String toString() {
    return 'SeasonalResult(suggestions: $suggestions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SeasonalResultImpl &&
            const DeepCollectionEquality().equals(
              other._suggestions,
              _suggestions,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_suggestions),
  );

  /// Create a copy of SeasonalResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SeasonalResultImplCopyWith<_$SeasonalResultImpl> get copyWith =>
      __$$SeasonalResultImplCopyWithImpl<_$SeasonalResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SeasonalResultImplToJson(this);
  }
}

abstract class _SeasonalResult implements SeasonalResult {
  const factory _SeasonalResult({final List<SeasonalItem> suggestions}) =
      _$SeasonalResultImpl;

  factory _SeasonalResult.fromJson(Map<String, dynamic> json) =
      _$SeasonalResultImpl.fromJson;

  @override
  List<SeasonalItem> get suggestions;

  /// Create a copy of SeasonalResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SeasonalResultImplCopyWith<_$SeasonalResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SpendingByCategory _$SpendingByCategoryFromJson(Map<String, dynamic> json) {
  return _SpendingByCategory.fromJson(json);
}

/// @nodoc
mixin _$SpendingByCategory {
  String get categoryId => throw _privateConstructorUsedError;
  String get categoryName => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get amount => throw _privateConstructorUsedError;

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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int amount,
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
                      as int,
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int amount,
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
                  as int,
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.amount,
  });

  factory _$SpendingByCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpendingByCategoryImplFromJson(json);

  @override
  final String categoryId;
  @override
  final String categoryName;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int amount;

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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required final int amount,
  }) = _$SpendingByCategoryImpl;

  factory _SpendingByCategory.fromJson(Map<String, dynamic> json) =
      _$SpendingByCategoryImpl.fromJson;

  @override
  String get categoryId;
  @override
  String get categoryName;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get amount;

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
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get amount => throw _privateConstructorUsedError;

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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int amount,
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
                      as int,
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int amount,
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
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SpendingByMonthImpl implements _SpendingByMonth {
  const _$SpendingByMonthImpl({
    required this.month,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.amount,
  });

  factory _$SpendingByMonthImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpendingByMonthImplFromJson(json);

  @override
  final String month;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int amount;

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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required final int amount,
  }) = _$SpendingByMonthImpl;

  factory _SpendingByMonth.fromJson(Map<String, dynamic> json) =
      _$SpendingByMonthImpl.fromJson;

  @override
  String get month;
  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get amount;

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
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get totalSpent => throw _privateConstructorUsedError;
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int totalSpent,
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
                      as int,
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) int totalSpent,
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
                  as int,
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required this.totalSpent,
    final List<SpendingByCategory> byCategory = const <SpendingByCategory>[],
    final List<SpendingByMonth> byMonth = const <SpendingByMonth>[],
  }) : _byCategory = byCategory,
       _byMonth = byMonth;

  factory _$ShoppingSpendingAnalyticsImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingSpendingAnalyticsImplFromJson(json);

  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  final int totalSpent;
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required final int totalSpent,
    final List<SpendingByCategory> byCategory,
    final List<SpendingByMonth> byMonth,
  }) = _$ShoppingSpendingAnalyticsImpl;

  factory _ShoppingSpendingAnalytics.fromJson(Map<String, dynamic> json) =
      _$ShoppingSpendingAnalyticsImpl.fromJson;

  @override
  @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
  int get totalSpent;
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
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get avgIntervalDays => throw _privateConstructorUsedError;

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
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? avgIntervalDays,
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
                      as int?,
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
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? avgIntervalDays,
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
                  as int?,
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
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    this.avgIntervalDays,
  });

  factory _$FrequentItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$FrequentItemImplFromJson(json);

  @override
  final String itemName;
  @override
  final int purchaseCount;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  final int? avgIntervalDays;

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
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    final int? avgIntervalDays,
  }) = _$FrequentItemImpl;

  factory _FrequentItem.fromJson(Map<String, dynamic> json) =
      _$FrequentItemImpl.fromJson;

  @override
  String get itemName;
  @override
  int get purchaseCount;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get avgIntervalDays;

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
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get avgReorderIntervalDays => throw _privateConstructorUsedError;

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
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? avgReorderIntervalDays,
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
                      as int?,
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
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? avgReorderIntervalDays,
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
                  as int?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ShoppingFrequencyAnalyticsImpl implements _ShoppingFrequencyAnalytics {
  const _$ShoppingFrequencyAnalyticsImpl({
    final List<FrequentItem> mostPurchased = const <FrequentItem>[],
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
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
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  final int? avgReorderIntervalDays;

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
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    final int? avgReorderIntervalDays,
  }) = _$ShoppingFrequencyAnalyticsImpl;

  factory _ShoppingFrequencyAnalytics.fromJson(Map<String, dynamic> json) =
      _$ShoppingFrequencyAnalyticsImpl.fromJson;

  @override
  List<FrequentItem> get mostPurchased;
  @override
  @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
  int? get avgReorderIntervalDays;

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
