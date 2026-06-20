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
