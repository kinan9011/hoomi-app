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
  String? get meterNumber => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  bool get active => throw _privateConstructorUsedError;
  bool get sumDevices => throw _privateConstructorUsedError;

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
    String? meterNumber,
    String notes,
    bool active,
    bool sumDevices,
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
    Object? meterNumber = freezed,
    Object? notes = null,
    Object? active = null,
    Object? sumDevices = null,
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
            meterNumber: freezed == meterNumber
                ? _value.meterNumber
                : meterNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            active: null == active
                ? _value.active
                : active // ignore: cast_nullable_to_non_nullable
                      as bool,
            sumDevices: null == sumDevices
                ? _value.sumDevices
                : sumDevices // ignore: cast_nullable_to_non_nullable
                      as bool,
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
    String? meterNumber,
    String notes,
    bool active,
    bool sumDevices,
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
    Object? meterNumber = freezed,
    Object? notes = null,
    Object? active = null,
    Object? sumDevices = null,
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
        meterNumber: freezed == meterNumber
            ? _value.meterNumber
            : meterNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        active: null == active
            ? _value.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool,
        sumDevices: null == sumDevices
            ? _value.sumDevices
            : sumDevices // ignore: cast_nullable_to_non_nullable
                  as bool,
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
    this.meterNumber,
    this.notes = '',
    this.active = true,
    this.sumDevices = false,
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
  final String? meterNumber;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey()
  final bool active;
  @override
  @JsonKey()
  final bool sumDevices;

  @override
  String toString() {
    return 'MeterCreate(name: $name, type: $type, unit: $unit, icon: $icon, meterNumber: $meterNumber, notes: $notes, active: $active, sumDevices: $sumDevices)';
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
            (identical(other.meterNumber, meterNumber) ||
                other.meterNumber == meterNumber) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.active, active) || other.active == active) &&
            (identical(other.sumDevices, sumDevices) ||
                other.sumDevices == sumDevices));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    type,
    unit,
    icon,
    meterNumber,
    notes,
    active,
    sumDevices,
  );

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
    final String? meterNumber,
    final String notes,
    final bool active,
    final bool sumDevices,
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
  String? get meterNumber;
  @override
  String get notes;
  @override
  bool get active;
  @override
  bool get sumDevices;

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
  String? get meterNumber => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  bool? get active => throw _privateConstructorUsedError;
  bool? get sumDevices => throw _privateConstructorUsedError;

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
    String? meterNumber,
    String? notes,
    bool? active,
    bool? sumDevices,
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
    Object? meterNumber = freezed,
    Object? notes = freezed,
    Object? active = freezed,
    Object? sumDevices = freezed,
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
            meterNumber: freezed == meterNumber
                ? _value.meterNumber
                : meterNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            active: freezed == active
                ? _value.active
                : active // ignore: cast_nullable_to_non_nullable
                      as bool?,
            sumDevices: freezed == sumDevices
                ? _value.sumDevices
                : sumDevices // ignore: cast_nullable_to_non_nullable
                      as bool?,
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
    String? meterNumber,
    String? notes,
    bool? active,
    bool? sumDevices,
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
    Object? meterNumber = freezed,
    Object? notes = freezed,
    Object? active = freezed,
    Object? sumDevices = freezed,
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
        meterNumber: freezed == meterNumber
            ? _value.meterNumber
            : meterNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        active: freezed == active
            ? _value.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool?,
        sumDevices: freezed == sumDevices
            ? _value.sumDevices
            : sumDevices // ignore: cast_nullable_to_non_nullable
                  as bool?,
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
    this.meterNumber,
    this.notes,
    this.active,
    this.sumDevices,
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
  final String? meterNumber;
  @override
  final String? notes;
  @override
  final bool? active;
  @override
  final bool? sumDevices;

  @override
  String toString() {
    return 'MeterUpdate(name: $name, type: $type, unit: $unit, icon: $icon, meterNumber: $meterNumber, notes: $notes, active: $active, sumDevices: $sumDevices)';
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
            (identical(other.meterNumber, meterNumber) ||
                other.meterNumber == meterNumber) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.active, active) || other.active == active) &&
            (identical(other.sumDevices, sumDevices) ||
                other.sumDevices == sumDevices));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    type,
    unit,
    icon,
    meterNumber,
    notes,
    active,
    sumDevices,
  );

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
    final String? meterNumber,
    final String? notes,
    final bool? active,
    final bool? sumDevices,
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
  String? get meterNumber;
  @override
  String? get notes;
  @override
  bool? get active;
  @override
  bool? get sumDevices;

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
  String get groupId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  MeterType get type => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  String? get meterNumber => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  bool get active => throw _privateConstructorUsedError;

  /// When true the meter total (consumption and cost) is the sum of its
  /// devices (sub-meters), e.g. one gas contract with a meter per heater.
  bool get sumDevices => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get lastReadingAt => throw _privateConstructorUsedError;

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
    String groupId,
    String name,
    MeterType type,
    String unit,
    String? icon,
    String? meterNumber,
    String notes,
    bool active,
    bool sumDevices,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? lastReadingAt,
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
    Object? groupId = null,
    Object? name = null,
    Object? type = null,
    Object? unit = null,
    Object? icon = freezed,
    Object? meterNumber = freezed,
    Object? notes = null,
    Object? active = null,
    Object? sumDevices = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? lastReadingAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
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
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            meterNumber: freezed == meterNumber
                ? _value.meterNumber
                : meterNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            active: null == active
                ? _value.active
                : active // ignore: cast_nullable_to_non_nullable
                      as bool,
            sumDevices: null == sumDevices
                ? _value.sumDevices
                : sumDevices // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            lastReadingAt: freezed == lastReadingAt
                ? _value.lastReadingAt
                : lastReadingAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
    String groupId,
    String name,
    MeterType type,
    String unit,
    String? icon,
    String? meterNumber,
    String notes,
    bool active,
    bool sumDevices,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? lastReadingAt,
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
    Object? groupId = null,
    Object? name = null,
    Object? type = null,
    Object? unit = null,
    Object? icon = freezed,
    Object? meterNumber = freezed,
    Object? notes = null,
    Object? active = null,
    Object? sumDevices = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? lastReadingAt = freezed,
  }) {
    return _then(
      _$MeterOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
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
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        meterNumber: freezed == meterNumber
            ? _value.meterNumber
            : meterNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        active: null == active
            ? _value.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool,
        sumDevices: null == sumDevices
            ? _value.sumDevices
            : sumDevices // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        lastReadingAt: freezed == lastReadingAt
            ? _value.lastReadingAt
            : lastReadingAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MeterOutImpl implements _MeterOut {
  const _$MeterOutImpl({
    required this.id,
    required this.groupId,
    required this.name,
    required this.type,
    required this.unit,
    this.icon,
    this.meterNumber,
    this.notes = '',
    this.active = true,
    this.sumDevices = false,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.lastReadingAt,
  });

  factory _$MeterOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterOutImplFromJson(json);

  @override
  final String id;
  @override
  final String groupId;
  @override
  final String name;
  @override
  final MeterType type;
  @override
  final String unit;
  @override
  final String? icon;
  @override
  final String? meterNumber;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey()
  final bool active;

  /// When true the meter total (consumption and cost) is the sum of its
  /// devices (sub-meters), e.g. one gas contract with a meter per heater.
  @override
  @JsonKey()
  final bool sumDevices;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? lastReadingAt;

  @override
  String toString() {
    return 'MeterOut(id: $id, groupId: $groupId, name: $name, type: $type, unit: $unit, icon: $icon, meterNumber: $meterNumber, notes: $notes, active: $active, sumDevices: $sumDevices, createdAt: $createdAt, updatedAt: $updatedAt, lastReadingAt: $lastReadingAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.meterNumber, meterNumber) ||
                other.meterNumber == meterNumber) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.active, active) || other.active == active) &&
            (identical(other.sumDevices, sumDevices) ||
                other.sumDevices == sumDevices) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.lastReadingAt, lastReadingAt) ||
                other.lastReadingAt == lastReadingAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    groupId,
    name,
    type,
    unit,
    icon,
    meterNumber,
    notes,
    active,
    sumDevices,
    createdAt,
    updatedAt,
    lastReadingAt,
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
    required final String groupId,
    required final String name,
    required final MeterType type,
    required final String unit,
    final String? icon,
    final String? meterNumber,
    final String notes,
    final bool active,
    final bool sumDevices,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? lastReadingAt,
  }) = _$MeterOutImpl;

  factory _MeterOut.fromJson(Map<String, dynamic> json) =
      _$MeterOutImpl.fromJson;

  @override
  String get id;
  @override
  String get groupId;
  @override
  String get name;
  @override
  MeterType get type;
  @override
  String get unit;
  @override
  String? get icon;
  @override
  String? get meterNumber;
  @override
  String get notes;
  @override
  bool get active;

  /// When true the meter total (consumption and cost) is the sum of its
  /// devices (sub-meters), e.g. one gas contract with a meter per heater.
  @override
  bool get sumDevices;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get lastReadingAt;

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
  BillingModel get billingModel => throw _privateConstructorUsedError;
  String get provider => throw _privateConstructorUsedError;
  String? get contractNumber => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  PeriodKind get periodKind => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get periodStart => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get validFrom => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get validUntil => throw _privateConstructorUsedError;
  bool get autoRenew => throw _privateConstructorUsedError;
  double get basePrice => throw _privateConstructorUsedError;
  double get includedUnits => throw _privateConstructorUsedError;
  double get unitRate => throw _privateConstructorUsedError;
  double get standingCharge => throw _privateConstructorUsedError;
  StandingChargeCycle get standingChargeCycle =>
      throw _privateConstructorUsedError;
  double get prepaymentAmount => throw _privateConstructorUsedError;
  PrepaymentCycle get prepaymentCycle => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  double get allowanceWarnPercent => throw _privateConstructorUsedError;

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
    BillingModel billingModel,
    String provider,
    String? contractNumber,
    String currency,
    PeriodKind periodKind,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime periodStart,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime validFrom,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? validUntil,
    bool autoRenew,
    double basePrice,
    double includedUnits,
    double unitRate,
    double standingCharge,
    StandingChargeCycle standingChargeCycle,
    double prepaymentAmount,
    PrepaymentCycle prepaymentCycle,
    String notes,
    double allowanceWarnPercent,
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
    Object? billingModel = null,
    Object? provider = null,
    Object? contractNumber = freezed,
    Object? currency = null,
    Object? periodKind = null,
    Object? periodStart = null,
    Object? validFrom = null,
    Object? validUntil = freezed,
    Object? autoRenew = null,
    Object? basePrice = null,
    Object? includedUnits = null,
    Object? unitRate = null,
    Object? standingCharge = null,
    Object? standingChargeCycle = null,
    Object? prepaymentAmount = null,
    Object? prepaymentCycle = null,
    Object? notes = null,
    Object? allowanceWarnPercent = null,
  }) {
    return _then(
      _value.copyWith(
            billingModel: null == billingModel
                ? _value.billingModel
                : billingModel // ignore: cast_nullable_to_non_nullable
                      as BillingModel,
            provider: null == provider
                ? _value.provider
                : provider // ignore: cast_nullable_to_non_nullable
                      as String,
            contractNumber: freezed == contractNumber
                ? _value.contractNumber
                : contractNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            periodKind: null == periodKind
                ? _value.periodKind
                : periodKind // ignore: cast_nullable_to_non_nullable
                      as PeriodKind,
            periodStart: null == periodStart
                ? _value.periodStart
                : periodStart // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            validFrom: null == validFrom
                ? _value.validFrom
                : validFrom // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            validUntil: freezed == validUntil
                ? _value.validUntil
                : validUntil // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            autoRenew: null == autoRenew
                ? _value.autoRenew
                : autoRenew // ignore: cast_nullable_to_non_nullable
                      as bool,
            basePrice: null == basePrice
                ? _value.basePrice
                : basePrice // ignore: cast_nullable_to_non_nullable
                      as double,
            includedUnits: null == includedUnits
                ? _value.includedUnits
                : includedUnits // ignore: cast_nullable_to_non_nullable
                      as double,
            unitRate: null == unitRate
                ? _value.unitRate
                : unitRate // ignore: cast_nullable_to_non_nullable
                      as double,
            standingCharge: null == standingCharge
                ? _value.standingCharge
                : standingCharge // ignore: cast_nullable_to_non_nullable
                      as double,
            standingChargeCycle: null == standingChargeCycle
                ? _value.standingChargeCycle
                : standingChargeCycle // ignore: cast_nullable_to_non_nullable
                      as StandingChargeCycle,
            prepaymentAmount: null == prepaymentAmount
                ? _value.prepaymentAmount
                : prepaymentAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            prepaymentCycle: null == prepaymentCycle
                ? _value.prepaymentCycle
                : prepaymentCycle // ignore: cast_nullable_to_non_nullable
                      as PrepaymentCycle,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            allowanceWarnPercent: null == allowanceWarnPercent
                ? _value.allowanceWarnPercent
                : allowanceWarnPercent // ignore: cast_nullable_to_non_nullable
                      as double,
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
    BillingModel billingModel,
    String provider,
    String? contractNumber,
    String currency,
    PeriodKind periodKind,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime periodStart,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime validFrom,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? validUntil,
    bool autoRenew,
    double basePrice,
    double includedUnits,
    double unitRate,
    double standingCharge,
    StandingChargeCycle standingChargeCycle,
    double prepaymentAmount,
    PrepaymentCycle prepaymentCycle,
    String notes,
    double allowanceWarnPercent,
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
    Object? billingModel = null,
    Object? provider = null,
    Object? contractNumber = freezed,
    Object? currency = null,
    Object? periodKind = null,
    Object? periodStart = null,
    Object? validFrom = null,
    Object? validUntil = freezed,
    Object? autoRenew = null,
    Object? basePrice = null,
    Object? includedUnits = null,
    Object? unitRate = null,
    Object? standingCharge = null,
    Object? standingChargeCycle = null,
    Object? prepaymentAmount = null,
    Object? prepaymentCycle = null,
    Object? notes = null,
    Object? allowanceWarnPercent = null,
  }) {
    return _then(
      _$MeterContractCreateImpl(
        billingModel: null == billingModel
            ? _value.billingModel
            : billingModel // ignore: cast_nullable_to_non_nullable
                  as BillingModel,
        provider: null == provider
            ? _value.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String,
        contractNumber: freezed == contractNumber
            ? _value.contractNumber
            : contractNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        periodKind: null == periodKind
            ? _value.periodKind
            : periodKind // ignore: cast_nullable_to_non_nullable
                  as PeriodKind,
        periodStart: null == periodStart
            ? _value.periodStart
            : periodStart // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        validFrom: null == validFrom
            ? _value.validFrom
            : validFrom // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        validUntil: freezed == validUntil
            ? _value.validUntil
            : validUntil // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        autoRenew: null == autoRenew
            ? _value.autoRenew
            : autoRenew // ignore: cast_nullable_to_non_nullable
                  as bool,
        basePrice: null == basePrice
            ? _value.basePrice
            : basePrice // ignore: cast_nullable_to_non_nullable
                  as double,
        includedUnits: null == includedUnits
            ? _value.includedUnits
            : includedUnits // ignore: cast_nullable_to_non_nullable
                  as double,
        unitRate: null == unitRate
            ? _value.unitRate
            : unitRate // ignore: cast_nullable_to_non_nullable
                  as double,
        standingCharge: null == standingCharge
            ? _value.standingCharge
            : standingCharge // ignore: cast_nullable_to_non_nullable
                  as double,
        standingChargeCycle: null == standingChargeCycle
            ? _value.standingChargeCycle
            : standingChargeCycle // ignore: cast_nullable_to_non_nullable
                  as StandingChargeCycle,
        prepaymentAmount: null == prepaymentAmount
            ? _value.prepaymentAmount
            : prepaymentAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        prepaymentCycle: null == prepaymentCycle
            ? _value.prepaymentCycle
            : prepaymentCycle // ignore: cast_nullable_to_non_nullable
                  as PrepaymentCycle,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        allowanceWarnPercent: null == allowanceWarnPercent
            ? _value.allowanceWarnPercent
            : allowanceWarnPercent // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MeterContractCreateImpl implements _MeterContractCreate {
  const _$MeterContractCreateImpl({
    required this.billingModel,
    this.provider = '',
    this.contractNumber,
    this.currency = 'EUR',
    required this.periodKind,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required this.periodStart,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required this.validFrom,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    this.validUntil,
    this.autoRenew = false,
    this.basePrice = 0.0,
    this.includedUnits = 0.0,
    this.unitRate = 0.0,
    this.standingCharge = 0.0,
    this.standingChargeCycle = StandingChargeCycle.none,
    this.prepaymentAmount = 0.0,
    this.prepaymentCycle = PrepaymentCycle.monthly,
    this.notes = '',
    this.allowanceWarnPercent = 90.0,
  });

  factory _$MeterContractCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterContractCreateImplFromJson(json);

  @override
  final BillingModel billingModel;
  @override
  @JsonKey()
  final String provider;
  @override
  final String? contractNumber;
  @override
  @JsonKey()
  final String currency;
  @override
  final PeriodKind periodKind;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  final DateTime periodStart;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  final DateTime validFrom;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  final DateTime? validUntil;
  @override
  @JsonKey()
  final bool autoRenew;
  @override
  @JsonKey()
  final double basePrice;
  @override
  @JsonKey()
  final double includedUnits;
  @override
  @JsonKey()
  final double unitRate;
  @override
  @JsonKey()
  final double standingCharge;
  @override
  @JsonKey()
  final StandingChargeCycle standingChargeCycle;
  @override
  @JsonKey()
  final double prepaymentAmount;
  @override
  @JsonKey()
  final PrepaymentCycle prepaymentCycle;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey()
  final double allowanceWarnPercent;

  @override
  String toString() {
    return 'MeterContractCreate(billingModel: $billingModel, provider: $provider, contractNumber: $contractNumber, currency: $currency, periodKind: $periodKind, periodStart: $periodStart, validFrom: $validFrom, validUntil: $validUntil, autoRenew: $autoRenew, basePrice: $basePrice, includedUnits: $includedUnits, unitRate: $unitRate, standingCharge: $standingCharge, standingChargeCycle: $standingChargeCycle, prepaymentAmount: $prepaymentAmount, prepaymentCycle: $prepaymentCycle, notes: $notes, allowanceWarnPercent: $allowanceWarnPercent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterContractCreateImpl &&
            (identical(other.billingModel, billingModel) ||
                other.billingModel == billingModel) &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.contractNumber, contractNumber) ||
                other.contractNumber == contractNumber) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.periodKind, periodKind) ||
                other.periodKind == periodKind) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.validFrom, validFrom) ||
                other.validFrom == validFrom) &&
            (identical(other.validUntil, validUntil) ||
                other.validUntil == validUntil) &&
            (identical(other.autoRenew, autoRenew) ||
                other.autoRenew == autoRenew) &&
            (identical(other.basePrice, basePrice) ||
                other.basePrice == basePrice) &&
            (identical(other.includedUnits, includedUnits) ||
                other.includedUnits == includedUnits) &&
            (identical(other.unitRate, unitRate) ||
                other.unitRate == unitRate) &&
            (identical(other.standingCharge, standingCharge) ||
                other.standingCharge == standingCharge) &&
            (identical(other.standingChargeCycle, standingChargeCycle) ||
                other.standingChargeCycle == standingChargeCycle) &&
            (identical(other.prepaymentAmount, prepaymentAmount) ||
                other.prepaymentAmount == prepaymentAmount) &&
            (identical(other.prepaymentCycle, prepaymentCycle) ||
                other.prepaymentCycle == prepaymentCycle) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.allowanceWarnPercent, allowanceWarnPercent) ||
                other.allowanceWarnPercent == allowanceWarnPercent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    billingModel,
    provider,
    contractNumber,
    currency,
    periodKind,
    periodStart,
    validFrom,
    validUntil,
    autoRenew,
    basePrice,
    includedUnits,
    unitRate,
    standingCharge,
    standingChargeCycle,
    prepaymentAmount,
    prepaymentCycle,
    notes,
    allowanceWarnPercent,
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
    required final BillingModel billingModel,
    final String provider,
    final String? contractNumber,
    final String currency,
    required final PeriodKind periodKind,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required final DateTime periodStart,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required final DateTime validFrom,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    final DateTime? validUntil,
    final bool autoRenew,
    final double basePrice,
    final double includedUnits,
    final double unitRate,
    final double standingCharge,
    final StandingChargeCycle standingChargeCycle,
    final double prepaymentAmount,
    final PrepaymentCycle prepaymentCycle,
    final String notes,
    final double allowanceWarnPercent,
  }) = _$MeterContractCreateImpl;

  factory _MeterContractCreate.fromJson(Map<String, dynamic> json) =
      _$MeterContractCreateImpl.fromJson;

  @override
  BillingModel get billingModel;
  @override
  String get provider;
  @override
  String? get contractNumber;
  @override
  String get currency;
  @override
  PeriodKind get periodKind;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get periodStart;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get validFrom;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get validUntil;
  @override
  bool get autoRenew;
  @override
  double get basePrice;
  @override
  double get includedUnits;
  @override
  double get unitRate;
  @override
  double get standingCharge;
  @override
  StandingChargeCycle get standingChargeCycle;
  @override
  double get prepaymentAmount;
  @override
  PrepaymentCycle get prepaymentCycle;
  @override
  String get notes;
  @override
  double get allowanceWarnPercent;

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
  BillingModel? get billingModel => throw _privateConstructorUsedError;
  String? get provider => throw _privateConstructorUsedError;
  String? get contractNumber => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;
  PeriodKind? get periodKind => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get periodStart => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get validFrom => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get validUntil => throw _privateConstructorUsedError;

  /// True removes the end date; a null [validUntil] alone means unchanged.
  bool get clearValidUntil => throw _privateConstructorUsedError;
  bool? get autoRenew => throw _privateConstructorUsedError;
  double? get basePrice => throw _privateConstructorUsedError;
  double? get includedUnits => throw _privateConstructorUsedError;
  double? get unitRate => throw _privateConstructorUsedError;
  double? get standingCharge => throw _privateConstructorUsedError;
  StandingChargeCycle? get standingChargeCycle =>
      throw _privateConstructorUsedError;
  double? get prepaymentAmount => throw _privateConstructorUsedError;
  PrepaymentCycle? get prepaymentCycle => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  double? get allowanceWarnPercent => throw _privateConstructorUsedError;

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
    BillingModel? billingModel,
    String? provider,
    String? contractNumber,
    String? currency,
    PeriodKind? periodKind,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? periodStart,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? validFrom,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? validUntil,
    bool clearValidUntil,
    bool? autoRenew,
    double? basePrice,
    double? includedUnits,
    double? unitRate,
    double? standingCharge,
    StandingChargeCycle? standingChargeCycle,
    double? prepaymentAmount,
    PrepaymentCycle? prepaymentCycle,
    String? notes,
    double? allowanceWarnPercent,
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
    Object? billingModel = freezed,
    Object? provider = freezed,
    Object? contractNumber = freezed,
    Object? currency = freezed,
    Object? periodKind = freezed,
    Object? periodStart = freezed,
    Object? validFrom = freezed,
    Object? validUntil = freezed,
    Object? clearValidUntil = null,
    Object? autoRenew = freezed,
    Object? basePrice = freezed,
    Object? includedUnits = freezed,
    Object? unitRate = freezed,
    Object? standingCharge = freezed,
    Object? standingChargeCycle = freezed,
    Object? prepaymentAmount = freezed,
    Object? prepaymentCycle = freezed,
    Object? notes = freezed,
    Object? allowanceWarnPercent = freezed,
  }) {
    return _then(
      _value.copyWith(
            billingModel: freezed == billingModel
                ? _value.billingModel
                : billingModel // ignore: cast_nullable_to_non_nullable
                      as BillingModel?,
            provider: freezed == provider
                ? _value.provider
                : provider // ignore: cast_nullable_to_non_nullable
                      as String?,
            contractNumber: freezed == contractNumber
                ? _value.contractNumber
                : contractNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
            periodKind: freezed == periodKind
                ? _value.periodKind
                : periodKind // ignore: cast_nullable_to_non_nullable
                      as PeriodKind?,
            periodStart: freezed == periodStart
                ? _value.periodStart
                : periodStart // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            validFrom: freezed == validFrom
                ? _value.validFrom
                : validFrom // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            validUntil: freezed == validUntil
                ? _value.validUntil
                : validUntil // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            clearValidUntil: null == clearValidUntil
                ? _value.clearValidUntil
                : clearValidUntil // ignore: cast_nullable_to_non_nullable
                      as bool,
            autoRenew: freezed == autoRenew
                ? _value.autoRenew
                : autoRenew // ignore: cast_nullable_to_non_nullable
                      as bool?,
            basePrice: freezed == basePrice
                ? _value.basePrice
                : basePrice // ignore: cast_nullable_to_non_nullable
                      as double?,
            includedUnits: freezed == includedUnits
                ? _value.includedUnits
                : includedUnits // ignore: cast_nullable_to_non_nullable
                      as double?,
            unitRate: freezed == unitRate
                ? _value.unitRate
                : unitRate // ignore: cast_nullable_to_non_nullable
                      as double?,
            standingCharge: freezed == standingCharge
                ? _value.standingCharge
                : standingCharge // ignore: cast_nullable_to_non_nullable
                      as double?,
            standingChargeCycle: freezed == standingChargeCycle
                ? _value.standingChargeCycle
                : standingChargeCycle // ignore: cast_nullable_to_non_nullable
                      as StandingChargeCycle?,
            prepaymentAmount: freezed == prepaymentAmount
                ? _value.prepaymentAmount
                : prepaymentAmount // ignore: cast_nullable_to_non_nullable
                      as double?,
            prepaymentCycle: freezed == prepaymentCycle
                ? _value.prepaymentCycle
                : prepaymentCycle // ignore: cast_nullable_to_non_nullable
                      as PrepaymentCycle?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            allowanceWarnPercent: freezed == allowanceWarnPercent
                ? _value.allowanceWarnPercent
                : allowanceWarnPercent // ignore: cast_nullable_to_non_nullable
                      as double?,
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
    BillingModel? billingModel,
    String? provider,
    String? contractNumber,
    String? currency,
    PeriodKind? periodKind,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? periodStart,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? validFrom,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? validUntil,
    bool clearValidUntil,
    bool? autoRenew,
    double? basePrice,
    double? includedUnits,
    double? unitRate,
    double? standingCharge,
    StandingChargeCycle? standingChargeCycle,
    double? prepaymentAmount,
    PrepaymentCycle? prepaymentCycle,
    String? notes,
    double? allowanceWarnPercent,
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
    Object? billingModel = freezed,
    Object? provider = freezed,
    Object? contractNumber = freezed,
    Object? currency = freezed,
    Object? periodKind = freezed,
    Object? periodStart = freezed,
    Object? validFrom = freezed,
    Object? validUntil = freezed,
    Object? clearValidUntil = null,
    Object? autoRenew = freezed,
    Object? basePrice = freezed,
    Object? includedUnits = freezed,
    Object? unitRate = freezed,
    Object? standingCharge = freezed,
    Object? standingChargeCycle = freezed,
    Object? prepaymentAmount = freezed,
    Object? prepaymentCycle = freezed,
    Object? notes = freezed,
    Object? allowanceWarnPercent = freezed,
  }) {
    return _then(
      _$MeterContractUpdateImpl(
        billingModel: freezed == billingModel
            ? _value.billingModel
            : billingModel // ignore: cast_nullable_to_non_nullable
                  as BillingModel?,
        provider: freezed == provider
            ? _value.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String?,
        contractNumber: freezed == contractNumber
            ? _value.contractNumber
            : contractNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
        periodKind: freezed == periodKind
            ? _value.periodKind
            : periodKind // ignore: cast_nullable_to_non_nullable
                  as PeriodKind?,
        periodStart: freezed == periodStart
            ? _value.periodStart
            : periodStart // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        validFrom: freezed == validFrom
            ? _value.validFrom
            : validFrom // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        validUntil: freezed == validUntil
            ? _value.validUntil
            : validUntil // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        clearValidUntil: null == clearValidUntil
            ? _value.clearValidUntil
            : clearValidUntil // ignore: cast_nullable_to_non_nullable
                  as bool,
        autoRenew: freezed == autoRenew
            ? _value.autoRenew
            : autoRenew // ignore: cast_nullable_to_non_nullable
                  as bool?,
        basePrice: freezed == basePrice
            ? _value.basePrice
            : basePrice // ignore: cast_nullable_to_non_nullable
                  as double?,
        includedUnits: freezed == includedUnits
            ? _value.includedUnits
            : includedUnits // ignore: cast_nullable_to_non_nullable
                  as double?,
        unitRate: freezed == unitRate
            ? _value.unitRate
            : unitRate // ignore: cast_nullable_to_non_nullable
                  as double?,
        standingCharge: freezed == standingCharge
            ? _value.standingCharge
            : standingCharge // ignore: cast_nullable_to_non_nullable
                  as double?,
        standingChargeCycle: freezed == standingChargeCycle
            ? _value.standingChargeCycle
            : standingChargeCycle // ignore: cast_nullable_to_non_nullable
                  as StandingChargeCycle?,
        prepaymentAmount: freezed == prepaymentAmount
            ? _value.prepaymentAmount
            : prepaymentAmount // ignore: cast_nullable_to_non_nullable
                  as double?,
        prepaymentCycle: freezed == prepaymentCycle
            ? _value.prepaymentCycle
            : prepaymentCycle // ignore: cast_nullable_to_non_nullable
                  as PrepaymentCycle?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        allowanceWarnPercent: freezed == allowanceWarnPercent
            ? _value.allowanceWarnPercent
            : allowanceWarnPercent // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MeterContractUpdateImpl implements _MeterContractUpdate {
  const _$MeterContractUpdateImpl({
    this.billingModel,
    this.provider,
    this.contractNumber,
    this.currency,
    this.periodKind,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    this.periodStart,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    this.validFrom,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    this.validUntil,
    this.clearValidUntil = false,
    this.autoRenew,
    this.basePrice,
    this.includedUnits,
    this.unitRate,
    this.standingCharge,
    this.standingChargeCycle,
    this.prepaymentAmount,
    this.prepaymentCycle,
    this.notes,
    this.allowanceWarnPercent,
  });

  factory _$MeterContractUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterContractUpdateImplFromJson(json);

  @override
  final BillingModel? billingModel;
  @override
  final String? provider;
  @override
  final String? contractNumber;
  @override
  final String? currency;
  @override
  final PeriodKind? periodKind;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  final DateTime? periodStart;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  final DateTime? validFrom;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  final DateTime? validUntil;

  /// True removes the end date; a null [validUntil] alone means unchanged.
  @override
  @JsonKey()
  final bool clearValidUntil;
  @override
  final bool? autoRenew;
  @override
  final double? basePrice;
  @override
  final double? includedUnits;
  @override
  final double? unitRate;
  @override
  final double? standingCharge;
  @override
  final StandingChargeCycle? standingChargeCycle;
  @override
  final double? prepaymentAmount;
  @override
  final PrepaymentCycle? prepaymentCycle;
  @override
  final String? notes;
  @override
  final double? allowanceWarnPercent;

  @override
  String toString() {
    return 'MeterContractUpdate(billingModel: $billingModel, provider: $provider, contractNumber: $contractNumber, currency: $currency, periodKind: $periodKind, periodStart: $periodStart, validFrom: $validFrom, validUntil: $validUntil, clearValidUntil: $clearValidUntil, autoRenew: $autoRenew, basePrice: $basePrice, includedUnits: $includedUnits, unitRate: $unitRate, standingCharge: $standingCharge, standingChargeCycle: $standingChargeCycle, prepaymentAmount: $prepaymentAmount, prepaymentCycle: $prepaymentCycle, notes: $notes, allowanceWarnPercent: $allowanceWarnPercent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterContractUpdateImpl &&
            (identical(other.billingModel, billingModel) ||
                other.billingModel == billingModel) &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.contractNumber, contractNumber) ||
                other.contractNumber == contractNumber) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.periodKind, periodKind) ||
                other.periodKind == periodKind) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.validFrom, validFrom) ||
                other.validFrom == validFrom) &&
            (identical(other.validUntil, validUntil) ||
                other.validUntil == validUntil) &&
            (identical(other.clearValidUntil, clearValidUntil) ||
                other.clearValidUntil == clearValidUntil) &&
            (identical(other.autoRenew, autoRenew) ||
                other.autoRenew == autoRenew) &&
            (identical(other.basePrice, basePrice) ||
                other.basePrice == basePrice) &&
            (identical(other.includedUnits, includedUnits) ||
                other.includedUnits == includedUnits) &&
            (identical(other.unitRate, unitRate) ||
                other.unitRate == unitRate) &&
            (identical(other.standingCharge, standingCharge) ||
                other.standingCharge == standingCharge) &&
            (identical(other.standingChargeCycle, standingChargeCycle) ||
                other.standingChargeCycle == standingChargeCycle) &&
            (identical(other.prepaymentAmount, prepaymentAmount) ||
                other.prepaymentAmount == prepaymentAmount) &&
            (identical(other.prepaymentCycle, prepaymentCycle) ||
                other.prepaymentCycle == prepaymentCycle) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.allowanceWarnPercent, allowanceWarnPercent) ||
                other.allowanceWarnPercent == allowanceWarnPercent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    billingModel,
    provider,
    contractNumber,
    currency,
    periodKind,
    periodStart,
    validFrom,
    validUntil,
    clearValidUntil,
    autoRenew,
    basePrice,
    includedUnits,
    unitRate,
    standingCharge,
    standingChargeCycle,
    prepaymentAmount,
    prepaymentCycle,
    notes,
    allowanceWarnPercent,
  ]);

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
    final BillingModel? billingModel,
    final String? provider,
    final String? contractNumber,
    final String? currency,
    final PeriodKind? periodKind,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    final DateTime? periodStart,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    final DateTime? validFrom,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    final DateTime? validUntil,
    final bool clearValidUntil,
    final bool? autoRenew,
    final double? basePrice,
    final double? includedUnits,
    final double? unitRate,
    final double? standingCharge,
    final StandingChargeCycle? standingChargeCycle,
    final double? prepaymentAmount,
    final PrepaymentCycle? prepaymentCycle,
    final String? notes,
    final double? allowanceWarnPercent,
  }) = _$MeterContractUpdateImpl;

  factory _MeterContractUpdate.fromJson(Map<String, dynamic> json) =
      _$MeterContractUpdateImpl.fromJson;

  @override
  BillingModel? get billingModel;
  @override
  String? get provider;
  @override
  String? get contractNumber;
  @override
  String? get currency;
  @override
  PeriodKind? get periodKind;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get periodStart;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get validFrom;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get validUntil;

  /// True removes the end date; a null [validUntil] alone means unchanged.
  @override
  bool get clearValidUntil;
  @override
  bool? get autoRenew;
  @override
  double? get basePrice;
  @override
  double? get includedUnits;
  @override
  double? get unitRate;
  @override
  double? get standingCharge;
  @override
  StandingChargeCycle? get standingChargeCycle;
  @override
  double? get prepaymentAmount;
  @override
  PrepaymentCycle? get prepaymentCycle;
  @override
  String? get notes;
  @override
  double? get allowanceWarnPercent;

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
  String get groupId => throw _privateConstructorUsedError;
  String get meterId => throw _privateConstructorUsedError;
  BillingModel get billingModel => throw _privateConstructorUsedError;
  String get provider => throw _privateConstructorUsedError;
  String? get contractNumber => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  PeriodKind get periodKind => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get periodStart => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get validFrom => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get validUntil => throw _privateConstructorUsedError;
  bool get autoRenew => throw _privateConstructorUsedError;
  double get basePrice => throw _privateConstructorUsedError;
  double get includedUnits => throw _privateConstructorUsedError;
  double get unitRate => throw _privateConstructorUsedError;
  double get standingCharge => throw _privateConstructorUsedError;
  StandingChargeCycle get standingChargeCycle =>
      throw _privateConstructorUsedError;
  double get prepaymentAmount => throw _privateConstructorUsedError;
  PrepaymentCycle get prepaymentCycle => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  double get allowanceWarnPercent => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
    String groupId,
    String meterId,
    BillingModel billingModel,
    String provider,
    String? contractNumber,
    String currency,
    PeriodKind periodKind,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime periodStart,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime validFrom,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? validUntil,
    bool autoRenew,
    double basePrice,
    double includedUnits,
    double unitRate,
    double standingCharge,
    StandingChargeCycle standingChargeCycle,
    double prepaymentAmount,
    PrepaymentCycle prepaymentCycle,
    String notes,
    double allowanceWarnPercent,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
    Object? groupId = null,
    Object? meterId = null,
    Object? billingModel = null,
    Object? provider = null,
    Object? contractNumber = freezed,
    Object? currency = null,
    Object? periodKind = null,
    Object? periodStart = null,
    Object? validFrom = null,
    Object? validUntil = freezed,
    Object? autoRenew = null,
    Object? basePrice = null,
    Object? includedUnits = null,
    Object? unitRate = null,
    Object? standingCharge = null,
    Object? standingChargeCycle = null,
    Object? prepaymentAmount = null,
    Object? prepaymentCycle = null,
    Object? notes = null,
    Object? allowanceWarnPercent = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            meterId: null == meterId
                ? _value.meterId
                : meterId // ignore: cast_nullable_to_non_nullable
                      as String,
            billingModel: null == billingModel
                ? _value.billingModel
                : billingModel // ignore: cast_nullable_to_non_nullable
                      as BillingModel,
            provider: null == provider
                ? _value.provider
                : provider // ignore: cast_nullable_to_non_nullable
                      as String,
            contractNumber: freezed == contractNumber
                ? _value.contractNumber
                : contractNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            periodKind: null == periodKind
                ? _value.periodKind
                : periodKind // ignore: cast_nullable_to_non_nullable
                      as PeriodKind,
            periodStart: null == periodStart
                ? _value.periodStart
                : periodStart // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            validFrom: null == validFrom
                ? _value.validFrom
                : validFrom // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            validUntil: freezed == validUntil
                ? _value.validUntil
                : validUntil // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            autoRenew: null == autoRenew
                ? _value.autoRenew
                : autoRenew // ignore: cast_nullable_to_non_nullable
                      as bool,
            basePrice: null == basePrice
                ? _value.basePrice
                : basePrice // ignore: cast_nullable_to_non_nullable
                      as double,
            includedUnits: null == includedUnits
                ? _value.includedUnits
                : includedUnits // ignore: cast_nullable_to_non_nullable
                      as double,
            unitRate: null == unitRate
                ? _value.unitRate
                : unitRate // ignore: cast_nullable_to_non_nullable
                      as double,
            standingCharge: null == standingCharge
                ? _value.standingCharge
                : standingCharge // ignore: cast_nullable_to_non_nullable
                      as double,
            standingChargeCycle: null == standingChargeCycle
                ? _value.standingChargeCycle
                : standingChargeCycle // ignore: cast_nullable_to_non_nullable
                      as StandingChargeCycle,
            prepaymentAmount: null == prepaymentAmount
                ? _value.prepaymentAmount
                : prepaymentAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            prepaymentCycle: null == prepaymentCycle
                ? _value.prepaymentCycle
                : prepaymentCycle // ignore: cast_nullable_to_non_nullable
                      as PrepaymentCycle,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            allowanceWarnPercent: null == allowanceWarnPercent
                ? _value.allowanceWarnPercent
                : allowanceWarnPercent // ignore: cast_nullable_to_non_nullable
                      as double,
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
    String groupId,
    String meterId,
    BillingModel billingModel,
    String provider,
    String? contractNumber,
    String currency,
    PeriodKind periodKind,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime periodStart,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime validFrom,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? validUntil,
    bool autoRenew,
    double basePrice,
    double includedUnits,
    double unitRate,
    double standingCharge,
    StandingChargeCycle standingChargeCycle,
    double prepaymentAmount,
    PrepaymentCycle prepaymentCycle,
    String notes,
    double allowanceWarnPercent,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
    Object? groupId = null,
    Object? meterId = null,
    Object? billingModel = null,
    Object? provider = null,
    Object? contractNumber = freezed,
    Object? currency = null,
    Object? periodKind = null,
    Object? periodStart = null,
    Object? validFrom = null,
    Object? validUntil = freezed,
    Object? autoRenew = null,
    Object? basePrice = null,
    Object? includedUnits = null,
    Object? unitRate = null,
    Object? standingCharge = null,
    Object? standingChargeCycle = null,
    Object? prepaymentAmount = null,
    Object? prepaymentCycle = null,
    Object? notes = null,
    Object? allowanceWarnPercent = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$MeterContractOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        meterId: null == meterId
            ? _value.meterId
            : meterId // ignore: cast_nullable_to_non_nullable
                  as String,
        billingModel: null == billingModel
            ? _value.billingModel
            : billingModel // ignore: cast_nullable_to_non_nullable
                  as BillingModel,
        provider: null == provider
            ? _value.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String,
        contractNumber: freezed == contractNumber
            ? _value.contractNumber
            : contractNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        periodKind: null == periodKind
            ? _value.periodKind
            : periodKind // ignore: cast_nullable_to_non_nullable
                  as PeriodKind,
        periodStart: null == periodStart
            ? _value.periodStart
            : periodStart // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        validFrom: null == validFrom
            ? _value.validFrom
            : validFrom // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        validUntil: freezed == validUntil
            ? _value.validUntil
            : validUntil // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        autoRenew: null == autoRenew
            ? _value.autoRenew
            : autoRenew // ignore: cast_nullable_to_non_nullable
                  as bool,
        basePrice: null == basePrice
            ? _value.basePrice
            : basePrice // ignore: cast_nullable_to_non_nullable
                  as double,
        includedUnits: null == includedUnits
            ? _value.includedUnits
            : includedUnits // ignore: cast_nullable_to_non_nullable
                  as double,
        unitRate: null == unitRate
            ? _value.unitRate
            : unitRate // ignore: cast_nullable_to_non_nullable
                  as double,
        standingCharge: null == standingCharge
            ? _value.standingCharge
            : standingCharge // ignore: cast_nullable_to_non_nullable
                  as double,
        standingChargeCycle: null == standingChargeCycle
            ? _value.standingChargeCycle
            : standingChargeCycle // ignore: cast_nullable_to_non_nullable
                  as StandingChargeCycle,
        prepaymentAmount: null == prepaymentAmount
            ? _value.prepaymentAmount
            : prepaymentAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        prepaymentCycle: null == prepaymentCycle
            ? _value.prepaymentCycle
            : prepaymentCycle // ignore: cast_nullable_to_non_nullable
                  as PrepaymentCycle,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        allowanceWarnPercent: null == allowanceWarnPercent
            ? _value.allowanceWarnPercent
            : allowanceWarnPercent // ignore: cast_nullable_to_non_nullable
                  as double,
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
    required this.groupId,
    required this.meterId,
    required this.billingModel,
    required this.provider,
    this.contractNumber,
    required this.currency,
    required this.periodKind,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required this.periodStart,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required this.validFrom,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    this.validUntil,
    required this.autoRenew,
    this.basePrice = 0.0,
    this.includedUnits = 0.0,
    this.unitRate = 0.0,
    this.standingCharge = 0.0,
    this.standingChargeCycle = StandingChargeCycle.none,
    this.prepaymentAmount = 0.0,
    this.prepaymentCycle = PrepaymentCycle.monthly,
    this.notes = '',
    this.allowanceWarnPercent = 90.0,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$MeterContractOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterContractOutImplFromJson(json);

  @override
  final String id;
  @override
  final String groupId;
  @override
  final String meterId;
  @override
  final BillingModel billingModel;
  @override
  final String provider;
  @override
  final String? contractNumber;
  @override
  final String currency;
  @override
  final PeriodKind periodKind;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  final DateTime periodStart;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  final DateTime validFrom;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  final DateTime? validUntil;
  @override
  final bool autoRenew;
  @override
  @JsonKey()
  final double basePrice;
  @override
  @JsonKey()
  final double includedUnits;
  @override
  @JsonKey()
  final double unitRate;
  @override
  @JsonKey()
  final double standingCharge;
  @override
  @JsonKey()
  final StandingChargeCycle standingChargeCycle;
  @override
  @JsonKey()
  final double prepaymentAmount;
  @override
  @JsonKey()
  final PrepaymentCycle prepaymentCycle;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey()
  final double allowanceWarnPercent;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'MeterContractOut(id: $id, groupId: $groupId, meterId: $meterId, billingModel: $billingModel, provider: $provider, contractNumber: $contractNumber, currency: $currency, periodKind: $periodKind, periodStart: $periodStart, validFrom: $validFrom, validUntil: $validUntil, autoRenew: $autoRenew, basePrice: $basePrice, includedUnits: $includedUnits, unitRate: $unitRate, standingCharge: $standingCharge, standingChargeCycle: $standingChargeCycle, prepaymentAmount: $prepaymentAmount, prepaymentCycle: $prepaymentCycle, notes: $notes, allowanceWarnPercent: $allowanceWarnPercent, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterContractOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.meterId, meterId) || other.meterId == meterId) &&
            (identical(other.billingModel, billingModel) ||
                other.billingModel == billingModel) &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.contractNumber, contractNumber) ||
                other.contractNumber == contractNumber) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.periodKind, periodKind) ||
                other.periodKind == periodKind) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.validFrom, validFrom) ||
                other.validFrom == validFrom) &&
            (identical(other.validUntil, validUntil) ||
                other.validUntil == validUntil) &&
            (identical(other.autoRenew, autoRenew) ||
                other.autoRenew == autoRenew) &&
            (identical(other.basePrice, basePrice) ||
                other.basePrice == basePrice) &&
            (identical(other.includedUnits, includedUnits) ||
                other.includedUnits == includedUnits) &&
            (identical(other.unitRate, unitRate) ||
                other.unitRate == unitRate) &&
            (identical(other.standingCharge, standingCharge) ||
                other.standingCharge == standingCharge) &&
            (identical(other.standingChargeCycle, standingChargeCycle) ||
                other.standingChargeCycle == standingChargeCycle) &&
            (identical(other.prepaymentAmount, prepaymentAmount) ||
                other.prepaymentAmount == prepaymentAmount) &&
            (identical(other.prepaymentCycle, prepaymentCycle) ||
                other.prepaymentCycle == prepaymentCycle) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.allowanceWarnPercent, allowanceWarnPercent) ||
                other.allowanceWarnPercent == allowanceWarnPercent) &&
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
    groupId,
    meterId,
    billingModel,
    provider,
    contractNumber,
    currency,
    periodKind,
    periodStart,
    validFrom,
    validUntil,
    autoRenew,
    basePrice,
    includedUnits,
    unitRate,
    standingCharge,
    standingChargeCycle,
    prepaymentAmount,
    prepaymentCycle,
    notes,
    allowanceWarnPercent,
    createdAt,
    updatedAt,
  ]);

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
    required final String groupId,
    required final String meterId,
    required final BillingModel billingModel,
    required final String provider,
    final String? contractNumber,
    required final String currency,
    required final PeriodKind periodKind,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required final DateTime periodStart,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required final DateTime validFrom,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    final DateTime? validUntil,
    required final bool autoRenew,
    final double basePrice,
    final double includedUnits,
    final double unitRate,
    final double standingCharge,
    final StandingChargeCycle standingChargeCycle,
    final double prepaymentAmount,
    final PrepaymentCycle prepaymentCycle,
    final String notes,
    final double allowanceWarnPercent,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$MeterContractOutImpl;

  factory _MeterContractOut.fromJson(Map<String, dynamic> json) =
      _$MeterContractOutImpl.fromJson;

  @override
  String get id;
  @override
  String get groupId;
  @override
  String get meterId;
  @override
  BillingModel get billingModel;
  @override
  String get provider;
  @override
  String? get contractNumber;
  @override
  String get currency;
  @override
  PeriodKind get periodKind;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get periodStart;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get validFrom;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get validUntil;
  @override
  bool get autoRenew;
  @override
  double get basePrice;
  @override
  double get includedUnits;
  @override
  double get unitRate;
  @override
  double get standingCharge;
  @override
  StandingChargeCycle get standingChargeCycle;
  @override
  double get prepaymentAmount;
  @override
  PrepaymentCycle get prepaymentCycle;
  @override
  String get notes;
  @override
  double get allowanceWarnPercent;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of MeterContractOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterContractOutImplCopyWith<_$MeterContractOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrepaymentAdjustmentCreate _$PrepaymentAdjustmentCreateFromJson(
  Map<String, dynamic> json,
) {
  return _PrepaymentAdjustmentCreate.fromJson(json);
}

/// @nodoc
mixin _$PrepaymentAdjustmentCreate {
  double get amount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get effectiveFrom => throw _privateConstructorUsedError;
  String get note => throw _privateConstructorUsedError;

  /// Serializes this PrepaymentAdjustmentCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrepaymentAdjustmentCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrepaymentAdjustmentCreateCopyWith<PrepaymentAdjustmentCreate>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrepaymentAdjustmentCreateCopyWith<$Res> {
  factory $PrepaymentAdjustmentCreateCopyWith(
    PrepaymentAdjustmentCreate value,
    $Res Function(PrepaymentAdjustmentCreate) then,
  ) =
      _$PrepaymentAdjustmentCreateCopyWithImpl<
        $Res,
        PrepaymentAdjustmentCreate
      >;
  @useResult
  $Res call({
    double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime effectiveFrom,
    String note,
  });
}

/// @nodoc
class _$PrepaymentAdjustmentCreateCopyWithImpl<
  $Res,
  $Val extends PrepaymentAdjustmentCreate
>
    implements $PrepaymentAdjustmentCreateCopyWith<$Res> {
  _$PrepaymentAdjustmentCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrepaymentAdjustmentCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? effectiveFrom = null,
    Object? note = null,
  }) {
    return _then(
      _value.copyWith(
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            effectiveFrom: null == effectiveFrom
                ? _value.effectiveFrom
                : effectiveFrom // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            note: null == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrepaymentAdjustmentCreateImplCopyWith<$Res>
    implements $PrepaymentAdjustmentCreateCopyWith<$Res> {
  factory _$$PrepaymentAdjustmentCreateImplCopyWith(
    _$PrepaymentAdjustmentCreateImpl value,
    $Res Function(_$PrepaymentAdjustmentCreateImpl) then,
  ) = __$$PrepaymentAdjustmentCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime effectiveFrom,
    String note,
  });
}

/// @nodoc
class __$$PrepaymentAdjustmentCreateImplCopyWithImpl<$Res>
    extends
        _$PrepaymentAdjustmentCreateCopyWithImpl<
          $Res,
          _$PrepaymentAdjustmentCreateImpl
        >
    implements _$$PrepaymentAdjustmentCreateImplCopyWith<$Res> {
  __$$PrepaymentAdjustmentCreateImplCopyWithImpl(
    _$PrepaymentAdjustmentCreateImpl _value,
    $Res Function(_$PrepaymentAdjustmentCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrepaymentAdjustmentCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? effectiveFrom = null,
    Object? note = null,
  }) {
    return _then(
      _$PrepaymentAdjustmentCreateImpl(
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        effectiveFrom: null == effectiveFrom
            ? _value.effectiveFrom
            : effectiveFrom // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        note: null == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrepaymentAdjustmentCreateImpl implements _PrepaymentAdjustmentCreate {
  const _$PrepaymentAdjustmentCreateImpl({
    this.amount = 0.0,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required this.effectiveFrom,
    this.note = '',
  });

  factory _$PrepaymentAdjustmentCreateImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$PrepaymentAdjustmentCreateImplFromJson(json);

  @override
  @JsonKey()
  final double amount;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  final DateTime effectiveFrom;
  @override
  @JsonKey()
  final String note;

  @override
  String toString() {
    return 'PrepaymentAdjustmentCreate(amount: $amount, effectiveFrom: $effectiveFrom, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrepaymentAdjustmentCreateImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.effectiveFrom, effectiveFrom) ||
                other.effectiveFrom == effectiveFrom) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, amount, effectiveFrom, note);

  /// Create a copy of PrepaymentAdjustmentCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrepaymentAdjustmentCreateImplCopyWith<_$PrepaymentAdjustmentCreateImpl>
  get copyWith =>
      __$$PrepaymentAdjustmentCreateImplCopyWithImpl<
        _$PrepaymentAdjustmentCreateImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrepaymentAdjustmentCreateImplToJson(this);
  }
}

abstract class _PrepaymentAdjustmentCreate
    implements PrepaymentAdjustmentCreate {
  const factory _PrepaymentAdjustmentCreate({
    final double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required final DateTime effectiveFrom,
    final String note,
  }) = _$PrepaymentAdjustmentCreateImpl;

  factory _PrepaymentAdjustmentCreate.fromJson(Map<String, dynamic> json) =
      _$PrepaymentAdjustmentCreateImpl.fromJson;

  @override
  double get amount;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get effectiveFrom;
  @override
  String get note;

  /// Create a copy of PrepaymentAdjustmentCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrepaymentAdjustmentCreateImplCopyWith<_$PrepaymentAdjustmentCreateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PrepaymentAdjustmentUpdate _$PrepaymentAdjustmentUpdateFromJson(
  Map<String, dynamic> json,
) {
  return _PrepaymentAdjustmentUpdate.fromJson(json);
}

/// @nodoc
mixin _$PrepaymentAdjustmentUpdate {
  double? get amount => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get effectiveFrom => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  /// Serializes this PrepaymentAdjustmentUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrepaymentAdjustmentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrepaymentAdjustmentUpdateCopyWith<PrepaymentAdjustmentUpdate>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrepaymentAdjustmentUpdateCopyWith<$Res> {
  factory $PrepaymentAdjustmentUpdateCopyWith(
    PrepaymentAdjustmentUpdate value,
    $Res Function(PrepaymentAdjustmentUpdate) then,
  ) =
      _$PrepaymentAdjustmentUpdateCopyWithImpl<
        $Res,
        PrepaymentAdjustmentUpdate
      >;
  @useResult
  $Res call({
    double? amount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? effectiveFrom,
    String? note,
  });
}

/// @nodoc
class _$PrepaymentAdjustmentUpdateCopyWithImpl<
  $Res,
  $Val extends PrepaymentAdjustmentUpdate
>
    implements $PrepaymentAdjustmentUpdateCopyWith<$Res> {
  _$PrepaymentAdjustmentUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrepaymentAdjustmentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? effectiveFrom = freezed,
    Object? note = freezed,
  }) {
    return _then(
      _value.copyWith(
            amount: freezed == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double?,
            effectiveFrom: freezed == effectiveFrom
                ? _value.effectiveFrom
                : effectiveFrom // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            note: freezed == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrepaymentAdjustmentUpdateImplCopyWith<$Res>
    implements $PrepaymentAdjustmentUpdateCopyWith<$Res> {
  factory _$$PrepaymentAdjustmentUpdateImplCopyWith(
    _$PrepaymentAdjustmentUpdateImpl value,
    $Res Function(_$PrepaymentAdjustmentUpdateImpl) then,
  ) = __$$PrepaymentAdjustmentUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double? amount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? effectiveFrom,
    String? note,
  });
}

/// @nodoc
class __$$PrepaymentAdjustmentUpdateImplCopyWithImpl<$Res>
    extends
        _$PrepaymentAdjustmentUpdateCopyWithImpl<
          $Res,
          _$PrepaymentAdjustmentUpdateImpl
        >
    implements _$$PrepaymentAdjustmentUpdateImplCopyWith<$Res> {
  __$$PrepaymentAdjustmentUpdateImplCopyWithImpl(
    _$PrepaymentAdjustmentUpdateImpl _value,
    $Res Function(_$PrepaymentAdjustmentUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrepaymentAdjustmentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? effectiveFrom = freezed,
    Object? note = freezed,
  }) {
    return _then(
      _$PrepaymentAdjustmentUpdateImpl(
        amount: freezed == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double?,
        effectiveFrom: freezed == effectiveFrom
            ? _value.effectiveFrom
            : effectiveFrom // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrepaymentAdjustmentUpdateImpl implements _PrepaymentAdjustmentUpdate {
  const _$PrepaymentAdjustmentUpdateImpl({
    this.amount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    this.effectiveFrom,
    this.note,
  });

  factory _$PrepaymentAdjustmentUpdateImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$PrepaymentAdjustmentUpdateImplFromJson(json);

  @override
  final double? amount;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  final DateTime? effectiveFrom;
  @override
  final String? note;

  @override
  String toString() {
    return 'PrepaymentAdjustmentUpdate(amount: $amount, effectiveFrom: $effectiveFrom, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrepaymentAdjustmentUpdateImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.effectiveFrom, effectiveFrom) ||
                other.effectiveFrom == effectiveFrom) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, amount, effectiveFrom, note);

  /// Create a copy of PrepaymentAdjustmentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrepaymentAdjustmentUpdateImplCopyWith<_$PrepaymentAdjustmentUpdateImpl>
  get copyWith =>
      __$$PrepaymentAdjustmentUpdateImplCopyWithImpl<
        _$PrepaymentAdjustmentUpdateImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrepaymentAdjustmentUpdateImplToJson(this);
  }
}

abstract class _PrepaymentAdjustmentUpdate
    implements PrepaymentAdjustmentUpdate {
  const factory _PrepaymentAdjustmentUpdate({
    final double? amount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    final DateTime? effectiveFrom,
    final String? note,
  }) = _$PrepaymentAdjustmentUpdateImpl;

  factory _PrepaymentAdjustmentUpdate.fromJson(Map<String, dynamic> json) =
      _$PrepaymentAdjustmentUpdateImpl.fromJson;

  @override
  double? get amount;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get effectiveFrom;
  @override
  String? get note;

  /// Create a copy of PrepaymentAdjustmentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrepaymentAdjustmentUpdateImplCopyWith<_$PrepaymentAdjustmentUpdateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PrepaymentAdjustmentOut _$PrepaymentAdjustmentOutFromJson(
  Map<String, dynamic> json,
) {
  return _PrepaymentAdjustmentOut.fromJson(json);
}

/// @nodoc
mixin _$PrepaymentAdjustmentOut {
  String get id => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get contractId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get effectiveFrom => throw _privateConstructorUsedError;
  String get note => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this PrepaymentAdjustmentOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrepaymentAdjustmentOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrepaymentAdjustmentOutCopyWith<PrepaymentAdjustmentOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrepaymentAdjustmentOutCopyWith<$Res> {
  factory $PrepaymentAdjustmentOutCopyWith(
    PrepaymentAdjustmentOut value,
    $Res Function(PrepaymentAdjustmentOut) then,
  ) = _$PrepaymentAdjustmentOutCopyWithImpl<$Res, PrepaymentAdjustmentOut>;
  @useResult
  $Res call({
    String id,
    String groupId,
    String contractId,
    double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime effectiveFrom,
    String note,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$PrepaymentAdjustmentOutCopyWithImpl<
  $Res,
  $Val extends PrepaymentAdjustmentOut
>
    implements $PrepaymentAdjustmentOutCopyWith<$Res> {
  _$PrepaymentAdjustmentOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrepaymentAdjustmentOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? contractId = null,
    Object? amount = null,
    Object? effectiveFrom = null,
    Object? note = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            contractId: null == contractId
                ? _value.contractId
                : contractId // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            effectiveFrom: null == effectiveFrom
                ? _value.effectiveFrom
                : effectiveFrom // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            note: null == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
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
abstract class _$$PrepaymentAdjustmentOutImplCopyWith<$Res>
    implements $PrepaymentAdjustmentOutCopyWith<$Res> {
  factory _$$PrepaymentAdjustmentOutImplCopyWith(
    _$PrepaymentAdjustmentOutImpl value,
    $Res Function(_$PrepaymentAdjustmentOutImpl) then,
  ) = __$$PrepaymentAdjustmentOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String groupId,
    String contractId,
    double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime effectiveFrom,
    String note,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$PrepaymentAdjustmentOutImplCopyWithImpl<$Res>
    extends
        _$PrepaymentAdjustmentOutCopyWithImpl<
          $Res,
          _$PrepaymentAdjustmentOutImpl
        >
    implements _$$PrepaymentAdjustmentOutImplCopyWith<$Res> {
  __$$PrepaymentAdjustmentOutImplCopyWithImpl(
    _$PrepaymentAdjustmentOutImpl _value,
    $Res Function(_$PrepaymentAdjustmentOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrepaymentAdjustmentOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? contractId = null,
    Object? amount = null,
    Object? effectiveFrom = null,
    Object? note = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$PrepaymentAdjustmentOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        contractId: null == contractId
            ? _value.contractId
            : contractId // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        effectiveFrom: null == effectiveFrom
            ? _value.effectiveFrom
            : effectiveFrom // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        note: null == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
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
class _$PrepaymentAdjustmentOutImpl implements _PrepaymentAdjustmentOut {
  const _$PrepaymentAdjustmentOutImpl({
    required this.id,
    required this.groupId,
    required this.contractId,
    required this.amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required this.effectiveFrom,
    this.note = '',
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$PrepaymentAdjustmentOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrepaymentAdjustmentOutImplFromJson(json);

  @override
  final String id;
  @override
  final String groupId;
  @override
  final String contractId;
  @override
  final double amount;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  final DateTime effectiveFrom;
  @override
  @JsonKey()
  final String note;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'PrepaymentAdjustmentOut(id: $id, groupId: $groupId, contractId: $contractId, amount: $amount, effectiveFrom: $effectiveFrom, note: $note, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrepaymentAdjustmentOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.contractId, contractId) ||
                other.contractId == contractId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.effectiveFrom, effectiveFrom) ||
                other.effectiveFrom == effectiveFrom) &&
            (identical(other.note, note) || other.note == note) &&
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
    groupId,
    contractId,
    amount,
    effectiveFrom,
    note,
    createdAt,
    updatedAt,
  );

  /// Create a copy of PrepaymentAdjustmentOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrepaymentAdjustmentOutImplCopyWith<_$PrepaymentAdjustmentOutImpl>
  get copyWith =>
      __$$PrepaymentAdjustmentOutImplCopyWithImpl<
        _$PrepaymentAdjustmentOutImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrepaymentAdjustmentOutImplToJson(this);
  }
}

abstract class _PrepaymentAdjustmentOut implements PrepaymentAdjustmentOut {
  const factory _PrepaymentAdjustmentOut({
    required final String id,
    required final String groupId,
    required final String contractId,
    required final double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required final DateTime effectiveFrom,
    final String note,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$PrepaymentAdjustmentOutImpl;

  factory _PrepaymentAdjustmentOut.fromJson(Map<String, dynamic> json) =
      _$PrepaymentAdjustmentOutImpl.fromJson;

  @override
  String get id;
  @override
  String get groupId;
  @override
  String get contractId;
  @override
  double get amount;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get effectiveFrom;
  @override
  String get note;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of PrepaymentAdjustmentOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrepaymentAdjustmentOutImplCopyWith<_$PrepaymentAdjustmentOutImpl>
  get copyWith => throw _privateConstructorUsedError;
}

MeterPaymentCreate _$MeterPaymentCreateFromJson(Map<String, dynamic> json) {
  return _MeterPaymentCreate.fromJson(json);
}

/// @nodoc
mixin _$MeterPaymentCreate {
  double get amount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  DateTime get paidAt => throw _privateConstructorUsedError;
  String get note => throw _privateConstructorUsedError;

  /// Serializes this MeterPaymentCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterPaymentCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterPaymentCreateCopyWith<MeterPaymentCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterPaymentCreateCopyWith<$Res> {
  factory $MeterPaymentCreateCopyWith(
    MeterPaymentCreate value,
    $Res Function(MeterPaymentCreate) then,
  ) = _$MeterPaymentCreateCopyWithImpl<$Res, MeterPaymentCreate>;
  @useResult
  $Res call({
    double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime paidAt,
    String note,
  });
}

/// @nodoc
class _$MeterPaymentCreateCopyWithImpl<$Res, $Val extends MeterPaymentCreate>
    implements $MeterPaymentCreateCopyWith<$Res> {
  _$MeterPaymentCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterPaymentCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? paidAt = null,
    Object? note = null,
  }) {
    return _then(
      _value.copyWith(
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            paidAt: null == paidAt
                ? _value.paidAt
                : paidAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            note: null == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MeterPaymentCreateImplCopyWith<$Res>
    implements $MeterPaymentCreateCopyWith<$Res> {
  factory _$$MeterPaymentCreateImplCopyWith(
    _$MeterPaymentCreateImpl value,
    $Res Function(_$MeterPaymentCreateImpl) then,
  ) = __$$MeterPaymentCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime paidAt,
    String note,
  });
}

/// @nodoc
class __$$MeterPaymentCreateImplCopyWithImpl<$Res>
    extends _$MeterPaymentCreateCopyWithImpl<$Res, _$MeterPaymentCreateImpl>
    implements _$$MeterPaymentCreateImplCopyWith<$Res> {
  __$$MeterPaymentCreateImplCopyWithImpl(
    _$MeterPaymentCreateImpl _value,
    $Res Function(_$MeterPaymentCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterPaymentCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? paidAt = null,
    Object? note = null,
  }) {
    return _then(
      _$MeterPaymentCreateImpl(
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        paidAt: null == paidAt
            ? _value.paidAt
            : paidAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        note: null == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MeterPaymentCreateImpl implements _MeterPaymentCreate {
  const _$MeterPaymentCreateImpl({
    this.amount = 0.0,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required this.paidAt,
    this.note = '',
  });

  factory _$MeterPaymentCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterPaymentCreateImplFromJson(json);

  @override
  @JsonKey()
  final double amount;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  final DateTime paidAt;
  @override
  @JsonKey()
  final String note;

  @override
  String toString() {
    return 'MeterPaymentCreate(amount: $amount, paidAt: $paidAt, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterPaymentCreateImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.paidAt, paidAt) || other.paidAt == paidAt) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, amount, paidAt, note);

  /// Create a copy of MeterPaymentCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterPaymentCreateImplCopyWith<_$MeterPaymentCreateImpl> get copyWith =>
      __$$MeterPaymentCreateImplCopyWithImpl<_$MeterPaymentCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterPaymentCreateImplToJson(this);
  }
}

abstract class _MeterPaymentCreate implements MeterPaymentCreate {
  const factory _MeterPaymentCreate({
    final double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required final DateTime paidAt,
    final String note,
  }) = _$MeterPaymentCreateImpl;

  factory _MeterPaymentCreate.fromJson(Map<String, dynamic> json) =
      _$MeterPaymentCreateImpl.fromJson;

  @override
  double get amount;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  DateTime get paidAt;
  @override
  String get note;

  /// Create a copy of MeterPaymentCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterPaymentCreateImplCopyWith<_$MeterPaymentCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterPaymentUpdate _$MeterPaymentUpdateFromJson(Map<String, dynamic> json) {
  return _MeterPaymentUpdate.fromJson(json);
}

/// @nodoc
mixin _$MeterPaymentUpdate {
  double? get amount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get paidAt => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  /// Serializes this MeterPaymentUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterPaymentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterPaymentUpdateCopyWith<MeterPaymentUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterPaymentUpdateCopyWith<$Res> {
  factory $MeterPaymentUpdateCopyWith(
    MeterPaymentUpdate value,
    $Res Function(MeterPaymentUpdate) then,
  ) = _$MeterPaymentUpdateCopyWithImpl<$Res, MeterPaymentUpdate>;
  @useResult
  $Res call({
    double? amount,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? paidAt,
    String? note,
  });
}

/// @nodoc
class _$MeterPaymentUpdateCopyWithImpl<$Res, $Val extends MeterPaymentUpdate>
    implements $MeterPaymentUpdateCopyWith<$Res> {
  _$MeterPaymentUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterPaymentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? paidAt = freezed,
    Object? note = freezed,
  }) {
    return _then(
      _value.copyWith(
            amount: freezed == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double?,
            paidAt: freezed == paidAt
                ? _value.paidAt
                : paidAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            note: freezed == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MeterPaymentUpdateImplCopyWith<$Res>
    implements $MeterPaymentUpdateCopyWith<$Res> {
  factory _$$MeterPaymentUpdateImplCopyWith(
    _$MeterPaymentUpdateImpl value,
    $Res Function(_$MeterPaymentUpdateImpl) then,
  ) = __$$MeterPaymentUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double? amount,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? paidAt,
    String? note,
  });
}

/// @nodoc
class __$$MeterPaymentUpdateImplCopyWithImpl<$Res>
    extends _$MeterPaymentUpdateCopyWithImpl<$Res, _$MeterPaymentUpdateImpl>
    implements _$$MeterPaymentUpdateImplCopyWith<$Res> {
  __$$MeterPaymentUpdateImplCopyWithImpl(
    _$MeterPaymentUpdateImpl _value,
    $Res Function(_$MeterPaymentUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterPaymentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? paidAt = freezed,
    Object? note = freezed,
  }) {
    return _then(
      _$MeterPaymentUpdateImpl(
        amount: freezed == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double?,
        paidAt: freezed == paidAt
            ? _value.paidAt
            : paidAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MeterPaymentUpdateImpl implements _MeterPaymentUpdate {
  const _$MeterPaymentUpdateImpl({
    this.amount,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.paidAt,
    this.note,
  });

  factory _$MeterPaymentUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterPaymentUpdateImplFromJson(json);

  @override
  final double? amount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? paidAt;
  @override
  final String? note;

  @override
  String toString() {
    return 'MeterPaymentUpdate(amount: $amount, paidAt: $paidAt, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterPaymentUpdateImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.paidAt, paidAt) || other.paidAt == paidAt) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, amount, paidAt, note);

  /// Create a copy of MeterPaymentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterPaymentUpdateImplCopyWith<_$MeterPaymentUpdateImpl> get copyWith =>
      __$$MeterPaymentUpdateImplCopyWithImpl<_$MeterPaymentUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterPaymentUpdateImplToJson(this);
  }
}

abstract class _MeterPaymentUpdate implements MeterPaymentUpdate {
  const factory _MeterPaymentUpdate({
    final double? amount,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? paidAt,
    final String? note,
  }) = _$MeterPaymentUpdateImpl;

  factory _MeterPaymentUpdate.fromJson(Map<String, dynamic> json) =
      _$MeterPaymentUpdateImpl.fromJson;

  @override
  double? get amount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get paidAt;
  @override
  String? get note;

  /// Create a copy of MeterPaymentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterPaymentUpdateImplCopyWith<_$MeterPaymentUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterPaymentOut _$MeterPaymentOutFromJson(Map<String, dynamic> json) {
  return _MeterPaymentOut.fromJson(json);
}

/// @nodoc
mixin _$MeterPaymentOut {
  String get id => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get contractId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  DateTime get paidAt => throw _privateConstructorUsedError;
  String get note => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this MeterPaymentOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterPaymentOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterPaymentOutCopyWith<MeterPaymentOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterPaymentOutCopyWith<$Res> {
  factory $MeterPaymentOutCopyWith(
    MeterPaymentOut value,
    $Res Function(MeterPaymentOut) then,
  ) = _$MeterPaymentOutCopyWithImpl<$Res, MeterPaymentOut>;
  @useResult
  $Res call({
    String id,
    String groupId,
    String contractId,
    double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime paidAt,
    String note,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$MeterPaymentOutCopyWithImpl<$Res, $Val extends MeterPaymentOut>
    implements $MeterPaymentOutCopyWith<$Res> {
  _$MeterPaymentOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterPaymentOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? contractId = null,
    Object? amount = null,
    Object? paidAt = null,
    Object? note = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            contractId: null == contractId
                ? _value.contractId
                : contractId // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            paidAt: null == paidAt
                ? _value.paidAt
                : paidAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            note: null == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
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
abstract class _$$MeterPaymentOutImplCopyWith<$Res>
    implements $MeterPaymentOutCopyWith<$Res> {
  factory _$$MeterPaymentOutImplCopyWith(
    _$MeterPaymentOutImpl value,
    $Res Function(_$MeterPaymentOutImpl) then,
  ) = __$$MeterPaymentOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String groupId,
    String contractId,
    double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime paidAt,
    String note,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$MeterPaymentOutImplCopyWithImpl<$Res>
    extends _$MeterPaymentOutCopyWithImpl<$Res, _$MeterPaymentOutImpl>
    implements _$$MeterPaymentOutImplCopyWith<$Res> {
  __$$MeterPaymentOutImplCopyWithImpl(
    _$MeterPaymentOutImpl _value,
    $Res Function(_$MeterPaymentOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterPaymentOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? contractId = null,
    Object? amount = null,
    Object? paidAt = null,
    Object? note = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$MeterPaymentOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        contractId: null == contractId
            ? _value.contractId
            : contractId // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        paidAt: null == paidAt
            ? _value.paidAt
            : paidAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        note: null == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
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
class _$MeterPaymentOutImpl implements _MeterPaymentOut {
  const _$MeterPaymentOutImpl({
    required this.id,
    required this.groupId,
    required this.contractId,
    required this.amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required this.paidAt,
    this.note = '',
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$MeterPaymentOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterPaymentOutImplFromJson(json);

  @override
  final String id;
  @override
  final String groupId;
  @override
  final String contractId;
  @override
  final double amount;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  final DateTime paidAt;
  @override
  @JsonKey()
  final String note;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'MeterPaymentOut(id: $id, groupId: $groupId, contractId: $contractId, amount: $amount, paidAt: $paidAt, note: $note, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterPaymentOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.contractId, contractId) ||
                other.contractId == contractId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.paidAt, paidAt) || other.paidAt == paidAt) &&
            (identical(other.note, note) || other.note == note) &&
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
    groupId,
    contractId,
    amount,
    paidAt,
    note,
    createdAt,
    updatedAt,
  );

  /// Create a copy of MeterPaymentOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterPaymentOutImplCopyWith<_$MeterPaymentOutImpl> get copyWith =>
      __$$MeterPaymentOutImplCopyWithImpl<_$MeterPaymentOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterPaymentOutImplToJson(this);
  }
}

abstract class _MeterPaymentOut implements MeterPaymentOut {
  const factory _MeterPaymentOut({
    required final String id,
    required final String groupId,
    required final String contractId,
    required final double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required final DateTime paidAt,
    final String note,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$MeterPaymentOutImpl;

  factory _MeterPaymentOut.fromJson(Map<String, dynamic> json) =
      _$MeterPaymentOutImpl.fromJson;

  @override
  String get id;
  @override
  String get groupId;
  @override
  String get contractId;
  @override
  double get amount;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  DateTime get paidAt;
  @override
  String get note;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of MeterPaymentOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterPaymentOutImplCopyWith<_$MeterPaymentOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterDeviceCreate _$MeterDeviceCreateFromJson(Map<String, dynamic> json) {
  return _MeterDeviceCreate.fromJson(json);
}

/// @nodoc
mixin _$MeterDeviceCreate {
  String get meterId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get externalId => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  bool get active => throw _privateConstructorUsedError;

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
  $Res call({
    String meterId,
    String name,
    String? externalId,
    String? icon,
    bool active,
  });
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
    Object? meterId = null,
    Object? name = null,
    Object? externalId = freezed,
    Object? icon = freezed,
    Object? active = null,
  }) {
    return _then(
      _value.copyWith(
            meterId: null == meterId
                ? _value.meterId
                : meterId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            externalId: freezed == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String?,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            active: null == active
                ? _value.active
                : active // ignore: cast_nullable_to_non_nullable
                      as bool,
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
  $Res call({
    String meterId,
    String name,
    String? externalId,
    String? icon,
    bool active,
  });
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
    Object? meterId = null,
    Object? name = null,
    Object? externalId = freezed,
    Object? icon = freezed,
    Object? active = null,
  }) {
    return _then(
      _$MeterDeviceCreateImpl(
        meterId: null == meterId
            ? _value.meterId
            : meterId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        externalId: freezed == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String?,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        active: null == active
            ? _value.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MeterDeviceCreateImpl implements _MeterDeviceCreate {
  const _$MeterDeviceCreateImpl({
    required this.meterId,
    required this.name,
    this.externalId,
    this.icon,
    this.active = true,
  });

  factory _$MeterDeviceCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterDeviceCreateImplFromJson(json);

  @override
  final String meterId;
  @override
  final String name;
  @override
  final String? externalId;
  @override
  final String? icon;
  @override
  @JsonKey()
  final bool active;

  @override
  String toString() {
    return 'MeterDeviceCreate(meterId: $meterId, name: $name, externalId: $externalId, icon: $icon, active: $active)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterDeviceCreateImpl &&
            (identical(other.meterId, meterId) || other.meterId == meterId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.active, active) || other.active == active));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, meterId, name, externalId, icon, active);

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
    required final String meterId,
    required final String name,
    final String? externalId,
    final String? icon,
    final bool active,
  }) = _$MeterDeviceCreateImpl;

  factory _MeterDeviceCreate.fromJson(Map<String, dynamic> json) =
      _$MeterDeviceCreateImpl.fromJson;

  @override
  String get meterId;
  @override
  String get name;
  @override
  String? get externalId;
  @override
  String? get icon;
  @override
  bool get active;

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
  String? get externalId => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  bool? get active => throw _privateConstructorUsedError;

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
  $Res call({String? name, String? externalId, String? icon, bool? active});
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
    Object? externalId = freezed,
    Object? icon = freezed,
    Object? active = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            externalId: freezed == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String?,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            active: freezed == active
                ? _value.active
                : active // ignore: cast_nullable_to_non_nullable
                      as bool?,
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
  $Res call({String? name, String? externalId, String? icon, bool? active});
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
    Object? externalId = freezed,
    Object? icon = freezed,
    Object? active = freezed,
  }) {
    return _then(
      _$MeterDeviceUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        externalId: freezed == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String?,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        active: freezed == active
            ? _value.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MeterDeviceUpdateImpl implements _MeterDeviceUpdate {
  const _$MeterDeviceUpdateImpl({
    this.name,
    this.externalId,
    this.icon,
    this.active,
  });

  factory _$MeterDeviceUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterDeviceUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  final String? externalId;
  @override
  final String? icon;
  @override
  final bool? active;

  @override
  String toString() {
    return 'MeterDeviceUpdate(name: $name, externalId: $externalId, icon: $icon, active: $active)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterDeviceUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.active, active) || other.active == active));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, externalId, icon, active);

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
    final String? externalId,
    final String? icon,
    final bool? active,
  }) = _$MeterDeviceUpdateImpl;

  factory _MeterDeviceUpdate.fromJson(Map<String, dynamic> json) =
      _$MeterDeviceUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  String? get externalId;
  @override
  String? get icon;
  @override
  bool? get active;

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
  String get groupId => throw _privateConstructorUsedError;
  String get meterId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get externalId => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  bool get active => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
    String groupId,
    String meterId,
    String name,
    String? externalId,
    String? icon,
    bool active,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
    Object? groupId = null,
    Object? meterId = null,
    Object? name = null,
    Object? externalId = freezed,
    Object? icon = freezed,
    Object? active = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            meterId: null == meterId
                ? _value.meterId
                : meterId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            externalId: freezed == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String?,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            active: null == active
                ? _value.active
                : active // ignore: cast_nullable_to_non_nullable
                      as bool,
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
    String groupId,
    String meterId,
    String name,
    String? externalId,
    String? icon,
    bool active,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
    Object? groupId = null,
    Object? meterId = null,
    Object? name = null,
    Object? externalId = freezed,
    Object? icon = freezed,
    Object? active = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$MeterDeviceOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        meterId: null == meterId
            ? _value.meterId
            : meterId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        externalId: freezed == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String?,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        active: null == active
            ? _value.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool,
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
    required this.groupId,
    required this.meterId,
    required this.name,
    this.externalId,
    this.icon,
    this.active = true,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$MeterDeviceOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterDeviceOutImplFromJson(json);

  @override
  final String id;
  @override
  final String groupId;
  @override
  final String meterId;
  @override
  final String name;
  @override
  final String? externalId;
  @override
  final String? icon;
  @override
  @JsonKey()
  final bool active;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'MeterDeviceOut(id: $id, groupId: $groupId, meterId: $meterId, name: $name, externalId: $externalId, icon: $icon, active: $active, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterDeviceOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.meterId, meterId) || other.meterId == meterId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.active, active) || other.active == active) &&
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
    groupId,
    meterId,
    name,
    externalId,
    icon,
    active,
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
    required final String groupId,
    required final String meterId,
    required final String name,
    final String? externalId,
    final String? icon,
    final bool active,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$MeterDeviceOutImpl;

  factory _MeterDeviceOut.fromJson(Map<String, dynamic> json) =
      _$MeterDeviceOutImpl.fromJson;

  @override
  String get id;
  @override
  String get groupId;
  @override
  String get meterId;
  @override
  String get name;
  @override
  String? get externalId;
  @override
  String? get icon;
  @override
  bool get active;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of MeterDeviceOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterDeviceOutImplCopyWith<_$MeterDeviceOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterReadingCreate _$MeterReadingCreateFromJson(Map<String, dynamic> json) {
  return _MeterReadingCreate.fromJson(json);
}

/// @nodoc
mixin _$MeterReadingCreate {
  @JsonKey(name: 'MeterID')
  String? get meterId => throw _privateConstructorUsedError;
  String? get deviceId => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  ReadingType get readingType => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  DateTime get readingAt => throw _privateConstructorUsedError;
  ReadingSource get source => throw _privateConstructorUsedError;
  String get note => throw _privateConstructorUsedError;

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
    @JsonKey(name: 'MeterID') String? meterId,
    String? deviceId,
    double value,
    ReadingType readingType,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    DateTime readingAt,
    ReadingSource source,
    String note,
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
    Object? meterId = freezed,
    Object? deviceId = freezed,
    Object? value = null,
    Object? readingType = null,
    Object? readingAt = null,
    Object? source = null,
    Object? note = null,
  }) {
    return _then(
      _value.copyWith(
            meterId: freezed == meterId
                ? _value.meterId
                : meterId // ignore: cast_nullable_to_non_nullable
                      as String?,
            deviceId: freezed == deviceId
                ? _value.deviceId
                : deviceId // ignore: cast_nullable_to_non_nullable
                      as String?,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as double,
            readingType: null == readingType
                ? _value.readingType
                : readingType // ignore: cast_nullable_to_non_nullable
                      as ReadingType,
            readingAt: null == readingAt
                ? _value.readingAt
                : readingAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as ReadingSource,
            note: null == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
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
    @JsonKey(name: 'MeterID') String? meterId,
    String? deviceId,
    double value,
    ReadingType readingType,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    DateTime readingAt,
    ReadingSource source,
    String note,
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
    Object? meterId = freezed,
    Object? deviceId = freezed,
    Object? value = null,
    Object? readingType = null,
    Object? readingAt = null,
    Object? source = null,
    Object? note = null,
  }) {
    return _then(
      _$MeterReadingCreateImpl(
        meterId: freezed == meterId
            ? _value.meterId
            : meterId // ignore: cast_nullable_to_non_nullable
                  as String?,
        deviceId: freezed == deviceId
            ? _value.deviceId
            : deviceId // ignore: cast_nullable_to_non_nullable
                  as String?,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as double,
        readingType: null == readingType
            ? _value.readingType
            : readingType // ignore: cast_nullable_to_non_nullable
                  as ReadingType,
        readingAt: null == readingAt
            ? _value.readingAt
            : readingAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as ReadingSource,
        note: null == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MeterReadingCreateImpl implements _MeterReadingCreate {
  const _$MeterReadingCreateImpl({
    @JsonKey(name: 'MeterID') this.meterId,
    this.deviceId,
    required this.value,
    required this.readingType,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required this.readingAt,
    this.source = ReadingSource.manual,
    this.note = '',
  });

  factory _$MeterReadingCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterReadingCreateImplFromJson(json);

  @override
  @JsonKey(name: 'MeterID')
  final String? meterId;
  @override
  final String? deviceId;
  @override
  final double value;
  @override
  final ReadingType readingType;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  final DateTime readingAt;
  @override
  @JsonKey()
  final ReadingSource source;
  @override
  @JsonKey()
  final String note;

  @override
  String toString() {
    return 'MeterReadingCreate(meterId: $meterId, deviceId: $deviceId, value: $value, readingType: $readingType, readingAt: $readingAt, source: $source, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterReadingCreateImpl &&
            (identical(other.meterId, meterId) || other.meterId == meterId) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.readingType, readingType) ||
                other.readingType == readingType) &&
            (identical(other.readingAt, readingAt) ||
                other.readingAt == readingAt) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    meterId,
    deviceId,
    value,
    readingType,
    readingAt,
    source,
    note,
  );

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
    @JsonKey(name: 'MeterID') final String? meterId,
    final String? deviceId,
    required final double value,
    required final ReadingType readingType,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required final DateTime readingAt,
    final ReadingSource source,
    final String note,
  }) = _$MeterReadingCreateImpl;

  factory _MeterReadingCreate.fromJson(Map<String, dynamic> json) =
      _$MeterReadingCreateImpl.fromJson;

  @override
  @JsonKey(name: 'MeterID')
  String? get meterId;
  @override
  String? get deviceId;
  @override
  double get value;
  @override
  ReadingType get readingType;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  DateTime get readingAt;
  @override
  ReadingSource get source;
  @override
  String get note;

  /// Create a copy of MeterReadingCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterReadingCreateImplCopyWith<_$MeterReadingCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterReadingUpdate _$MeterReadingUpdateFromJson(Map<String, dynamic> json) {
  return _MeterReadingUpdate.fromJson(json);
}

/// @nodoc
mixin _$MeterReadingUpdate {
  double? get value => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get readingAt => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  /// Serializes this MeterReadingUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterReadingUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterReadingUpdateCopyWith<MeterReadingUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterReadingUpdateCopyWith<$Res> {
  factory $MeterReadingUpdateCopyWith(
    MeterReadingUpdate value,
    $Res Function(MeterReadingUpdate) then,
  ) = _$MeterReadingUpdateCopyWithImpl<$Res, MeterReadingUpdate>;
  @useResult
  $Res call({
    double? value,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? readingAt,
    String? note,
  });
}

/// @nodoc
class _$MeterReadingUpdateCopyWithImpl<$Res, $Val extends MeterReadingUpdate>
    implements $MeterReadingUpdateCopyWith<$Res> {
  _$MeterReadingUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterReadingUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = freezed,
    Object? readingAt = freezed,
    Object? note = freezed,
  }) {
    return _then(
      _value.copyWith(
            value: freezed == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as double?,
            readingAt: freezed == readingAt
                ? _value.readingAt
                : readingAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            note: freezed == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MeterReadingUpdateImplCopyWith<$Res>
    implements $MeterReadingUpdateCopyWith<$Res> {
  factory _$$MeterReadingUpdateImplCopyWith(
    _$MeterReadingUpdateImpl value,
    $Res Function(_$MeterReadingUpdateImpl) then,
  ) = __$$MeterReadingUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double? value,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? readingAt,
    String? note,
  });
}

/// @nodoc
class __$$MeterReadingUpdateImplCopyWithImpl<$Res>
    extends _$MeterReadingUpdateCopyWithImpl<$Res, _$MeterReadingUpdateImpl>
    implements _$$MeterReadingUpdateImplCopyWith<$Res> {
  __$$MeterReadingUpdateImplCopyWithImpl(
    _$MeterReadingUpdateImpl _value,
    $Res Function(_$MeterReadingUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeterReadingUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = freezed,
    Object? readingAt = freezed,
    Object? note = freezed,
  }) {
    return _then(
      _$MeterReadingUpdateImpl(
        value: freezed == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as double?,
        readingAt: freezed == readingAt
            ? _value.readingAt
            : readingAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MeterReadingUpdateImpl implements _MeterReadingUpdate {
  const _$MeterReadingUpdateImpl({
    this.value,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.readingAt,
    this.note,
  });

  factory _$MeterReadingUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterReadingUpdateImplFromJson(json);

  @override
  final double? value;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? readingAt;
  @override
  final String? note;

  @override
  String toString() {
    return 'MeterReadingUpdate(value: $value, readingAt: $readingAt, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterReadingUpdateImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.readingAt, readingAt) ||
                other.readingAt == readingAt) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, readingAt, note);

  /// Create a copy of MeterReadingUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterReadingUpdateImplCopyWith<_$MeterReadingUpdateImpl> get copyWith =>
      __$$MeterReadingUpdateImplCopyWithImpl<_$MeterReadingUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterReadingUpdateImplToJson(this);
  }
}

abstract class _MeterReadingUpdate implements MeterReadingUpdate {
  const factory _MeterReadingUpdate({
    final double? value,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? readingAt,
    final String? note,
  }) = _$MeterReadingUpdateImpl;

  factory _MeterReadingUpdate.fromJson(Map<String, dynamic> json) =
      _$MeterReadingUpdateImpl.fromJson;

  @override
  double? get value;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get readingAt;
  @override
  String? get note;

  /// Create a copy of MeterReadingUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterReadingUpdateImplCopyWith<_$MeterReadingUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ImportReadingRow _$ImportReadingRowFromJson(Map<String, dynamic> json) {
  return _ImportReadingRow.fromJson(json);
}

/// @nodoc
mixin _$ImportReadingRow {
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  DateTime get readingAt => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  ReadingType get readingType => throw _privateConstructorUsedError;
  ReadingSource get source => throw _privateConstructorUsedError;
  String? get deviceId => throw _privateConstructorUsedError;
  String get note => throw _privateConstructorUsedError;

  /// Serializes this ImportReadingRow to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportReadingRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportReadingRowCopyWith<ImportReadingRow> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportReadingRowCopyWith<$Res> {
  factory $ImportReadingRowCopyWith(
    ImportReadingRow value,
    $Res Function(ImportReadingRow) then,
  ) = _$ImportReadingRowCopyWithImpl<$Res, ImportReadingRow>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    DateTime readingAt,
    double value,
    ReadingType readingType,
    ReadingSource source,
    String? deviceId,
    String note,
  });
}

/// @nodoc
class _$ImportReadingRowCopyWithImpl<$Res, $Val extends ImportReadingRow>
    implements $ImportReadingRowCopyWith<$Res> {
  _$ImportReadingRowCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportReadingRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? readingAt = null,
    Object? value = null,
    Object? readingType = null,
    Object? source = null,
    Object? deviceId = freezed,
    Object? note = null,
  }) {
    return _then(
      _value.copyWith(
            readingAt: null == readingAt
                ? _value.readingAt
                : readingAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as double,
            readingType: null == readingType
                ? _value.readingType
                : readingType // ignore: cast_nullable_to_non_nullable
                      as ReadingType,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as ReadingSource,
            deviceId: freezed == deviceId
                ? _value.deviceId
                : deviceId // ignore: cast_nullable_to_non_nullable
                      as String?,
            note: null == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImportReadingRowImplCopyWith<$Res>
    implements $ImportReadingRowCopyWith<$Res> {
  factory _$$ImportReadingRowImplCopyWith(
    _$ImportReadingRowImpl value,
    $Res Function(_$ImportReadingRowImpl) then,
  ) = __$$ImportReadingRowImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    DateTime readingAt,
    double value,
    ReadingType readingType,
    ReadingSource source,
    String? deviceId,
    String note,
  });
}

/// @nodoc
class __$$ImportReadingRowImplCopyWithImpl<$Res>
    extends _$ImportReadingRowCopyWithImpl<$Res, _$ImportReadingRowImpl>
    implements _$$ImportReadingRowImplCopyWith<$Res> {
  __$$ImportReadingRowImplCopyWithImpl(
    _$ImportReadingRowImpl _value,
    $Res Function(_$ImportReadingRowImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportReadingRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? readingAt = null,
    Object? value = null,
    Object? readingType = null,
    Object? source = null,
    Object? deviceId = freezed,
    Object? note = null,
  }) {
    return _then(
      _$ImportReadingRowImpl(
        readingAt: null == readingAt
            ? _value.readingAt
            : readingAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as double,
        readingType: null == readingType
            ? _value.readingType
            : readingType // ignore: cast_nullable_to_non_nullable
                  as ReadingType,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as ReadingSource,
        deviceId: freezed == deviceId
            ? _value.deviceId
            : deviceId // ignore: cast_nullable_to_non_nullable
                  as String?,
        note: null == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportReadingRowImpl implements _ImportReadingRow {
  const _$ImportReadingRowImpl({
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required this.readingAt,
    required this.value,
    required this.readingType,
    this.source = ReadingSource.manual,
    this.deviceId,
    this.note = '',
  });

  factory _$ImportReadingRowImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportReadingRowImplFromJson(json);

  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  final DateTime readingAt;
  @override
  final double value;
  @override
  final ReadingType readingType;
  @override
  @JsonKey()
  final ReadingSource source;
  @override
  final String? deviceId;
  @override
  @JsonKey()
  final String note;

  @override
  String toString() {
    return 'ImportReadingRow(readingAt: $readingAt, value: $value, readingType: $readingType, source: $source, deviceId: $deviceId, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportReadingRowImpl &&
            (identical(other.readingAt, readingAt) ||
                other.readingAt == readingAt) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.readingType, readingType) ||
                other.readingType == readingType) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    readingAt,
    value,
    readingType,
    source,
    deviceId,
    note,
  );

  /// Create a copy of ImportReadingRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportReadingRowImplCopyWith<_$ImportReadingRowImpl> get copyWith =>
      __$$ImportReadingRowImplCopyWithImpl<_$ImportReadingRowImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportReadingRowImplToJson(this);
  }
}

abstract class _ImportReadingRow implements ImportReadingRow {
  const factory _ImportReadingRow({
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required final DateTime readingAt,
    required final double value,
    required final ReadingType readingType,
    final ReadingSource source,
    final String? deviceId,
    final String note,
  }) = _$ImportReadingRowImpl;

  factory _ImportReadingRow.fromJson(Map<String, dynamic> json) =
      _$ImportReadingRowImpl.fromJson;

  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  DateTime get readingAt;
  @override
  double get value;
  @override
  ReadingType get readingType;
  @override
  ReadingSource get source;
  @override
  String? get deviceId;
  @override
  String get note;

  /// Create a copy of ImportReadingRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportReadingRowImplCopyWith<_$ImportReadingRowImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ImportReadingsResult _$ImportReadingsResultFromJson(Map<String, dynamic> json) {
  return _ImportReadingsResult.fromJson(json);
}

/// @nodoc
mixin _$ImportReadingsResult {
  int get imported => throw _privateConstructorUsedError;
  List<ImportRowError> get failed => throw _privateConstructorUsedError;

  /// Serializes this ImportReadingsResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportReadingsResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportReadingsResultCopyWith<ImportReadingsResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportReadingsResultCopyWith<$Res> {
  factory $ImportReadingsResultCopyWith(
    ImportReadingsResult value,
    $Res Function(ImportReadingsResult) then,
  ) = _$ImportReadingsResultCopyWithImpl<$Res, ImportReadingsResult>;
  @useResult
  $Res call({int imported, List<ImportRowError> failed});
}

/// @nodoc
class _$ImportReadingsResultCopyWithImpl<
  $Res,
  $Val extends ImportReadingsResult
>
    implements $ImportReadingsResultCopyWith<$Res> {
  _$ImportReadingsResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportReadingsResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? imported = null, Object? failed = null}) {
    return _then(
      _value.copyWith(
            imported: null == imported
                ? _value.imported
                : imported // ignore: cast_nullable_to_non_nullable
                      as int,
            failed: null == failed
                ? _value.failed
                : failed // ignore: cast_nullable_to_non_nullable
                      as List<ImportRowError>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImportReadingsResultImplCopyWith<$Res>
    implements $ImportReadingsResultCopyWith<$Res> {
  factory _$$ImportReadingsResultImplCopyWith(
    _$ImportReadingsResultImpl value,
    $Res Function(_$ImportReadingsResultImpl) then,
  ) = __$$ImportReadingsResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int imported, List<ImportRowError> failed});
}

/// @nodoc
class __$$ImportReadingsResultImplCopyWithImpl<$Res>
    extends _$ImportReadingsResultCopyWithImpl<$Res, _$ImportReadingsResultImpl>
    implements _$$ImportReadingsResultImplCopyWith<$Res> {
  __$$ImportReadingsResultImplCopyWithImpl(
    _$ImportReadingsResultImpl _value,
    $Res Function(_$ImportReadingsResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportReadingsResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? imported = null, Object? failed = null}) {
    return _then(
      _$ImportReadingsResultImpl(
        imported: null == imported
            ? _value.imported
            : imported // ignore: cast_nullable_to_non_nullable
                  as int,
        failed: null == failed
            ? _value._failed
            : failed // ignore: cast_nullable_to_non_nullable
                  as List<ImportRowError>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportReadingsResultImpl implements _ImportReadingsResult {
  const _$ImportReadingsResultImpl({
    this.imported = 0,
    final List<ImportRowError> failed = const [],
  }) : _failed = failed;

  factory _$ImportReadingsResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportReadingsResultImplFromJson(json);

  @override
  @JsonKey()
  final int imported;
  final List<ImportRowError> _failed;
  @override
  @JsonKey()
  List<ImportRowError> get failed {
    if (_failed is EqualUnmodifiableListView) return _failed;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_failed);
  }

  @override
  String toString() {
    return 'ImportReadingsResult(imported: $imported, failed: $failed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportReadingsResultImpl &&
            (identical(other.imported, imported) ||
                other.imported == imported) &&
            const DeepCollectionEquality().equals(other._failed, _failed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    imported,
    const DeepCollectionEquality().hash(_failed),
  );

  /// Create a copy of ImportReadingsResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportReadingsResultImplCopyWith<_$ImportReadingsResultImpl>
  get copyWith =>
      __$$ImportReadingsResultImplCopyWithImpl<_$ImportReadingsResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportReadingsResultImplToJson(this);
  }
}

abstract class _ImportReadingsResult implements ImportReadingsResult {
  const factory _ImportReadingsResult({
    final int imported,
    final List<ImportRowError> failed,
  }) = _$ImportReadingsResultImpl;

  factory _ImportReadingsResult.fromJson(Map<String, dynamic> json) =
      _$ImportReadingsResultImpl.fromJson;

  @override
  int get imported;
  @override
  List<ImportRowError> get failed;

  /// Create a copy of ImportReadingsResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportReadingsResultImplCopyWith<_$ImportReadingsResultImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ImportRowError _$ImportRowErrorFromJson(Map<String, dynamic> json) {
  return _ImportRowError.fromJson(json);
}

/// @nodoc
mixin _$ImportRowError {
  int get row => throw _privateConstructorUsedError;
  String get error => throw _privateConstructorUsedError;

  /// Serializes this ImportRowError to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportRowError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportRowErrorCopyWith<ImportRowError> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportRowErrorCopyWith<$Res> {
  factory $ImportRowErrorCopyWith(
    ImportRowError value,
    $Res Function(ImportRowError) then,
  ) = _$ImportRowErrorCopyWithImpl<$Res, ImportRowError>;
  @useResult
  $Res call({int row, String error});
}

/// @nodoc
class _$ImportRowErrorCopyWithImpl<$Res, $Val extends ImportRowError>
    implements $ImportRowErrorCopyWith<$Res> {
  _$ImportRowErrorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportRowError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? row = null, Object? error = null}) {
    return _then(
      _value.copyWith(
            row: null == row
                ? _value.row
                : row // ignore: cast_nullable_to_non_nullable
                      as int,
            error: null == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImportRowErrorImplCopyWith<$Res>
    implements $ImportRowErrorCopyWith<$Res> {
  factory _$$ImportRowErrorImplCopyWith(
    _$ImportRowErrorImpl value,
    $Res Function(_$ImportRowErrorImpl) then,
  ) = __$$ImportRowErrorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int row, String error});
}

/// @nodoc
class __$$ImportRowErrorImplCopyWithImpl<$Res>
    extends _$ImportRowErrorCopyWithImpl<$Res, _$ImportRowErrorImpl>
    implements _$$ImportRowErrorImplCopyWith<$Res> {
  __$$ImportRowErrorImplCopyWithImpl(
    _$ImportRowErrorImpl _value,
    $Res Function(_$ImportRowErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportRowError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? row = null, Object? error = null}) {
    return _then(
      _$ImportRowErrorImpl(
        row: null == row
            ? _value.row
            : row // ignore: cast_nullable_to_non_nullable
                  as int,
        error: null == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportRowErrorImpl implements _ImportRowError {
  const _$ImportRowErrorImpl({required this.row, required this.error});

  factory _$ImportRowErrorImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportRowErrorImplFromJson(json);

  @override
  final int row;
  @override
  final String error;

  @override
  String toString() {
    return 'ImportRowError(row: $row, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportRowErrorImpl &&
            (identical(other.row, row) || other.row == row) &&
            (identical(other.error, error) || other.error == error));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, row, error);

  /// Create a copy of ImportRowError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportRowErrorImplCopyWith<_$ImportRowErrorImpl> get copyWith =>
      __$$ImportRowErrorImplCopyWithImpl<_$ImportRowErrorImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportRowErrorImplToJson(this);
  }
}

abstract class _ImportRowError implements ImportRowError {
  const factory _ImportRowError({
    required final int row,
    required final String error,
  }) = _$ImportRowErrorImpl;

  factory _ImportRowError.fromJson(Map<String, dynamic> json) =
      _$ImportRowErrorImpl.fromJson;

  @override
  int get row;
  @override
  String get error;

  /// Create a copy of ImportRowError
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportRowErrorImplCopyWith<_$ImportRowErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

IngestReadingItem _$IngestReadingItemFromJson(Map<String, dynamic> json) {
  return _IngestReadingItem.fromJson(json);
}

/// @nodoc
mixin _$IngestReadingItem {
  @JsonKey(name: 'meter_id')
  String get meterId => throw _privateConstructorUsedError;
  @JsonKey(name: 'external_id')
  String? get externalId => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  DateTime get at => throw _privateConstructorUsedError;
  String? get source => throw _privateConstructorUsedError;

  /// Serializes this IngestReadingItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of IngestReadingItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IngestReadingItemCopyWith<IngestReadingItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IngestReadingItemCopyWith<$Res> {
  factory $IngestReadingItemCopyWith(
    IngestReadingItem value,
    $Res Function(IngestReadingItem) then,
  ) = _$IngestReadingItemCopyWithImpl<$Res, IngestReadingItem>;
  @useResult
  $Res call({
    @JsonKey(name: 'meter_id') String meterId,
    @JsonKey(name: 'external_id') String? externalId,
    String type,
    double value,
    DateTime at,
    String? source,
  });
}

/// @nodoc
class _$IngestReadingItemCopyWithImpl<$Res, $Val extends IngestReadingItem>
    implements $IngestReadingItemCopyWith<$Res> {
  _$IngestReadingItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IngestReadingItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meterId = null,
    Object? externalId = freezed,
    Object? type = null,
    Object? value = null,
    Object? at = null,
    Object? source = freezed,
  }) {
    return _then(
      _value.copyWith(
            meterId: null == meterId
                ? _value.meterId
                : meterId // ignore: cast_nullable_to_non_nullable
                      as String,
            externalId: freezed == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String?,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as double,
            at: null == at
                ? _value.at
                : at // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            source: freezed == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$IngestReadingItemImplCopyWith<$Res>
    implements $IngestReadingItemCopyWith<$Res> {
  factory _$$IngestReadingItemImplCopyWith(
    _$IngestReadingItemImpl value,
    $Res Function(_$IngestReadingItemImpl) then,
  ) = __$$IngestReadingItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'meter_id') String meterId,
    @JsonKey(name: 'external_id') String? externalId,
    String type,
    double value,
    DateTime at,
    String? source,
  });
}

/// @nodoc
class __$$IngestReadingItemImplCopyWithImpl<$Res>
    extends _$IngestReadingItemCopyWithImpl<$Res, _$IngestReadingItemImpl>
    implements _$$IngestReadingItemImplCopyWith<$Res> {
  __$$IngestReadingItemImplCopyWithImpl(
    _$IngestReadingItemImpl _value,
    $Res Function(_$IngestReadingItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of IngestReadingItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meterId = null,
    Object? externalId = freezed,
    Object? type = null,
    Object? value = null,
    Object? at = null,
    Object? source = freezed,
  }) {
    return _then(
      _$IngestReadingItemImpl(
        meterId: null == meterId
            ? _value.meterId
            : meterId // ignore: cast_nullable_to_non_nullable
                  as String,
        externalId: freezed == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String?,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as double,
        at: null == at
            ? _value.at
            : at // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        source: freezed == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$IngestReadingItemImpl implements _IngestReadingItem {
  const _$IngestReadingItemImpl({
    @JsonKey(name: 'meter_id') required this.meterId,
    @JsonKey(name: 'external_id') this.externalId,
    required this.type,
    required this.value,
    required this.at,
    this.source,
  });

  factory _$IngestReadingItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$IngestReadingItemImplFromJson(json);

  @override
  @JsonKey(name: 'meter_id')
  final String meterId;
  @override
  @JsonKey(name: 'external_id')
  final String? externalId;
  @override
  final String type;
  @override
  final double value;
  @override
  final DateTime at;
  @override
  final String? source;

  @override
  String toString() {
    return 'IngestReadingItem(meterId: $meterId, externalId: $externalId, type: $type, value: $value, at: $at, source: $source)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IngestReadingItemImpl &&
            (identical(other.meterId, meterId) || other.meterId == meterId) &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.at, at) || other.at == at) &&
            (identical(other.source, source) || other.source == source));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, meterId, externalId, type, value, at, source);

  /// Create a copy of IngestReadingItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IngestReadingItemImplCopyWith<_$IngestReadingItemImpl> get copyWith =>
      __$$IngestReadingItemImplCopyWithImpl<_$IngestReadingItemImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$IngestReadingItemImplToJson(this);
  }
}

abstract class _IngestReadingItem implements IngestReadingItem {
  const factory _IngestReadingItem({
    @JsonKey(name: 'meter_id') required final String meterId,
    @JsonKey(name: 'external_id') final String? externalId,
    required final String type,
    required final double value,
    required final DateTime at,
    final String? source,
  }) = _$IngestReadingItemImpl;

  factory _IngestReadingItem.fromJson(Map<String, dynamic> json) =
      _$IngestReadingItemImpl.fromJson;

  @override
  @JsonKey(name: 'meter_id')
  String get meterId;
  @override
  @JsonKey(name: 'external_id')
  String? get externalId;
  @override
  String get type;
  @override
  double get value;
  @override
  DateTime get at;
  @override
  String? get source;

  /// Create a copy of IngestReadingItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IngestReadingItemImplCopyWith<_$IngestReadingItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

IngestItemResult _$IngestItemResultFromJson(Map<String, dynamic> json) {
  return _IngestItemResult.fromJson(json);
}

/// @nodoc
mixin _$IngestItemResult {
  int get index => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Serializes this IngestItemResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of IngestItemResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IngestItemResultCopyWith<IngestItemResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IngestItemResultCopyWith<$Res> {
  factory $IngestItemResultCopyWith(
    IngestItemResult value,
    $Res Function(IngestItemResult) then,
  ) = _$IngestItemResultCopyWithImpl<$Res, IngestItemResult>;
  @useResult
  $Res call({int index, String status, String? error});
}

/// @nodoc
class _$IngestItemResultCopyWithImpl<$Res, $Val extends IngestItemResult>
    implements $IngestItemResultCopyWith<$Res> {
  _$IngestItemResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IngestItemResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? index = null,
    Object? status = null,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            index: null == index
                ? _value.index
                : index // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$IngestItemResultImplCopyWith<$Res>
    implements $IngestItemResultCopyWith<$Res> {
  factory _$$IngestItemResultImplCopyWith(
    _$IngestItemResultImpl value,
    $Res Function(_$IngestItemResultImpl) then,
  ) = __$$IngestItemResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int index, String status, String? error});
}

/// @nodoc
class __$$IngestItemResultImplCopyWithImpl<$Res>
    extends _$IngestItemResultCopyWithImpl<$Res, _$IngestItemResultImpl>
    implements _$$IngestItemResultImplCopyWith<$Res> {
  __$$IngestItemResultImplCopyWithImpl(
    _$IngestItemResultImpl _value,
    $Res Function(_$IngestItemResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of IngestItemResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? index = null,
    Object? status = null,
    Object? error = freezed,
  }) {
    return _then(
      _$IngestItemResultImpl(
        index: null == index
            ? _value.index
            : index // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$IngestItemResultImpl implements _IngestItemResult {
  const _$IngestItemResultImpl({
    required this.index,
    required this.status,
    this.error,
  });

  factory _$IngestItemResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$IngestItemResultImplFromJson(json);

  @override
  final int index;
  @override
  final String status;
  @override
  final String? error;

  @override
  String toString() {
    return 'IngestItemResult(index: $index, status: $status, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IngestItemResultImpl &&
            (identical(other.index, index) || other.index == index) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.error, error) || other.error == error));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, index, status, error);

  /// Create a copy of IngestItemResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IngestItemResultImplCopyWith<_$IngestItemResultImpl> get copyWith =>
      __$$IngestItemResultImplCopyWithImpl<_$IngestItemResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$IngestItemResultImplToJson(this);
  }
}

abstract class _IngestItemResult implements IngestItemResult {
  const factory _IngestItemResult({
    required final int index,
    required final String status,
    final String? error,
  }) = _$IngestItemResultImpl;

  factory _IngestItemResult.fromJson(Map<String, dynamic> json) =
      _$IngestItemResultImpl.fromJson;

  @override
  int get index;
  @override
  String get status;
  @override
  String? get error;

  /// Create a copy of IngestItemResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IngestItemResultImplCopyWith<_$IngestItemResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

IngestResponse _$IngestResponseFromJson(Map<String, dynamic> json) {
  return _IngestResponse.fromJson(json);
}

/// @nodoc
mixin _$IngestResponse {
  int get accepted => throw _privateConstructorUsedError;
  int get duplicate => throw _privateConstructorUsedError;
  int get errors => throw _privateConstructorUsedError;
  List<IngestItemResult> get results => throw _privateConstructorUsedError;

  /// Serializes this IngestResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of IngestResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IngestResponseCopyWith<IngestResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IngestResponseCopyWith<$Res> {
  factory $IngestResponseCopyWith(
    IngestResponse value,
    $Res Function(IngestResponse) then,
  ) = _$IngestResponseCopyWithImpl<$Res, IngestResponse>;
  @useResult
  $Res call({
    int accepted,
    int duplicate,
    int errors,
    List<IngestItemResult> results,
  });
}

/// @nodoc
class _$IngestResponseCopyWithImpl<$Res, $Val extends IngestResponse>
    implements $IngestResponseCopyWith<$Res> {
  _$IngestResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IngestResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accepted = null,
    Object? duplicate = null,
    Object? errors = null,
    Object? results = null,
  }) {
    return _then(
      _value.copyWith(
            accepted: null == accepted
                ? _value.accepted
                : accepted // ignore: cast_nullable_to_non_nullable
                      as int,
            duplicate: null == duplicate
                ? _value.duplicate
                : duplicate // ignore: cast_nullable_to_non_nullable
                      as int,
            errors: null == errors
                ? _value.errors
                : errors // ignore: cast_nullable_to_non_nullable
                      as int,
            results: null == results
                ? _value.results
                : results // ignore: cast_nullable_to_non_nullable
                      as List<IngestItemResult>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$IngestResponseImplCopyWith<$Res>
    implements $IngestResponseCopyWith<$Res> {
  factory _$$IngestResponseImplCopyWith(
    _$IngestResponseImpl value,
    $Res Function(_$IngestResponseImpl) then,
  ) = __$$IngestResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int accepted,
    int duplicate,
    int errors,
    List<IngestItemResult> results,
  });
}

/// @nodoc
class __$$IngestResponseImplCopyWithImpl<$Res>
    extends _$IngestResponseCopyWithImpl<$Res, _$IngestResponseImpl>
    implements _$$IngestResponseImplCopyWith<$Res> {
  __$$IngestResponseImplCopyWithImpl(
    _$IngestResponseImpl _value,
    $Res Function(_$IngestResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of IngestResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accepted = null,
    Object? duplicate = null,
    Object? errors = null,
    Object? results = null,
  }) {
    return _then(
      _$IngestResponseImpl(
        accepted: null == accepted
            ? _value.accepted
            : accepted // ignore: cast_nullable_to_non_nullable
                  as int,
        duplicate: null == duplicate
            ? _value.duplicate
            : duplicate // ignore: cast_nullable_to_non_nullable
                  as int,
        errors: null == errors
            ? _value.errors
            : errors // ignore: cast_nullable_to_non_nullable
                  as int,
        results: null == results
            ? _value._results
            : results // ignore: cast_nullable_to_non_nullable
                  as List<IngestItemResult>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$IngestResponseImpl implements _IngestResponse {
  const _$IngestResponseImpl({
    this.accepted = 0,
    this.duplicate = 0,
    this.errors = 0,
    final List<IngestItemResult> results = const [],
  }) : _results = results;

  factory _$IngestResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$IngestResponseImplFromJson(json);

  @override
  @JsonKey()
  final int accepted;
  @override
  @JsonKey()
  final int duplicate;
  @override
  @JsonKey()
  final int errors;
  final List<IngestItemResult> _results;
  @override
  @JsonKey()
  List<IngestItemResult> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  String toString() {
    return 'IngestResponse(accepted: $accepted, duplicate: $duplicate, errors: $errors, results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IngestResponseImpl &&
            (identical(other.accepted, accepted) ||
                other.accepted == accepted) &&
            (identical(other.duplicate, duplicate) ||
                other.duplicate == duplicate) &&
            (identical(other.errors, errors) || other.errors == errors) &&
            const DeepCollectionEquality().equals(other._results, _results));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    accepted,
    duplicate,
    errors,
    const DeepCollectionEquality().hash(_results),
  );

  /// Create a copy of IngestResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IngestResponseImplCopyWith<_$IngestResponseImpl> get copyWith =>
      __$$IngestResponseImplCopyWithImpl<_$IngestResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$IngestResponseImplToJson(this);
  }
}

abstract class _IngestResponse implements IngestResponse {
  const factory _IngestResponse({
    final int accepted,
    final int duplicate,
    final int errors,
    final List<IngestItemResult> results,
  }) = _$IngestResponseImpl;

  factory _IngestResponse.fromJson(Map<String, dynamic> json) =
      _$IngestResponseImpl.fromJson;

  @override
  int get accepted;
  @override
  int get duplicate;
  @override
  int get errors;
  @override
  List<IngestItemResult> get results;

  /// Create a copy of IngestResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IngestResponseImplCopyWith<_$IngestResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterReadingOut _$MeterReadingOutFromJson(Map<String, dynamic> json) {
  return _MeterReadingOut.fromJson(json);
}

/// @nodoc
mixin _$MeterReadingOut {
  String get id => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get meterId => throw _privateConstructorUsedError;
  String? get deviceId => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  ReadingType get readingType => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  DateTime get readingAt => throw _privateConstructorUsedError;
  ReadingSource get source => throw _privateConstructorUsedError;
  String? get externalId => throw _privateConstructorUsedError;
  String get note => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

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
    String groupId,
    String meterId,
    String? deviceId,
    double value,
    ReadingType readingType,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    DateTime readingAt,
    ReadingSource source,
    String? externalId,
    String note,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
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
    Object? groupId = null,
    Object? meterId = null,
    Object? deviceId = freezed,
    Object? value = null,
    Object? readingType = null,
    Object? readingAt = null,
    Object? source = null,
    Object? externalId = freezed,
    Object? note = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            meterId: null == meterId
                ? _value.meterId
                : meterId // ignore: cast_nullable_to_non_nullable
                      as String,
            deviceId: freezed == deviceId
                ? _value.deviceId
                : deviceId // ignore: cast_nullable_to_non_nullable
                      as String?,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as double,
            readingType: null == readingType
                ? _value.readingType
                : readingType // ignore: cast_nullable_to_non_nullable
                      as ReadingType,
            readingAt: null == readingAt
                ? _value.readingAt
                : readingAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as ReadingSource,
            externalId: freezed == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String?,
            note: null == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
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
    String groupId,
    String meterId,
    String? deviceId,
    double value,
    ReadingType readingType,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    DateTime readingAt,
    ReadingSource source,
    String? externalId,
    String note,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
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
    Object? groupId = null,
    Object? meterId = null,
    Object? deviceId = freezed,
    Object? value = null,
    Object? readingType = null,
    Object? readingAt = null,
    Object? source = null,
    Object? externalId = freezed,
    Object? note = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$MeterReadingOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        meterId: null == meterId
            ? _value.meterId
            : meterId // ignore: cast_nullable_to_non_nullable
                  as String,
        deviceId: freezed == deviceId
            ? _value.deviceId
            : deviceId // ignore: cast_nullable_to_non_nullable
                  as String?,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as double,
        readingType: null == readingType
            ? _value.readingType
            : readingType // ignore: cast_nullable_to_non_nullable
                  as ReadingType,
        readingAt: null == readingAt
            ? _value.readingAt
            : readingAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as ReadingSource,
        externalId: freezed == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String?,
        note: null == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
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
class _$MeterReadingOutImpl implements _MeterReadingOut {
  const _$MeterReadingOutImpl({
    required this.id,
    required this.groupId,
    required this.meterId,
    this.deviceId,
    required this.value,
    required this.readingType,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required this.readingAt,
    required this.source,
    this.externalId,
    this.note = '',
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$MeterReadingOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterReadingOutImplFromJson(json);

  @override
  final String id;
  @override
  final String groupId;
  @override
  final String meterId;
  @override
  final String? deviceId;
  @override
  final double value;
  @override
  final ReadingType readingType;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  final DateTime readingAt;
  @override
  final ReadingSource source;
  @override
  final String? externalId;
  @override
  @JsonKey()
  final String note;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'MeterReadingOut(id: $id, groupId: $groupId, meterId: $meterId, deviceId: $deviceId, value: $value, readingType: $readingType, readingAt: $readingAt, source: $source, externalId: $externalId, note: $note, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterReadingOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.meterId, meterId) || other.meterId == meterId) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.readingType, readingType) ||
                other.readingType == readingType) &&
            (identical(other.readingAt, readingAt) ||
                other.readingAt == readingAt) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId) &&
            (identical(other.note, note) || other.note == note) &&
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
    groupId,
    meterId,
    deviceId,
    value,
    readingType,
    readingAt,
    source,
    externalId,
    note,
    createdAt,
    updatedAt,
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
    required final String groupId,
    required final String meterId,
    final String? deviceId,
    required final double value,
    required final ReadingType readingType,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required final DateTime readingAt,
    required final ReadingSource source,
    final String? externalId,
    final String note,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$MeterReadingOutImpl;

  factory _MeterReadingOut.fromJson(Map<String, dynamic> json) =
      _$MeterReadingOutImpl.fromJson;

  @override
  String get id;
  @override
  String get groupId;
  @override
  String get meterId;
  @override
  String? get deviceId;
  @override
  double get value;
  @override
  ReadingType get readingType;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  DateTime get readingAt;
  @override
  ReadingSource get source;
  @override
  String? get externalId;
  @override
  String get note;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of MeterReadingOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterReadingOutImplCopyWith<_$MeterReadingOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CostResult _$CostResultFromJson(Map<String, dynamic> json) {
  return _CostResult.fromJson(json);
}

/// @nodoc
mixin _$CostResult {
  double get baseCost => throw _privateConstructorUsedError;
  double get overageCost => throw _privateConstructorUsedError;
  double get standingCost => throw _privateConstructorUsedError;
  double get total => throw _privateConstructorUsedError;

  /// Serializes this CostResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CostResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CostResultCopyWith<CostResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CostResultCopyWith<$Res> {
  factory $CostResultCopyWith(
    CostResult value,
    $Res Function(CostResult) then,
  ) = _$CostResultCopyWithImpl<$Res, CostResult>;
  @useResult
  $Res call({
    double baseCost,
    double overageCost,
    double standingCost,
    double total,
  });
}

/// @nodoc
class _$CostResultCopyWithImpl<$Res, $Val extends CostResult>
    implements $CostResultCopyWith<$Res> {
  _$CostResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CostResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseCost = null,
    Object? overageCost = null,
    Object? standingCost = null,
    Object? total = null,
  }) {
    return _then(
      _value.copyWith(
            baseCost: null == baseCost
                ? _value.baseCost
                : baseCost // ignore: cast_nullable_to_non_nullable
                      as double,
            overageCost: null == overageCost
                ? _value.overageCost
                : overageCost // ignore: cast_nullable_to_non_nullable
                      as double,
            standingCost: null == standingCost
                ? _value.standingCost
                : standingCost // ignore: cast_nullable_to_non_nullable
                      as double,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CostResultImplCopyWith<$Res>
    implements $CostResultCopyWith<$Res> {
  factory _$$CostResultImplCopyWith(
    _$CostResultImpl value,
    $Res Function(_$CostResultImpl) then,
  ) = __$$CostResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double baseCost,
    double overageCost,
    double standingCost,
    double total,
  });
}

/// @nodoc
class __$$CostResultImplCopyWithImpl<$Res>
    extends _$CostResultCopyWithImpl<$Res, _$CostResultImpl>
    implements _$$CostResultImplCopyWith<$Res> {
  __$$CostResultImplCopyWithImpl(
    _$CostResultImpl _value,
    $Res Function(_$CostResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CostResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseCost = null,
    Object? overageCost = null,
    Object? standingCost = null,
    Object? total = null,
  }) {
    return _then(
      _$CostResultImpl(
        baseCost: null == baseCost
            ? _value.baseCost
            : baseCost // ignore: cast_nullable_to_non_nullable
                  as double,
        overageCost: null == overageCost
            ? _value.overageCost
            : overageCost // ignore: cast_nullable_to_non_nullable
                  as double,
        standingCost: null == standingCost
            ? _value.standingCost
            : standingCost // ignore: cast_nullable_to_non_nullable
                  as double,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CostResultImpl implements _CostResult {
  const _$CostResultImpl({
    this.baseCost = 0.0,
    this.overageCost = 0.0,
    this.standingCost = 0.0,
    this.total = 0.0,
  });

  factory _$CostResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$CostResultImplFromJson(json);

  @override
  @JsonKey()
  final double baseCost;
  @override
  @JsonKey()
  final double overageCost;
  @override
  @JsonKey()
  final double standingCost;
  @override
  @JsonKey()
  final double total;

  @override
  String toString() {
    return 'CostResult(baseCost: $baseCost, overageCost: $overageCost, standingCost: $standingCost, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CostResultImpl &&
            (identical(other.baseCost, baseCost) ||
                other.baseCost == baseCost) &&
            (identical(other.overageCost, overageCost) ||
                other.overageCost == overageCost) &&
            (identical(other.standingCost, standingCost) ||
                other.standingCost == standingCost) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, baseCost, overageCost, standingCost, total);

  /// Create a copy of CostResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CostResultImplCopyWith<_$CostResultImpl> get copyWith =>
      __$$CostResultImplCopyWithImpl<_$CostResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CostResultImplToJson(this);
  }
}

abstract class _CostResult implements CostResult {
  const factory _CostResult({
    final double baseCost,
    final double overageCost,
    final double standingCost,
    final double total,
  }) = _$CostResultImpl;

  factory _CostResult.fromJson(Map<String, dynamic> json) =
      _$CostResultImpl.fromJson;

  @override
  double get baseCost;
  @override
  double get overageCost;
  @override
  double get standingCost;
  @override
  double get total;

  /// Create a copy of CostResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CostResultImplCopyWith<_$CostResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Projection _$ProjectionFromJson(Map<String, dynamic> json) {
  return _Projection.fromJson(json);
}

/// @nodoc
mixin _$Projection {
  double get projectedCost => throw _privateConstructorUsedError;
  double get projectedPrepaid => throw _privateConstructorUsedError;
  double get projectedSettlement => throw _privateConstructorUsedError;

  /// Serializes this Projection to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Projection
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProjectionCopyWith<Projection> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProjectionCopyWith<$Res> {
  factory $ProjectionCopyWith(
    Projection value,
    $Res Function(Projection) then,
  ) = _$ProjectionCopyWithImpl<$Res, Projection>;
  @useResult
  $Res call({
    double projectedCost,
    double projectedPrepaid,
    double projectedSettlement,
  });
}

/// @nodoc
class _$ProjectionCopyWithImpl<$Res, $Val extends Projection>
    implements $ProjectionCopyWith<$Res> {
  _$ProjectionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Projection
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? projectedCost = null,
    Object? projectedPrepaid = null,
    Object? projectedSettlement = null,
  }) {
    return _then(
      _value.copyWith(
            projectedCost: null == projectedCost
                ? _value.projectedCost
                : projectedCost // ignore: cast_nullable_to_non_nullable
                      as double,
            projectedPrepaid: null == projectedPrepaid
                ? _value.projectedPrepaid
                : projectedPrepaid // ignore: cast_nullable_to_non_nullable
                      as double,
            projectedSettlement: null == projectedSettlement
                ? _value.projectedSettlement
                : projectedSettlement // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProjectionImplCopyWith<$Res>
    implements $ProjectionCopyWith<$Res> {
  factory _$$ProjectionImplCopyWith(
    _$ProjectionImpl value,
    $Res Function(_$ProjectionImpl) then,
  ) = __$$ProjectionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double projectedCost,
    double projectedPrepaid,
    double projectedSettlement,
  });
}

/// @nodoc
class __$$ProjectionImplCopyWithImpl<$Res>
    extends _$ProjectionCopyWithImpl<$Res, _$ProjectionImpl>
    implements _$$ProjectionImplCopyWith<$Res> {
  __$$ProjectionImplCopyWithImpl(
    _$ProjectionImpl _value,
    $Res Function(_$ProjectionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Projection
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? projectedCost = null,
    Object? projectedPrepaid = null,
    Object? projectedSettlement = null,
  }) {
    return _then(
      _$ProjectionImpl(
        projectedCost: null == projectedCost
            ? _value.projectedCost
            : projectedCost // ignore: cast_nullable_to_non_nullable
                  as double,
        projectedPrepaid: null == projectedPrepaid
            ? _value.projectedPrepaid
            : projectedPrepaid // ignore: cast_nullable_to_non_nullable
                  as double,
        projectedSettlement: null == projectedSettlement
            ? _value.projectedSettlement
            : projectedSettlement // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProjectionImpl implements _Projection {
  const _$ProjectionImpl({
    this.projectedCost = 0.0,
    this.projectedPrepaid = 0.0,
    this.projectedSettlement = 0.0,
  });

  factory _$ProjectionImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProjectionImplFromJson(json);

  @override
  @JsonKey()
  final double projectedCost;
  @override
  @JsonKey()
  final double projectedPrepaid;
  @override
  @JsonKey()
  final double projectedSettlement;

  @override
  String toString() {
    return 'Projection(projectedCost: $projectedCost, projectedPrepaid: $projectedPrepaid, projectedSettlement: $projectedSettlement)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProjectionImpl &&
            (identical(other.projectedCost, projectedCost) ||
                other.projectedCost == projectedCost) &&
            (identical(other.projectedPrepaid, projectedPrepaid) ||
                other.projectedPrepaid == projectedPrepaid) &&
            (identical(other.projectedSettlement, projectedSettlement) ||
                other.projectedSettlement == projectedSettlement));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    projectedCost,
    projectedPrepaid,
    projectedSettlement,
  );

  /// Create a copy of Projection
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProjectionImplCopyWith<_$ProjectionImpl> get copyWith =>
      __$$ProjectionImplCopyWithImpl<_$ProjectionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProjectionImplToJson(this);
  }
}

abstract class _Projection implements Projection {
  const factory _Projection({
    final double projectedCost,
    final double projectedPrepaid,
    final double projectedSettlement,
  }) = _$ProjectionImpl;

  factory _Projection.fromJson(Map<String, dynamic> json) =
      _$ProjectionImpl.fromJson;

  @override
  double get projectedCost;
  @override
  double get projectedPrepaid;
  @override
  double get projectedSettlement;

  /// Create a copy of Projection
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProjectionImplCopyWith<_$ProjectionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TimeSeriesBucket _$TimeSeriesBucketFromJson(Map<String, dynamic> json) {
  return _TimeSeriesBucket.fromJson(json);
}

/// @nodoc
mixin _$TimeSeriesBucket {
  DateTime get at => throw _privateConstructorUsedError;
  double get consumption => throw _privateConstructorUsedError;
  double? get cost => throw _privateConstructorUsedError;

  /// Serializes this TimeSeriesBucket to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TimeSeriesBucket
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TimeSeriesBucketCopyWith<TimeSeriesBucket> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TimeSeriesBucketCopyWith<$Res> {
  factory $TimeSeriesBucketCopyWith(
    TimeSeriesBucket value,
    $Res Function(TimeSeriesBucket) then,
  ) = _$TimeSeriesBucketCopyWithImpl<$Res, TimeSeriesBucket>;
  @useResult
  $Res call({DateTime at, double consumption, double? cost});
}

/// @nodoc
class _$TimeSeriesBucketCopyWithImpl<$Res, $Val extends TimeSeriesBucket>
    implements $TimeSeriesBucketCopyWith<$Res> {
  _$TimeSeriesBucketCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TimeSeriesBucket
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? at = null,
    Object? consumption = null,
    Object? cost = freezed,
  }) {
    return _then(
      _value.copyWith(
            at: null == at
                ? _value.at
                : at // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            consumption: null == consumption
                ? _value.consumption
                : consumption // ignore: cast_nullable_to_non_nullable
                      as double,
            cost: freezed == cost
                ? _value.cost
                : cost // ignore: cast_nullable_to_non_nullable
                      as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TimeSeriesBucketImplCopyWith<$Res>
    implements $TimeSeriesBucketCopyWith<$Res> {
  factory _$$TimeSeriesBucketImplCopyWith(
    _$TimeSeriesBucketImpl value,
    $Res Function(_$TimeSeriesBucketImpl) then,
  ) = __$$TimeSeriesBucketImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime at, double consumption, double? cost});
}

/// @nodoc
class __$$TimeSeriesBucketImplCopyWithImpl<$Res>
    extends _$TimeSeriesBucketCopyWithImpl<$Res, _$TimeSeriesBucketImpl>
    implements _$$TimeSeriesBucketImplCopyWith<$Res> {
  __$$TimeSeriesBucketImplCopyWithImpl(
    _$TimeSeriesBucketImpl _value,
    $Res Function(_$TimeSeriesBucketImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TimeSeriesBucket
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? at = null,
    Object? consumption = null,
    Object? cost = freezed,
  }) {
    return _then(
      _$TimeSeriesBucketImpl(
        at: null == at
            ? _value.at
            : at // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        consumption: null == consumption
            ? _value.consumption
            : consumption // ignore: cast_nullable_to_non_nullable
                  as double,
        cost: freezed == cost
            ? _value.cost
            : cost // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TimeSeriesBucketImpl implements _TimeSeriesBucket {
  const _$TimeSeriesBucketImpl({
    required this.at,
    this.consumption = 0.0,
    this.cost,
  });

  factory _$TimeSeriesBucketImpl.fromJson(Map<String, dynamic> json) =>
      _$$TimeSeriesBucketImplFromJson(json);

  @override
  final DateTime at;
  @override
  @JsonKey()
  final double consumption;
  @override
  final double? cost;

  @override
  String toString() {
    return 'TimeSeriesBucket(at: $at, consumption: $consumption, cost: $cost)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimeSeriesBucketImpl &&
            (identical(other.at, at) || other.at == at) &&
            (identical(other.consumption, consumption) ||
                other.consumption == consumption) &&
            (identical(other.cost, cost) || other.cost == cost));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, at, consumption, cost);

  /// Create a copy of TimeSeriesBucket
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimeSeriesBucketImplCopyWith<_$TimeSeriesBucketImpl> get copyWith =>
      __$$TimeSeriesBucketImplCopyWithImpl<_$TimeSeriesBucketImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TimeSeriesBucketImplToJson(this);
  }
}

abstract class _TimeSeriesBucket implements TimeSeriesBucket {
  const factory _TimeSeriesBucket({
    required final DateTime at,
    final double consumption,
    final double? cost,
  }) = _$TimeSeriesBucketImpl;

  factory _TimeSeriesBucket.fromJson(Map<String, dynamic> json) =
      _$TimeSeriesBucketImpl.fromJson;

  @override
  DateTime get at;
  @override
  double get consumption;
  @override
  double? get cost;

  /// Create a copy of TimeSeriesBucket
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimeSeriesBucketImplCopyWith<_$TimeSeriesBucketImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeviceBreakdownItem _$DeviceBreakdownItemFromJson(Map<String, dynamic> json) {
  return _DeviceBreakdownItem.fromJson(json);
}

/// @nodoc
mixin _$DeviceBreakdownItem {
  String get deviceId => throw _privateConstructorUsedError;
  String get deviceName => throw _privateConstructorUsedError;
  double get consumed => throw _privateConstructorUsedError;

  /// Serializes this DeviceBreakdownItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeviceBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeviceBreakdownItemCopyWith<DeviceBreakdownItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceBreakdownItemCopyWith<$Res> {
  factory $DeviceBreakdownItemCopyWith(
    DeviceBreakdownItem value,
    $Res Function(DeviceBreakdownItem) then,
  ) = _$DeviceBreakdownItemCopyWithImpl<$Res, DeviceBreakdownItem>;
  @useResult
  $Res call({String deviceId, String deviceName, double consumed});
}

/// @nodoc
class _$DeviceBreakdownItemCopyWithImpl<$Res, $Val extends DeviceBreakdownItem>
    implements $DeviceBreakdownItemCopyWith<$Res> {
  _$DeviceBreakdownItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeviceBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? deviceName = null,
    Object? consumed = null,
  }) {
    return _then(
      _value.copyWith(
            deviceId: null == deviceId
                ? _value.deviceId
                : deviceId // ignore: cast_nullable_to_non_nullable
                      as String,
            deviceName: null == deviceName
                ? _value.deviceName
                : deviceName // ignore: cast_nullable_to_non_nullable
                      as String,
            consumed: null == consumed
                ? _value.consumed
                : consumed // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DeviceBreakdownItemImplCopyWith<$Res>
    implements $DeviceBreakdownItemCopyWith<$Res> {
  factory _$$DeviceBreakdownItemImplCopyWith(
    _$DeviceBreakdownItemImpl value,
    $Res Function(_$DeviceBreakdownItemImpl) then,
  ) = __$$DeviceBreakdownItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String deviceId, String deviceName, double consumed});
}

/// @nodoc
class __$$DeviceBreakdownItemImplCopyWithImpl<$Res>
    extends _$DeviceBreakdownItemCopyWithImpl<$Res, _$DeviceBreakdownItemImpl>
    implements _$$DeviceBreakdownItemImplCopyWith<$Res> {
  __$$DeviceBreakdownItemImplCopyWithImpl(
    _$DeviceBreakdownItemImpl _value,
    $Res Function(_$DeviceBreakdownItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DeviceBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? deviceName = null,
    Object? consumed = null,
  }) {
    return _then(
      _$DeviceBreakdownItemImpl(
        deviceId: null == deviceId
            ? _value.deviceId
            : deviceId // ignore: cast_nullable_to_non_nullable
                  as String,
        deviceName: null == deviceName
            ? _value.deviceName
            : deviceName // ignore: cast_nullable_to_non_nullable
                  as String,
        consumed: null == consumed
            ? _value.consumed
            : consumed // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceBreakdownItemImpl implements _DeviceBreakdownItem {
  const _$DeviceBreakdownItemImpl({
    required this.deviceId,
    required this.deviceName,
    this.consumed = 0.0,
  });

  factory _$DeviceBreakdownItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceBreakdownItemImplFromJson(json);

  @override
  final String deviceId;
  @override
  final String deviceName;
  @override
  @JsonKey()
  final double consumed;

  @override
  String toString() {
    return 'DeviceBreakdownItem(deviceId: $deviceId, deviceName: $deviceName, consumed: $consumed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceBreakdownItemImpl &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.consumed, consumed) ||
                other.consumed == consumed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deviceId, deviceName, consumed);

  /// Create a copy of DeviceBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceBreakdownItemImplCopyWith<_$DeviceBreakdownItemImpl> get copyWith =>
      __$$DeviceBreakdownItemImplCopyWithImpl<_$DeviceBreakdownItemImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceBreakdownItemImplToJson(this);
  }
}

abstract class _DeviceBreakdownItem implements DeviceBreakdownItem {
  const factory _DeviceBreakdownItem({
    required final String deviceId,
    required final String deviceName,
    final double consumed,
  }) = _$DeviceBreakdownItemImpl;

  factory _DeviceBreakdownItem.fromJson(Map<String, dynamic> json) =
      _$DeviceBreakdownItemImpl.fromJson;

  @override
  String get deviceId;
  @override
  String get deviceName;
  @override
  double get consumed;

  /// Create a copy of DeviceBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeviceBreakdownItemImplCopyWith<_$DeviceBreakdownItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AnomalyOut _$AnomalyOutFromJson(Map<String, dynamic> json) {
  return _AnomalyOut.fromJson(json);
}

/// @nodoc
mixin _$AnomalyOut {
  String get readingId => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  DateTime get readingAt => throw _privateConstructorUsedError;
  double get mean => throw _privateConstructorUsedError;
  double get stdDev => throw _privateConstructorUsedError;
  double get deviation => throw _privateConstructorUsedError;

  /// Serializes this AnomalyOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnomalyOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnomalyOutCopyWith<AnomalyOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnomalyOutCopyWith<$Res> {
  factory $AnomalyOutCopyWith(
    AnomalyOut value,
    $Res Function(AnomalyOut) then,
  ) = _$AnomalyOutCopyWithImpl<$Res, AnomalyOut>;
  @useResult
  $Res call({
    String readingId,
    double value,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    DateTime readingAt,
    double mean,
    double stdDev,
    double deviation,
  });
}

/// @nodoc
class _$AnomalyOutCopyWithImpl<$Res, $Val extends AnomalyOut>
    implements $AnomalyOutCopyWith<$Res> {
  _$AnomalyOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnomalyOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? readingId = null,
    Object? value = null,
    Object? readingAt = null,
    Object? mean = null,
    Object? stdDev = null,
    Object? deviation = null,
  }) {
    return _then(
      _value.copyWith(
            readingId: null == readingId
                ? _value.readingId
                : readingId // ignore: cast_nullable_to_non_nullable
                      as String,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as double,
            readingAt: null == readingAt
                ? _value.readingAt
                : readingAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            mean: null == mean
                ? _value.mean
                : mean // ignore: cast_nullable_to_non_nullable
                      as double,
            stdDev: null == stdDev
                ? _value.stdDev
                : stdDev // ignore: cast_nullable_to_non_nullable
                      as double,
            deviation: null == deviation
                ? _value.deviation
                : deviation // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AnomalyOutImplCopyWith<$Res>
    implements $AnomalyOutCopyWith<$Res> {
  factory _$$AnomalyOutImplCopyWith(
    _$AnomalyOutImpl value,
    $Res Function(_$AnomalyOutImpl) then,
  ) = __$$AnomalyOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String readingId,
    double value,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    DateTime readingAt,
    double mean,
    double stdDev,
    double deviation,
  });
}

/// @nodoc
class __$$AnomalyOutImplCopyWithImpl<$Res>
    extends _$AnomalyOutCopyWithImpl<$Res, _$AnomalyOutImpl>
    implements _$$AnomalyOutImplCopyWith<$Res> {
  __$$AnomalyOutImplCopyWithImpl(
    _$AnomalyOutImpl _value,
    $Res Function(_$AnomalyOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AnomalyOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? readingId = null,
    Object? value = null,
    Object? readingAt = null,
    Object? mean = null,
    Object? stdDev = null,
    Object? deviation = null,
  }) {
    return _then(
      _$AnomalyOutImpl(
        readingId: null == readingId
            ? _value.readingId
            : readingId // ignore: cast_nullable_to_non_nullable
                  as String,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as double,
        readingAt: null == readingAt
            ? _value.readingAt
            : readingAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        mean: null == mean
            ? _value.mean
            : mean // ignore: cast_nullable_to_non_nullable
                  as double,
        stdDev: null == stdDev
            ? _value.stdDev
            : stdDev // ignore: cast_nullable_to_non_nullable
                  as double,
        deviation: null == deviation
            ? _value.deviation
            : deviation // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AnomalyOutImpl implements _AnomalyOut {
  const _$AnomalyOutImpl({
    required this.readingId,
    required this.value,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required this.readingAt,
    this.mean = 0.0,
    this.stdDev = 0.0,
    this.deviation = 0.0,
  });

  factory _$AnomalyOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnomalyOutImplFromJson(json);

  @override
  final String readingId;
  @override
  final double value;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  final DateTime readingAt;
  @override
  @JsonKey()
  final double mean;
  @override
  @JsonKey()
  final double stdDev;
  @override
  @JsonKey()
  final double deviation;

  @override
  String toString() {
    return 'AnomalyOut(readingId: $readingId, value: $value, readingAt: $readingAt, mean: $mean, stdDev: $stdDev, deviation: $deviation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnomalyOutImpl &&
            (identical(other.readingId, readingId) ||
                other.readingId == readingId) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.readingAt, readingAt) ||
                other.readingAt == readingAt) &&
            (identical(other.mean, mean) || other.mean == mean) &&
            (identical(other.stdDev, stdDev) || other.stdDev == stdDev) &&
            (identical(other.deviation, deviation) ||
                other.deviation == deviation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    readingId,
    value,
    readingAt,
    mean,
    stdDev,
    deviation,
  );

  /// Create a copy of AnomalyOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnomalyOutImplCopyWith<_$AnomalyOutImpl> get copyWith =>
      __$$AnomalyOutImplCopyWithImpl<_$AnomalyOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnomalyOutImplToJson(this);
  }
}

abstract class _AnomalyOut implements AnomalyOut {
  const factory _AnomalyOut({
    required final String readingId,
    required final double value,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required final DateTime readingAt,
    final double mean,
    final double stdDev,
    final double deviation,
  }) = _$AnomalyOutImpl;

  factory _AnomalyOut.fromJson(Map<String, dynamic> json) =
      _$AnomalyOutImpl.fromJson;

  @override
  String get readingId;
  @override
  double get value;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
  DateTime get readingAt;
  @override
  double get mean;
  @override
  double get stdDev;
  @override
  double get deviation;

  /// Create a copy of AnomalyOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnomalyOutImplCopyWith<_$AnomalyOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterStatsOut _$MeterStatsOutFromJson(Map<String, dynamic> json) {
  return _MeterStatsOut.fromJson(json);
}

/// @nodoc
mixin _$MeterStatsOut {
  String get meterId => throw _privateConstructorUsedError;

  /// ISO code the money fields are in: the contract's currency, else the
  /// household's (D9). Null/empty from older servers.
  String? get currency => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get periodStart => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get periodEnd => throw _privateConstructorUsedError;
  double get consumed => throw _privateConstructorUsedError;
  CostResult get costToDate => throw _privateConstructorUsedError;
  double get prepaidToDate => throw _privateConstructorUsedError;
  double get balance => throw _privateConstructorUsedError;
  Projection get projection => throw _privateConstructorUsedError;
  List<DeviceBreakdownItem> get deviceBreakdown =>
      throw _privateConstructorUsedError;
  List<TimeSeriesBucket> get timeSeries => throw _privateConstructorUsedError;
  List<AnomalyOut> get anomalies => throw _privateConstructorUsedError;
  MeterStatsOut? get comparison => throw _privateConstructorUsedError;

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
    String? currency,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime periodStart,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime periodEnd,
    double consumed,
    CostResult costToDate,
    double prepaidToDate,
    double balance,
    Projection projection,
    List<DeviceBreakdownItem> deviceBreakdown,
    List<TimeSeriesBucket> timeSeries,
    List<AnomalyOut> anomalies,
    MeterStatsOut? comparison,
  });

  $CostResultCopyWith<$Res> get costToDate;
  $ProjectionCopyWith<$Res> get projection;
  $MeterStatsOutCopyWith<$Res>? get comparison;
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
    Object? currency = freezed,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? consumed = null,
    Object? costToDate = null,
    Object? prepaidToDate = null,
    Object? balance = null,
    Object? projection = null,
    Object? deviceBreakdown = null,
    Object? timeSeries = null,
    Object? anomalies = null,
    Object? comparison = freezed,
  }) {
    return _then(
      _value.copyWith(
            meterId: null == meterId
                ? _value.meterId
                : meterId // ignore: cast_nullable_to_non_nullable
                      as String,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
            periodStart: null == periodStart
                ? _value.periodStart
                : periodStart // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            periodEnd: null == periodEnd
                ? _value.periodEnd
                : periodEnd // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            consumed: null == consumed
                ? _value.consumed
                : consumed // ignore: cast_nullable_to_non_nullable
                      as double,
            costToDate: null == costToDate
                ? _value.costToDate
                : costToDate // ignore: cast_nullable_to_non_nullable
                      as CostResult,
            prepaidToDate: null == prepaidToDate
                ? _value.prepaidToDate
                : prepaidToDate // ignore: cast_nullable_to_non_nullable
                      as double,
            balance: null == balance
                ? _value.balance
                : balance // ignore: cast_nullable_to_non_nullable
                      as double,
            projection: null == projection
                ? _value.projection
                : projection // ignore: cast_nullable_to_non_nullable
                      as Projection,
            deviceBreakdown: null == deviceBreakdown
                ? _value.deviceBreakdown
                : deviceBreakdown // ignore: cast_nullable_to_non_nullable
                      as List<DeviceBreakdownItem>,
            timeSeries: null == timeSeries
                ? _value.timeSeries
                : timeSeries // ignore: cast_nullable_to_non_nullable
                      as List<TimeSeriesBucket>,
            anomalies: null == anomalies
                ? _value.anomalies
                : anomalies // ignore: cast_nullable_to_non_nullable
                      as List<AnomalyOut>,
            comparison: freezed == comparison
                ? _value.comparison
                : comparison // ignore: cast_nullable_to_non_nullable
                      as MeterStatsOut?,
          )
          as $Val,
    );
  }

  /// Create a copy of MeterStatsOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CostResultCopyWith<$Res> get costToDate {
    return $CostResultCopyWith<$Res>(_value.costToDate, (value) {
      return _then(_value.copyWith(costToDate: value) as $Val);
    });
  }

  /// Create a copy of MeterStatsOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProjectionCopyWith<$Res> get projection {
    return $ProjectionCopyWith<$Res>(_value.projection, (value) {
      return _then(_value.copyWith(projection: value) as $Val);
    });
  }

  /// Create a copy of MeterStatsOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MeterStatsOutCopyWith<$Res>? get comparison {
    if (_value.comparison == null) {
      return null;
    }

    return $MeterStatsOutCopyWith<$Res>(_value.comparison!, (value) {
      return _then(_value.copyWith(comparison: value) as $Val);
    });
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
    String? currency,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime periodStart,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    DateTime periodEnd,
    double consumed,
    CostResult costToDate,
    double prepaidToDate,
    double balance,
    Projection projection,
    List<DeviceBreakdownItem> deviceBreakdown,
    List<TimeSeriesBucket> timeSeries,
    List<AnomalyOut> anomalies,
    MeterStatsOut? comparison,
  });

  @override
  $CostResultCopyWith<$Res> get costToDate;
  @override
  $ProjectionCopyWith<$Res> get projection;
  @override
  $MeterStatsOutCopyWith<$Res>? get comparison;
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
    Object? currency = freezed,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? consumed = null,
    Object? costToDate = null,
    Object? prepaidToDate = null,
    Object? balance = null,
    Object? projection = null,
    Object? deviceBreakdown = null,
    Object? timeSeries = null,
    Object? anomalies = null,
    Object? comparison = freezed,
  }) {
    return _then(
      _$MeterStatsOutImpl(
        meterId: null == meterId
            ? _value.meterId
            : meterId // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
        periodStart: null == periodStart
            ? _value.periodStart
            : periodStart // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        periodEnd: null == periodEnd
            ? _value.periodEnd
            : periodEnd // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        consumed: null == consumed
            ? _value.consumed
            : consumed // ignore: cast_nullable_to_non_nullable
                  as double,
        costToDate: null == costToDate
            ? _value.costToDate
            : costToDate // ignore: cast_nullable_to_non_nullable
                  as CostResult,
        prepaidToDate: null == prepaidToDate
            ? _value.prepaidToDate
            : prepaidToDate // ignore: cast_nullable_to_non_nullable
                  as double,
        balance: null == balance
            ? _value.balance
            : balance // ignore: cast_nullable_to_non_nullable
                  as double,
        projection: null == projection
            ? _value.projection
            : projection // ignore: cast_nullable_to_non_nullable
                  as Projection,
        deviceBreakdown: null == deviceBreakdown
            ? _value._deviceBreakdown
            : deviceBreakdown // ignore: cast_nullable_to_non_nullable
                  as List<DeviceBreakdownItem>,
        timeSeries: null == timeSeries
            ? _value._timeSeries
            : timeSeries // ignore: cast_nullable_to_non_nullable
                  as List<TimeSeriesBucket>,
        anomalies: null == anomalies
            ? _value._anomalies
            : anomalies // ignore: cast_nullable_to_non_nullable
                  as List<AnomalyOut>,
        comparison: freezed == comparison
            ? _value.comparison
            : comparison // ignore: cast_nullable_to_non_nullable
                  as MeterStatsOut?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MeterStatsOutImpl implements _MeterStatsOut {
  const _$MeterStatsOutImpl({
    required this.meterId,
    this.currency,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required this.periodStart,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required this.periodEnd,
    this.consumed = 0.0,
    this.costToDate = const CostResult(),
    this.prepaidToDate = 0.0,
    this.balance = 0.0,
    this.projection = const Projection(),
    final List<DeviceBreakdownItem> deviceBreakdown = const [],
    final List<TimeSeriesBucket> timeSeries = const [],
    final List<AnomalyOut> anomalies = const [],
    this.comparison,
  }) : _deviceBreakdown = deviceBreakdown,
       _timeSeries = timeSeries,
       _anomalies = anomalies;

  factory _$MeterStatsOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterStatsOutImplFromJson(json);

  @override
  final String meterId;

  /// ISO code the money fields are in: the contract's currency, else the
  /// household's (D9). Null/empty from older servers.
  @override
  final String? currency;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  final DateTime periodStart;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  final DateTime periodEnd;
  @override
  @JsonKey()
  final double consumed;
  @override
  @JsonKey()
  final CostResult costToDate;
  @override
  @JsonKey()
  final double prepaidToDate;
  @override
  @JsonKey()
  final double balance;
  @override
  @JsonKey()
  final Projection projection;
  final List<DeviceBreakdownItem> _deviceBreakdown;
  @override
  @JsonKey()
  List<DeviceBreakdownItem> get deviceBreakdown {
    if (_deviceBreakdown is EqualUnmodifiableListView) return _deviceBreakdown;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_deviceBreakdown);
  }

  final List<TimeSeriesBucket> _timeSeries;
  @override
  @JsonKey()
  List<TimeSeriesBucket> get timeSeries {
    if (_timeSeries is EqualUnmodifiableListView) return _timeSeries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_timeSeries);
  }

  final List<AnomalyOut> _anomalies;
  @override
  @JsonKey()
  List<AnomalyOut> get anomalies {
    if (_anomalies is EqualUnmodifiableListView) return _anomalies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_anomalies);
  }

  @override
  final MeterStatsOut? comparison;

  @override
  String toString() {
    return 'MeterStatsOut(meterId: $meterId, currency: $currency, periodStart: $periodStart, periodEnd: $periodEnd, consumed: $consumed, costToDate: $costToDate, prepaidToDate: $prepaidToDate, balance: $balance, projection: $projection, deviceBreakdown: $deviceBreakdown, timeSeries: $timeSeries, anomalies: $anomalies, comparison: $comparison)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterStatsOutImpl &&
            (identical(other.meterId, meterId) || other.meterId == meterId) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.periodEnd, periodEnd) ||
                other.periodEnd == periodEnd) &&
            (identical(other.consumed, consumed) ||
                other.consumed == consumed) &&
            (identical(other.costToDate, costToDate) ||
                other.costToDate == costToDate) &&
            (identical(other.prepaidToDate, prepaidToDate) ||
                other.prepaidToDate == prepaidToDate) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.projection, projection) ||
                other.projection == projection) &&
            const DeepCollectionEquality().equals(
              other._deviceBreakdown,
              _deviceBreakdown,
            ) &&
            const DeepCollectionEquality().equals(
              other._timeSeries,
              _timeSeries,
            ) &&
            const DeepCollectionEquality().equals(
              other._anomalies,
              _anomalies,
            ) &&
            (identical(other.comparison, comparison) ||
                other.comparison == comparison));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    meterId,
    currency,
    periodStart,
    periodEnd,
    consumed,
    costToDate,
    prepaidToDate,
    balance,
    projection,
    const DeepCollectionEquality().hash(_deviceBreakdown),
    const DeepCollectionEquality().hash(_timeSeries),
    const DeepCollectionEquality().hash(_anomalies),
    comparison,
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
    final String? currency,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required final DateTime periodStart,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required final DateTime periodEnd,
    final double consumed,
    final CostResult costToDate,
    final double prepaidToDate,
    final double balance,
    final Projection projection,
    final List<DeviceBreakdownItem> deviceBreakdown,
    final List<TimeSeriesBucket> timeSeries,
    final List<AnomalyOut> anomalies,
    final MeterStatsOut? comparison,
  }) = _$MeterStatsOutImpl;

  factory _MeterStatsOut.fromJson(Map<String, dynamic> json) =
      _$MeterStatsOutImpl.fromJson;

  @override
  String get meterId;

  /// ISO code the money fields are in: the contract's currency, else the
  /// household's (D9). Null/empty from older servers.
  @override
  String? get currency;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get periodStart;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
  DateTime get periodEnd;
  @override
  double get consumed;
  @override
  CostResult get costToDate;
  @override
  double get prepaidToDate;
  @override
  double get balance;
  @override
  Projection get projection;
  @override
  List<DeviceBreakdownItem> get deviceBreakdown;
  @override
  List<TimeSeriesBucket> get timeSeries;
  @override
  List<AnomalyOut> get anomalies;
  @override
  MeterStatsOut? get comparison;

  /// Create a copy of MeterStatsOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterStatsOutImplCopyWith<_$MeterStatsOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StatsQuery _$StatsQueryFromJson(Map<String, dynamic> json) {
  return _StatsQuery.fromJson(json);
}

/// @nodoc
mixin _$StatsQuery {
  StatsGranularity? get granularity => throw _privateConstructorUsedError;
  DateTime? get from => throw _privateConstructorUsedError;
  DateTime? get to => throw _privateConstructorUsedError;
  String? get compare => throw _privateConstructorUsedError;

  /// Serializes this StatsQuery to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StatsQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StatsQueryCopyWith<StatsQuery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StatsQueryCopyWith<$Res> {
  factory $StatsQueryCopyWith(
    StatsQuery value,
    $Res Function(StatsQuery) then,
  ) = _$StatsQueryCopyWithImpl<$Res, StatsQuery>;
  @useResult
  $Res call({
    StatsGranularity? granularity,
    DateTime? from,
    DateTime? to,
    String? compare,
  });
}

/// @nodoc
class _$StatsQueryCopyWithImpl<$Res, $Val extends StatsQuery>
    implements $StatsQueryCopyWith<$Res> {
  _$StatsQueryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StatsQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? granularity = freezed,
    Object? from = freezed,
    Object? to = freezed,
    Object? compare = freezed,
  }) {
    return _then(
      _value.copyWith(
            granularity: freezed == granularity
                ? _value.granularity
                : granularity // ignore: cast_nullable_to_non_nullable
                      as StatsGranularity?,
            from: freezed == from
                ? _value.from
                : from // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            to: freezed == to
                ? _value.to
                : to // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            compare: freezed == compare
                ? _value.compare
                : compare // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StatsQueryImplCopyWith<$Res>
    implements $StatsQueryCopyWith<$Res> {
  factory _$$StatsQueryImplCopyWith(
    _$StatsQueryImpl value,
    $Res Function(_$StatsQueryImpl) then,
  ) = __$$StatsQueryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    StatsGranularity? granularity,
    DateTime? from,
    DateTime? to,
    String? compare,
  });
}

/// @nodoc
class __$$StatsQueryImplCopyWithImpl<$Res>
    extends _$StatsQueryCopyWithImpl<$Res, _$StatsQueryImpl>
    implements _$$StatsQueryImplCopyWith<$Res> {
  __$$StatsQueryImplCopyWithImpl(
    _$StatsQueryImpl _value,
    $Res Function(_$StatsQueryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StatsQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? granularity = freezed,
    Object? from = freezed,
    Object? to = freezed,
    Object? compare = freezed,
  }) {
    return _then(
      _$StatsQueryImpl(
        granularity: freezed == granularity
            ? _value.granularity
            : granularity // ignore: cast_nullable_to_non_nullable
                  as StatsGranularity?,
        from: freezed == from
            ? _value.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        to: freezed == to
            ? _value.to
            : to // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        compare: freezed == compare
            ? _value.compare
            : compare // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StatsQueryImpl implements _StatsQuery {
  const _$StatsQueryImpl({this.granularity, this.from, this.to, this.compare});

  factory _$StatsQueryImpl.fromJson(Map<String, dynamic> json) =>
      _$$StatsQueryImplFromJson(json);

  @override
  final StatsGranularity? granularity;
  @override
  final DateTime? from;
  @override
  final DateTime? to;
  @override
  final String? compare;

  @override
  String toString() {
    return 'StatsQuery(granularity: $granularity, from: $from, to: $to, compare: $compare)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StatsQueryImpl &&
            (identical(other.granularity, granularity) ||
                other.granularity == granularity) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.compare, compare) || other.compare == compare));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, granularity, from, to, compare);

  /// Create a copy of StatsQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StatsQueryImplCopyWith<_$StatsQueryImpl> get copyWith =>
      __$$StatsQueryImplCopyWithImpl<_$StatsQueryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StatsQueryImplToJson(this);
  }
}

abstract class _StatsQuery implements StatsQuery {
  const factory _StatsQuery({
    final StatsGranularity? granularity,
    final DateTime? from,
    final DateTime? to,
    final String? compare,
  }) = _$StatsQueryImpl;

  factory _StatsQuery.fromJson(Map<String, dynamic> json) =
      _$StatsQueryImpl.fromJson;

  @override
  StatsGranularity? get granularity;
  @override
  DateTime? get from;
  @override
  DateTime? get to;
  @override
  String? get compare;

  /// Create a copy of StatsQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StatsQueryImplCopyWith<_$StatsQueryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
