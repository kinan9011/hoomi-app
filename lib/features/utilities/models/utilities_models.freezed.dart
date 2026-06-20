// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'utilities_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MeterCreate _$MeterCreateFromJson(Map<String, dynamic> json) {
  return _MeterCreate.fromJson(json);
}

/// @nodoc
mixin _$MeterCreate {
  String get name => throw _privateConstructorUsedError;
  MeterType get type => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;

  /// Serializes this MeterCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterCreateCopyWith<MeterCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterCreateCopyWith<$Res> {
  factory $MeterCreateCopyWith(
    MeterCreate value,
    $Res Function(MeterCreate) then,
  ) = _$MeterCreateCopyWithImpl<$Res, MeterCreate>;
  @useResult
  $Res call({
    String name,
    MeterType type,
    String unit,
    String icon,
    String notes,
  });
}

/// @nodoc
class _$MeterCreateCopyWithImpl<$Res, $Val extends MeterCreate>
    implements $MeterCreateCopyWith<$Res> {
  _$MeterCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? type = null,
    Object? unit = null,
    Object? icon = null,
    Object? notes = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as MeterType,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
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
abstract class _$$MeterCreateImplCopyWith<$Res>
    implements $MeterCreateCopyWith<$Res> {
  factory _$$MeterCreateImplCopyWith(
    _$MeterCreateImpl value,
    $Res Function(_$MeterCreateImpl) then,
  ) = __$$MeterCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    MeterType type,
    String unit,
    String icon,
    String notes,
  });
}

/// @nodoc
class __$$MeterCreateImplCopyWithImpl<$Res>
    extends _$MeterCreateCopyWithImpl<$Res, _$MeterCreateImpl>
    implements _$$MeterCreateImplCopyWith<$Res> {
  __$$MeterCreateImplCopyWithImpl(
    _$MeterCreateImpl _value,
    $Res Function(_$MeterCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? type = null,
    Object? unit = null,
    Object? icon = null,
    Object? notes = null,
  }) {
    return _then(
      _$MeterCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as MeterType,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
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
class _$MeterCreateImpl implements _MeterCreate {
  const _$MeterCreateImpl({
    required this.name,
    required this.type,
    required this.unit,
    this.icon = 'bolt',
    this.notes = '',
  });

  factory _$MeterCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterCreateImplFromJson(json);

  @override
  final String name;
  @override
  final MeterType type;
  @override
  final String unit;
  @override
  @JsonKey()
  final String icon;
  @override
  @JsonKey()
  final String notes;

  @override
  String toString() {
    return 'MeterCreate(name: $name, type: $type, unit: $unit, icon: $icon, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, type, unit, icon, notes);

  /// Create a copy of MeterCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterCreateImplCopyWith<_$MeterCreateImpl> get copyWith =>
      __$$MeterCreateImplCopyWithImpl<_$MeterCreateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterCreateImplToJson(this);
  }
}

abstract class _MeterCreate implements MeterCreate {
  const factory _MeterCreate({
    required final String name,
    required final MeterType type,
    required final String unit,
    final String icon,
    final String notes,
  }) = _$MeterCreateImpl;

  factory _MeterCreate.fromJson(Map<String, dynamic> json) =
      _$MeterCreateImpl.fromJson;

  @override
  String get name;
  @override
  MeterType get type;
  @override
  String get unit;
  @override
  String get icon;
  @override
  String get notes;

  /// Create a copy of MeterCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterCreateImplCopyWith<_$MeterCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterUpdate _$MeterUpdateFromJson(Map<String, dynamic> json) {
  return _MeterUpdate.fromJson(json);
}

/// @nodoc
mixin _$MeterUpdate {
  String? get name => throw _privateConstructorUsedError;
  MeterType? get type => throw _privateConstructorUsedError;
  String? get unit => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this MeterUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterUpdateCopyWith<MeterUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterUpdateCopyWith<$Res> {
  factory $MeterUpdateCopyWith(
    MeterUpdate value,
    $Res Function(MeterUpdate) then,
  ) = _$MeterUpdateCopyWithImpl<$Res, MeterUpdate>;
  @useResult
  $Res call({
    String? name,
    MeterType? type,
    String? unit,
    String? icon,
    String? notes,
  });
}

/// @nodoc
class _$MeterUpdateCopyWithImpl<$Res, $Val extends MeterUpdate>
    implements $MeterUpdateCopyWith<$Res> {
  _$MeterUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? type = freezed,
    Object? unit = freezed,
    Object? icon = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            type: freezed == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as MeterType?,
            unit: freezed == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String?,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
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
abstract class _$$MeterUpdateImplCopyWith<$Res>
    implements $MeterUpdateCopyWith<$Res> {
  factory _$$MeterUpdateImplCopyWith(
    _$MeterUpdateImpl value,
    $Res Function(_$MeterUpdateImpl) then,
  ) = __$$MeterUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    MeterType? type,
    String? unit,
    String? icon,
    String? notes,
  });
}

/// @nodoc
class __$$MeterUpdateImplCopyWithImpl<$Res>
    extends _$MeterUpdateCopyWithImpl<$Res, _$MeterUpdateImpl>
    implements _$$MeterUpdateImplCopyWith<$Res> {
  __$$MeterUpdateImplCopyWithImpl(
    _$MeterUpdateImpl _value,
    $Res Function(_$MeterUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? type = freezed,
    Object? unit = freezed,
    Object? icon = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$MeterUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        type: freezed == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as MeterType?,
        unit: freezed == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String?,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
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
class _$MeterUpdateImpl implements _MeterUpdate {
  const _$MeterUpdateImpl({
    this.name,
    this.type,
    this.unit,
    this.icon,
    this.notes,
  });

  factory _$MeterUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  final MeterType? type;
  @override
  final String? unit;
  @override
  final String? icon;
  @override
  final String? notes;

  @override
  String toString() {
    return 'MeterUpdate(name: $name, type: $type, unit: $unit, icon: $icon, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, type, unit, icon, notes);

  /// Create a copy of MeterUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterUpdateImplCopyWith<_$MeterUpdateImpl> get copyWith =>
      __$$MeterUpdateImplCopyWithImpl<_$MeterUpdateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterUpdateImplToJson(this);
  }
}

abstract class _MeterUpdate implements MeterUpdate {
  const factory _MeterUpdate({
    final String? name,
    final MeterType? type,
    final String? unit,
    final String? icon,
    final String? notes,
  }) = _$MeterUpdateImpl;

  factory _MeterUpdate.fromJson(Map<String, dynamic> json) =
      _$MeterUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  MeterType? get type;
  @override
  String? get unit;
  @override
  String? get icon;
  @override
  String? get notes;

  /// Create a copy of MeterUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterUpdateImplCopyWith<_$MeterUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterOut _$MeterOutFromJson(Map<String, dynamic> json) {
  return _MeterOut.fromJson(json);
}

/// @nodoc
mixin _$MeterOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  MeterType get type => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;

  /// Serializes this MeterOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterOutCopyWith<MeterOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterOutCopyWith<$Res> {
  factory $MeterOutCopyWith(MeterOut value, $Res Function(MeterOut) then) =
      _$MeterOutCopyWithImpl<$Res, MeterOut>;
  @useResult
  $Res call({
    String id,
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
    String name,
    MeterType type,
    String unit,
    String icon,
    String notes,
  });
}

/// @nodoc
class _$MeterOutCopyWithImpl<$Res, $Val extends MeterOut>
    implements $MeterOutCopyWith<$Res> {
  _$MeterOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? name = null,
    Object? type = null,
    Object? unit = null,
    Object? icon = null,
    Object? notes = null,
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
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as MeterType,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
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
abstract class _$$MeterOutImplCopyWith<$Res>
    implements $MeterOutCopyWith<$Res> {
  factory _$$MeterOutImplCopyWith(
    _$MeterOutImpl value,
    $Res Function(_$MeterOutImpl) then,
  ) = __$$MeterOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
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
    String name,
    MeterType type,
    String unit,
    String icon,
    String notes,
  });
}

/// @nodoc
class __$$MeterOutImplCopyWithImpl<$Res>
    extends _$MeterOutCopyWithImpl<$Res, _$MeterOutImpl>
    implements _$$MeterOutImplCopyWith<$Res> {
  __$$MeterOutImplCopyWithImpl(
    _$MeterOutImpl _value,
    $Res Function(_$MeterOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? name = null,
    Object? type = null,
    Object? unit = null,
    Object? icon = null,
    Object? notes = null,
  }) {
    return _then(
      _$MeterOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as MeterType,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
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
class _$MeterOutImpl implements _MeterOut {
  const _$MeterOutImpl({
    required this.id,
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
    required this.name,
    required this.type,
    required this.unit,
    this.icon = 'bolt',
    this.notes = '',
  });

  factory _$MeterOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? updatedAt;
  @override
  final String name;
  @override
  final MeterType type;
  @override
  final String unit;
  @override
  @JsonKey()
  final String icon;
  @override
  @JsonKey()
  final String notes;

  @override
  String toString() {
    return 'MeterOut(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, name: $name, type: $type, unit: $unit, icon: $icon, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    createdAt,
    updatedAt,
    name,
    type,
    unit,
    icon,
    notes,
  );

  /// Create a copy of MeterOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterOutImplCopyWith<_$MeterOutImpl> get copyWith =>
      __$$MeterOutImplCopyWithImpl<_$MeterOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterOutImplToJson(this);
  }
}

abstract class _MeterOut implements MeterOut {
  const factory _MeterOut({
    required final String id,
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
    required final String name,
    required final MeterType type,
    required final String unit,
    final String icon,
    final String notes,
  }) = _$MeterOutImpl;

  factory _MeterOut.fromJson(Map<String, dynamic> json) =
      _$MeterOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt;
  @override
  String get name;
  @override
  MeterType get type;
  @override
  String get unit;
  @override
  String get icon;
  @override
  String get notes;

  /// Create a copy of MeterOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterOutImplCopyWith<_$MeterOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterContractCreate _$MeterContractCreateFromJson(Map<String, dynamic> json) {
  return _MeterContractCreate.fromJson(json);
}

/// @nodoc
mixin _$MeterContractCreate {
  double get allowanceAmount => throw _privateConstructorUsedError;
  String get allowanceUnit => throw _privateConstructorUsedError;
  String get costTierRules => throw _privateConstructorUsedError;
  double get standingCharge => throw _privateConstructorUsedError;
  double? get prepaymentAmount => throw _privateConstructorUsedError;
  BillingCycle get billingCycle => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get endDate => throw _privateConstructorUsedError;

  /// Serializes this MeterContractCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterContractCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterContractCreateCopyWith<MeterContractCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterContractCreateCopyWith<$Res> {
  factory $MeterContractCreateCopyWith(
    MeterContractCreate value,
    $Res Function(MeterContractCreate) then,
  ) = _$MeterContractCreateCopyWithImpl<$Res, MeterContractCreate>;
  @useResult
  $Res call({
    double allowanceAmount,
    String allowanceUnit,
    String costTierRules,
    double standingCharge,
    double? prepaymentAmount,
    BillingCycle billingCycle,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  });
}

/// @nodoc
class _$MeterContractCreateCopyWithImpl<$Res, $Val extends MeterContractCreate>
    implements $MeterContractCreateCopyWith<$Res> {
  _$MeterContractCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterContractCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allowanceAmount = null,
    Object? allowanceUnit = null,
    Object? costTierRules = null,
    Object? standingCharge = null,
    Object? prepaymentAmount = freezed,
    Object? billingCycle = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _value.copyWith(
            allowanceAmount: null == allowanceAmount
                ? _value.allowanceAmount
                : allowanceAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            allowanceUnit: null == allowanceUnit
                ? _value.allowanceUnit
                : allowanceUnit // ignore: cast_nullable_to_non_nullable
                      as String,
            costTierRules: null == costTierRules
                ? _value.costTierRules
                : costTierRules // ignore: cast_nullable_to_non_nullable
                      as String,
            standingCharge: null == standingCharge
                ? _value.standingCharge
                : standingCharge // ignore: cast_nullable_to_non_nullable
                      as double,
            prepaymentAmount: freezed == prepaymentAmount
                ? _value.prepaymentAmount
                : prepaymentAmount // ignore: cast_nullable_to_non_nullable
                      as double?,
            billingCycle: null == billingCycle
                ? _value.billingCycle
                : billingCycle // ignore: cast_nullable_to_non_nullable
                      as BillingCycle,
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
abstract class _$$MeterContractCreateImplCopyWith<$Res>
    implements $MeterContractCreateCopyWith<$Res> {
  factory _$$MeterContractCreateImplCopyWith(
    _$MeterContractCreateImpl value,
    $Res Function(_$MeterContractCreateImpl) then,
  ) = __$$MeterContractCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double allowanceAmount,
    String allowanceUnit,
    String costTierRules,
    double standingCharge,
    double? prepaymentAmount,
    BillingCycle billingCycle,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  });
}

/// @nodoc
class __$$MeterContractCreateImplCopyWithImpl<$Res>
    extends _$MeterContractCreateCopyWithImpl<$Res, _$MeterContractCreateImpl>
    implements _$$MeterContractCreateImplCopyWith<$Res> {
  __$$MeterContractCreateImplCopyWithImpl(
    _$MeterContractCreateImpl _value,
    $Res Function(_$MeterContractCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterContractCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allowanceAmount = null,
    Object? allowanceUnit = null,
    Object? costTierRules = null,
    Object? standingCharge = null,
    Object? prepaymentAmount = freezed,
    Object? billingCycle = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _$MeterContractCreateImpl(
        allowanceAmount: null == allowanceAmount
            ? _value.allowanceAmount
            : allowanceAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        allowanceUnit: null == allowanceUnit
            ? _value.allowanceUnit
            : allowanceUnit // ignore: cast_nullable_to_non_nullable
                  as String,
        costTierRules: null == costTierRules
            ? _value.costTierRules
            : costTierRules // ignore: cast_nullable_to_non_nullable
                  as String,
        standingCharge: null == standingCharge
            ? _value.standingCharge
            : standingCharge // ignore: cast_nullable_to_non_nullable
                  as double,
        prepaymentAmount: freezed == prepaymentAmount
            ? _value.prepaymentAmount
            : prepaymentAmount // ignore: cast_nullable_to_non_nullable
                  as double?,
        billingCycle: null == billingCycle
            ? _value.billingCycle
            : billingCycle // ignore: cast_nullable_to_non_nullable
                  as BillingCycle,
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
class _$MeterContractCreateImpl implements _MeterContractCreate {
  const _$MeterContractCreateImpl({
    required this.allowanceAmount,
    required this.allowanceUnit,
    this.costTierRules = '',
    this.standingCharge = 0.0,
    this.prepaymentAmount,
    required this.billingCycle,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.endDate,
  });

  factory _$MeterContractCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterContractCreateImplFromJson(json);

  @override
  final double allowanceAmount;
  @override
  final String allowanceUnit;
  @override
  @JsonKey()
  final String costTierRules;
  @override
  @JsonKey()
  final double standingCharge;
  @override
  final double? prepaymentAmount;
  @override
  final BillingCycle billingCycle;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? startDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? endDate;

  @override
  String toString() {
    return 'MeterContractCreate(allowanceAmount: $allowanceAmount, allowanceUnit: $allowanceUnit, costTierRules: $costTierRules, standingCharge: $standingCharge, prepaymentAmount: $prepaymentAmount, billingCycle: $billingCycle, startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterContractCreateImpl &&
            (identical(other.allowanceAmount, allowanceAmount) ||
                other.allowanceAmount == allowanceAmount) &&
            (identical(other.allowanceUnit, allowanceUnit) ||
                other.allowanceUnit == allowanceUnit) &&
            (identical(other.costTierRules, costTierRules) ||
                other.costTierRules == costTierRules) &&
            (identical(other.standingCharge, standingCharge) ||
                other.standingCharge == standingCharge) &&
            (identical(other.prepaymentAmount, prepaymentAmount) ||
                other.prepaymentAmount == prepaymentAmount) &&
            (identical(other.billingCycle, billingCycle) ||
                other.billingCycle == billingCycle) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    allowanceAmount,
    allowanceUnit,
    costTierRules,
    standingCharge,
    prepaymentAmount,
    billingCycle,
    startDate,
    endDate,
  );

  /// Create a copy of MeterContractCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterContractCreateImplCopyWith<_$MeterContractCreateImpl> get copyWith =>
      __$$MeterContractCreateImplCopyWithImpl<_$MeterContractCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterContractCreateImplToJson(this);
  }
}

abstract class _MeterContractCreate implements MeterContractCreate {
  const factory _MeterContractCreate({
    required final double allowanceAmount,
    required final String allowanceUnit,
    final String costTierRules,
    final double standingCharge,
    final double? prepaymentAmount,
    required final BillingCycle billingCycle,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? endDate,
  }) = _$MeterContractCreateImpl;

  factory _MeterContractCreate.fromJson(Map<String, dynamic> json) =
      _$MeterContractCreateImpl.fromJson;

  @override
  double get allowanceAmount;
  @override
  String get allowanceUnit;
  @override
  String get costTierRules;
  @override
  double get standingCharge;
  @override
  double? get prepaymentAmount;
  @override
  BillingCycle get billingCycle;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get startDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get endDate;

  /// Create a copy of MeterContractCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterContractCreateImplCopyWith<_$MeterContractCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterContractUpdate _$MeterContractUpdateFromJson(Map<String, dynamic> json) {
  return _MeterContractUpdate.fromJson(json);
}

/// @nodoc
mixin _$MeterContractUpdate {
  double? get allowanceAmount => throw _privateConstructorUsedError;
  String? get allowanceUnit => throw _privateConstructorUsedError;
  String? get costTierRules => throw _privateConstructorUsedError;
  double? get standingCharge => throw _privateConstructorUsedError;
  double? get prepaymentAmount => throw _privateConstructorUsedError;
  BillingCycle? get billingCycle => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get endDate => throw _privateConstructorUsedError;

  /// Serializes this MeterContractUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterContractUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterContractUpdateCopyWith<MeterContractUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterContractUpdateCopyWith<$Res> {
  factory $MeterContractUpdateCopyWith(
    MeterContractUpdate value,
    $Res Function(MeterContractUpdate) then,
  ) = _$MeterContractUpdateCopyWithImpl<$Res, MeterContractUpdate>;
  @useResult
  $Res call({
    double? allowanceAmount,
    String? allowanceUnit,
    String? costTierRules,
    double? standingCharge,
    double? prepaymentAmount,
    BillingCycle? billingCycle,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  });
}

/// @nodoc
class _$MeterContractUpdateCopyWithImpl<$Res, $Val extends MeterContractUpdate>
    implements $MeterContractUpdateCopyWith<$Res> {
  _$MeterContractUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterContractUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allowanceAmount = freezed,
    Object? allowanceUnit = freezed,
    Object? costTierRules = freezed,
    Object? standingCharge = freezed,
    Object? prepaymentAmount = freezed,
    Object? billingCycle = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _value.copyWith(
            allowanceAmount: freezed == allowanceAmount
                ? _value.allowanceAmount
                : allowanceAmount // ignore: cast_nullable_to_non_nullable
                      as double?,
            allowanceUnit: freezed == allowanceUnit
                ? _value.allowanceUnit
                : allowanceUnit // ignore: cast_nullable_to_non_nullable
                      as String?,
            costTierRules: freezed == costTierRules
                ? _value.costTierRules
                : costTierRules // ignore: cast_nullable_to_non_nullable
                      as String?,
            standingCharge: freezed == standingCharge
                ? _value.standingCharge
                : standingCharge // ignore: cast_nullable_to_non_nullable
                      as double?,
            prepaymentAmount: freezed == prepaymentAmount
                ? _value.prepaymentAmount
                : prepaymentAmount // ignore: cast_nullable_to_non_nullable
                      as double?,
            billingCycle: freezed == billingCycle
                ? _value.billingCycle
                : billingCycle // ignore: cast_nullable_to_non_nullable
                      as BillingCycle?,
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
abstract class _$$MeterContractUpdateImplCopyWith<$Res>
    implements $MeterContractUpdateCopyWith<$Res> {
  factory _$$MeterContractUpdateImplCopyWith(
    _$MeterContractUpdateImpl value,
    $Res Function(_$MeterContractUpdateImpl) then,
  ) = __$$MeterContractUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double? allowanceAmount,
    String? allowanceUnit,
    String? costTierRules,
    double? standingCharge,
    double? prepaymentAmount,
    BillingCycle? billingCycle,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  });
}

/// @nodoc
class __$$MeterContractUpdateImplCopyWithImpl<$Res>
    extends _$MeterContractUpdateCopyWithImpl<$Res, _$MeterContractUpdateImpl>
    implements _$$MeterContractUpdateImplCopyWith<$Res> {
  __$$MeterContractUpdateImplCopyWithImpl(
    _$MeterContractUpdateImpl _value,
    $Res Function(_$MeterContractUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterContractUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allowanceAmount = freezed,
    Object? allowanceUnit = freezed,
    Object? costTierRules = freezed,
    Object? standingCharge = freezed,
    Object? prepaymentAmount = freezed,
    Object? billingCycle = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _$MeterContractUpdateImpl(
        allowanceAmount: freezed == allowanceAmount
            ? _value.allowanceAmount
            : allowanceAmount // ignore: cast_nullable_to_non_nullable
                  as double?,
        allowanceUnit: freezed == allowanceUnit
            ? _value.allowanceUnit
            : allowanceUnit // ignore: cast_nullable_to_non_nullable
                  as String?,
        costTierRules: freezed == costTierRules
            ? _value.costTierRules
            : costTierRules // ignore: cast_nullable_to_non_nullable
                  as String?,
        standingCharge: freezed == standingCharge
            ? _value.standingCharge
            : standingCharge // ignore: cast_nullable_to_non_nullable
                  as double?,
        prepaymentAmount: freezed == prepaymentAmount
            ? _value.prepaymentAmount
            : prepaymentAmount // ignore: cast_nullable_to_non_nullable
                  as double?,
        billingCycle: freezed == billingCycle
            ? _value.billingCycle
            : billingCycle // ignore: cast_nullable_to_non_nullable
                  as BillingCycle?,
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
class _$MeterContractUpdateImpl implements _MeterContractUpdate {
  const _$MeterContractUpdateImpl({
    this.allowanceAmount,
    this.allowanceUnit,
    this.costTierRules,
    this.standingCharge,
    this.prepaymentAmount,
    this.billingCycle,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.endDate,
  });

  factory _$MeterContractUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterContractUpdateImplFromJson(json);

  @override
  final double? allowanceAmount;
  @override
  final String? allowanceUnit;
  @override
  final String? costTierRules;
  @override
  final double? standingCharge;
  @override
  final double? prepaymentAmount;
  @override
  final BillingCycle? billingCycle;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? startDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? endDate;

  @override
  String toString() {
    return 'MeterContractUpdate(allowanceAmount: $allowanceAmount, allowanceUnit: $allowanceUnit, costTierRules: $costTierRules, standingCharge: $standingCharge, prepaymentAmount: $prepaymentAmount, billingCycle: $billingCycle, startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterContractUpdateImpl &&
            (identical(other.allowanceAmount, allowanceAmount) ||
                other.allowanceAmount == allowanceAmount) &&
            (identical(other.allowanceUnit, allowanceUnit) ||
                other.allowanceUnit == allowanceUnit) &&
            (identical(other.costTierRules, costTierRules) ||
                other.costTierRules == costTierRules) &&
            (identical(other.standingCharge, standingCharge) ||
                other.standingCharge == standingCharge) &&
            (identical(other.prepaymentAmount, prepaymentAmount) ||
                other.prepaymentAmount == prepaymentAmount) &&
            (identical(other.billingCycle, billingCycle) ||
                other.billingCycle == billingCycle) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    allowanceAmount,
    allowanceUnit,
    costTierRules,
    standingCharge,
    prepaymentAmount,
    billingCycle,
    startDate,
    endDate,
  );

  /// Create a copy of MeterContractUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterContractUpdateImplCopyWith<_$MeterContractUpdateImpl> get copyWith =>
      __$$MeterContractUpdateImplCopyWithImpl<_$MeterContractUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterContractUpdateImplToJson(this);
  }
}

abstract class _MeterContractUpdate implements MeterContractUpdate {
  const factory _MeterContractUpdate({
    final double? allowanceAmount,
    final String? allowanceUnit,
    final String? costTierRules,
    final double? standingCharge,
    final double? prepaymentAmount,
    final BillingCycle? billingCycle,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? endDate,
  }) = _$MeterContractUpdateImpl;

  factory _MeterContractUpdate.fromJson(Map<String, dynamic> json) =
      _$MeterContractUpdateImpl.fromJson;

  @override
  double? get allowanceAmount;
  @override
  String? get allowanceUnit;
  @override
  String? get costTierRules;
  @override
  double? get standingCharge;
  @override
  double? get prepaymentAmount;
  @override
  BillingCycle? get billingCycle;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get startDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get endDate;

  /// Create a copy of MeterContractUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterContractUpdateImplCopyWith<_$MeterContractUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterContractOut _$MeterContractOutFromJson(Map<String, dynamic> json) {
  return _MeterContractOut.fromJson(json);
}

/// @nodoc
mixin _$MeterContractOut {
  String get id => throw _privateConstructorUsedError;
  String get meterId => throw _privateConstructorUsedError;
  double get allowanceAmount => throw _privateConstructorUsedError;
  String get allowanceUnit => throw _privateConstructorUsedError;
  String get costTierRules => throw _privateConstructorUsedError;
  double get standingCharge => throw _privateConstructorUsedError;
  double? get prepaymentAmount => throw _privateConstructorUsedError;
  BillingCycle get billingCycle => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get endDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this MeterContractOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterContractOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterContractOutCopyWith<MeterContractOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterContractOutCopyWith<$Res> {
  factory $MeterContractOutCopyWith(
    MeterContractOut value,
    $Res Function(MeterContractOut) then,
  ) = _$MeterContractOutCopyWithImpl<$Res, MeterContractOut>;
  @useResult
  $Res call({
    String id,
    String meterId,
    double allowanceAmount,
    String allowanceUnit,
    String costTierRules,
    double standingCharge,
    double? prepaymentAmount,
    BillingCycle billingCycle,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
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
class _$MeterContractOutCopyWithImpl<$Res, $Val extends MeterContractOut>
    implements $MeterContractOutCopyWith<$Res> {
  _$MeterContractOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterContractOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? meterId = null,
    Object? allowanceAmount = null,
    Object? allowanceUnit = null,
    Object? costTierRules = null,
    Object? standingCharge = null,
    Object? prepaymentAmount = freezed,
    Object? billingCycle = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            meterId: null == meterId
                ? _value.meterId
                : meterId // ignore: cast_nullable_to_non_nullable
                      as String,
            allowanceAmount: null == allowanceAmount
                ? _value.allowanceAmount
                : allowanceAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            allowanceUnit: null == allowanceUnit
                ? _value.allowanceUnit
                : allowanceUnit // ignore: cast_nullable_to_non_nullable
                      as String,
            costTierRules: null == costTierRules
                ? _value.costTierRules
                : costTierRules // ignore: cast_nullable_to_non_nullable
                      as String,
            standingCharge: null == standingCharge
                ? _value.standingCharge
                : standingCharge // ignore: cast_nullable_to_non_nullable
                      as double,
            prepaymentAmount: freezed == prepaymentAmount
                ? _value.prepaymentAmount
                : prepaymentAmount // ignore: cast_nullable_to_non_nullable
                      as double?,
            billingCycle: null == billingCycle
                ? _value.billingCycle
                : billingCycle // ignore: cast_nullable_to_non_nullable
                      as BillingCycle,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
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
abstract class _$$MeterContractOutImplCopyWith<$Res>
    implements $MeterContractOutCopyWith<$Res> {
  factory _$$MeterContractOutImplCopyWith(
    _$MeterContractOutImpl value,
    $Res Function(_$MeterContractOutImpl) then,
  ) = __$$MeterContractOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String meterId,
    double allowanceAmount,
    String allowanceUnit,
    String costTierRules,
    double standingCharge,
    double? prepaymentAmount,
    BillingCycle billingCycle,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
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
class __$$MeterContractOutImplCopyWithImpl<$Res>
    extends _$MeterContractOutCopyWithImpl<$Res, _$MeterContractOutImpl>
    implements _$$MeterContractOutImplCopyWith<$Res> {
  __$$MeterContractOutImplCopyWithImpl(
    _$MeterContractOutImpl _value,
    $Res Function(_$MeterContractOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterContractOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? meterId = null,
    Object? allowanceAmount = null,
    Object? allowanceUnit = null,
    Object? costTierRules = null,
    Object? standingCharge = null,
    Object? prepaymentAmount = freezed,
    Object? billingCycle = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$MeterContractOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        meterId: null == meterId
            ? _value.meterId
            : meterId // ignore: cast_nullable_to_non_nullable
                  as String,
        allowanceAmount: null == allowanceAmount
            ? _value.allowanceAmount
            : allowanceAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        allowanceUnit: null == allowanceUnit
            ? _value.allowanceUnit
            : allowanceUnit // ignore: cast_nullable_to_non_nullable
                  as String,
        costTierRules: null == costTierRules
            ? _value.costTierRules
            : costTierRules // ignore: cast_nullable_to_non_nullable
                  as String,
        standingCharge: null == standingCharge
            ? _value.standingCharge
            : standingCharge // ignore: cast_nullable_to_non_nullable
                  as double,
        prepaymentAmount: freezed == prepaymentAmount
            ? _value.prepaymentAmount
            : prepaymentAmount // ignore: cast_nullable_to_non_nullable
                  as double?,
        billingCycle: null == billingCycle
            ? _value.billingCycle
            : billingCycle // ignore: cast_nullable_to_non_nullable
                  as BillingCycle,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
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
class _$MeterContractOutImpl implements _MeterContractOut {
  const _$MeterContractOutImpl({
    required this.id,
    required this.meterId,
    required this.allowanceAmount,
    required this.allowanceUnit,
    this.costTierRules = '',
    this.standingCharge = 0.0,
    this.prepaymentAmount,
    required this.billingCycle,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.endDate,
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

  factory _$MeterContractOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterContractOutImplFromJson(json);

  @override
  final String id;
  @override
  final String meterId;
  @override
  final double allowanceAmount;
  @override
  final String allowanceUnit;
  @override
  @JsonKey()
  final String costTierRules;
  @override
  @JsonKey()
  final double standingCharge;
  @override
  final double? prepaymentAmount;
  @override
  final BillingCycle billingCycle;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? startDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? endDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'MeterContractOut(id: $id, meterId: $meterId, allowanceAmount: $allowanceAmount, allowanceUnit: $allowanceUnit, costTierRules: $costTierRules, standingCharge: $standingCharge, prepaymentAmount: $prepaymentAmount, billingCycle: $billingCycle, startDate: $startDate, endDate: $endDate, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterContractOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.meterId, meterId) || other.meterId == meterId) &&
            (identical(other.allowanceAmount, allowanceAmount) ||
                other.allowanceAmount == allowanceAmount) &&
            (identical(other.allowanceUnit, allowanceUnit) ||
                other.allowanceUnit == allowanceUnit) &&
            (identical(other.costTierRules, costTierRules) ||
                other.costTierRules == costTierRules) &&
            (identical(other.standingCharge, standingCharge) ||
                other.standingCharge == standingCharge) &&
            (identical(other.prepaymentAmount, prepaymentAmount) ||
                other.prepaymentAmount == prepaymentAmount) &&
            (identical(other.billingCycle, billingCycle) ||
                other.billingCycle == billingCycle) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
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
    meterId,
    allowanceAmount,
    allowanceUnit,
    costTierRules,
    standingCharge,
    prepaymentAmount,
    billingCycle,
    startDate,
    endDate,
    createdAt,
    updatedAt,
  );

  /// Create a copy of MeterContractOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterContractOutImplCopyWith<_$MeterContractOutImpl> get copyWith =>
      __$$MeterContractOutImplCopyWithImpl<_$MeterContractOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterContractOutImplToJson(this);
  }
}

abstract class _MeterContractOut implements MeterContractOut {
  const factory _MeterContractOut({
    required final String id,
    required final String meterId,
    required final double allowanceAmount,
    required final String allowanceUnit,
    final String costTierRules,
    final double standingCharge,
    final double? prepaymentAmount,
    required final BillingCycle billingCycle,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? endDate,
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
  }) = _$MeterContractOutImpl;

  factory _MeterContractOut.fromJson(Map<String, dynamic> json) =
      _$MeterContractOutImpl.fromJson;

  @override
  String get id;
  @override
  String get meterId;
  @override
  double get allowanceAmount;
  @override
  String get allowanceUnit;
  @override
  String get costTierRules;
  @override
  double get standingCharge;
  @override
  double? get prepaymentAmount;
  @override
  BillingCycle get billingCycle;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get startDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get endDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt;

  /// Create a copy of MeterContractOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterContractOutImplCopyWith<_$MeterContractOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterReadingCreate _$MeterReadingCreateFromJson(Map<String, dynamic> json) {
  return _MeterReadingCreate.fromJson(json);
}

/// @nodoc
mixin _$MeterReadingCreate {
  double get value => throw _privateConstructorUsedError;
  ReadingMode get mode => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get recordedAt => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;

  /// Serializes this MeterReadingCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterReadingCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterReadingCreateCopyWith<MeterReadingCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterReadingCreateCopyWith<$Res> {
  factory $MeterReadingCreateCopyWith(
    MeterReadingCreate value,
    $Res Function(MeterReadingCreate) then,
  ) = _$MeterReadingCreateCopyWithImpl<$Res, MeterReadingCreate>;
  @useResult
  $Res call({
    double value,
    ReadingMode mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? recordedAt,
    String notes,
  });
}

/// @nodoc
class _$MeterReadingCreateCopyWithImpl<$Res, $Val extends MeterReadingCreate>
    implements $MeterReadingCreateCopyWith<$Res> {
  _$MeterReadingCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterReadingCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? mode = null,
    Object? recordedAt = freezed,
    Object? notes = null,
  }) {
    return _then(
      _value.copyWith(
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as double,
            mode: null == mode
                ? _value.mode
                : mode // ignore: cast_nullable_to_non_nullable
                      as ReadingMode,
            recordedAt: freezed == recordedAt
                ? _value.recordedAt
                : recordedAt // ignore: cast_nullable_to_non_nullable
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
abstract class _$$MeterReadingCreateImplCopyWith<$Res>
    implements $MeterReadingCreateCopyWith<$Res> {
  factory _$$MeterReadingCreateImplCopyWith(
    _$MeterReadingCreateImpl value,
    $Res Function(_$MeterReadingCreateImpl) then,
  ) = __$$MeterReadingCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double value,
    ReadingMode mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? recordedAt,
    String notes,
  });
}

/// @nodoc
class __$$MeterReadingCreateImplCopyWithImpl<$Res>
    extends _$MeterReadingCreateCopyWithImpl<$Res, _$MeterReadingCreateImpl>
    implements _$$MeterReadingCreateImplCopyWith<$Res> {
  __$$MeterReadingCreateImplCopyWithImpl(
    _$MeterReadingCreateImpl _value,
    $Res Function(_$MeterReadingCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterReadingCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? mode = null,
    Object? recordedAt = freezed,
    Object? notes = null,
  }) {
    return _then(
      _$MeterReadingCreateImpl(
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as double,
        mode: null == mode
            ? _value.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as ReadingMode,
        recordedAt: freezed == recordedAt
            ? _value.recordedAt
            : recordedAt // ignore: cast_nullable_to_non_nullable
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
class _$MeterReadingCreateImpl implements _MeterReadingCreate {
  const _$MeterReadingCreateImpl({
    required this.value,
    required this.mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required this.recordedAt,
    this.notes = '',
  });

  factory _$MeterReadingCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterReadingCreateImplFromJson(json);

  @override
  final double value;
  @override
  final ReadingMode mode;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? recordedAt;
  @override
  @JsonKey()
  final String notes;

  @override
  String toString() {
    return 'MeterReadingCreate(value: $value, mode: $mode, recordedAt: $recordedAt, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterReadingCreateImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.recordedAt, recordedAt) ||
                other.recordedAt == recordedAt) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, mode, recordedAt, notes);

  /// Create a copy of MeterReadingCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterReadingCreateImplCopyWith<_$MeterReadingCreateImpl> get copyWith =>
      __$$MeterReadingCreateImplCopyWithImpl<_$MeterReadingCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterReadingCreateImplToJson(this);
  }
}

abstract class _MeterReadingCreate implements MeterReadingCreate {
  const factory _MeterReadingCreate({
    required final double value,
    required final ReadingMode mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required final DateTime? recordedAt,
    final String notes,
  }) = _$MeterReadingCreateImpl;

  factory _MeterReadingCreate.fromJson(Map<String, dynamic> json) =
      _$MeterReadingCreateImpl.fromJson;

  @override
  double get value;
  @override
  ReadingMode get mode;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get recordedAt;
  @override
  String get notes;

  /// Create a copy of MeterReadingCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterReadingCreateImplCopyWith<_$MeterReadingCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterReadingOut _$MeterReadingOutFromJson(Map<String, dynamic> json) {
  return _MeterReadingOut.fromJson(json);
}

/// @nodoc
mixin _$MeterReadingOut {
  String get id => throw _privateConstructorUsedError;
  String get meterId => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  ReadingMode get mode => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get recordedAt => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this MeterReadingOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterReadingOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterReadingOutCopyWith<MeterReadingOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterReadingOutCopyWith<$Res> {
  factory $MeterReadingOutCopyWith(
    MeterReadingOut value,
    $Res Function(MeterReadingOut) then,
  ) = _$MeterReadingOutCopyWithImpl<$Res, MeterReadingOut>;
  @useResult
  $Res call({
    String id,
    String meterId,
    double value,
    ReadingMode mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? recordedAt,
    String notes,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
  });
}

/// @nodoc
class _$MeterReadingOutCopyWithImpl<$Res, $Val extends MeterReadingOut>
    implements $MeterReadingOutCopyWith<$Res> {
  _$MeterReadingOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterReadingOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? meterId = null,
    Object? value = null,
    Object? mode = null,
    Object? recordedAt = freezed,
    Object? notes = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            meterId: null == meterId
                ? _value.meterId
                : meterId // ignore: cast_nullable_to_non_nullable
                      as String,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as double,
            mode: null == mode
                ? _value.mode
                : mode // ignore: cast_nullable_to_non_nullable
                      as ReadingMode,
            recordedAt: freezed == recordedAt
                ? _value.recordedAt
                : recordedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$MeterReadingOutImplCopyWith<$Res>
    implements $MeterReadingOutCopyWith<$Res> {
  factory _$$MeterReadingOutImplCopyWith(
    _$MeterReadingOutImpl value,
    $Res Function(_$MeterReadingOutImpl) then,
  ) = __$$MeterReadingOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String meterId,
    double value,
    ReadingMode mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? recordedAt,
    String notes,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$MeterReadingOutImplCopyWithImpl<$Res>
    extends _$MeterReadingOutCopyWithImpl<$Res, _$MeterReadingOutImpl>
    implements _$$MeterReadingOutImplCopyWith<$Res> {
  __$$MeterReadingOutImplCopyWithImpl(
    _$MeterReadingOutImpl _value,
    $Res Function(_$MeterReadingOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterReadingOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? meterId = null,
    Object? value = null,
    Object? mode = null,
    Object? recordedAt = freezed,
    Object? notes = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$MeterReadingOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        meterId: null == meterId
            ? _value.meterId
            : meterId // ignore: cast_nullable_to_non_nullable
                  as String,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as double,
        mode: null == mode
            ? _value.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as ReadingMode,
        recordedAt: freezed == recordedAt
            ? _value.recordedAt
            : recordedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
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
class _$MeterReadingOutImpl implements _MeterReadingOut {
  const _$MeterReadingOutImpl({
    required this.id,
    required this.meterId,
    required this.value,
    required this.mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required this.recordedAt,
    this.notes = '',
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.createdAt,
  });

  factory _$MeterReadingOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterReadingOutImplFromJson(json);

  @override
  final String id;
  @override
  final String meterId;
  @override
  final double value;
  @override
  final ReadingMode mode;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? recordedAt;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;

  @override
  String toString() {
    return 'MeterReadingOut(id: $id, meterId: $meterId, value: $value, mode: $mode, recordedAt: $recordedAt, notes: $notes, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterReadingOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.meterId, meterId) || other.meterId == meterId) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.recordedAt, recordedAt) ||
                other.recordedAt == recordedAt) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    meterId,
    value,
    mode,
    recordedAt,
    notes,
    createdAt,
  );

  /// Create a copy of MeterReadingOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterReadingOutImplCopyWith<_$MeterReadingOutImpl> get copyWith =>
      __$$MeterReadingOutImplCopyWithImpl<_$MeterReadingOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterReadingOutImplToJson(this);
  }
}

abstract class _MeterReadingOut implements MeterReadingOut {
  const factory _MeterReadingOut({
    required final String id,
    required final String meterId,
    required final double value,
    required final ReadingMode mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required final DateTime? recordedAt,
    final String notes,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? createdAt,
  }) = _$MeterReadingOutImpl;

  factory _MeterReadingOut.fromJson(Map<String, dynamic> json) =
      _$MeterReadingOutImpl.fromJson;

  @override
  String get id;
  @override
  String get meterId;
  @override
  double get value;
  @override
  ReadingMode get mode;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get recordedAt;
  @override
  String get notes;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;

  /// Create a copy of MeterReadingOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterReadingOutImplCopyWith<_$MeterReadingOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterDeviceCreate _$MeterDeviceCreateFromJson(Map<String, dynamic> json) {
  return _MeterDeviceCreate.fromJson(json);
}

/// @nodoc
mixin _$MeterDeviceCreate {
  String get name => throw _privateConstructorUsedError;
  double? get powerWatts => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;

  /// Serializes this MeterDeviceCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterDeviceCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterDeviceCreateCopyWith<MeterDeviceCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterDeviceCreateCopyWith<$Res> {
  factory $MeterDeviceCreateCopyWith(
    MeterDeviceCreate value,
    $Res Function(MeterDeviceCreate) then,
  ) = _$MeterDeviceCreateCopyWithImpl<$Res, MeterDeviceCreate>;
  @useResult
  $Res call({String name, double? powerWatts, String notes});
}

/// @nodoc
class _$MeterDeviceCreateCopyWithImpl<$Res, $Val extends MeterDeviceCreate>
    implements $MeterDeviceCreateCopyWith<$Res> {
  _$MeterDeviceCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterDeviceCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? powerWatts = freezed,
    Object? notes = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            powerWatts: freezed == powerWatts
                ? _value.powerWatts
                : powerWatts // ignore: cast_nullable_to_non_nullable
                      as double?,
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
abstract class _$$MeterDeviceCreateImplCopyWith<$Res>
    implements $MeterDeviceCreateCopyWith<$Res> {
  factory _$$MeterDeviceCreateImplCopyWith(
    _$MeterDeviceCreateImpl value,
    $Res Function(_$MeterDeviceCreateImpl) then,
  ) = __$$MeterDeviceCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, double? powerWatts, String notes});
}

/// @nodoc
class __$$MeterDeviceCreateImplCopyWithImpl<$Res>
    extends _$MeterDeviceCreateCopyWithImpl<$Res, _$MeterDeviceCreateImpl>
    implements _$$MeterDeviceCreateImplCopyWith<$Res> {
  __$$MeterDeviceCreateImplCopyWithImpl(
    _$MeterDeviceCreateImpl _value,
    $Res Function(_$MeterDeviceCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterDeviceCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? powerWatts = freezed,
    Object? notes = null,
  }) {
    return _then(
      _$MeterDeviceCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        powerWatts: freezed == powerWatts
            ? _value.powerWatts
            : powerWatts // ignore: cast_nullable_to_non_nullable
                  as double?,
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
class _$MeterDeviceCreateImpl implements _MeterDeviceCreate {
  const _$MeterDeviceCreateImpl({
    required this.name,
    this.powerWatts,
    this.notes = '',
  });

  factory _$MeterDeviceCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterDeviceCreateImplFromJson(json);

  @override
  final String name;
  @override
  final double? powerWatts;
  @override
  @JsonKey()
  final String notes;

  @override
  String toString() {
    return 'MeterDeviceCreate(name: $name, powerWatts: $powerWatts, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterDeviceCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.powerWatts, powerWatts) ||
                other.powerWatts == powerWatts) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, powerWatts, notes);

  /// Create a copy of MeterDeviceCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterDeviceCreateImplCopyWith<_$MeterDeviceCreateImpl> get copyWith =>
      __$$MeterDeviceCreateImplCopyWithImpl<_$MeterDeviceCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterDeviceCreateImplToJson(this);
  }
}

abstract class _MeterDeviceCreate implements MeterDeviceCreate {
  const factory _MeterDeviceCreate({
    required final String name,
    final double? powerWatts,
    final String notes,
  }) = _$MeterDeviceCreateImpl;

  factory _MeterDeviceCreate.fromJson(Map<String, dynamic> json) =
      _$MeterDeviceCreateImpl.fromJson;

  @override
  String get name;
  @override
  double? get powerWatts;
  @override
  String get notes;

  /// Create a copy of MeterDeviceCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterDeviceCreateImplCopyWith<_$MeterDeviceCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterDeviceUpdate _$MeterDeviceUpdateFromJson(Map<String, dynamic> json) {
  return _MeterDeviceUpdate.fromJson(json);
}

/// @nodoc
mixin _$MeterDeviceUpdate {
  String? get name => throw _privateConstructorUsedError;
  double? get powerWatts => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this MeterDeviceUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterDeviceUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterDeviceUpdateCopyWith<MeterDeviceUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterDeviceUpdateCopyWith<$Res> {
  factory $MeterDeviceUpdateCopyWith(
    MeterDeviceUpdate value,
    $Res Function(MeterDeviceUpdate) then,
  ) = _$MeterDeviceUpdateCopyWithImpl<$Res, MeterDeviceUpdate>;
  @useResult
  $Res call({String? name, double? powerWatts, String? notes});
}

/// @nodoc
class _$MeterDeviceUpdateCopyWithImpl<$Res, $Val extends MeterDeviceUpdate>
    implements $MeterDeviceUpdateCopyWith<$Res> {
  _$MeterDeviceUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterDeviceUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? powerWatts = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            powerWatts: freezed == powerWatts
                ? _value.powerWatts
                : powerWatts // ignore: cast_nullable_to_non_nullable
                      as double?,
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
abstract class _$$MeterDeviceUpdateImplCopyWith<$Res>
    implements $MeterDeviceUpdateCopyWith<$Res> {
  factory _$$MeterDeviceUpdateImplCopyWith(
    _$MeterDeviceUpdateImpl value,
    $Res Function(_$MeterDeviceUpdateImpl) then,
  ) = __$$MeterDeviceUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? name, double? powerWatts, String? notes});
}

/// @nodoc
class __$$MeterDeviceUpdateImplCopyWithImpl<$Res>
    extends _$MeterDeviceUpdateCopyWithImpl<$Res, _$MeterDeviceUpdateImpl>
    implements _$$MeterDeviceUpdateImplCopyWith<$Res> {
  __$$MeterDeviceUpdateImplCopyWithImpl(
    _$MeterDeviceUpdateImpl _value,
    $Res Function(_$MeterDeviceUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterDeviceUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? powerWatts = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$MeterDeviceUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        powerWatts: freezed == powerWatts
            ? _value.powerWatts
            : powerWatts // ignore: cast_nullable_to_non_nullable
                  as double?,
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
class _$MeterDeviceUpdateImpl implements _MeterDeviceUpdate {
  const _$MeterDeviceUpdateImpl({this.name, this.powerWatts, this.notes});

  factory _$MeterDeviceUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterDeviceUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  final double? powerWatts;
  @override
  final String? notes;

  @override
  String toString() {
    return 'MeterDeviceUpdate(name: $name, powerWatts: $powerWatts, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterDeviceUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.powerWatts, powerWatts) ||
                other.powerWatts == powerWatts) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, powerWatts, notes);

  /// Create a copy of MeterDeviceUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterDeviceUpdateImplCopyWith<_$MeterDeviceUpdateImpl> get copyWith =>
      __$$MeterDeviceUpdateImplCopyWithImpl<_$MeterDeviceUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterDeviceUpdateImplToJson(this);
  }
}

abstract class _MeterDeviceUpdate implements MeterDeviceUpdate {
  const factory _MeterDeviceUpdate({
    final String? name,
    final double? powerWatts,
    final String? notes,
  }) = _$MeterDeviceUpdateImpl;

  factory _MeterDeviceUpdate.fromJson(Map<String, dynamic> json) =
      _$MeterDeviceUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  double? get powerWatts;
  @override
  String? get notes;

  /// Create a copy of MeterDeviceUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterDeviceUpdateImplCopyWith<_$MeterDeviceUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterDeviceOut _$MeterDeviceOutFromJson(Map<String, dynamic> json) {
  return _MeterDeviceOut.fromJson(json);
}

/// @nodoc
mixin _$MeterDeviceOut {
  String get id => throw _privateConstructorUsedError;
  String get meterId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double? get powerWatts => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this MeterDeviceOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterDeviceOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterDeviceOutCopyWith<MeterDeviceOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterDeviceOutCopyWith<$Res> {
  factory $MeterDeviceOutCopyWith(
    MeterDeviceOut value,
    $Res Function(MeterDeviceOut) then,
  ) = _$MeterDeviceOutCopyWithImpl<$Res, MeterDeviceOut>;
  @useResult
  $Res call({
    String id,
    String meterId,
    String name,
    double? powerWatts,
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
class _$MeterDeviceOutCopyWithImpl<$Res, $Val extends MeterDeviceOut>
    implements $MeterDeviceOutCopyWith<$Res> {
  _$MeterDeviceOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterDeviceOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? meterId = null,
    Object? name = null,
    Object? powerWatts = freezed,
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
            meterId: null == meterId
                ? _value.meterId
                : meterId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            powerWatts: freezed == powerWatts
                ? _value.powerWatts
                : powerWatts // ignore: cast_nullable_to_non_nullable
                      as double?,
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
abstract class _$$MeterDeviceOutImplCopyWith<$Res>
    implements $MeterDeviceOutCopyWith<$Res> {
  factory _$$MeterDeviceOutImplCopyWith(
    _$MeterDeviceOutImpl value,
    $Res Function(_$MeterDeviceOutImpl) then,
  ) = __$$MeterDeviceOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String meterId,
    String name,
    double? powerWatts,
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
class __$$MeterDeviceOutImplCopyWithImpl<$Res>
    extends _$MeterDeviceOutCopyWithImpl<$Res, _$MeterDeviceOutImpl>
    implements _$$MeterDeviceOutImplCopyWith<$Res> {
  __$$MeterDeviceOutImplCopyWithImpl(
    _$MeterDeviceOutImpl _value,
    $Res Function(_$MeterDeviceOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterDeviceOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? meterId = null,
    Object? name = null,
    Object? powerWatts = freezed,
    Object? notes = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$MeterDeviceOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        meterId: null == meterId
            ? _value.meterId
            : meterId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        powerWatts: freezed == powerWatts
            ? _value.powerWatts
            : powerWatts // ignore: cast_nullable_to_non_nullable
                  as double?,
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
class _$MeterDeviceOutImpl implements _MeterDeviceOut {
  const _$MeterDeviceOutImpl({
    required this.id,
    required this.meterId,
    required this.name,
    this.powerWatts,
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

  factory _$MeterDeviceOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterDeviceOutImplFromJson(json);

  @override
  final String id;
  @override
  final String meterId;
  @override
  final String name;
  @override
  final double? powerWatts;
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
    return 'MeterDeviceOut(id: $id, meterId: $meterId, name: $name, powerWatts: $powerWatts, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterDeviceOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.meterId, meterId) || other.meterId == meterId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.powerWatts, powerWatts) ||
                other.powerWatts == powerWatts) &&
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
    meterId,
    name,
    powerWatts,
    notes,
    createdAt,
    updatedAt,
  );

  /// Create a copy of MeterDeviceOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterDeviceOutImplCopyWith<_$MeterDeviceOutImpl> get copyWith =>
      __$$MeterDeviceOutImplCopyWithImpl<_$MeterDeviceOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterDeviceOutImplToJson(this);
  }
}

abstract class _MeterDeviceOut implements MeterDeviceOut {
  const factory _MeterDeviceOut({
    required final String id,
    required final String meterId,
    required final String name,
    final double? powerWatts,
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
  }) = _$MeterDeviceOutImpl;

  factory _MeterDeviceOut.fromJson(Map<String, dynamic> json) =
      _$MeterDeviceOutImpl.fromJson;

  @override
  String get id;
  @override
  String get meterId;
  @override
  String get name;
  @override
  double? get powerWatts;
  @override
  String get notes;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt;

  /// Create a copy of MeterDeviceOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterDeviceOutImplCopyWith<_$MeterDeviceOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CostEngineOut _$CostEngineOutFromJson(Map<String, dynamic> json) {
  return _CostEngineOut.fromJson(json);
}

/// @nodoc
mixin _$CostEngineOut {
  String get meterId => throw _privateConstructorUsedError;
  double get consumptionToDate => throw _privateConstructorUsedError;
  double get costToDate => throw _privateConstructorUsedError;
  double? get prepaymentBalance => throw _privateConstructorUsedError;
  double? get projectedEndBalance => throw _privateConstructorUsedError;
  int get projectedDaysRemaining => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get periodStart => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get periodEnd => throw _privateConstructorUsedError;

  /// Serializes this CostEngineOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CostEngineOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CostEngineOutCopyWith<CostEngineOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CostEngineOutCopyWith<$Res> {
  factory $CostEngineOutCopyWith(
    CostEngineOut value,
    $Res Function(CostEngineOut) then,
  ) = _$CostEngineOutCopyWithImpl<$Res, CostEngineOut>;
  @useResult
  $Res call({
    String meterId,
    double consumptionToDate,
    double costToDate,
    double? prepaymentBalance,
    double? projectedEndBalance,
    int projectedDaysRemaining,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? periodStart,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? periodEnd,
  });
}

/// @nodoc
class _$CostEngineOutCopyWithImpl<$Res, $Val extends CostEngineOut>
    implements $CostEngineOutCopyWith<$Res> {
  _$CostEngineOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CostEngineOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meterId = null,
    Object? consumptionToDate = null,
    Object? costToDate = null,
    Object? prepaymentBalance = freezed,
    Object? projectedEndBalance = freezed,
    Object? projectedDaysRemaining = null,
    Object? periodStart = freezed,
    Object? periodEnd = freezed,
  }) {
    return _then(
      _value.copyWith(
            meterId: null == meterId
                ? _value.meterId
                : meterId // ignore: cast_nullable_to_non_nullable
                      as String,
            consumptionToDate: null == consumptionToDate
                ? _value.consumptionToDate
                : consumptionToDate // ignore: cast_nullable_to_non_nullable
                      as double,
            costToDate: null == costToDate
                ? _value.costToDate
                : costToDate // ignore: cast_nullable_to_non_nullable
                      as double,
            prepaymentBalance: freezed == prepaymentBalance
                ? _value.prepaymentBalance
                : prepaymentBalance // ignore: cast_nullable_to_non_nullable
                      as double?,
            projectedEndBalance: freezed == projectedEndBalance
                ? _value.projectedEndBalance
                : projectedEndBalance // ignore: cast_nullable_to_non_nullable
                      as double?,
            projectedDaysRemaining: null == projectedDaysRemaining
                ? _value.projectedDaysRemaining
                : projectedDaysRemaining // ignore: cast_nullable_to_non_nullable
                      as int,
            periodStart: freezed == periodStart
                ? _value.periodStart
                : periodStart // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            periodEnd: freezed == periodEnd
                ? _value.periodEnd
                : periodEnd // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CostEngineOutImplCopyWith<$Res>
    implements $CostEngineOutCopyWith<$Res> {
  factory _$$CostEngineOutImplCopyWith(
    _$CostEngineOutImpl value,
    $Res Function(_$CostEngineOutImpl) then,
  ) = __$$CostEngineOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String meterId,
    double consumptionToDate,
    double costToDate,
    double? prepaymentBalance,
    double? projectedEndBalance,
    int projectedDaysRemaining,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? periodStart,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? periodEnd,
  });
}

/// @nodoc
class __$$CostEngineOutImplCopyWithImpl<$Res>
    extends _$CostEngineOutCopyWithImpl<$Res, _$CostEngineOutImpl>
    implements _$$CostEngineOutImplCopyWith<$Res> {
  __$$CostEngineOutImplCopyWithImpl(
    _$CostEngineOutImpl _value,
    $Res Function(_$CostEngineOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CostEngineOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meterId = null,
    Object? consumptionToDate = null,
    Object? costToDate = null,
    Object? prepaymentBalance = freezed,
    Object? projectedEndBalance = freezed,
    Object? projectedDaysRemaining = null,
    Object? periodStart = freezed,
    Object? periodEnd = freezed,
  }) {
    return _then(
      _$CostEngineOutImpl(
        meterId: null == meterId
            ? _value.meterId
            : meterId // ignore: cast_nullable_to_non_nullable
                  as String,
        consumptionToDate: null == consumptionToDate
            ? _value.consumptionToDate
            : consumptionToDate // ignore: cast_nullable_to_non_nullable
                  as double,
        costToDate: null == costToDate
            ? _value.costToDate
            : costToDate // ignore: cast_nullable_to_non_nullable
                  as double,
        prepaymentBalance: freezed == prepaymentBalance
            ? _value.prepaymentBalance
            : prepaymentBalance // ignore: cast_nullable_to_non_nullable
                  as double?,
        projectedEndBalance: freezed == projectedEndBalance
            ? _value.projectedEndBalance
            : projectedEndBalance // ignore: cast_nullable_to_non_nullable
                  as double?,
        projectedDaysRemaining: null == projectedDaysRemaining
            ? _value.projectedDaysRemaining
            : projectedDaysRemaining // ignore: cast_nullable_to_non_nullable
                  as int,
        periodStart: freezed == periodStart
            ? _value.periodStart
            : periodStart // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        periodEnd: freezed == periodEnd
            ? _value.periodEnd
            : periodEnd // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CostEngineOutImpl implements _CostEngineOut {
  const _$CostEngineOutImpl({
    required this.meterId,
    this.consumptionToDate = 0.0,
    this.costToDate = 0.0,
    this.prepaymentBalance,
    this.projectedEndBalance,
    this.projectedDaysRemaining = 0,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.periodStart,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.periodEnd,
  });

  factory _$CostEngineOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$CostEngineOutImplFromJson(json);

  @override
  final String meterId;
  @override
  @JsonKey()
  final double consumptionToDate;
  @override
  @JsonKey()
  final double costToDate;
  @override
  final double? prepaymentBalance;
  @override
  final double? projectedEndBalance;
  @override
  @JsonKey()
  final int projectedDaysRemaining;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? periodStart;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? periodEnd;

  @override
  String toString() {
    return 'CostEngineOut(meterId: $meterId, consumptionToDate: $consumptionToDate, costToDate: $costToDate, prepaymentBalance: $prepaymentBalance, projectedEndBalance: $projectedEndBalance, projectedDaysRemaining: $projectedDaysRemaining, periodStart: $periodStart, periodEnd: $periodEnd)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CostEngineOutImpl &&
            (identical(other.meterId, meterId) || other.meterId == meterId) &&
            (identical(other.consumptionToDate, consumptionToDate) ||
                other.consumptionToDate == consumptionToDate) &&
            (identical(other.costToDate, costToDate) ||
                other.costToDate == costToDate) &&
            (identical(other.prepaymentBalance, prepaymentBalance) ||
                other.prepaymentBalance == prepaymentBalance) &&
            (identical(other.projectedEndBalance, projectedEndBalance) ||
                other.projectedEndBalance == projectedEndBalance) &&
            (identical(other.projectedDaysRemaining, projectedDaysRemaining) ||
                other.projectedDaysRemaining == projectedDaysRemaining) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.periodEnd, periodEnd) ||
                other.periodEnd == periodEnd));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    meterId,
    consumptionToDate,
    costToDate,
    prepaymentBalance,
    projectedEndBalance,
    projectedDaysRemaining,
    periodStart,
    periodEnd,
  );

  /// Create a copy of CostEngineOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CostEngineOutImplCopyWith<_$CostEngineOutImpl> get copyWith =>
      __$$CostEngineOutImplCopyWithImpl<_$CostEngineOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CostEngineOutImplToJson(this);
  }
}

abstract class _CostEngineOut implements CostEngineOut {
  const factory _CostEngineOut({
    required final String meterId,
    final double consumptionToDate,
    final double costToDate,
    final double? prepaymentBalance,
    final double? projectedEndBalance,
    final int projectedDaysRemaining,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? periodStart,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? periodEnd,
  }) = _$CostEngineOutImpl;

  factory _CostEngineOut.fromJson(Map<String, dynamic> json) =
      _$CostEngineOutImpl.fromJson;

  @override
  String get meterId;
  @override
  double get consumptionToDate;
  @override
  double get costToDate;
  @override
  double? get prepaymentBalance;
  @override
  double? get projectedEndBalance;
  @override
  int get projectedDaysRemaining;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get periodStart;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get periodEnd;

  /// Create a copy of CostEngineOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CostEngineOutImplCopyWith<_$CostEngineOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AnnotatedReading _$AnnotatedReadingFromJson(Map<String, dynamic> json) {
  return _AnnotatedReading.fromJson(json);
}

/// @nodoc
mixin _$AnnotatedReading {
  String get id => throw _privateConstructorUsedError;
  String get meterId => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  ReadingMode get mode => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get recordedAt => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  bool get isAnomaly => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this AnnotatedReading to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnnotatedReading
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnnotatedReadingCopyWith<AnnotatedReading> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnnotatedReadingCopyWith<$Res> {
  factory $AnnotatedReadingCopyWith(
    AnnotatedReading value,
    $Res Function(AnnotatedReading) then,
  ) = _$AnnotatedReadingCopyWithImpl<$Res, AnnotatedReading>;
  @useResult
  $Res call({
    String id,
    String meterId,
    double value,
    ReadingMode mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? recordedAt,
    String notes,
    bool isAnomaly,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
  });
}

/// @nodoc
class _$AnnotatedReadingCopyWithImpl<$Res, $Val extends AnnotatedReading>
    implements $AnnotatedReadingCopyWith<$Res> {
  _$AnnotatedReadingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnnotatedReading
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? meterId = null,
    Object? value = null,
    Object? mode = null,
    Object? recordedAt = freezed,
    Object? notes = null,
    Object? isAnomaly = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            meterId: null == meterId
                ? _value.meterId
                : meterId // ignore: cast_nullable_to_non_nullable
                      as String,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as double,
            mode: null == mode
                ? _value.mode
                : mode // ignore: cast_nullable_to_non_nullable
                      as ReadingMode,
            recordedAt: freezed == recordedAt
                ? _value.recordedAt
                : recordedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            isAnomaly: null == isAnomaly
                ? _value.isAnomaly
                : isAnomaly // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$AnnotatedReadingImplCopyWith<$Res>
    implements $AnnotatedReadingCopyWith<$Res> {
  factory _$$AnnotatedReadingImplCopyWith(
    _$AnnotatedReadingImpl value,
    $Res Function(_$AnnotatedReadingImpl) then,
  ) = __$$AnnotatedReadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String meterId,
    double value,
    ReadingMode mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? recordedAt,
    String notes,
    bool isAnomaly,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$AnnotatedReadingImplCopyWithImpl<$Res>
    extends _$AnnotatedReadingCopyWithImpl<$Res, _$AnnotatedReadingImpl>
    implements _$$AnnotatedReadingImplCopyWith<$Res> {
  __$$AnnotatedReadingImplCopyWithImpl(
    _$AnnotatedReadingImpl _value,
    $Res Function(_$AnnotatedReadingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AnnotatedReading
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? meterId = null,
    Object? value = null,
    Object? mode = null,
    Object? recordedAt = freezed,
    Object? notes = null,
    Object? isAnomaly = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$AnnotatedReadingImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        meterId: null == meterId
            ? _value.meterId
            : meterId // ignore: cast_nullable_to_non_nullable
                  as String,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as double,
        mode: null == mode
            ? _value.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as ReadingMode,
        recordedAt: freezed == recordedAt
            ? _value.recordedAt
            : recordedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        isAnomaly: null == isAnomaly
            ? _value.isAnomaly
            : isAnomaly // ignore: cast_nullable_to_non_nullable
                  as bool,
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
class _$AnnotatedReadingImpl implements _AnnotatedReading {
  const _$AnnotatedReadingImpl({
    required this.id,
    required this.meterId,
    required this.value,
    required this.mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.recordedAt,
    this.notes = '',
    this.isAnomaly = false,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.createdAt,
  });

  factory _$AnnotatedReadingImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnnotatedReadingImplFromJson(json);

  @override
  final String id;
  @override
  final String meterId;
  @override
  final double value;
  @override
  final ReadingMode mode;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? recordedAt;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey()
  final bool isAnomaly;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;

  @override
  String toString() {
    return 'AnnotatedReading(id: $id, meterId: $meterId, value: $value, mode: $mode, recordedAt: $recordedAt, notes: $notes, isAnomaly: $isAnomaly, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnnotatedReadingImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.meterId, meterId) || other.meterId == meterId) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.recordedAt, recordedAt) ||
                other.recordedAt == recordedAt) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.isAnomaly, isAnomaly) ||
                other.isAnomaly == isAnomaly) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    meterId,
    value,
    mode,
    recordedAt,
    notes,
    isAnomaly,
    createdAt,
  );

  /// Create a copy of AnnotatedReading
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnnotatedReadingImplCopyWith<_$AnnotatedReadingImpl> get copyWith =>
      __$$AnnotatedReadingImplCopyWithImpl<_$AnnotatedReadingImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AnnotatedReadingImplToJson(this);
  }
}

abstract class _AnnotatedReading implements AnnotatedReading {
  const factory _AnnotatedReading({
    required final String id,
    required final String meterId,
    required final double value,
    required final ReadingMode mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? recordedAt,
    final String notes,
    final bool isAnomaly,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? createdAt,
  }) = _$AnnotatedReadingImpl;

  factory _AnnotatedReading.fromJson(Map<String, dynamic> json) =
      _$AnnotatedReadingImpl.fromJson;

  @override
  String get id;
  @override
  String get meterId;
  @override
  double get value;
  @override
  ReadingMode get mode;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get recordedAt;
  @override
  String get notes;
  @override
  bool get isAnomaly;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;

  /// Create a copy of AnnotatedReading
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnnotatedReadingImplCopyWith<_$AnnotatedReadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterStatsOut _$MeterStatsOutFromJson(Map<String, dynamic> json) {
  return _MeterStatsOut.fromJson(json);
}

/// @nodoc
mixin _$MeterStatsOut {
  String get meterId => throw _privateConstructorUsedError;
  MeterStatsPeriod get period => throw _privateConstructorUsedError;
  List<AnnotatedReading> get readings => throw _privateConstructorUsedError;
  double get totalConsumption => throw _privateConstructorUsedError;
  double get averagePerDay => throw _privateConstructorUsedError;
  int get anomalyCount => throw _privateConstructorUsedError;

  /// Serializes this MeterStatsOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterStatsOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterStatsOutCopyWith<MeterStatsOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterStatsOutCopyWith<$Res> {
  factory $MeterStatsOutCopyWith(
    MeterStatsOut value,
    $Res Function(MeterStatsOut) then,
  ) = _$MeterStatsOutCopyWithImpl<$Res, MeterStatsOut>;
  @useResult
  $Res call({
    String meterId,
    MeterStatsPeriod period,
    List<AnnotatedReading> readings,
    double totalConsumption,
    double averagePerDay,
    int anomalyCount,
  });
}

/// @nodoc
class _$MeterStatsOutCopyWithImpl<$Res, $Val extends MeterStatsOut>
    implements $MeterStatsOutCopyWith<$Res> {
  _$MeterStatsOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterStatsOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meterId = null,
    Object? period = null,
    Object? readings = null,
    Object? totalConsumption = null,
    Object? averagePerDay = null,
    Object? anomalyCount = null,
  }) {
    return _then(
      _value.copyWith(
            meterId: null == meterId
                ? _value.meterId
                : meterId // ignore: cast_nullable_to_non_nullable
                      as String,
            period: null == period
                ? _value.period
                : period // ignore: cast_nullable_to_non_nullable
                      as MeterStatsPeriod,
            readings: null == readings
                ? _value.readings
                : readings // ignore: cast_nullable_to_non_nullable
                      as List<AnnotatedReading>,
            totalConsumption: null == totalConsumption
                ? _value.totalConsumption
                : totalConsumption // ignore: cast_nullable_to_non_nullable
                      as double,
            averagePerDay: null == averagePerDay
                ? _value.averagePerDay
                : averagePerDay // ignore: cast_nullable_to_non_nullable
                      as double,
            anomalyCount: null == anomalyCount
                ? _value.anomalyCount
                : anomalyCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MeterStatsOutImplCopyWith<$Res>
    implements $MeterStatsOutCopyWith<$Res> {
  factory _$$MeterStatsOutImplCopyWith(
    _$MeterStatsOutImpl value,
    $Res Function(_$MeterStatsOutImpl) then,
  ) = __$$MeterStatsOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String meterId,
    MeterStatsPeriod period,
    List<AnnotatedReading> readings,
    double totalConsumption,
    double averagePerDay,
    int anomalyCount,
  });
}

/// @nodoc
class __$$MeterStatsOutImplCopyWithImpl<$Res>
    extends _$MeterStatsOutCopyWithImpl<$Res, _$MeterStatsOutImpl>
    implements _$$MeterStatsOutImplCopyWith<$Res> {
  __$$MeterStatsOutImplCopyWithImpl(
    _$MeterStatsOutImpl _value,
    $Res Function(_$MeterStatsOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterStatsOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meterId = null,
    Object? period = null,
    Object? readings = null,
    Object? totalConsumption = null,
    Object? averagePerDay = null,
    Object? anomalyCount = null,
  }) {
    return _then(
      _$MeterStatsOutImpl(
        meterId: null == meterId
            ? _value.meterId
            : meterId // ignore: cast_nullable_to_non_nullable
                  as String,
        period: null == period
            ? _value.period
            : period // ignore: cast_nullable_to_non_nullable
                  as MeterStatsPeriod,
        readings: null == readings
            ? _value._readings
            : readings // ignore: cast_nullable_to_non_nullable
                  as List<AnnotatedReading>,
        totalConsumption: null == totalConsumption
            ? _value.totalConsumption
            : totalConsumption // ignore: cast_nullable_to_non_nullable
                  as double,
        averagePerDay: null == averagePerDay
            ? _value.averagePerDay
            : averagePerDay // ignore: cast_nullable_to_non_nullable
                  as double,
        anomalyCount: null == anomalyCount
            ? _value.anomalyCount
            : anomalyCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MeterStatsOutImpl implements _MeterStatsOut {
  const _$MeterStatsOutImpl({
    required this.meterId,
    required this.period,
    final List<AnnotatedReading> readings = const [],
    this.totalConsumption = 0.0,
    this.averagePerDay = 0.0,
    this.anomalyCount = 0,
  }) : _readings = readings;

  factory _$MeterStatsOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterStatsOutImplFromJson(json);

  @override
  final String meterId;
  @override
  final MeterStatsPeriod period;
  final List<AnnotatedReading> _readings;
  @override
  @JsonKey()
  List<AnnotatedReading> get readings {
    if (_readings is EqualUnmodifiableListView) return _readings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_readings);
  }

  @override
  @JsonKey()
  final double totalConsumption;
  @override
  @JsonKey()
  final double averagePerDay;
  @override
  @JsonKey()
  final int anomalyCount;

  @override
  String toString() {
    return 'MeterStatsOut(meterId: $meterId, period: $period, readings: $readings, totalConsumption: $totalConsumption, averagePerDay: $averagePerDay, anomalyCount: $anomalyCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterStatsOutImpl &&
            (identical(other.meterId, meterId) || other.meterId == meterId) &&
            (identical(other.period, period) || other.period == period) &&
            const DeepCollectionEquality().equals(other._readings, _readings) &&
            (identical(other.totalConsumption, totalConsumption) ||
                other.totalConsumption == totalConsumption) &&
            (identical(other.averagePerDay, averagePerDay) ||
                other.averagePerDay == averagePerDay) &&
            (identical(other.anomalyCount, anomalyCount) ||
                other.anomalyCount == anomalyCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    meterId,
    period,
    const DeepCollectionEquality().hash(_readings),
    totalConsumption,
    averagePerDay,
    anomalyCount,
  );

  /// Create a copy of MeterStatsOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterStatsOutImplCopyWith<_$MeterStatsOutImpl> get copyWith =>
      __$$MeterStatsOutImplCopyWithImpl<_$MeterStatsOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterStatsOutImplToJson(this);
  }
}

abstract class _MeterStatsOut implements MeterStatsOut {
  const factory _MeterStatsOut({
    required final String meterId,
    required final MeterStatsPeriod period,
    final List<AnnotatedReading> readings,
    final double totalConsumption,
    final double averagePerDay,
    final int anomalyCount,
  }) = _$MeterStatsOutImpl;

  factory _MeterStatsOut.fromJson(Map<String, dynamic> json) =
      _$MeterStatsOutImpl.fromJson;

  @override
  String get meterId;
  @override
  MeterStatsPeriod get period;
  @override
  List<AnnotatedReading> get readings;
  @override
  double get totalConsumption;
  @override
  double get averagePerDay;
  @override
  int get anomalyCount;

  /// Create a copy of MeterStatsOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterStatsOutImplCopyWith<_$MeterStatsOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HaDeviceBreakdown _$HaDeviceBreakdownFromJson(Map<String, dynamic> json) {
  return _HaDeviceBreakdown.fromJson(json);
}

/// @nodoc
mixin _$HaDeviceBreakdown {
  String get deviceName => throw _privateConstructorUsedError;
  double get consumptionKwh => throw _privateConstructorUsedError;
  double get costEstimate => throw _privateConstructorUsedError;
  double get percentageShare => throw _privateConstructorUsedError;

  /// Serializes this HaDeviceBreakdown to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HaDeviceBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HaDeviceBreakdownCopyWith<HaDeviceBreakdown> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HaDeviceBreakdownCopyWith<$Res> {
  factory $HaDeviceBreakdownCopyWith(
    HaDeviceBreakdown value,
    $Res Function(HaDeviceBreakdown) then,
  ) = _$HaDeviceBreakdownCopyWithImpl<$Res, HaDeviceBreakdown>;
  @useResult
  $Res call({
    String deviceName,
    double consumptionKwh,
    double costEstimate,
    double percentageShare,
  });
}

/// @nodoc
class _$HaDeviceBreakdownCopyWithImpl<$Res, $Val extends HaDeviceBreakdown>
    implements $HaDeviceBreakdownCopyWith<$Res> {
  _$HaDeviceBreakdownCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HaDeviceBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceName = null,
    Object? consumptionKwh = null,
    Object? costEstimate = null,
    Object? percentageShare = null,
  }) {
    return _then(
      _value.copyWith(
            deviceName: null == deviceName
                ? _value.deviceName
                : deviceName // ignore: cast_nullable_to_non_nullable
                      as String,
            consumptionKwh: null == consumptionKwh
                ? _value.consumptionKwh
                : consumptionKwh // ignore: cast_nullable_to_non_nullable
                      as double,
            costEstimate: null == costEstimate
                ? _value.costEstimate
                : costEstimate // ignore: cast_nullable_to_non_nullable
                      as double,
            percentageShare: null == percentageShare
                ? _value.percentageShare
                : percentageShare // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HaDeviceBreakdownImplCopyWith<$Res>
    implements $HaDeviceBreakdownCopyWith<$Res> {
  factory _$$HaDeviceBreakdownImplCopyWith(
    _$HaDeviceBreakdownImpl value,
    $Res Function(_$HaDeviceBreakdownImpl) then,
  ) = __$$HaDeviceBreakdownImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String deviceName,
    double consumptionKwh,
    double costEstimate,
    double percentageShare,
  });
}

/// @nodoc
class __$$HaDeviceBreakdownImplCopyWithImpl<$Res>
    extends _$HaDeviceBreakdownCopyWithImpl<$Res, _$HaDeviceBreakdownImpl>
    implements _$$HaDeviceBreakdownImplCopyWith<$Res> {
  __$$HaDeviceBreakdownImplCopyWithImpl(
    _$HaDeviceBreakdownImpl _value,
    $Res Function(_$HaDeviceBreakdownImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HaDeviceBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceName = null,
    Object? consumptionKwh = null,
    Object? costEstimate = null,
    Object? percentageShare = null,
  }) {
    return _then(
      _$HaDeviceBreakdownImpl(
        deviceName: null == deviceName
            ? _value.deviceName
            : deviceName // ignore: cast_nullable_to_non_nullable
                  as String,
        consumptionKwh: null == consumptionKwh
            ? _value.consumptionKwh
            : consumptionKwh // ignore: cast_nullable_to_non_nullable
                  as double,
        costEstimate: null == costEstimate
            ? _value.costEstimate
            : costEstimate // ignore: cast_nullable_to_non_nullable
                  as double,
        percentageShare: null == percentageShare
            ? _value.percentageShare
            : percentageShare // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$HaDeviceBreakdownImpl implements _HaDeviceBreakdown {
  const _$HaDeviceBreakdownImpl({
    required this.deviceName,
    this.consumptionKwh = 0.0,
    this.costEstimate = 0.0,
    this.percentageShare = 0.0,
  });

  factory _$HaDeviceBreakdownImpl.fromJson(Map<String, dynamic> json) =>
      _$$HaDeviceBreakdownImplFromJson(json);

  @override
  final String deviceName;
  @override
  @JsonKey()
  final double consumptionKwh;
  @override
  @JsonKey()
  final double costEstimate;
  @override
  @JsonKey()
  final double percentageShare;

  @override
  String toString() {
    return 'HaDeviceBreakdown(deviceName: $deviceName, consumptionKwh: $consumptionKwh, costEstimate: $costEstimate, percentageShare: $percentageShare)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HaDeviceBreakdownImpl &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.consumptionKwh, consumptionKwh) ||
                other.consumptionKwh == consumptionKwh) &&
            (identical(other.costEstimate, costEstimate) ||
                other.costEstimate == costEstimate) &&
            (identical(other.percentageShare, percentageShare) ||
                other.percentageShare == percentageShare));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    deviceName,
    consumptionKwh,
    costEstimate,
    percentageShare,
  );

  /// Create a copy of HaDeviceBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HaDeviceBreakdownImplCopyWith<_$HaDeviceBreakdownImpl> get copyWith =>
      __$$HaDeviceBreakdownImplCopyWithImpl<_$HaDeviceBreakdownImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$HaDeviceBreakdownImplToJson(this);
  }
}

abstract class _HaDeviceBreakdown implements HaDeviceBreakdown {
  const factory _HaDeviceBreakdown({
    required final String deviceName,
    final double consumptionKwh,
    final double costEstimate,
    final double percentageShare,
  }) = _$HaDeviceBreakdownImpl;

  factory _HaDeviceBreakdown.fromJson(Map<String, dynamic> json) =
      _$HaDeviceBreakdownImpl.fromJson;

  @override
  String get deviceName;
  @override
  double get consumptionKwh;
  @override
  double get costEstimate;
  @override
  double get percentageShare;

  /// Create a copy of HaDeviceBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HaDeviceBreakdownImplCopyWith<_$HaDeviceBreakdownImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HaIngestionOut _$HaIngestionOutFromJson(Map<String, dynamic> json) {
  return _HaIngestionOut.fromJson(json);
}

/// @nodoc
mixin _$HaIngestionOut {
  String get meterId => throw _privateConstructorUsedError;
  List<HaDeviceBreakdown> get devices => throw _privateConstructorUsedError;

  /// Serializes this HaIngestionOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HaIngestionOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HaIngestionOutCopyWith<HaIngestionOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HaIngestionOutCopyWith<$Res> {
  factory $HaIngestionOutCopyWith(
    HaIngestionOut value,
    $Res Function(HaIngestionOut) then,
  ) = _$HaIngestionOutCopyWithImpl<$Res, HaIngestionOut>;
  @useResult
  $Res call({String meterId, List<HaDeviceBreakdown> devices});
}

/// @nodoc
class _$HaIngestionOutCopyWithImpl<$Res, $Val extends HaIngestionOut>
    implements $HaIngestionOutCopyWith<$Res> {
  _$HaIngestionOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HaIngestionOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? meterId = null, Object? devices = null}) {
    return _then(
      _value.copyWith(
            meterId: null == meterId
                ? _value.meterId
                : meterId // ignore: cast_nullable_to_non_nullable
                      as String,
            devices: null == devices
                ? _value.devices
                : devices // ignore: cast_nullable_to_non_nullable
                      as List<HaDeviceBreakdown>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HaIngestionOutImplCopyWith<$Res>
    implements $HaIngestionOutCopyWith<$Res> {
  factory _$$HaIngestionOutImplCopyWith(
    _$HaIngestionOutImpl value,
    $Res Function(_$HaIngestionOutImpl) then,
  ) = __$$HaIngestionOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String meterId, List<HaDeviceBreakdown> devices});
}

/// @nodoc
class __$$HaIngestionOutImplCopyWithImpl<$Res>
    extends _$HaIngestionOutCopyWithImpl<$Res, _$HaIngestionOutImpl>
    implements _$$HaIngestionOutImplCopyWith<$Res> {
  __$$HaIngestionOutImplCopyWithImpl(
    _$HaIngestionOutImpl _value,
    $Res Function(_$HaIngestionOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HaIngestionOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? meterId = null, Object? devices = null}) {
    return _then(
      _$HaIngestionOutImpl(
        meterId: null == meterId
            ? _value.meterId
            : meterId // ignore: cast_nullable_to_non_nullable
                  as String,
        devices: null == devices
            ? _value._devices
            : devices // ignore: cast_nullable_to_non_nullable
                  as List<HaDeviceBreakdown>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$HaIngestionOutImpl implements _HaIngestionOut {
  const _$HaIngestionOutImpl({
    required this.meterId,
    final List<HaDeviceBreakdown> devices = const [],
  }) : _devices = devices;

  factory _$HaIngestionOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$HaIngestionOutImplFromJson(json);

  @override
  final String meterId;
  final List<HaDeviceBreakdown> _devices;
  @override
  @JsonKey()
  List<HaDeviceBreakdown> get devices {
    if (_devices is EqualUnmodifiableListView) return _devices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_devices);
  }

  @override
  String toString() {
    return 'HaIngestionOut(meterId: $meterId, devices: $devices)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HaIngestionOutImpl &&
            (identical(other.meterId, meterId) || other.meterId == meterId) &&
            const DeepCollectionEquality().equals(other._devices, _devices));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    meterId,
    const DeepCollectionEquality().hash(_devices),
  );

  /// Create a copy of HaIngestionOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HaIngestionOutImplCopyWith<_$HaIngestionOutImpl> get copyWith =>
      __$$HaIngestionOutImplCopyWithImpl<_$HaIngestionOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$HaIngestionOutImplToJson(this);
  }
}

abstract class _HaIngestionOut implements HaIngestionOut {
  const factory _HaIngestionOut({
    required final String meterId,
    final List<HaDeviceBreakdown> devices,
  }) = _$HaIngestionOutImpl;

  factory _HaIngestionOut.fromJson(Map<String, dynamic> json) =
      _$HaIngestionOutImpl.fromJson;

  @override
  String get meterId;
  @override
  List<HaDeviceBreakdown> get devices;

  /// Create a copy of HaIngestionOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HaIngestionOutImplCopyWith<_$HaIngestionOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
