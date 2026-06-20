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

BudgetCreate _$BudgetCreateFromJson(Map<String, dynamic> json) {
  return _BudgetCreate.fromJson(json);
}

/// @nodoc
mixin _$BudgetCreate {
  @JsonKey(name: 'category_id')
  String get categoryId => throw _privateConstructorUsedError;
  BudgetPeriod get period => throw _privateConstructorUsedError;
  double get limit => throw _privateConstructorUsedError;
  @JsonKey(name: 'alert_threshold')
  double get alertThreshold => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get endDate => throw _privateConstructorUsedError;

  /// Serializes this BudgetCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BudgetCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BudgetCreateCopyWith<BudgetCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BudgetCreateCopyWith<$Res> {
  factory $BudgetCreateCopyWith(
    BudgetCreate value,
    $Res Function(BudgetCreate) then,
  ) = _$BudgetCreateCopyWithImpl<$Res, BudgetCreate>;
  @useResult
  $Res call({
    @JsonKey(name: 'category_id') String categoryId,
    BudgetPeriod period,
    double limit,
    @JsonKey(name: 'alert_threshold') double alertThreshold,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  });
}

/// @nodoc
class _$BudgetCreateCopyWithImpl<$Res, $Val extends BudgetCreate>
    implements $BudgetCreateCopyWith<$Res> {
  _$BudgetCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BudgetCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = null,
    Object? period = null,
    Object? limit = null,
    Object? alertThreshold = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _value.copyWith(
            categoryId: null == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String,
            period: null == period
                ? _value.period
                : period // ignore: cast_nullable_to_non_nullable
                      as BudgetPeriod,
            limit: null == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as double,
            alertThreshold: null == alertThreshold
                ? _value.alertThreshold
                : alertThreshold // ignore: cast_nullable_to_non_nullable
                      as double,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BudgetCreateImplCopyWith<$Res>
    implements $BudgetCreateCopyWith<$Res> {
  factory _$$BudgetCreateImplCopyWith(
    _$BudgetCreateImpl value,
    $Res Function(_$BudgetCreateImpl) then,
  ) = __$$BudgetCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'category_id') String categoryId,
    BudgetPeriod period,
    double limit,
    @JsonKey(name: 'alert_threshold') double alertThreshold,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  });
}

/// @nodoc
class __$$BudgetCreateImplCopyWithImpl<$Res>
    extends _$BudgetCreateCopyWithImpl<$Res, _$BudgetCreateImpl>
    implements _$$BudgetCreateImplCopyWith<$Res> {
  __$$BudgetCreateImplCopyWithImpl(
    _$BudgetCreateImpl _value,
    $Res Function(_$BudgetCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BudgetCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = null,
    Object? period = null,
    Object? limit = null,
    Object? alertThreshold = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _$BudgetCreateImpl(
        categoryId: null == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String,
        period: null == period
            ? _value.period
            : period // ignore: cast_nullable_to_non_nullable
                  as BudgetPeriod,
        limit: null == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as double,
        alertThreshold: null == alertThreshold
            ? _value.alertThreshold
            : alertThreshold // ignore: cast_nullable_to_non_nullable
                  as double,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BudgetCreateImpl implements _BudgetCreate {
  const _$BudgetCreateImpl({
    @JsonKey(name: 'category_id') required this.categoryId,
    required this.period,
    required this.limit,
    @JsonKey(name: 'alert_threshold') this.alertThreshold = 0.75,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.endDate,
  });

  factory _$BudgetCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetCreateImplFromJson(json);

  @override
  @JsonKey(name: 'category_id')
  final String categoryId;
  @override
  final BudgetPeriod period;
  @override
  final double limit;
  @override
  @JsonKey(name: 'alert_threshold')
  final double alertThreshold;
  @override
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? startDate;
  @override
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? endDate;

  @override
  String toString() {
    return 'BudgetCreate(categoryId: $categoryId, period: $period, limit: $limit, alertThreshold: $alertThreshold, startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetCreateImpl &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.period, period) || other.period == period) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.alertThreshold, alertThreshold) ||
                other.alertThreshold == alertThreshold) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    categoryId,
    period,
    limit,
    alertThreshold,
    startDate,
    endDate,
  );

  /// Create a copy of BudgetCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BudgetCreateImplCopyWith<_$BudgetCreateImpl> get copyWith =>
      __$$BudgetCreateImplCopyWithImpl<_$BudgetCreateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BudgetCreateImplToJson(this);
  }
}

abstract class _BudgetCreate implements BudgetCreate {
  const factory _BudgetCreate({
    @JsonKey(name: 'category_id') required final String categoryId,
    required final BudgetPeriod period,
    required final double limit,
    @JsonKey(name: 'alert_threshold') final double alertThreshold,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? endDate,
  }) = _$BudgetCreateImpl;

  factory _BudgetCreate.fromJson(Map<String, dynamic> json) =
      _$BudgetCreateImpl.fromJson;

  @override
  @JsonKey(name: 'category_id')
  String get categoryId;
  @override
  BudgetPeriod get period;
  @override
  double get limit;
  @override
  @JsonKey(name: 'alert_threshold')
  double get alertThreshold;
  @override
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get startDate;
  @override
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get endDate;

  /// Create a copy of BudgetCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BudgetCreateImplCopyWith<_$BudgetCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BudgetUpdate _$BudgetUpdateFromJson(Map<String, dynamic> json) {
  return _BudgetUpdate.fromJson(json);
}

/// @nodoc
mixin _$BudgetUpdate {
  BudgetPeriod? get period => throw _privateConstructorUsedError;
  double? get limit => throw _privateConstructorUsedError;
  @JsonKey(name: 'alert_threshold')
  double? get alertThreshold => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get endDate => throw _privateConstructorUsedError;

  /// Serializes this BudgetUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BudgetUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BudgetUpdateCopyWith<BudgetUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BudgetUpdateCopyWith<$Res> {
  factory $BudgetUpdateCopyWith(
    BudgetUpdate value,
    $Res Function(BudgetUpdate) then,
  ) = _$BudgetUpdateCopyWithImpl<$Res, BudgetUpdate>;
  @useResult
  $Res call({
    BudgetPeriod? period,
    double? limit,
    @JsonKey(name: 'alert_threshold') double? alertThreshold,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  });
}

/// @nodoc
class _$BudgetUpdateCopyWithImpl<$Res, $Val extends BudgetUpdate>
    implements $BudgetUpdateCopyWith<$Res> {
  _$BudgetUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BudgetUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? period = freezed,
    Object? limit = freezed,
    Object? alertThreshold = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _value.copyWith(
            period: freezed == period
                ? _value.period
                : period // ignore: cast_nullable_to_non_nullable
                      as BudgetPeriod?,
            limit: freezed == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as double?,
            alertThreshold: freezed == alertThreshold
                ? _value.alertThreshold
                : alertThreshold // ignore: cast_nullable_to_non_nullable
                      as double?,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BudgetUpdateImplCopyWith<$Res>
    implements $BudgetUpdateCopyWith<$Res> {
  factory _$$BudgetUpdateImplCopyWith(
    _$BudgetUpdateImpl value,
    $Res Function(_$BudgetUpdateImpl) then,
  ) = __$$BudgetUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    BudgetPeriod? period,
    double? limit,
    @JsonKey(name: 'alert_threshold') double? alertThreshold,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  });
}

/// @nodoc
class __$$BudgetUpdateImplCopyWithImpl<$Res>
    extends _$BudgetUpdateCopyWithImpl<$Res, _$BudgetUpdateImpl>
    implements _$$BudgetUpdateImplCopyWith<$Res> {
  __$$BudgetUpdateImplCopyWithImpl(
    _$BudgetUpdateImpl _value,
    $Res Function(_$BudgetUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BudgetUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? period = freezed,
    Object? limit = freezed,
    Object? alertThreshold = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _$BudgetUpdateImpl(
        period: freezed == period
            ? _value.period
            : period // ignore: cast_nullable_to_non_nullable
                  as BudgetPeriod?,
        limit: freezed == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as double?,
        alertThreshold: freezed == alertThreshold
            ? _value.alertThreshold
            : alertThreshold // ignore: cast_nullable_to_non_nullable
                  as double?,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BudgetUpdateImpl implements _BudgetUpdate {
  const _$BudgetUpdateImpl({
    this.period,
    this.limit,
    @JsonKey(name: 'alert_threshold') this.alertThreshold,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.endDate,
  });

  factory _$BudgetUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetUpdateImplFromJson(json);

  @override
  final BudgetPeriod? period;
  @override
  final double? limit;
  @override
  @JsonKey(name: 'alert_threshold')
  final double? alertThreshold;
  @override
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? startDate;
  @override
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? endDate;

  @override
  String toString() {
    return 'BudgetUpdate(period: $period, limit: $limit, alertThreshold: $alertThreshold, startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetUpdateImpl &&
            (identical(other.period, period) || other.period == period) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.alertThreshold, alertThreshold) ||
                other.alertThreshold == alertThreshold) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    period,
    limit,
    alertThreshold,
    startDate,
    endDate,
  );

  /// Create a copy of BudgetUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BudgetUpdateImplCopyWith<_$BudgetUpdateImpl> get copyWith =>
      __$$BudgetUpdateImplCopyWithImpl<_$BudgetUpdateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BudgetUpdateImplToJson(this);
  }
}

abstract class _BudgetUpdate implements BudgetUpdate {
  const factory _BudgetUpdate({
    final BudgetPeriod? period,
    final double? limit,
    @JsonKey(name: 'alert_threshold') final double? alertThreshold,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? endDate,
  }) = _$BudgetUpdateImpl;

  factory _BudgetUpdate.fromJson(Map<String, dynamic> json) =
      _$BudgetUpdateImpl.fromJson;

  @override
  BudgetPeriod? get period;
  @override
  double? get limit;
  @override
  @JsonKey(name: 'alert_threshold')
  double? get alertThreshold;
  @override
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get startDate;
  @override
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get endDate;

  /// Create a copy of BudgetUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BudgetUpdateImplCopyWith<_$BudgetUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BudgetOut _$BudgetOutFromJson(Map<String, dynamic> json) {
  return _BudgetOut.fromJson(json);
}

/// @nodoc
mixin _$BudgetOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_id')
  String get categoryId => throw _privateConstructorUsedError;
  BudgetPeriod get period => throw _privateConstructorUsedError;
  double get limit => throw _privateConstructorUsedError;
  @JsonKey(name: 'current_amount')
  double get currentAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'alert_threshold')
  double get alertThreshold => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get endDate => throw _privateConstructorUsedError;

  /// Serializes this BudgetOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BudgetOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BudgetOutCopyWith<BudgetOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BudgetOutCopyWith<$Res> {
  factory $BudgetOutCopyWith(BudgetOut value, $Res Function(BudgetOut) then) =
      _$BudgetOutCopyWithImpl<$Res, BudgetOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'category_id') String categoryId,
    BudgetPeriod period,
    double limit,
    @JsonKey(name: 'current_amount') double currentAmount,
    @JsonKey(name: 'alert_threshold') double alertThreshold,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  });
}

/// @nodoc
class _$BudgetOutCopyWithImpl<$Res, $Val extends BudgetOut>
    implements $BudgetOutCopyWith<$Res> {
  _$BudgetOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BudgetOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? categoryId = null,
    Object? period = null,
    Object? limit = null,
    Object? currentAmount = null,
    Object? alertThreshold = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryId: null == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String,
            period: null == period
                ? _value.period
                : period // ignore: cast_nullable_to_non_nullable
                      as BudgetPeriod,
            limit: null == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as double,
            currentAmount: null == currentAmount
                ? _value.currentAmount
                : currentAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            alertThreshold: null == alertThreshold
                ? _value.alertThreshold
                : alertThreshold // ignore: cast_nullable_to_non_nullable
                      as double,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BudgetOutImplCopyWith<$Res>
    implements $BudgetOutCopyWith<$Res> {
  factory _$$BudgetOutImplCopyWith(
    _$BudgetOutImpl value,
    $Res Function(_$BudgetOutImpl) then,
  ) = __$$BudgetOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'category_id') String categoryId,
    BudgetPeriod period,
    double limit,
    @JsonKey(name: 'current_amount') double currentAmount,
    @JsonKey(name: 'alert_threshold') double alertThreshold,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  });
}

/// @nodoc
class __$$BudgetOutImplCopyWithImpl<$Res>
    extends _$BudgetOutCopyWithImpl<$Res, _$BudgetOutImpl>
    implements _$$BudgetOutImplCopyWith<$Res> {
  __$$BudgetOutImplCopyWithImpl(
    _$BudgetOutImpl _value,
    $Res Function(_$BudgetOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BudgetOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? categoryId = null,
    Object? period = null,
    Object? limit = null,
    Object? currentAmount = null,
    Object? alertThreshold = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _$BudgetOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryId: null == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String,
        period: null == period
            ? _value.period
            : period // ignore: cast_nullable_to_non_nullable
                  as BudgetPeriod,
        limit: null == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as double,
        currentAmount: null == currentAmount
            ? _value.currentAmount
            : currentAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        alertThreshold: null == alertThreshold
            ? _value.alertThreshold
            : alertThreshold // ignore: cast_nullable_to_non_nullable
                  as double,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BudgetOutImpl implements _BudgetOut {
  const _$BudgetOutImpl({
    required this.id,
    @JsonKey(name: 'category_id') required this.categoryId,
    required this.period,
    required this.limit,
    @JsonKey(name: 'current_amount') this.currentAmount = 0.0,
    @JsonKey(name: 'alert_threshold') this.alertThreshold = 0.75,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.endDate,
  });

  factory _$BudgetOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'category_id')
  final String categoryId;
  @override
  final BudgetPeriod period;
  @override
  final double limit;
  @override
  @JsonKey(name: 'current_amount')
  final double currentAmount;
  @override
  @JsonKey(name: 'alert_threshold')
  final double alertThreshold;
  @override
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? startDate;
  @override
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? endDate;

  @override
  String toString() {
    return 'BudgetOut(id: $id, categoryId: $categoryId, period: $period, limit: $limit, currentAmount: $currentAmount, alertThreshold: $alertThreshold, startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.period, period) || other.period == period) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.currentAmount, currentAmount) ||
                other.currentAmount == currentAmount) &&
            (identical(other.alertThreshold, alertThreshold) ||
                other.alertThreshold == alertThreshold) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    categoryId,
    period,
    limit,
    currentAmount,
    alertThreshold,
    startDate,
    endDate,
  );

  /// Create a copy of BudgetOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BudgetOutImplCopyWith<_$BudgetOutImpl> get copyWith =>
      __$$BudgetOutImplCopyWithImpl<_$BudgetOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BudgetOutImplToJson(this);
  }
}

abstract class _BudgetOut implements BudgetOut {
  const factory _BudgetOut({
    required final String id,
    @JsonKey(name: 'category_id') required final String categoryId,
    required final BudgetPeriod period,
    required final double limit,
    @JsonKey(name: 'current_amount') final double currentAmount,
    @JsonKey(name: 'alert_threshold') final double alertThreshold,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? endDate,
  }) = _$BudgetOutImpl;

  factory _BudgetOut.fromJson(Map<String, dynamic> json) =
      _$BudgetOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'category_id')
  String get categoryId;
  @override
  BudgetPeriod get period;
  @override
  double get limit;
  @override
  @JsonKey(name: 'current_amount')
  double get currentAmount;
  @override
  @JsonKey(name: 'alert_threshold')
  double get alertThreshold;
  @override
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get startDate;
  @override
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get endDate;

  /// Create a copy of BudgetOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BudgetOutImplCopyWith<_$BudgetOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RecurringRuleCreate _$RecurringRuleCreateFromJson(Map<String, dynamic> json) {
  return _RecurringRuleCreate.fromJson(json);
}

/// @nodoc
mixin _$RecurringRuleCreate {
  @JsonKey(name: 'wallet_id')
  String get walletId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  TransactionType get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_id')
  String? get categoryId => throw _privateConstructorUsedError;
  RecurringSchedule get schedule => throw _privateConstructorUsedError;
  String get payee => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;

  /// Serializes this RecurringRuleCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RecurringRuleCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecurringRuleCreateCopyWith<RecurringRuleCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecurringRuleCreateCopyWith<$Res> {
  factory $RecurringRuleCreateCopyWith(
    RecurringRuleCreate value,
    $Res Function(RecurringRuleCreate) then,
  ) = _$RecurringRuleCreateCopyWithImpl<$Res, RecurringRuleCreate>;
  @useResult
  $Res call({
    @JsonKey(name: 'wallet_id') String walletId,
    double amount,
    TransactionType type,
    @JsonKey(name: 'category_id') String? categoryId,
    RecurringSchedule schedule,
    String payee,
    String notes,
  });
}

/// @nodoc
class _$RecurringRuleCreateCopyWithImpl<$Res, $Val extends RecurringRuleCreate>
    implements $RecurringRuleCreateCopyWith<$Res> {
  _$RecurringRuleCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecurringRuleCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? walletId = null,
    Object? amount = null,
    Object? type = null,
    Object? categoryId = freezed,
    Object? schedule = null,
    Object? payee = null,
    Object? notes = null,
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
            schedule: null == schedule
                ? _value.schedule
                : schedule // ignore: cast_nullable_to_non_nullable
                      as RecurringSchedule,
            payee: null == payee
                ? _value.payee
                : payee // ignore: cast_nullable_to_non_nullable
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
abstract class _$$RecurringRuleCreateImplCopyWith<$Res>
    implements $RecurringRuleCreateCopyWith<$Res> {
  factory _$$RecurringRuleCreateImplCopyWith(
    _$RecurringRuleCreateImpl value,
    $Res Function(_$RecurringRuleCreateImpl) then,
  ) = __$$RecurringRuleCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'wallet_id') String walletId,
    double amount,
    TransactionType type,
    @JsonKey(name: 'category_id') String? categoryId,
    RecurringSchedule schedule,
    String payee,
    String notes,
  });
}

/// @nodoc
class __$$RecurringRuleCreateImplCopyWithImpl<$Res>
    extends _$RecurringRuleCreateCopyWithImpl<$Res, _$RecurringRuleCreateImpl>
    implements _$$RecurringRuleCreateImplCopyWith<$Res> {
  __$$RecurringRuleCreateImplCopyWithImpl(
    _$RecurringRuleCreateImpl _value,
    $Res Function(_$RecurringRuleCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecurringRuleCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? walletId = null,
    Object? amount = null,
    Object? type = null,
    Object? categoryId = freezed,
    Object? schedule = null,
    Object? payee = null,
    Object? notes = null,
  }) {
    return _then(
      _$RecurringRuleCreateImpl(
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
        schedule: null == schedule
            ? _value.schedule
            : schedule // ignore: cast_nullable_to_non_nullable
                  as RecurringSchedule,
        payee: null == payee
            ? _value.payee
            : payee // ignore: cast_nullable_to_non_nullable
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
class _$RecurringRuleCreateImpl implements _RecurringRuleCreate {
  const _$RecurringRuleCreateImpl({
    @JsonKey(name: 'wallet_id') required this.walletId,
    required this.amount,
    required this.type,
    @JsonKey(name: 'category_id') this.categoryId,
    required this.schedule,
    this.payee = '',
    this.notes = '',
  });

  factory _$RecurringRuleCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecurringRuleCreateImplFromJson(json);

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
  final RecurringSchedule schedule;
  @override
  @JsonKey()
  final String payee;
  @override
  @JsonKey()
  final String notes;

  @override
  String toString() {
    return 'RecurringRuleCreate(walletId: $walletId, amount: $amount, type: $type, categoryId: $categoryId, schedule: $schedule, payee: $payee, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecurringRuleCreateImpl &&
            (identical(other.walletId, walletId) ||
                other.walletId == walletId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.schedule, schedule) ||
                other.schedule == schedule) &&
            (identical(other.payee, payee) || other.payee == payee) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    walletId,
    amount,
    type,
    categoryId,
    schedule,
    payee,
    notes,
  );

  /// Create a copy of RecurringRuleCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecurringRuleCreateImplCopyWith<_$RecurringRuleCreateImpl> get copyWith =>
      __$$RecurringRuleCreateImplCopyWithImpl<_$RecurringRuleCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RecurringRuleCreateImplToJson(this);
  }
}

abstract class _RecurringRuleCreate implements RecurringRuleCreate {
  const factory _RecurringRuleCreate({
    @JsonKey(name: 'wallet_id') required final String walletId,
    required final double amount,
    required final TransactionType type,
    @JsonKey(name: 'category_id') final String? categoryId,
    required final RecurringSchedule schedule,
    final String payee,
    final String notes,
  }) = _$RecurringRuleCreateImpl;

  factory _RecurringRuleCreate.fromJson(Map<String, dynamic> json) =
      _$RecurringRuleCreateImpl.fromJson;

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
  RecurringSchedule get schedule;
  @override
  String get payee;
  @override
  String get notes;

  /// Create a copy of RecurringRuleCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecurringRuleCreateImplCopyWith<_$RecurringRuleCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RecurringRuleUpdate _$RecurringRuleUpdateFromJson(Map<String, dynamic> json) {
  return _RecurringRuleUpdate.fromJson(json);
}

/// @nodoc
mixin _$RecurringRuleUpdate {
  double? get amount => throw _privateConstructorUsedError;
  TransactionType? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_id')
  String? get categoryId => throw _privateConstructorUsedError;
  RecurringSchedule? get schedule => throw _privateConstructorUsedError;
  String? get payee => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this RecurringRuleUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RecurringRuleUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecurringRuleUpdateCopyWith<RecurringRuleUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecurringRuleUpdateCopyWith<$Res> {
  factory $RecurringRuleUpdateCopyWith(
    RecurringRuleUpdate value,
    $Res Function(RecurringRuleUpdate) then,
  ) = _$RecurringRuleUpdateCopyWithImpl<$Res, RecurringRuleUpdate>;
  @useResult
  $Res call({
    double? amount,
    TransactionType? type,
    @JsonKey(name: 'category_id') String? categoryId,
    RecurringSchedule? schedule,
    String? payee,
    String? notes,
  });
}

/// @nodoc
class _$RecurringRuleUpdateCopyWithImpl<$Res, $Val extends RecurringRuleUpdate>
    implements $RecurringRuleUpdateCopyWith<$Res> {
  _$RecurringRuleUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecurringRuleUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? type = freezed,
    Object? categoryId = freezed,
    Object? schedule = freezed,
    Object? payee = freezed,
    Object? notes = freezed,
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
            schedule: freezed == schedule
                ? _value.schedule
                : schedule // ignore: cast_nullable_to_non_nullable
                      as RecurringSchedule?,
            payee: freezed == payee
                ? _value.payee
                : payee // ignore: cast_nullable_to_non_nullable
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
abstract class _$$RecurringRuleUpdateImplCopyWith<$Res>
    implements $RecurringRuleUpdateCopyWith<$Res> {
  factory _$$RecurringRuleUpdateImplCopyWith(
    _$RecurringRuleUpdateImpl value,
    $Res Function(_$RecurringRuleUpdateImpl) then,
  ) = __$$RecurringRuleUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double? amount,
    TransactionType? type,
    @JsonKey(name: 'category_id') String? categoryId,
    RecurringSchedule? schedule,
    String? payee,
    String? notes,
  });
}

/// @nodoc
class __$$RecurringRuleUpdateImplCopyWithImpl<$Res>
    extends _$RecurringRuleUpdateCopyWithImpl<$Res, _$RecurringRuleUpdateImpl>
    implements _$$RecurringRuleUpdateImplCopyWith<$Res> {
  __$$RecurringRuleUpdateImplCopyWithImpl(
    _$RecurringRuleUpdateImpl _value,
    $Res Function(_$RecurringRuleUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecurringRuleUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? type = freezed,
    Object? categoryId = freezed,
    Object? schedule = freezed,
    Object? payee = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$RecurringRuleUpdateImpl(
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
        schedule: freezed == schedule
            ? _value.schedule
            : schedule // ignore: cast_nullable_to_non_nullable
                  as RecurringSchedule?,
        payee: freezed == payee
            ? _value.payee
            : payee // ignore: cast_nullable_to_non_nullable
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
class _$RecurringRuleUpdateImpl implements _RecurringRuleUpdate {
  const _$RecurringRuleUpdateImpl({
    this.amount,
    this.type,
    @JsonKey(name: 'category_id') this.categoryId,
    this.schedule,
    this.payee,
    this.notes,
  });

  factory _$RecurringRuleUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecurringRuleUpdateImplFromJson(json);

  @override
  final double? amount;
  @override
  final TransactionType? type;
  @override
  @JsonKey(name: 'category_id')
  final String? categoryId;
  @override
  final RecurringSchedule? schedule;
  @override
  final String? payee;
  @override
  final String? notes;

  @override
  String toString() {
    return 'RecurringRuleUpdate(amount: $amount, type: $type, categoryId: $categoryId, schedule: $schedule, payee: $payee, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecurringRuleUpdateImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.schedule, schedule) ||
                other.schedule == schedule) &&
            (identical(other.payee, payee) || other.payee == payee) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    amount,
    type,
    categoryId,
    schedule,
    payee,
    notes,
  );

  /// Create a copy of RecurringRuleUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecurringRuleUpdateImplCopyWith<_$RecurringRuleUpdateImpl> get copyWith =>
      __$$RecurringRuleUpdateImplCopyWithImpl<_$RecurringRuleUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RecurringRuleUpdateImplToJson(this);
  }
}

abstract class _RecurringRuleUpdate implements RecurringRuleUpdate {
  const factory _RecurringRuleUpdate({
    final double? amount,
    final TransactionType? type,
    @JsonKey(name: 'category_id') final String? categoryId,
    final RecurringSchedule? schedule,
    final String? payee,
    final String? notes,
  }) = _$RecurringRuleUpdateImpl;

  factory _RecurringRuleUpdate.fromJson(Map<String, dynamic> json) =
      _$RecurringRuleUpdateImpl.fromJson;

  @override
  double? get amount;
  @override
  TransactionType? get type;
  @override
  @JsonKey(name: 'category_id')
  String? get categoryId;
  @override
  RecurringSchedule? get schedule;
  @override
  String? get payee;
  @override
  String? get notes;

  /// Create a copy of RecurringRuleUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecurringRuleUpdateImplCopyWith<_$RecurringRuleUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RecurringRuleOut _$RecurringRuleOutFromJson(Map<String, dynamic> json) {
  return _RecurringRuleOut.fromJson(json);
}

/// @nodoc
mixin _$RecurringRuleOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'wallet_id')
  String get walletId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  TransactionType get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_id')
  String? get categoryId => throw _privateConstructorUsedError;
  RecurringSchedule get schedule => throw _privateConstructorUsedError;
  String get payee => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'next_run_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get nextRunDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_paused')
  bool get isPaused => throw _privateConstructorUsedError;

  /// Serializes this RecurringRuleOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RecurringRuleOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecurringRuleOutCopyWith<RecurringRuleOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecurringRuleOutCopyWith<$Res> {
  factory $RecurringRuleOutCopyWith(
    RecurringRuleOut value,
    $Res Function(RecurringRuleOut) then,
  ) = _$RecurringRuleOutCopyWithImpl<$Res, RecurringRuleOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'wallet_id') String walletId,
    double amount,
    TransactionType type,
    @JsonKey(name: 'category_id') String? categoryId,
    RecurringSchedule schedule,
    String payee,
    String notes,
    @JsonKey(
      name: 'next_run_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? nextRunDate,
    @JsonKey(name: 'is_paused') bool isPaused,
  });
}

/// @nodoc
class _$RecurringRuleOutCopyWithImpl<$Res, $Val extends RecurringRuleOut>
    implements $RecurringRuleOutCopyWith<$Res> {
  _$RecurringRuleOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecurringRuleOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? walletId = null,
    Object? amount = null,
    Object? type = null,
    Object? categoryId = freezed,
    Object? schedule = null,
    Object? payee = null,
    Object? notes = null,
    Object? nextRunDate = freezed,
    Object? isPaused = null,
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
            schedule: null == schedule
                ? _value.schedule
                : schedule // ignore: cast_nullable_to_non_nullable
                      as RecurringSchedule,
            payee: null == payee
                ? _value.payee
                : payee // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            nextRunDate: freezed == nextRunDate
                ? _value.nextRunDate
                : nextRunDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            isPaused: null == isPaused
                ? _value.isPaused
                : isPaused // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RecurringRuleOutImplCopyWith<$Res>
    implements $RecurringRuleOutCopyWith<$Res> {
  factory _$$RecurringRuleOutImplCopyWith(
    _$RecurringRuleOutImpl value,
    $Res Function(_$RecurringRuleOutImpl) then,
  ) = __$$RecurringRuleOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'wallet_id') String walletId,
    double amount,
    TransactionType type,
    @JsonKey(name: 'category_id') String? categoryId,
    RecurringSchedule schedule,
    String payee,
    String notes,
    @JsonKey(
      name: 'next_run_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? nextRunDate,
    @JsonKey(name: 'is_paused') bool isPaused,
  });
}

/// @nodoc
class __$$RecurringRuleOutImplCopyWithImpl<$Res>
    extends _$RecurringRuleOutCopyWithImpl<$Res, _$RecurringRuleOutImpl>
    implements _$$RecurringRuleOutImplCopyWith<$Res> {
  __$$RecurringRuleOutImplCopyWithImpl(
    _$RecurringRuleOutImpl _value,
    $Res Function(_$RecurringRuleOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecurringRuleOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? walletId = null,
    Object? amount = null,
    Object? type = null,
    Object? categoryId = freezed,
    Object? schedule = null,
    Object? payee = null,
    Object? notes = null,
    Object? nextRunDate = freezed,
    Object? isPaused = null,
  }) {
    return _then(
      _$RecurringRuleOutImpl(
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
        schedule: null == schedule
            ? _value.schedule
            : schedule // ignore: cast_nullable_to_non_nullable
                  as RecurringSchedule,
        payee: null == payee
            ? _value.payee
            : payee // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        nextRunDate: freezed == nextRunDate
            ? _value.nextRunDate
            : nextRunDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        isPaused: null == isPaused
            ? _value.isPaused
            : isPaused // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RecurringRuleOutImpl implements _RecurringRuleOut {
  const _$RecurringRuleOutImpl({
    required this.id,
    @JsonKey(name: 'wallet_id') required this.walletId,
    required this.amount,
    required this.type,
    @JsonKey(name: 'category_id') this.categoryId,
    required this.schedule,
    this.payee = '',
    this.notes = '',
    @JsonKey(
      name: 'next_run_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.nextRunDate,
    @JsonKey(name: 'is_paused') this.isPaused = false,
  });

  factory _$RecurringRuleOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecurringRuleOutImplFromJson(json);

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
  final RecurringSchedule schedule;
  @override
  @JsonKey()
  final String payee;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey(
    name: 'next_run_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? nextRunDate;
  @override
  @JsonKey(name: 'is_paused')
  final bool isPaused;

  @override
  String toString() {
    return 'RecurringRuleOut(id: $id, walletId: $walletId, amount: $amount, type: $type, categoryId: $categoryId, schedule: $schedule, payee: $payee, notes: $notes, nextRunDate: $nextRunDate, isPaused: $isPaused)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecurringRuleOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.walletId, walletId) ||
                other.walletId == walletId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.schedule, schedule) ||
                other.schedule == schedule) &&
            (identical(other.payee, payee) || other.payee == payee) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.nextRunDate, nextRunDate) ||
                other.nextRunDate == nextRunDate) &&
            (identical(other.isPaused, isPaused) ||
                other.isPaused == isPaused));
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
    schedule,
    payee,
    notes,
    nextRunDate,
    isPaused,
  );

  /// Create a copy of RecurringRuleOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecurringRuleOutImplCopyWith<_$RecurringRuleOutImpl> get copyWith =>
      __$$RecurringRuleOutImplCopyWithImpl<_$RecurringRuleOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RecurringRuleOutImplToJson(this);
  }
}

abstract class _RecurringRuleOut implements RecurringRuleOut {
  const factory _RecurringRuleOut({
    required final String id,
    @JsonKey(name: 'wallet_id') required final String walletId,
    required final double amount,
    required final TransactionType type,
    @JsonKey(name: 'category_id') final String? categoryId,
    required final RecurringSchedule schedule,
    final String payee,
    final String notes,
    @JsonKey(
      name: 'next_run_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? nextRunDate,
    @JsonKey(name: 'is_paused') final bool isPaused,
  }) = _$RecurringRuleOutImpl;

  factory _RecurringRuleOut.fromJson(Map<String, dynamic> json) =
      _$RecurringRuleOutImpl.fromJson;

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
  RecurringSchedule get schedule;
  @override
  String get payee;
  @override
  String get notes;
  @override
  @JsonKey(
    name: 'next_run_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get nextRunDate;
  @override
  @JsonKey(name: 'is_paused')
  bool get isPaused;

  /// Create a copy of RecurringRuleOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecurringRuleOutImplCopyWith<_$RecurringRuleOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DebtCreate _$DebtCreateFromJson(Map<String, dynamic> json) {
  return _DebtCreate.fromJson(json);
}

/// @nodoc
mixin _$DebtCreate {
  String get counterparty => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  DebtDirection get direction => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'due_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get dueDate => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;

  /// Serializes this DebtCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DebtCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DebtCreateCopyWith<DebtCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DebtCreateCopyWith<$Res> {
  factory $DebtCreateCopyWith(
    DebtCreate value,
    $Res Function(DebtCreate) then,
  ) = _$DebtCreateCopyWithImpl<$Res, DebtCreate>;
  @useResult
  $Res call({
    String counterparty,
    double amount,
    String currency,
    DebtDirection direction,
    @JsonKey(
      name: 'due_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? dueDate,
    String notes,
  });
}

/// @nodoc
class _$DebtCreateCopyWithImpl<$Res, $Val extends DebtCreate>
    implements $DebtCreateCopyWith<$Res> {
  _$DebtCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DebtCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? counterparty = null,
    Object? amount = null,
    Object? currency = null,
    Object? direction = null,
    Object? dueDate = freezed,
    Object? notes = null,
  }) {
    return _then(
      _value.copyWith(
            counterparty: null == counterparty
                ? _value.counterparty
                : counterparty // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            direction: null == direction
                ? _value.direction
                : direction // ignore: cast_nullable_to_non_nullable
                      as DebtDirection,
            dueDate: freezed == dueDate
                ? _value.dueDate
                : dueDate // ignore: cast_nullable_to_non_nullable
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
abstract class _$$DebtCreateImplCopyWith<$Res>
    implements $DebtCreateCopyWith<$Res> {
  factory _$$DebtCreateImplCopyWith(
    _$DebtCreateImpl value,
    $Res Function(_$DebtCreateImpl) then,
  ) = __$$DebtCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String counterparty,
    double amount,
    String currency,
    DebtDirection direction,
    @JsonKey(
      name: 'due_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? dueDate,
    String notes,
  });
}

/// @nodoc
class __$$DebtCreateImplCopyWithImpl<$Res>
    extends _$DebtCreateCopyWithImpl<$Res, _$DebtCreateImpl>
    implements _$$DebtCreateImplCopyWith<$Res> {
  __$$DebtCreateImplCopyWithImpl(
    _$DebtCreateImpl _value,
    $Res Function(_$DebtCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DebtCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? counterparty = null,
    Object? amount = null,
    Object? currency = null,
    Object? direction = null,
    Object? dueDate = freezed,
    Object? notes = null,
  }) {
    return _then(
      _$DebtCreateImpl(
        counterparty: null == counterparty
            ? _value.counterparty
            : counterparty // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        direction: null == direction
            ? _value.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as DebtDirection,
        dueDate: freezed == dueDate
            ? _value.dueDate
            : dueDate // ignore: cast_nullable_to_non_nullable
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
@JsonSerializable()
class _$DebtCreateImpl implements _DebtCreate {
  const _$DebtCreateImpl({
    required this.counterparty,
    required this.amount,
    required this.currency,
    required this.direction,
    @JsonKey(
      name: 'due_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.dueDate,
    this.notes = '',
  });

  factory _$DebtCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$DebtCreateImplFromJson(json);

  @override
  final String counterparty;
  @override
  final double amount;
  @override
  final String currency;
  @override
  final DebtDirection direction;
  @override
  @JsonKey(
    name: 'due_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? dueDate;
  @override
  @JsonKey()
  final String notes;

  @override
  String toString() {
    return 'DebtCreate(counterparty: $counterparty, amount: $amount, currency: $currency, direction: $direction, dueDate: $dueDate, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DebtCreateImpl &&
            (identical(other.counterparty, counterparty) ||
                other.counterparty == counterparty) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    counterparty,
    amount,
    currency,
    direction,
    dueDate,
    notes,
  );

  /// Create a copy of DebtCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DebtCreateImplCopyWith<_$DebtCreateImpl> get copyWith =>
      __$$DebtCreateImplCopyWithImpl<_$DebtCreateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DebtCreateImplToJson(this);
  }
}

abstract class _DebtCreate implements DebtCreate {
  const factory _DebtCreate({
    required final String counterparty,
    required final double amount,
    required final String currency,
    required final DebtDirection direction,
    @JsonKey(
      name: 'due_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? dueDate,
    final String notes,
  }) = _$DebtCreateImpl;

  factory _DebtCreate.fromJson(Map<String, dynamic> json) =
      _$DebtCreateImpl.fromJson;

  @override
  String get counterparty;
  @override
  double get amount;
  @override
  String get currency;
  @override
  DebtDirection get direction;
  @override
  @JsonKey(
    name: 'due_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get dueDate;
  @override
  String get notes;

  /// Create a copy of DebtCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DebtCreateImplCopyWith<_$DebtCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DebtUpdate _$DebtUpdateFromJson(Map<String, dynamic> json) {
  return _DebtUpdate.fromJson(json);
}

/// @nodoc
mixin _$DebtUpdate {
  String? get counterparty => throw _privateConstructorUsedError;
  double? get amount => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;
  DebtDirection? get direction => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'due_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get dueDate => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this DebtUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DebtUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DebtUpdateCopyWith<DebtUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DebtUpdateCopyWith<$Res> {
  factory $DebtUpdateCopyWith(
    DebtUpdate value,
    $Res Function(DebtUpdate) then,
  ) = _$DebtUpdateCopyWithImpl<$Res, DebtUpdate>;
  @useResult
  $Res call({
    String? counterparty,
    double? amount,
    String? currency,
    DebtDirection? direction,
    @JsonKey(
      name: 'due_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? dueDate,
    String? notes,
  });
}

/// @nodoc
class _$DebtUpdateCopyWithImpl<$Res, $Val extends DebtUpdate>
    implements $DebtUpdateCopyWith<$Res> {
  _$DebtUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DebtUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? counterparty = freezed,
    Object? amount = freezed,
    Object? currency = freezed,
    Object? direction = freezed,
    Object? dueDate = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            counterparty: freezed == counterparty
                ? _value.counterparty
                : counterparty // ignore: cast_nullable_to_non_nullable
                      as String?,
            amount: freezed == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double?,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
            direction: freezed == direction
                ? _value.direction
                : direction // ignore: cast_nullable_to_non_nullable
                      as DebtDirection?,
            dueDate: freezed == dueDate
                ? _value.dueDate
                : dueDate // ignore: cast_nullable_to_non_nullable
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
abstract class _$$DebtUpdateImplCopyWith<$Res>
    implements $DebtUpdateCopyWith<$Res> {
  factory _$$DebtUpdateImplCopyWith(
    _$DebtUpdateImpl value,
    $Res Function(_$DebtUpdateImpl) then,
  ) = __$$DebtUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? counterparty,
    double? amount,
    String? currency,
    DebtDirection? direction,
    @JsonKey(
      name: 'due_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? dueDate,
    String? notes,
  });
}

/// @nodoc
class __$$DebtUpdateImplCopyWithImpl<$Res>
    extends _$DebtUpdateCopyWithImpl<$Res, _$DebtUpdateImpl>
    implements _$$DebtUpdateImplCopyWith<$Res> {
  __$$DebtUpdateImplCopyWithImpl(
    _$DebtUpdateImpl _value,
    $Res Function(_$DebtUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DebtUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? counterparty = freezed,
    Object? amount = freezed,
    Object? currency = freezed,
    Object? direction = freezed,
    Object? dueDate = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$DebtUpdateImpl(
        counterparty: freezed == counterparty
            ? _value.counterparty
            : counterparty // ignore: cast_nullable_to_non_nullable
                  as String?,
        amount: freezed == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double?,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
        direction: freezed == direction
            ? _value.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as DebtDirection?,
        dueDate: freezed == dueDate
            ? _value.dueDate
            : dueDate // ignore: cast_nullable_to_non_nullable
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
class _$DebtUpdateImpl implements _DebtUpdate {
  const _$DebtUpdateImpl({
    this.counterparty,
    this.amount,
    this.currency,
    this.direction,
    @JsonKey(
      name: 'due_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.dueDate,
    this.notes,
  });

  factory _$DebtUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$DebtUpdateImplFromJson(json);

  @override
  final String? counterparty;
  @override
  final double? amount;
  @override
  final String? currency;
  @override
  final DebtDirection? direction;
  @override
  @JsonKey(
    name: 'due_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? dueDate;
  @override
  final String? notes;

  @override
  String toString() {
    return 'DebtUpdate(counterparty: $counterparty, amount: $amount, currency: $currency, direction: $direction, dueDate: $dueDate, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DebtUpdateImpl &&
            (identical(other.counterparty, counterparty) ||
                other.counterparty == counterparty) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    counterparty,
    amount,
    currency,
    direction,
    dueDate,
    notes,
  );

  /// Create a copy of DebtUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DebtUpdateImplCopyWith<_$DebtUpdateImpl> get copyWith =>
      __$$DebtUpdateImplCopyWithImpl<_$DebtUpdateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DebtUpdateImplToJson(this);
  }
}

abstract class _DebtUpdate implements DebtUpdate {
  const factory _DebtUpdate({
    final String? counterparty,
    final double? amount,
    final String? currency,
    final DebtDirection? direction,
    @JsonKey(
      name: 'due_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? dueDate,
    final String? notes,
  }) = _$DebtUpdateImpl;

  factory _DebtUpdate.fromJson(Map<String, dynamic> json) =
      _$DebtUpdateImpl.fromJson;

  @override
  String? get counterparty;
  @override
  double? get amount;
  @override
  String? get currency;
  @override
  DebtDirection? get direction;
  @override
  @JsonKey(
    name: 'due_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get dueDate;
  @override
  String? get notes;

  /// Create a copy of DebtUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DebtUpdateImplCopyWith<_$DebtUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DebtOut _$DebtOutFromJson(Map<String, dynamic> json) {
  return _DebtOut.fromJson(json);
}

/// @nodoc
mixin _$DebtOut {
  String get id => throw _privateConstructorUsedError;
  String get counterparty => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  DebtDirection get direction => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_paid')
  bool get isPaid => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'due_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get dueDate => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'settled_at',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get settledAt => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;

  /// Serializes this DebtOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DebtOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DebtOutCopyWith<DebtOut> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DebtOutCopyWith<$Res> {
  factory $DebtOutCopyWith(DebtOut value, $Res Function(DebtOut) then) =
      _$DebtOutCopyWithImpl<$Res, DebtOut>;
  @useResult
  $Res call({
    String id,
    String counterparty,
    double amount,
    String currency,
    DebtDirection direction,
    @JsonKey(name: 'is_paid') bool isPaid,
    @JsonKey(
      name: 'due_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? dueDate,
    @JsonKey(
      name: 'settled_at',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? settledAt,
    String notes,
  });
}

/// @nodoc
class _$DebtOutCopyWithImpl<$Res, $Val extends DebtOut>
    implements $DebtOutCopyWith<$Res> {
  _$DebtOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DebtOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? counterparty = null,
    Object? amount = null,
    Object? currency = null,
    Object? direction = null,
    Object? isPaid = null,
    Object? dueDate = freezed,
    Object? settledAt = freezed,
    Object? notes = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            counterparty: null == counterparty
                ? _value.counterparty
                : counterparty // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            direction: null == direction
                ? _value.direction
                : direction // ignore: cast_nullable_to_non_nullable
                      as DebtDirection,
            isPaid: null == isPaid
                ? _value.isPaid
                : isPaid // ignore: cast_nullable_to_non_nullable
                      as bool,
            dueDate: freezed == dueDate
                ? _value.dueDate
                : dueDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            settledAt: freezed == settledAt
                ? _value.settledAt
                : settledAt // ignore: cast_nullable_to_non_nullable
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
abstract class _$$DebtOutImplCopyWith<$Res> implements $DebtOutCopyWith<$Res> {
  factory _$$DebtOutImplCopyWith(
    _$DebtOutImpl value,
    $Res Function(_$DebtOutImpl) then,
  ) = __$$DebtOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String counterparty,
    double amount,
    String currency,
    DebtDirection direction,
    @JsonKey(name: 'is_paid') bool isPaid,
    @JsonKey(
      name: 'due_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? dueDate,
    @JsonKey(
      name: 'settled_at',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? settledAt,
    String notes,
  });
}

/// @nodoc
class __$$DebtOutImplCopyWithImpl<$Res>
    extends _$DebtOutCopyWithImpl<$Res, _$DebtOutImpl>
    implements _$$DebtOutImplCopyWith<$Res> {
  __$$DebtOutImplCopyWithImpl(
    _$DebtOutImpl _value,
    $Res Function(_$DebtOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DebtOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? counterparty = null,
    Object? amount = null,
    Object? currency = null,
    Object? direction = null,
    Object? isPaid = null,
    Object? dueDate = freezed,
    Object? settledAt = freezed,
    Object? notes = null,
  }) {
    return _then(
      _$DebtOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        counterparty: null == counterparty
            ? _value.counterparty
            : counterparty // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        direction: null == direction
            ? _value.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as DebtDirection,
        isPaid: null == isPaid
            ? _value.isPaid
            : isPaid // ignore: cast_nullable_to_non_nullable
                  as bool,
        dueDate: freezed == dueDate
            ? _value.dueDate
            : dueDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        settledAt: freezed == settledAt
            ? _value.settledAt
            : settledAt // ignore: cast_nullable_to_non_nullable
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
@JsonSerializable()
class _$DebtOutImpl implements _DebtOut {
  const _$DebtOutImpl({
    required this.id,
    required this.counterparty,
    required this.amount,
    required this.currency,
    required this.direction,
    @JsonKey(name: 'is_paid') this.isPaid = false,
    @JsonKey(
      name: 'due_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.dueDate,
    @JsonKey(
      name: 'settled_at',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.settledAt,
    this.notes = '',
  });

  factory _$DebtOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$DebtOutImplFromJson(json);

  @override
  final String id;
  @override
  final String counterparty;
  @override
  final double amount;
  @override
  final String currency;
  @override
  final DebtDirection direction;
  @override
  @JsonKey(name: 'is_paid')
  final bool isPaid;
  @override
  @JsonKey(
    name: 'due_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? dueDate;
  @override
  @JsonKey(
    name: 'settled_at',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? settledAt;
  @override
  @JsonKey()
  final String notes;

  @override
  String toString() {
    return 'DebtOut(id: $id, counterparty: $counterparty, amount: $amount, currency: $currency, direction: $direction, isPaid: $isPaid, dueDate: $dueDate, settledAt: $settledAt, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DebtOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.counterparty, counterparty) ||
                other.counterparty == counterparty) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.isPaid, isPaid) || other.isPaid == isPaid) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.settledAt, settledAt) ||
                other.settledAt == settledAt) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    counterparty,
    amount,
    currency,
    direction,
    isPaid,
    dueDate,
    settledAt,
    notes,
  );

  /// Create a copy of DebtOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DebtOutImplCopyWith<_$DebtOutImpl> get copyWith =>
      __$$DebtOutImplCopyWithImpl<_$DebtOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DebtOutImplToJson(this);
  }
}

abstract class _DebtOut implements DebtOut {
  const factory _DebtOut({
    required final String id,
    required final String counterparty,
    required final double amount,
    required final String currency,
    required final DebtDirection direction,
    @JsonKey(name: 'is_paid') final bool isPaid,
    @JsonKey(
      name: 'due_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? dueDate,
    @JsonKey(
      name: 'settled_at',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? settledAt,
    final String notes,
  }) = _$DebtOutImpl;

  factory _DebtOut.fromJson(Map<String, dynamic> json) = _$DebtOutImpl.fromJson;

  @override
  String get id;
  @override
  String get counterparty;
  @override
  double get amount;
  @override
  String get currency;
  @override
  DebtDirection get direction;
  @override
  @JsonKey(name: 'is_paid')
  bool get isPaid;
  @override
  @JsonKey(
    name: 'due_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get dueDate;
  @override
  @JsonKey(
    name: 'settled_at',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get settledAt;
  @override
  String get notes;

  /// Create a copy of DebtOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DebtOutImplCopyWith<_$DebtOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FinanceEventCreate _$FinanceEventCreateFromJson(Map<String, dynamic> json) {
  return _FinanceEventCreate.fromJson(json);
}

/// @nodoc
mixin _$FinanceEventCreate {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get endDate => throw _privateConstructorUsedError;

  /// Serializes this FinanceEventCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FinanceEventCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinanceEventCreateCopyWith<FinanceEventCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinanceEventCreateCopyWith<$Res> {
  factory $FinanceEventCreateCopyWith(
    FinanceEventCreate value,
    $Res Function(FinanceEventCreate) then,
  ) = _$FinanceEventCreateCopyWithImpl<$Res, FinanceEventCreate>;
  @useResult
  $Res call({
    String name,
    String description,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  });
}

/// @nodoc
class _$FinanceEventCreateCopyWithImpl<$Res, $Val extends FinanceEventCreate>
    implements $FinanceEventCreateCopyWith<$Res> {
  _$FinanceEventCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinanceEventCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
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
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FinanceEventCreateImplCopyWith<$Res>
    implements $FinanceEventCreateCopyWith<$Res> {
  factory _$$FinanceEventCreateImplCopyWith(
    _$FinanceEventCreateImpl value,
    $Res Function(_$FinanceEventCreateImpl) then,
  ) = __$$FinanceEventCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String description,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  });
}

/// @nodoc
class __$$FinanceEventCreateImplCopyWithImpl<$Res>
    extends _$FinanceEventCreateCopyWithImpl<$Res, _$FinanceEventCreateImpl>
    implements _$$FinanceEventCreateImplCopyWith<$Res> {
  __$$FinanceEventCreateImplCopyWithImpl(
    _$FinanceEventCreateImpl _value,
    $Res Function(_$FinanceEventCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinanceEventCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _$FinanceEventCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FinanceEventCreateImpl implements _FinanceEventCreate {
  const _$FinanceEventCreateImpl({
    required this.name,
    this.description = '',
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.endDate,
  });

  factory _$FinanceEventCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinanceEventCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? startDate;
  @override
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? endDate;

  @override
  String toString() {
    return 'FinanceEventCreate(name: $name, description: $description, startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinanceEventCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, description, startDate, endDate);

  /// Create a copy of FinanceEventCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinanceEventCreateImplCopyWith<_$FinanceEventCreateImpl> get copyWith =>
      __$$FinanceEventCreateImplCopyWithImpl<_$FinanceEventCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FinanceEventCreateImplToJson(this);
  }
}

abstract class _FinanceEventCreate implements FinanceEventCreate {
  const factory _FinanceEventCreate({
    required final String name,
    final String description,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? endDate,
  }) = _$FinanceEventCreateImpl;

  factory _FinanceEventCreate.fromJson(Map<String, dynamic> json) =
      _$FinanceEventCreateImpl.fromJson;

  @override
  String get name;
  @override
  String get description;
  @override
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get startDate;
  @override
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get endDate;

  /// Create a copy of FinanceEventCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinanceEventCreateImplCopyWith<_$FinanceEventCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FinanceEventUpdate _$FinanceEventUpdateFromJson(Map<String, dynamic> json) {
  return _FinanceEventUpdate.fromJson(json);
}

/// @nodoc
mixin _$FinanceEventUpdate {
  String? get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get endDate => throw _privateConstructorUsedError;

  /// Serializes this FinanceEventUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FinanceEventUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinanceEventUpdateCopyWith<FinanceEventUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinanceEventUpdateCopyWith<$Res> {
  factory $FinanceEventUpdateCopyWith(
    FinanceEventUpdate value,
    $Res Function(FinanceEventUpdate) then,
  ) = _$FinanceEventUpdateCopyWithImpl<$Res, FinanceEventUpdate>;
  @useResult
  $Res call({
    String? name,
    String? description,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  });
}

/// @nodoc
class _$FinanceEventUpdateCopyWithImpl<$Res, $Val extends FinanceEventUpdate>
    implements $FinanceEventUpdateCopyWith<$Res> {
  _$FinanceEventUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinanceEventUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? description = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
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
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FinanceEventUpdateImplCopyWith<$Res>
    implements $FinanceEventUpdateCopyWith<$Res> {
  factory _$$FinanceEventUpdateImplCopyWith(
    _$FinanceEventUpdateImpl value,
    $Res Function(_$FinanceEventUpdateImpl) then,
  ) = __$$FinanceEventUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    String? description,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  });
}

/// @nodoc
class __$$FinanceEventUpdateImplCopyWithImpl<$Res>
    extends _$FinanceEventUpdateCopyWithImpl<$Res, _$FinanceEventUpdateImpl>
    implements _$$FinanceEventUpdateImplCopyWith<$Res> {
  __$$FinanceEventUpdateImplCopyWithImpl(
    _$FinanceEventUpdateImpl _value,
    $Res Function(_$FinanceEventUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinanceEventUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? description = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _$FinanceEventUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FinanceEventUpdateImpl implements _FinanceEventUpdate {
  const _$FinanceEventUpdateImpl({
    this.name,
    this.description,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.endDate,
  });

  factory _$FinanceEventUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinanceEventUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  final String? description;
  @override
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? startDate;
  @override
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? endDate;

  @override
  String toString() {
    return 'FinanceEventUpdate(name: $name, description: $description, startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinanceEventUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, description, startDate, endDate);

  /// Create a copy of FinanceEventUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinanceEventUpdateImplCopyWith<_$FinanceEventUpdateImpl> get copyWith =>
      __$$FinanceEventUpdateImplCopyWithImpl<_$FinanceEventUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FinanceEventUpdateImplToJson(this);
  }
}

abstract class _FinanceEventUpdate implements FinanceEventUpdate {
  const factory _FinanceEventUpdate({
    final String? name,
    final String? description,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? endDate,
  }) = _$FinanceEventUpdateImpl;

  factory _FinanceEventUpdate.fromJson(Map<String, dynamic> json) =
      _$FinanceEventUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  String? get description;
  @override
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get startDate;
  @override
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get endDate;

  /// Create a copy of FinanceEventUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinanceEventUpdateImplCopyWith<_$FinanceEventUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FinanceEventOut _$FinanceEventOutFromJson(Map<String, dynamic> json) {
  return _FinanceEventOut.fromJson(json);
}

/// @nodoc
mixin _$FinanceEventOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get endDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_spend')
  double get totalSpend => throw _privateConstructorUsedError;

  /// Serializes this FinanceEventOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FinanceEventOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinanceEventOutCopyWith<FinanceEventOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinanceEventOutCopyWith<$Res> {
  factory $FinanceEventOutCopyWith(
    FinanceEventOut value,
    $Res Function(FinanceEventOut) then,
  ) = _$FinanceEventOutCopyWithImpl<$Res, FinanceEventOut>;
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
    @JsonKey(name: 'total_spend') double totalSpend,
  });
}

/// @nodoc
class _$FinanceEventOutCopyWithImpl<$Res, $Val extends FinanceEventOut>
    implements $FinanceEventOutCopyWith<$Res> {
  _$FinanceEventOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinanceEventOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? totalSpend = null,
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
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            totalSpend: null == totalSpend
                ? _value.totalSpend
                : totalSpend // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FinanceEventOutImplCopyWith<$Res>
    implements $FinanceEventOutCopyWith<$Res> {
  factory _$$FinanceEventOutImplCopyWith(
    _$FinanceEventOutImpl value,
    $Res Function(_$FinanceEventOutImpl) then,
  ) = __$$FinanceEventOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
    @JsonKey(name: 'total_spend') double totalSpend,
  });
}

/// @nodoc
class __$$FinanceEventOutImplCopyWithImpl<$Res>
    extends _$FinanceEventOutCopyWithImpl<$Res, _$FinanceEventOutImpl>
    implements _$$FinanceEventOutImplCopyWith<$Res> {
  __$$FinanceEventOutImplCopyWithImpl(
    _$FinanceEventOutImpl _value,
    $Res Function(_$FinanceEventOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinanceEventOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? totalSpend = null,
  }) {
    return _then(
      _$FinanceEventOutImpl(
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
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        totalSpend: null == totalSpend
            ? _value.totalSpend
            : totalSpend // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FinanceEventOutImpl implements _FinanceEventOut {
  const _$FinanceEventOutImpl({
    required this.id,
    required this.name,
    this.description = '',
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.endDate,
    @JsonKey(name: 'total_spend') this.totalSpend = 0.0,
  });

  factory _$FinanceEventOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinanceEventOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? startDate;
  @override
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? endDate;
  @override
  @JsonKey(name: 'total_spend')
  final double totalSpend;

  @override
  String toString() {
    return 'FinanceEventOut(id: $id, name: $name, description: $description, startDate: $startDate, endDate: $endDate, totalSpend: $totalSpend)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinanceEventOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.totalSpend, totalSpend) ||
                other.totalSpend == totalSpend));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    startDate,
    endDate,
    totalSpend,
  );

  /// Create a copy of FinanceEventOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinanceEventOutImplCopyWith<_$FinanceEventOutImpl> get copyWith =>
      __$$FinanceEventOutImplCopyWithImpl<_$FinanceEventOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FinanceEventOutImplToJson(this);
  }
}

abstract class _FinanceEventOut implements FinanceEventOut {
  const factory _FinanceEventOut({
    required final String id,
    required final String name,
    final String description,
    @JsonKey(
      name: 'start_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? startDate,
    @JsonKey(
      name: 'end_date',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? endDate,
    @JsonKey(name: 'total_spend') final double totalSpend,
  }) = _$FinanceEventOutImpl;

  factory _FinanceEventOut.fromJson(Map<String, dynamic> json) =
      _$FinanceEventOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  @JsonKey(
    name: 'start_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get startDate;
  @override
  @JsonKey(
    name: 'end_date',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get endDate;
  @override
  @JsonKey(name: 'total_spend')
  double get totalSpend;

  /// Create a copy of FinanceEventOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinanceEventOutImplCopyWith<_$FinanceEventOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
