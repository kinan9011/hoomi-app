// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expenses_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WalletCreate _$WalletCreateFromJson(Map<String, dynamic> json) {
  return _WalletCreate.fromJson(json);
}

/// @nodoc
mixin _$WalletCreate {
  String get name => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;

  /// Serializes this WalletCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WalletCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalletCreateCopyWith<WalletCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalletCreateCopyWith<$Res> {
  factory $WalletCreateCopyWith(
    WalletCreate value,
    $Res Function(WalletCreate) then,
  ) = _$WalletCreateCopyWithImpl<$Res, WalletCreate>;
  @useResult
  $Res call({String name, String currency, String notes});
}

/// @nodoc
class _$WalletCreateCopyWithImpl<$Res, $Val extends WalletCreate>
    implements $WalletCreateCopyWith<$Res> {
  _$WalletCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WalletCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? currency = null,
    Object? notes = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$WalletCreateImplCopyWith<$Res>
    implements $WalletCreateCopyWith<$Res> {
  factory _$$WalletCreateImplCopyWith(
    _$WalletCreateImpl value,
    $Res Function(_$WalletCreateImpl) then,
  ) = __$$WalletCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String currency, String notes});
}

/// @nodoc
class __$$WalletCreateImplCopyWithImpl<$Res>
    extends _$WalletCreateCopyWithImpl<$Res, _$WalletCreateImpl>
    implements _$$WalletCreateImplCopyWith<$Res> {
  __$$WalletCreateImplCopyWithImpl(
    _$WalletCreateImpl _value,
    $Res Function(_$WalletCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WalletCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? currency = null,
    Object? notes = null,
  }) {
    return _then(
      _$WalletCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WalletCreateImpl implements _WalletCreate {
  const _$WalletCreateImpl({
    required this.name,
    required this.currency,
    this.notes = '',
  });

  factory _$WalletCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalletCreateImplFromJson(json);

  @override
  final String name;
  @override
  final String currency;
  @override
  @JsonKey()
  final String notes;

  @override
  String toString() {
    return 'WalletCreate(name: $name, currency: $currency, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalletCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, currency, notes);

  /// Create a copy of WalletCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalletCreateImplCopyWith<_$WalletCreateImpl> get copyWith =>
      __$$WalletCreateImplCopyWithImpl<_$WalletCreateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WalletCreateImplToJson(this);
  }
}

abstract class _WalletCreate implements WalletCreate {
  const factory _WalletCreate({
    required final String name,
    required final String currency,
    final String notes,
  }) = _$WalletCreateImpl;

  factory _WalletCreate.fromJson(Map<String, dynamic> json) =
      _$WalletCreateImpl.fromJson;

  @override
  String get name;
  @override
  String get currency;
  @override
  String get notes;

  /// Create a copy of WalletCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalletCreateImplCopyWith<_$WalletCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WalletUpdate _$WalletUpdateFromJson(Map<String, dynamic> json) {
  return _WalletUpdate.fromJson(json);
}

/// @nodoc
mixin _$WalletUpdate {
  String? get name => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this WalletUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WalletUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalletUpdateCopyWith<WalletUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalletUpdateCopyWith<$Res> {
  factory $WalletUpdateCopyWith(
    WalletUpdate value,
    $Res Function(WalletUpdate) then,
  ) = _$WalletUpdateCopyWithImpl<$Res, WalletUpdate>;
  @useResult
  $Res call({String? name, String? currency, String? notes});
}

/// @nodoc
class _$WalletUpdateCopyWithImpl<$Res, $Val extends WalletUpdate>
    implements $WalletUpdateCopyWith<$Res> {
  _$WalletUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WalletUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? currency = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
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
abstract class _$$WalletUpdateImplCopyWith<$Res>
    implements $WalletUpdateCopyWith<$Res> {
  factory _$$WalletUpdateImplCopyWith(
    _$WalletUpdateImpl value,
    $Res Function(_$WalletUpdateImpl) then,
  ) = __$$WalletUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? name, String? currency, String? notes});
}

/// @nodoc
class __$$WalletUpdateImplCopyWithImpl<$Res>
    extends _$WalletUpdateCopyWithImpl<$Res, _$WalletUpdateImpl>
    implements _$$WalletUpdateImplCopyWith<$Res> {
  __$$WalletUpdateImplCopyWithImpl(
    _$WalletUpdateImpl _value,
    $Res Function(_$WalletUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WalletUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? currency = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$WalletUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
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
class _$WalletUpdateImpl implements _WalletUpdate {
  const _$WalletUpdateImpl({this.name, this.currency, this.notes});

  factory _$WalletUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalletUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  final String? currency;
  @override
  final String? notes;

  @override
  String toString() {
    return 'WalletUpdate(name: $name, currency: $currency, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalletUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, currency, notes);

  /// Create a copy of WalletUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalletUpdateImplCopyWith<_$WalletUpdateImpl> get copyWith =>
      __$$WalletUpdateImplCopyWithImpl<_$WalletUpdateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WalletUpdateImplToJson(this);
  }
}

abstract class _WalletUpdate implements WalletUpdate {
  const factory _WalletUpdate({
    final String? name,
    final String? currency,
    final String? notes,
  }) = _$WalletUpdateImpl;

  factory _WalletUpdate.fromJson(Map<String, dynamic> json) =
      _$WalletUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  String? get currency;
  @override
  String? get notes;

  /// Create a copy of WalletUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalletUpdateImplCopyWith<_$WalletUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WalletOut _$WalletOutFromJson(Map<String, dynamic> json) {
  return _WalletOut.fromJson(json);
}

/// @nodoc
mixin _$WalletOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  double get balance => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_archived')
  bool get isArchived => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this WalletOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WalletOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalletOutCopyWith<WalletOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalletOutCopyWith<$Res> {
  factory $WalletOutCopyWith(WalletOut value, $Res Function(WalletOut) then) =
      _$WalletOutCopyWithImpl<$Res, WalletOut>;
  @useResult
  $Res call({
    String id,
    String name,
    String currency,
    double balance,
    @JsonKey(name: 'is_archived') bool isArchived,
    String notes,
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
class _$WalletOutCopyWithImpl<$Res, $Val extends WalletOut>
    implements $WalletOutCopyWith<$Res> {
  _$WalletOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WalletOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? currency = null,
    Object? balance = null,
    Object? isArchived = null,
    Object? notes = null,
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
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            balance: null == balance
                ? _value.balance
                : balance // ignore: cast_nullable_to_non_nullable
                      as double,
            isArchived: null == isArchived
                ? _value.isArchived
                : isArchived // ignore: cast_nullable_to_non_nullable
                      as bool,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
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
abstract class _$$WalletOutImplCopyWith<$Res>
    implements $WalletOutCopyWith<$Res> {
  factory _$$WalletOutImplCopyWith(
    _$WalletOutImpl value,
    $Res Function(_$WalletOutImpl) then,
  ) = __$$WalletOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String currency,
    double balance,
    @JsonKey(name: 'is_archived') bool isArchived,
    String notes,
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
class __$$WalletOutImplCopyWithImpl<$Res>
    extends _$WalletOutCopyWithImpl<$Res, _$WalletOutImpl>
    implements _$$WalletOutImplCopyWith<$Res> {
  __$$WalletOutImplCopyWithImpl(
    _$WalletOutImpl _value,
    $Res Function(_$WalletOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WalletOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? currency = null,
    Object? balance = null,
    Object? isArchived = null,
    Object? notes = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$WalletOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        balance: null == balance
            ? _value.balance
            : balance // ignore: cast_nullable_to_non_nullable
                  as double,
        isArchived: null == isArchived
            ? _value.isArchived
            : isArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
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
class _$WalletOutImpl implements _WalletOut {
  const _$WalletOutImpl({
    required this.id,
    required this.name,
    required this.currency,
    this.balance = 0.0,
    @JsonKey(name: 'is_archived') this.isArchived = false,
    this.notes = '',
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

  factory _$WalletOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalletOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String currency;
  @override
  @JsonKey()
  final double balance;
  @override
  @JsonKey(name: 'is_archived')
  final bool isArchived;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'WalletOut(id: $id, name: $name, currency: $currency, balance: $balance, isArchived: $isArchived, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalletOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.notes, notes) || other.notes == notes) &&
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
    currency,
    balance,
    isArchived,
    notes,
    createdAt,
    updatedAt,
  );

  /// Create a copy of WalletOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalletOutImplCopyWith<_$WalletOutImpl> get copyWith =>
      __$$WalletOutImplCopyWithImpl<_$WalletOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WalletOutImplToJson(this);
  }
}

abstract class _WalletOut implements WalletOut {
  const factory _WalletOut({
    required final String id,
    required final String name,
    required final String currency,
    final double balance,
    @JsonKey(name: 'is_archived') final bool isArchived,
    final String notes,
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
  }) = _$WalletOutImpl;

  factory _WalletOut.fromJson(Map<String, dynamic> json) =
      _$WalletOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get currency;
  @override
  double get balance;
  @override
  @JsonKey(name: 'is_archived')
  bool get isArchived;
  @override
  String get notes;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt;

  /// Create a copy of WalletOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalletOutImplCopyWith<_$WalletOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CategoryCreate _$CategoryCreateFromJson(Map<String, dynamic> json) {
  return _CategoryCreate.fromJson(json);
}

/// @nodoc
mixin _$CategoryCreate {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'parent_id')
  String? get parentId => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;

  /// Serializes this CategoryCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryCreateCopyWith<CategoryCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryCreateCopyWith<$Res> {
  factory $CategoryCreateCopyWith(
    CategoryCreate value,
    $Res Function(CategoryCreate) then,
  ) = _$CategoryCreateCopyWithImpl<$Res, CategoryCreate>;
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'parent_id') String? parentId,
    String color,
    String icon,
  });
}

/// @nodoc
class _$CategoryCreateCopyWithImpl<$Res, $Val extends CategoryCreate>
    implements $CategoryCreateCopyWith<$Res> {
  _$CategoryCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? parentId = freezed,
    Object? color = null,
    Object? icon = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            parentId: freezed == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                      as String?,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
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
abstract class _$$CategoryCreateImplCopyWith<$Res>
    implements $CategoryCreateCopyWith<$Res> {
  factory _$$CategoryCreateImplCopyWith(
    _$CategoryCreateImpl value,
    $Res Function(_$CategoryCreateImpl) then,
  ) = __$$CategoryCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'parent_id') String? parentId,
    String color,
    String icon,
  });
}

/// @nodoc
class __$$CategoryCreateImplCopyWithImpl<$Res>
    extends _$CategoryCreateCopyWithImpl<$Res, _$CategoryCreateImpl>
    implements _$$CategoryCreateImplCopyWith<$Res> {
  __$$CategoryCreateImplCopyWithImpl(
    _$CategoryCreateImpl _value,
    $Res Function(_$CategoryCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? parentId = freezed,
    Object? color = null,
    Object? icon = null,
  }) {
    return _then(
      _$CategoryCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        parentId: freezed == parentId
            ? _value.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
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
@JsonSerializable()
class _$CategoryCreateImpl implements _CategoryCreate {
  const _$CategoryCreateImpl({
    required this.name,
    @JsonKey(name: 'parent_id') this.parentId,
    this.color = '#F44336',
    this.icon = 'category_outlined',
  });

  factory _$CategoryCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(name: 'parent_id')
  final String? parentId;
  @override
  @JsonKey()
  final String color;
  @override
  @JsonKey()
  final String icon;

  @override
  String toString() {
    return 'CategoryCreate(name: $name, parentId: $parentId, color: $color, icon: $icon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, parentId, color, icon);

  /// Create a copy of CategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryCreateImplCopyWith<_$CategoryCreateImpl> get copyWith =>
      __$$CategoryCreateImplCopyWithImpl<_$CategoryCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryCreateImplToJson(this);
  }
}

abstract class _CategoryCreate implements CategoryCreate {
  const factory _CategoryCreate({
    required final String name,
    @JsonKey(name: 'parent_id') final String? parentId,
    final String color,
    final String icon,
  }) = _$CategoryCreateImpl;

  factory _CategoryCreate.fromJson(Map<String, dynamic> json) =
      _$CategoryCreateImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(name: 'parent_id')
  String? get parentId;
  @override
  String get color;
  @override
  String get icon;

  /// Create a copy of CategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryCreateImplCopyWith<_$CategoryCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CategoryUpdate _$CategoryUpdateFromJson(Map<String, dynamic> json) {
  return _CategoryUpdate.fromJson(json);
}

/// @nodoc
mixin _$CategoryUpdate {
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'parent_id')
  String? get parentId => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;

  /// Serializes this CategoryUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryUpdateCopyWith<CategoryUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryUpdateCopyWith<$Res> {
  factory $CategoryUpdateCopyWith(
    CategoryUpdate value,
    $Res Function(CategoryUpdate) then,
  ) = _$CategoryUpdateCopyWithImpl<$Res, CategoryUpdate>;
  @useResult
  $Res call({
    String? name,
    @JsonKey(name: 'parent_id') String? parentId,
    String? color,
    String? icon,
  });
}

/// @nodoc
class _$CategoryUpdateCopyWithImpl<$Res, $Val extends CategoryUpdate>
    implements $CategoryUpdateCopyWith<$Res> {
  _$CategoryUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? parentId = freezed,
    Object? color = freezed,
    Object? icon = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            parentId: freezed == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                      as String?,
            color: freezed == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String?,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CategoryUpdateImplCopyWith<$Res>
    implements $CategoryUpdateCopyWith<$Res> {
  factory _$$CategoryUpdateImplCopyWith(
    _$CategoryUpdateImpl value,
    $Res Function(_$CategoryUpdateImpl) then,
  ) = __$$CategoryUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    @JsonKey(name: 'parent_id') String? parentId,
    String? color,
    String? icon,
  });
}

/// @nodoc
class __$$CategoryUpdateImplCopyWithImpl<$Res>
    extends _$CategoryUpdateCopyWithImpl<$Res, _$CategoryUpdateImpl>
    implements _$$CategoryUpdateImplCopyWith<$Res> {
  __$$CategoryUpdateImplCopyWithImpl(
    _$CategoryUpdateImpl _value,
    $Res Function(_$CategoryUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? parentId = freezed,
    Object? color = freezed,
    Object? icon = freezed,
  }) {
    return _then(
      _$CategoryUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        parentId: freezed == parentId
            ? _value.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: freezed == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String?,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryUpdateImpl implements _CategoryUpdate {
  const _$CategoryUpdateImpl({
    this.name,
    @JsonKey(name: 'parent_id') this.parentId,
    this.color,
    this.icon,
  });

  factory _$CategoryUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  @JsonKey(name: 'parent_id')
  final String? parentId;
  @override
  final String? color;
  @override
  final String? icon;

  @override
  String toString() {
    return 'CategoryUpdate(name: $name, parentId: $parentId, color: $color, icon: $icon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, parentId, color, icon);

  /// Create a copy of CategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryUpdateImplCopyWith<_$CategoryUpdateImpl> get copyWith =>
      __$$CategoryUpdateImplCopyWithImpl<_$CategoryUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryUpdateImplToJson(this);
  }
}

abstract class _CategoryUpdate implements CategoryUpdate {
  const factory _CategoryUpdate({
    final String? name,
    @JsonKey(name: 'parent_id') final String? parentId,
    final String? color,
    final String? icon,
  }) = _$CategoryUpdateImpl;

  factory _CategoryUpdate.fromJson(Map<String, dynamic> json) =
      _$CategoryUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  @JsonKey(name: 'parent_id')
  String? get parentId;
  @override
  String? get color;
  @override
  String? get icon;

  /// Create a copy of CategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryUpdateImplCopyWith<_$CategoryUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CategoryOut _$CategoryOutFromJson(Map<String, dynamic> json) {
  return _CategoryOut.fromJson(json);
}

/// @nodoc
mixin _$CategoryOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'parent_id')
  String? get parentId => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;
  @JsonKey(name: 'transaction_count')
  int get transactionCount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this CategoryOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryOutCopyWith<CategoryOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryOutCopyWith<$Res> {
  factory $CategoryOutCopyWith(
    CategoryOut value,
    $Res Function(CategoryOut) then,
  ) = _$CategoryOutCopyWithImpl<$Res, CategoryOut>;
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'parent_id') String? parentId,
    String color,
    String icon,
    @JsonKey(name: 'transaction_count') int transactionCount,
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
class _$CategoryOutCopyWithImpl<$Res, $Val extends CategoryOut>
    implements $CategoryOutCopyWith<$Res> {
  _$CategoryOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? parentId = freezed,
    Object? color = null,
    Object? icon = null,
    Object? transactionCount = null,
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
            parentId: freezed == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                      as String?,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String,
            transactionCount: null == transactionCount
                ? _value.transactionCount
                : transactionCount // ignore: cast_nullable_to_non_nullable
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
abstract class _$$CategoryOutImplCopyWith<$Res>
    implements $CategoryOutCopyWith<$Res> {
  factory _$$CategoryOutImplCopyWith(
    _$CategoryOutImpl value,
    $Res Function(_$CategoryOutImpl) then,
  ) = __$$CategoryOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'parent_id') String? parentId,
    String color,
    String icon,
    @JsonKey(name: 'transaction_count') int transactionCount,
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
class __$$CategoryOutImplCopyWithImpl<$Res>
    extends _$CategoryOutCopyWithImpl<$Res, _$CategoryOutImpl>
    implements _$$CategoryOutImplCopyWith<$Res> {
  __$$CategoryOutImplCopyWithImpl(
    _$CategoryOutImpl _value,
    $Res Function(_$CategoryOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? parentId = freezed,
    Object? color = null,
    Object? icon = null,
    Object? transactionCount = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$CategoryOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        parentId: freezed == parentId
            ? _value.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionCount: null == transactionCount
            ? _value.transactionCount
            : transactionCount // ignore: cast_nullable_to_non_nullable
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
class _$CategoryOutImpl implements _CategoryOut {
  const _$CategoryOutImpl({
    required this.id,
    required this.name,
    @JsonKey(name: 'parent_id') this.parentId,
    this.color = '#F44336',
    this.icon = 'category_outlined',
    @JsonKey(name: 'transaction_count') this.transactionCount = 0,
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

  factory _$CategoryOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(name: 'parent_id')
  final String? parentId;
  @override
  @JsonKey()
  final String color;
  @override
  @JsonKey()
  final String icon;
  @override
  @JsonKey(name: 'transaction_count')
  final int transactionCount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'CategoryOut(id: $id, name: $name, parentId: $parentId, color: $color, icon: $icon, transactionCount: $transactionCount, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.transactionCount, transactionCount) ||
                other.transactionCount == transactionCount) &&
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
    parentId,
    color,
    icon,
    transactionCount,
    createdAt,
    updatedAt,
  );

  /// Create a copy of CategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryOutImplCopyWith<_$CategoryOutImpl> get copyWith =>
      __$$CategoryOutImplCopyWithImpl<_$CategoryOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryOutImplToJson(this);
  }
}

abstract class _CategoryOut implements CategoryOut {
  const factory _CategoryOut({
    required final String id,
    required final String name,
    @JsonKey(name: 'parent_id') final String? parentId,
    final String color,
    final String icon,
    @JsonKey(name: 'transaction_count') final int transactionCount,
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
  }) = _$CategoryOutImpl;

  factory _CategoryOut.fromJson(Map<String, dynamic> json) =
      _$CategoryOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'parent_id')
  String? get parentId;
  @override
  String get color;
  @override
  String get icon;
  @override
  @JsonKey(name: 'transaction_count')
  int get transactionCount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt;

  /// Create a copy of CategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryOutImplCopyWith<_$CategoryOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransactionOut _$TransactionOutFromJson(Map<String, dynamic> json) {
  return _TransactionOut.fromJson(json);
}

/// @nodoc
mixin _$TransactionOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'wallet_id')
  String get walletId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  TransactionType get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_id')
  String? get categoryId => throw _privateConstructorUsedError;
  String get payee => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  @JsonKey(name: 'attachment_url')
  String? get attachmentUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'dest_wallet_id')
  String? get destWalletId => throw _privateConstructorUsedError;
  @JsonKey(name: 'dest_amount')
  double? get destAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'fx_rate')
  double? get fxRate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get date => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this TransactionOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransactionOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionOutCopyWith<TransactionOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionOutCopyWith<$Res> {
  factory $TransactionOutCopyWith(
    TransactionOut value,
    $Res Function(TransactionOut) then,
  ) = _$TransactionOutCopyWithImpl<$Res, TransactionOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'wallet_id') String walletId,
    double amount,
    TransactionType type,
    @JsonKey(name: 'category_id') String? categoryId,
    String payee,
    String notes,
    @JsonKey(name: 'attachment_url') String? attachmentUrl,
    @JsonKey(name: 'dest_wallet_id') String? destWalletId,
    @JsonKey(name: 'dest_amount') double? destAmount,
    @JsonKey(name: 'fx_rate') double? fxRate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? date,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
  });
}

/// @nodoc
class _$TransactionOutCopyWithImpl<$Res, $Val extends TransactionOut>
    implements $TransactionOutCopyWith<$Res> {
  _$TransactionOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? walletId = null,
    Object? amount = null,
    Object? type = null,
    Object? categoryId = freezed,
    Object? payee = null,
    Object? notes = null,
    Object? attachmentUrl = freezed,
    Object? destWalletId = freezed,
    Object? destAmount = freezed,
    Object? fxRate = freezed,
    Object? date = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            walletId: null == walletId
                ? _value.walletId
                : walletId // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as TransactionType,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            payee: null == payee
                ? _value.payee
                : payee // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            attachmentUrl: freezed == attachmentUrl
                ? _value.attachmentUrl
                : attachmentUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            destWalletId: freezed == destWalletId
                ? _value.destWalletId
                : destWalletId // ignore: cast_nullable_to_non_nullable
                      as String?,
            destAmount: freezed == destAmount
                ? _value.destAmount
                : destAmount // ignore: cast_nullable_to_non_nullable
                      as double?,
            fxRate: freezed == fxRate
                ? _value.fxRate
                : fxRate // ignore: cast_nullable_to_non_nullable
                      as double?,
            date: freezed == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
abstract class _$$TransactionOutImplCopyWith<$Res>
    implements $TransactionOutCopyWith<$Res> {
  factory _$$TransactionOutImplCopyWith(
    _$TransactionOutImpl value,
    $Res Function(_$TransactionOutImpl) then,
  ) = __$$TransactionOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'wallet_id') String walletId,
    double amount,
    TransactionType type,
    @JsonKey(name: 'category_id') String? categoryId,
    String payee,
    String notes,
    @JsonKey(name: 'attachment_url') String? attachmentUrl,
    @JsonKey(name: 'dest_wallet_id') String? destWalletId,
    @JsonKey(name: 'dest_amount') double? destAmount,
    @JsonKey(name: 'fx_rate') double? fxRate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? date,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$TransactionOutImplCopyWithImpl<$Res>
    extends _$TransactionOutCopyWithImpl<$Res, _$TransactionOutImpl>
    implements _$$TransactionOutImplCopyWith<$Res> {
  __$$TransactionOutImplCopyWithImpl(
    _$TransactionOutImpl _value,
    $Res Function(_$TransactionOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransactionOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? walletId = null,
    Object? amount = null,
    Object? type = null,
    Object? categoryId = freezed,
    Object? payee = null,
    Object? notes = null,
    Object? attachmentUrl = freezed,
    Object? destWalletId = freezed,
    Object? destAmount = freezed,
    Object? fxRate = freezed,
    Object? date = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$TransactionOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        walletId: null == walletId
            ? _value.walletId
            : walletId // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as TransactionType,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        payee: null == payee
            ? _value.payee
            : payee // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        attachmentUrl: freezed == attachmentUrl
            ? _value.attachmentUrl
            : attachmentUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        destWalletId: freezed == destWalletId
            ? _value.destWalletId
            : destWalletId // ignore: cast_nullable_to_non_nullable
                  as String?,
        destAmount: freezed == destAmount
            ? _value.destAmount
            : destAmount // ignore: cast_nullable_to_non_nullable
                  as double?,
        fxRate: freezed == fxRate
            ? _value.fxRate
            : fxRate // ignore: cast_nullable_to_non_nullable
                  as double?,
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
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
class _$TransactionOutImpl implements _TransactionOut {
  const _$TransactionOutImpl({
    required this.id,
    @JsonKey(name: 'wallet_id') required this.walletId,
    required this.amount,
    required this.type,
    @JsonKey(name: 'category_id') this.categoryId,
    this.payee = '',
    this.notes = '',
    @JsonKey(name: 'attachment_url') this.attachmentUrl,
    @JsonKey(name: 'dest_wallet_id') this.destWalletId,
    @JsonKey(name: 'dest_amount') this.destAmount,
    @JsonKey(name: 'fx_rate') this.fxRate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.date,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.createdAt,
  });

  factory _$TransactionOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'wallet_id')
  final String walletId;
  @override
  final double amount;
  @override
  final TransactionType type;
  @override
  @JsonKey(name: 'category_id')
  final String? categoryId;
  @override
  @JsonKey()
  final String payee;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey(name: 'attachment_url')
  final String? attachmentUrl;
  @override
  @JsonKey(name: 'dest_wallet_id')
  final String? destWalletId;
  @override
  @JsonKey(name: 'dest_amount')
  final double? destAmount;
  @override
  @JsonKey(name: 'fx_rate')
  final double? fxRate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? date;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;

  @override
  String toString() {
    return 'TransactionOut(id: $id, walletId: $walletId, amount: $amount, type: $type, categoryId: $categoryId, payee: $payee, notes: $notes, attachmentUrl: $attachmentUrl, destWalletId: $destWalletId, destAmount: $destAmount, fxRate: $fxRate, date: $date, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.walletId, walletId) ||
                other.walletId == walletId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.payee, payee) || other.payee == payee) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.attachmentUrl, attachmentUrl) ||
                other.attachmentUrl == attachmentUrl) &&
            (identical(other.destWalletId, destWalletId) ||
                other.destWalletId == destWalletId) &&
            (identical(other.destAmount, destAmount) ||
                other.destAmount == destAmount) &&
            (identical(other.fxRate, fxRate) || other.fxRate == fxRate) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    walletId,
    amount,
    type,
    categoryId,
    payee,
    notes,
    attachmentUrl,
    destWalletId,
    destAmount,
    fxRate,
    date,
    createdAt,
  );

  /// Create a copy of TransactionOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionOutImplCopyWith<_$TransactionOutImpl> get copyWith =>
      __$$TransactionOutImplCopyWithImpl<_$TransactionOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionOutImplToJson(this);
  }
}

abstract class _TransactionOut implements TransactionOut {
  const factory _TransactionOut({
    required final String id,
    @JsonKey(name: 'wallet_id') required final String walletId,
    required final double amount,
    required final TransactionType type,
    @JsonKey(name: 'category_id') final String? categoryId,
    final String payee,
    final String notes,
    @JsonKey(name: 'attachment_url') final String? attachmentUrl,
    @JsonKey(name: 'dest_wallet_id') final String? destWalletId,
    @JsonKey(name: 'dest_amount') final double? destAmount,
    @JsonKey(name: 'fx_rate') final double? fxRate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? date,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? createdAt,
  }) = _$TransactionOutImpl;

  factory _TransactionOut.fromJson(Map<String, dynamic> json) =
      _$TransactionOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'wallet_id')
  String get walletId;
  @override
  double get amount;
  @override
  TransactionType get type;
  @override
  @JsonKey(name: 'category_id')
  String? get categoryId;
  @override
  String get payee;
  @override
  String get notes;
  @override
  @JsonKey(name: 'attachment_url')
  String? get attachmentUrl;
  @override
  @JsonKey(name: 'dest_wallet_id')
  String? get destWalletId;
  @override
  @JsonKey(name: 'dest_amount')
  double? get destAmount;
  @override
  @JsonKey(name: 'fx_rate')
  double? get fxRate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get date;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;

  /// Create a copy of TransactionOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionOutImplCopyWith<_$TransactionOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransactionCreate _$TransactionCreateFromJson(Map<String, dynamic> json) {
  return _TransactionCreate.fromJson(json);
}

/// @nodoc
mixin _$TransactionCreate {
  @JsonKey(name: 'wallet_id')
  String get walletId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  TransactionType get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_id')
  String? get categoryId => throw _privateConstructorUsedError;
  String get payee => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  DateTime? get date => throw _privateConstructorUsedError;

  /// Serializes this TransactionCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionCreateCopyWith<TransactionCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionCreateCopyWith<$Res> {
  factory $TransactionCreateCopyWith(
    TransactionCreate value,
    $Res Function(TransactionCreate) then,
  ) = _$TransactionCreateCopyWithImpl<$Res, TransactionCreate>;
  @useResult
  $Res call({
    @JsonKey(name: 'wallet_id') String walletId,
    double amount,
    TransactionType type,
    @JsonKey(name: 'category_id') String? categoryId,
    String payee,
    String notes,
    DateTime? date,
  });
}

/// @nodoc
class _$TransactionCreateCopyWithImpl<$Res, $Val extends TransactionCreate>
    implements $TransactionCreateCopyWith<$Res> {
  _$TransactionCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? walletId = null,
    Object? amount = null,
    Object? type = null,
    Object? categoryId = freezed,
    Object? payee = null,
    Object? notes = null,
    Object? date = freezed,
  }) {
    return _then(
      _value.copyWith(
            walletId: null == walletId
                ? _value.walletId
                : walletId // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as TransactionType,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            payee: null == payee
                ? _value.payee
                : payee // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            date: freezed == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransactionCreateImplCopyWith<$Res>
    implements $TransactionCreateCopyWith<$Res> {
  factory _$$TransactionCreateImplCopyWith(
    _$TransactionCreateImpl value,
    $Res Function(_$TransactionCreateImpl) then,
  ) = __$$TransactionCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'wallet_id') String walletId,
    double amount,
    TransactionType type,
    @JsonKey(name: 'category_id') String? categoryId,
    String payee,
    String notes,
    DateTime? date,
  });
}

/// @nodoc
class __$$TransactionCreateImplCopyWithImpl<$Res>
    extends _$TransactionCreateCopyWithImpl<$Res, _$TransactionCreateImpl>
    implements _$$TransactionCreateImplCopyWith<$Res> {
  __$$TransactionCreateImplCopyWithImpl(
    _$TransactionCreateImpl _value,
    $Res Function(_$TransactionCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? walletId = null,
    Object? amount = null,
    Object? type = null,
    Object? categoryId = freezed,
    Object? payee = null,
    Object? notes = null,
    Object? date = freezed,
  }) {
    return _then(
      _$TransactionCreateImpl(
        walletId: null == walletId
            ? _value.walletId
            : walletId // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as TransactionType,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        payee: null == payee
            ? _value.payee
            : payee // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionCreateImpl implements _TransactionCreate {
  const _$TransactionCreateImpl({
    @JsonKey(name: 'wallet_id') required this.walletId,
    required this.amount,
    required this.type,
    @JsonKey(name: 'category_id') this.categoryId,
    this.payee = '',
    this.notes = '',
    this.date,
  });

  factory _$TransactionCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionCreateImplFromJson(json);

  @override
  @JsonKey(name: 'wallet_id')
  final String walletId;
  @override
  final double amount;
  @override
  final TransactionType type;
  @override
  @JsonKey(name: 'category_id')
  final String? categoryId;
  @override
  @JsonKey()
  final String payee;
  @override
  @JsonKey()
  final String notes;
  @override
  final DateTime? date;

  @override
  String toString() {
    return 'TransactionCreate(walletId: $walletId, amount: $amount, type: $type, categoryId: $categoryId, payee: $payee, notes: $notes, date: $date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionCreateImpl &&
            (identical(other.walletId, walletId) ||
                other.walletId == walletId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.payee, payee) || other.payee == payee) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    walletId,
    amount,
    type,
    categoryId,
    payee,
    notes,
    date,
  );

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionCreateImplCopyWith<_$TransactionCreateImpl> get copyWith =>
      __$$TransactionCreateImplCopyWithImpl<_$TransactionCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionCreateImplToJson(this);
  }
}

abstract class _TransactionCreate implements TransactionCreate {
  const factory _TransactionCreate({
    @JsonKey(name: 'wallet_id') required final String walletId,
    required final double amount,
    required final TransactionType type,
    @JsonKey(name: 'category_id') final String? categoryId,
    final String payee,
    final String notes,
    final DateTime? date,
  }) = _$TransactionCreateImpl;

  factory _TransactionCreate.fromJson(Map<String, dynamic> json) =
      _$TransactionCreateImpl.fromJson;

  @override
  @JsonKey(name: 'wallet_id')
  String get walletId;
  @override
  double get amount;
  @override
  TransactionType get type;
  @override
  @JsonKey(name: 'category_id')
  String? get categoryId;
  @override
  String get payee;
  @override
  String get notes;
  @override
  DateTime? get date;

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionCreateImplCopyWith<_$TransactionCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransactionUpdate _$TransactionUpdateFromJson(Map<String, dynamic> json) {
  return _TransactionUpdate.fromJson(json);
}

/// @nodoc
mixin _$TransactionUpdate {
  double? get amount => throw _privateConstructorUsedError;
  TransactionType? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_id')
  String? get categoryId => throw _privateConstructorUsedError;
  String? get payee => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(name: 'attachment_url')
  String? get attachmentUrl => throw _privateConstructorUsedError;
  DateTime? get date => throw _privateConstructorUsedError;

  /// Serializes this TransactionUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransactionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionUpdateCopyWith<TransactionUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionUpdateCopyWith<$Res> {
  factory $TransactionUpdateCopyWith(
    TransactionUpdate value,
    $Res Function(TransactionUpdate) then,
  ) = _$TransactionUpdateCopyWithImpl<$Res, TransactionUpdate>;
  @useResult
  $Res call({
    double? amount,
    TransactionType? type,
    @JsonKey(name: 'category_id') String? categoryId,
    String? payee,
    String? notes,
    @JsonKey(name: 'attachment_url') String? attachmentUrl,
    DateTime? date,
  });
}

/// @nodoc
class _$TransactionUpdateCopyWithImpl<$Res, $Val extends TransactionUpdate>
    implements $TransactionUpdateCopyWith<$Res> {
  _$TransactionUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? type = freezed,
    Object? categoryId = freezed,
    Object? payee = freezed,
    Object? notes = freezed,
    Object? attachmentUrl = freezed,
    Object? date = freezed,
  }) {
    return _then(
      _value.copyWith(
            amount: freezed == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double?,
            type: freezed == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as TransactionType?,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            payee: freezed == payee
                ? _value.payee
                : payee // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            attachmentUrl: freezed == attachmentUrl
                ? _value.attachmentUrl
                : attachmentUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            date: freezed == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransactionUpdateImplCopyWith<$Res>
    implements $TransactionUpdateCopyWith<$Res> {
  factory _$$TransactionUpdateImplCopyWith(
    _$TransactionUpdateImpl value,
    $Res Function(_$TransactionUpdateImpl) then,
  ) = __$$TransactionUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double? amount,
    TransactionType? type,
    @JsonKey(name: 'category_id') String? categoryId,
    String? payee,
    String? notes,
    @JsonKey(name: 'attachment_url') String? attachmentUrl,
    DateTime? date,
  });
}

/// @nodoc
class __$$TransactionUpdateImplCopyWithImpl<$Res>
    extends _$TransactionUpdateCopyWithImpl<$Res, _$TransactionUpdateImpl>
    implements _$$TransactionUpdateImplCopyWith<$Res> {
  __$$TransactionUpdateImplCopyWithImpl(
    _$TransactionUpdateImpl _value,
    $Res Function(_$TransactionUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransactionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? type = freezed,
    Object? categoryId = freezed,
    Object? payee = freezed,
    Object? notes = freezed,
    Object? attachmentUrl = freezed,
    Object? date = freezed,
  }) {
    return _then(
      _$TransactionUpdateImpl(
        amount: freezed == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double?,
        type: freezed == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as TransactionType?,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        payee: freezed == payee
            ? _value.payee
            : payee // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        attachmentUrl: freezed == attachmentUrl
            ? _value.attachmentUrl
            : attachmentUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionUpdateImpl implements _TransactionUpdate {
  const _$TransactionUpdateImpl({
    this.amount,
    this.type,
    @JsonKey(name: 'category_id') this.categoryId,
    this.payee,
    this.notes,
    @JsonKey(name: 'attachment_url') this.attachmentUrl,
    this.date,
  });

  factory _$TransactionUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionUpdateImplFromJson(json);

  @override
  final double? amount;
  @override
  final TransactionType? type;
  @override
  @JsonKey(name: 'category_id')
  final String? categoryId;
  @override
  final String? payee;
  @override
  final String? notes;
  @override
  @JsonKey(name: 'attachment_url')
  final String? attachmentUrl;
  @override
  final DateTime? date;

  @override
  String toString() {
    return 'TransactionUpdate(amount: $amount, type: $type, categoryId: $categoryId, payee: $payee, notes: $notes, attachmentUrl: $attachmentUrl, date: $date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionUpdateImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.payee, payee) || other.payee == payee) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.attachmentUrl, attachmentUrl) ||
                other.attachmentUrl == attachmentUrl) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    amount,
    type,
    categoryId,
    payee,
    notes,
    attachmentUrl,
    date,
  );

  /// Create a copy of TransactionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionUpdateImplCopyWith<_$TransactionUpdateImpl> get copyWith =>
      __$$TransactionUpdateImplCopyWithImpl<_$TransactionUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionUpdateImplToJson(this);
  }
}

abstract class _TransactionUpdate implements TransactionUpdate {
  const factory _TransactionUpdate({
    final double? amount,
    final TransactionType? type,
    @JsonKey(name: 'category_id') final String? categoryId,
    final String? payee,
    final String? notes,
    @JsonKey(name: 'attachment_url') final String? attachmentUrl,
    final DateTime? date,
  }) = _$TransactionUpdateImpl;

  factory _TransactionUpdate.fromJson(Map<String, dynamic> json) =
      _$TransactionUpdateImpl.fromJson;

  @override
  double? get amount;
  @override
  TransactionType? get type;
  @override
  @JsonKey(name: 'category_id')
  String? get categoryId;
  @override
  String? get payee;
  @override
  String? get notes;
  @override
  @JsonKey(name: 'attachment_url')
  String? get attachmentUrl;
  @override
  DateTime? get date;

  /// Create a copy of TransactionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionUpdateImplCopyWith<_$TransactionUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FxTransferCreate _$FxTransferCreateFromJson(Map<String, dynamic> json) {
  return _FxTransferCreate.fromJson(json);
}

/// @nodoc
mixin _$FxTransferCreate {
  @JsonKey(name: 'source_wallet_id')
  String get sourceWalletId => throw _privateConstructorUsedError;
  @JsonKey(name: 'dest_wallet_id')
  String get destWalletId => throw _privateConstructorUsedError;
  @JsonKey(name: 'source_amount')
  double get sourceAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'dest_amount')
  double get destAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'fx_rate')
  double get fxRate => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  DateTime? get date => throw _privateConstructorUsedError;

  /// Serializes this FxTransferCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FxTransferCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FxTransferCreateCopyWith<FxTransferCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FxTransferCreateCopyWith<$Res> {
  factory $FxTransferCreateCopyWith(
    FxTransferCreate value,
    $Res Function(FxTransferCreate) then,
  ) = _$FxTransferCreateCopyWithImpl<$Res, FxTransferCreate>;
  @useResult
  $Res call({
    @JsonKey(name: 'source_wallet_id') String sourceWalletId,
    @JsonKey(name: 'dest_wallet_id') String destWalletId,
    @JsonKey(name: 'source_amount') double sourceAmount,
    @JsonKey(name: 'dest_amount') double destAmount,
    @JsonKey(name: 'fx_rate') double fxRate,
    String notes,
    DateTime? date,
  });
}

/// @nodoc
class _$FxTransferCreateCopyWithImpl<$Res, $Val extends FxTransferCreate>
    implements $FxTransferCreateCopyWith<$Res> {
  _$FxTransferCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FxTransferCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sourceWalletId = null,
    Object? destWalletId = null,
    Object? sourceAmount = null,
    Object? destAmount = null,
    Object? fxRate = null,
    Object? notes = null,
    Object? date = freezed,
  }) {
    return _then(
      _value.copyWith(
            sourceWalletId: null == sourceWalletId
                ? _value.sourceWalletId
                : sourceWalletId // ignore: cast_nullable_to_non_nullable
                      as String,
            destWalletId: null == destWalletId
                ? _value.destWalletId
                : destWalletId // ignore: cast_nullable_to_non_nullable
                      as String,
            sourceAmount: null == sourceAmount
                ? _value.sourceAmount
                : sourceAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            destAmount: null == destAmount
                ? _value.destAmount
                : destAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            fxRate: null == fxRate
                ? _value.fxRate
                : fxRate // ignore: cast_nullable_to_non_nullable
                      as double,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            date: freezed == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FxTransferCreateImplCopyWith<$Res>
    implements $FxTransferCreateCopyWith<$Res> {
  factory _$$FxTransferCreateImplCopyWith(
    _$FxTransferCreateImpl value,
    $Res Function(_$FxTransferCreateImpl) then,
  ) = __$$FxTransferCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'source_wallet_id') String sourceWalletId,
    @JsonKey(name: 'dest_wallet_id') String destWalletId,
    @JsonKey(name: 'source_amount') double sourceAmount,
    @JsonKey(name: 'dest_amount') double destAmount,
    @JsonKey(name: 'fx_rate') double fxRate,
    String notes,
    DateTime? date,
  });
}

/// @nodoc
class __$$FxTransferCreateImplCopyWithImpl<$Res>
    extends _$FxTransferCreateCopyWithImpl<$Res, _$FxTransferCreateImpl>
    implements _$$FxTransferCreateImplCopyWith<$Res> {
  __$$FxTransferCreateImplCopyWithImpl(
    _$FxTransferCreateImpl _value,
    $Res Function(_$FxTransferCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FxTransferCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sourceWalletId = null,
    Object? destWalletId = null,
    Object? sourceAmount = null,
    Object? destAmount = null,
    Object? fxRate = null,
    Object? notes = null,
    Object? date = freezed,
  }) {
    return _then(
      _$FxTransferCreateImpl(
        sourceWalletId: null == sourceWalletId
            ? _value.sourceWalletId
            : sourceWalletId // ignore: cast_nullable_to_non_nullable
                  as String,
        destWalletId: null == destWalletId
            ? _value.destWalletId
            : destWalletId // ignore: cast_nullable_to_non_nullable
                  as String,
        sourceAmount: null == sourceAmount
            ? _value.sourceAmount
            : sourceAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        destAmount: null == destAmount
            ? _value.destAmount
            : destAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        fxRate: null == fxRate
            ? _value.fxRate
            : fxRate // ignore: cast_nullable_to_non_nullable
                  as double,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FxTransferCreateImpl implements _FxTransferCreate {
  const _$FxTransferCreateImpl({
    @JsonKey(name: 'source_wallet_id') required this.sourceWalletId,
    @JsonKey(name: 'dest_wallet_id') required this.destWalletId,
    @JsonKey(name: 'source_amount') required this.sourceAmount,
    @JsonKey(name: 'dest_amount') required this.destAmount,
    @JsonKey(name: 'fx_rate') required this.fxRate,
    this.notes = '',
    this.date,
  });

  factory _$FxTransferCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$FxTransferCreateImplFromJson(json);

  @override
  @JsonKey(name: 'source_wallet_id')
  final String sourceWalletId;
  @override
  @JsonKey(name: 'dest_wallet_id')
  final String destWalletId;
  @override
  @JsonKey(name: 'source_amount')
  final double sourceAmount;
  @override
  @JsonKey(name: 'dest_amount')
  final double destAmount;
  @override
  @JsonKey(name: 'fx_rate')
  final double fxRate;
  @override
  @JsonKey()
  final String notes;
  @override
  final DateTime? date;

  @override
  String toString() {
    return 'FxTransferCreate(sourceWalletId: $sourceWalletId, destWalletId: $destWalletId, sourceAmount: $sourceAmount, destAmount: $destAmount, fxRate: $fxRate, notes: $notes, date: $date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FxTransferCreateImpl &&
            (identical(other.sourceWalletId, sourceWalletId) ||
                other.sourceWalletId == sourceWalletId) &&
            (identical(other.destWalletId, destWalletId) ||
                other.destWalletId == destWalletId) &&
            (identical(other.sourceAmount, sourceAmount) ||
                other.sourceAmount == sourceAmount) &&
            (identical(other.destAmount, destAmount) ||
                other.destAmount == destAmount) &&
            (identical(other.fxRate, fxRate) || other.fxRate == fxRate) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    sourceWalletId,
    destWalletId,
    sourceAmount,
    destAmount,
    fxRate,
    notes,
    date,
  );

  /// Create a copy of FxTransferCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FxTransferCreateImplCopyWith<_$FxTransferCreateImpl> get copyWith =>
      __$$FxTransferCreateImplCopyWithImpl<_$FxTransferCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FxTransferCreateImplToJson(this);
  }
}

abstract class _FxTransferCreate implements FxTransferCreate {
  const factory _FxTransferCreate({
    @JsonKey(name: 'source_wallet_id') required final String sourceWalletId,
    @JsonKey(name: 'dest_wallet_id') required final String destWalletId,
    @JsonKey(name: 'source_amount') required final double sourceAmount,
    @JsonKey(name: 'dest_amount') required final double destAmount,
    @JsonKey(name: 'fx_rate') required final double fxRate,
    final String notes,
    final DateTime? date,
  }) = _$FxTransferCreateImpl;

  factory _FxTransferCreate.fromJson(Map<String, dynamic> json) =
      _$FxTransferCreateImpl.fromJson;

  @override
  @JsonKey(name: 'source_wallet_id')
  String get sourceWalletId;
  @override
  @JsonKey(name: 'dest_wallet_id')
  String get destWalletId;
  @override
  @JsonKey(name: 'source_amount')
  double get sourceAmount;
  @override
  @JsonKey(name: 'dest_amount')
  double get destAmount;
  @override
  @JsonKey(name: 'fx_rate')
  double get fxRate;
  @override
  String get notes;
  @override
  DateTime? get date;

  /// Create a copy of FxTransferCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FxTransferCreateImplCopyWith<_$FxTransferCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
