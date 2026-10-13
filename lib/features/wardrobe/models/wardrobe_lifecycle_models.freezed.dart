// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wardrobe_lifecycle_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WardrobeCare _$WardrobeCareFromJson(Map<String, dynamic> json) {
  return _WardrobeCare.fromJson(json);
}

/// @nodoc
mixin _$WardrobeCare {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String? get washTemp => throw _privateConstructorUsedError;
  String? get washProcess => throw _privateConstructorUsedError;
  String? get bleach => throw _privateConstructorUsedError;
  String? get dry => throw _privateConstructorUsedError;
  String? get iron => throw _privateConstructorUsedError;
  String? get professionalCare => throw _privateConstructorUsedError;
  String? get symbolStandard => throw _privateConstructorUsedError;
  int? get intervalDays => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get lastWashedAt => throw _privateConstructorUsedError;
  int get timesWashed => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get nextReminderAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeCare to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeCare
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeCareCopyWith<WardrobeCare> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeCareCopyWith<$Res> {
  factory $WardrobeCareCopyWith(
    WardrobeCare value,
    $Res Function(WardrobeCare) then,
  ) = _$WardrobeCareCopyWithImpl<$Res, WardrobeCare>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
    String groupId,
    String itemId,
    String? washTemp,
    String? washProcess,
    String? bleach,
    String? dry,
    String? iron,
    String? professionalCare,
    String? symbolStandard,
    int? intervalDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastWashedAt,
    int timesWashed,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? nextReminderAt,
  });
}

/// @nodoc
class _$WardrobeCareCopyWithImpl<$Res, $Val extends WardrobeCare>
    implements $WardrobeCareCopyWith<$Res> {
  _$WardrobeCareCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeCare
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? groupId = null,
    Object? itemId = null,
    Object? washTemp = freezed,
    Object? washProcess = freezed,
    Object? bleach = freezed,
    Object? dry = freezed,
    Object? iron = freezed,
    Object? professionalCare = freezed,
    Object? symbolStandard = freezed,
    Object? intervalDays = freezed,
    Object? lastWashedAt = freezed,
    Object? timesWashed = null,
    Object? nextReminderAt = freezed,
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
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            washTemp: freezed == washTemp
                ? _value.washTemp
                : washTemp // ignore: cast_nullable_to_non_nullable
                      as String?,
            washProcess: freezed == washProcess
                ? _value.washProcess
                : washProcess // ignore: cast_nullable_to_non_nullable
                      as String?,
            bleach: freezed == bleach
                ? _value.bleach
                : bleach // ignore: cast_nullable_to_non_nullable
                      as String?,
            dry: freezed == dry
                ? _value.dry
                : dry // ignore: cast_nullable_to_non_nullable
                      as String?,
            iron: freezed == iron
                ? _value.iron
                : iron // ignore: cast_nullable_to_non_nullable
                      as String?,
            professionalCare: freezed == professionalCare
                ? _value.professionalCare
                : professionalCare // ignore: cast_nullable_to_non_nullable
                      as String?,
            symbolStandard: freezed == symbolStandard
                ? _value.symbolStandard
                : symbolStandard // ignore: cast_nullable_to_non_nullable
                      as String?,
            intervalDays: freezed == intervalDays
                ? _value.intervalDays
                : intervalDays // ignore: cast_nullable_to_non_nullable
                      as int?,
            lastWashedAt: freezed == lastWashedAt
                ? _value.lastWashedAt
                : lastWashedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            timesWashed: null == timesWashed
                ? _value.timesWashed
                : timesWashed // ignore: cast_nullable_to_non_nullable
                      as int,
            nextReminderAt: freezed == nextReminderAt
                ? _value.nextReminderAt
                : nextReminderAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeCareImplCopyWith<$Res>
    implements $WardrobeCareCopyWith<$Res> {
  factory _$$WardrobeCareImplCopyWith(
    _$WardrobeCareImpl value,
    $Res Function(_$WardrobeCareImpl) then,
  ) = __$$WardrobeCareImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
    String groupId,
    String itemId,
    String? washTemp,
    String? washProcess,
    String? bleach,
    String? dry,
    String? iron,
    String? professionalCare,
    String? symbolStandard,
    int? intervalDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastWashedAt,
    int timesWashed,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? nextReminderAt,
  });
}

/// @nodoc
class __$$WardrobeCareImplCopyWithImpl<$Res>
    extends _$WardrobeCareCopyWithImpl<$Res, _$WardrobeCareImpl>
    implements _$$WardrobeCareImplCopyWith<$Res> {
  __$$WardrobeCareImplCopyWithImpl(
    _$WardrobeCareImpl _value,
    $Res Function(_$WardrobeCareImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeCare
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? groupId = null,
    Object? itemId = null,
    Object? washTemp = freezed,
    Object? washProcess = freezed,
    Object? bleach = freezed,
    Object? dry = freezed,
    Object? iron = freezed,
    Object? professionalCare = freezed,
    Object? symbolStandard = freezed,
    Object? intervalDays = freezed,
    Object? lastWashedAt = freezed,
    Object? timesWashed = null,
    Object? nextReminderAt = freezed,
  }) {
    return _then(
      _$WardrobeCareImpl(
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
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        washTemp: freezed == washTemp
            ? _value.washTemp
            : washTemp // ignore: cast_nullable_to_non_nullable
                  as String?,
        washProcess: freezed == washProcess
            ? _value.washProcess
            : washProcess // ignore: cast_nullable_to_non_nullable
                  as String?,
        bleach: freezed == bleach
            ? _value.bleach
            : bleach // ignore: cast_nullable_to_non_nullable
                  as String?,
        dry: freezed == dry
            ? _value.dry
            : dry // ignore: cast_nullable_to_non_nullable
                  as String?,
        iron: freezed == iron
            ? _value.iron
            : iron // ignore: cast_nullable_to_non_nullable
                  as String?,
        professionalCare: freezed == professionalCare
            ? _value.professionalCare
            : professionalCare // ignore: cast_nullable_to_non_nullable
                  as String?,
        symbolStandard: freezed == symbolStandard
            ? _value.symbolStandard
            : symbolStandard // ignore: cast_nullable_to_non_nullable
                  as String?,
        intervalDays: freezed == intervalDays
            ? _value.intervalDays
            : intervalDays // ignore: cast_nullable_to_non_nullable
                  as int?,
        lastWashedAt: freezed == lastWashedAt
            ? _value.lastWashedAt
            : lastWashedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        timesWashed: null == timesWashed
            ? _value.timesWashed
            : timesWashed // ignore: cast_nullable_to_non_nullable
                  as int,
        nextReminderAt: freezed == nextReminderAt
            ? _value.nextReminderAt
            : nextReminderAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeCareImpl implements _WardrobeCare {
  const _$WardrobeCareImpl({
    required this.id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.updatedAt,
    required this.groupId,
    required this.itemId,
    this.washTemp,
    this.washProcess,
    this.bleach,
    this.dry,
    this.iron,
    this.professionalCare,
    this.symbolStandard,
    this.intervalDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.lastWashedAt,
    this.timesWashed = 0,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.nextReminderAt,
  });

  factory _$WardrobeCareImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeCareImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime updatedAt;
  @override
  final String groupId;
  @override
  final String itemId;
  @override
  final String? washTemp;
  @override
  final String? washProcess;
  @override
  final String? bleach;
  @override
  final String? dry;
  @override
  final String? iron;
  @override
  final String? professionalCare;
  @override
  final String? symbolStandard;
  @override
  final int? intervalDays;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? lastWashedAt;
  @override
  @JsonKey()
  final int timesWashed;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? nextReminderAt;

  @override
  String toString() {
    return 'WardrobeCare(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, groupId: $groupId, itemId: $itemId, washTemp: $washTemp, washProcess: $washProcess, bleach: $bleach, dry: $dry, iron: $iron, professionalCare: $professionalCare, symbolStandard: $symbolStandard, intervalDays: $intervalDays, lastWashedAt: $lastWashedAt, timesWashed: $timesWashed, nextReminderAt: $nextReminderAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeCareImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.washTemp, washTemp) ||
                other.washTemp == washTemp) &&
            (identical(other.washProcess, washProcess) ||
                other.washProcess == washProcess) &&
            (identical(other.bleach, bleach) || other.bleach == bleach) &&
            (identical(other.dry, dry) || other.dry == dry) &&
            (identical(other.iron, iron) || other.iron == iron) &&
            (identical(other.professionalCare, professionalCare) ||
                other.professionalCare == professionalCare) &&
            (identical(other.symbolStandard, symbolStandard) ||
                other.symbolStandard == symbolStandard) &&
            (identical(other.intervalDays, intervalDays) ||
                other.intervalDays == intervalDays) &&
            (identical(other.lastWashedAt, lastWashedAt) ||
                other.lastWashedAt == lastWashedAt) &&
            (identical(other.timesWashed, timesWashed) ||
                other.timesWashed == timesWashed) &&
            (identical(other.nextReminderAt, nextReminderAt) ||
                other.nextReminderAt == nextReminderAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    createdAt,
    updatedAt,
    groupId,
    itemId,
    washTemp,
    washProcess,
    bleach,
    dry,
    iron,
    professionalCare,
    symbolStandard,
    intervalDays,
    lastWashedAt,
    timesWashed,
    nextReminderAt,
  );

  /// Create a copy of WardrobeCare
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeCareImplCopyWith<_$WardrobeCareImpl> get copyWith =>
      __$$WardrobeCareImplCopyWithImpl<_$WardrobeCareImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeCareImplToJson(this);
  }
}

abstract class _WardrobeCare implements WardrobeCare {
  const factory _WardrobeCare({
    required final String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime updatedAt,
    required final String groupId,
    required final String itemId,
    final String? washTemp,
    final String? washProcess,
    final String? bleach,
    final String? dry,
    final String? iron,
    final String? professionalCare,
    final String? symbolStandard,
    final int? intervalDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? lastWashedAt,
    final int timesWashed,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? nextReminderAt,
  }) = _$WardrobeCareImpl;

  factory _WardrobeCare.fromJson(Map<String, dynamic> json) =
      _$WardrobeCareImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt;
  @override
  String get groupId;
  @override
  String get itemId;
  @override
  String? get washTemp;
  @override
  String? get washProcess;
  @override
  String? get bleach;
  @override
  String? get dry;
  @override
  String? get iron;
  @override
  String? get professionalCare;
  @override
  String? get symbolStandard;
  @override
  int? get intervalDays;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get lastWashedAt;
  @override
  int get timesWashed;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get nextReminderAt;

  /// Create a copy of WardrobeCare
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeCareImplCopyWith<_$WardrobeCareImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeCareUpdateRequest _$WardrobeCareUpdateRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeCareUpdateRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeCareUpdateRequest {
  String? get washTemp => throw _privateConstructorUsedError;
  String? get washProcess => throw _privateConstructorUsedError;
  String? get bleach => throw _privateConstructorUsedError;
  String? get dry => throw _privateConstructorUsedError;
  String? get iron => throw _privateConstructorUsedError;
  String? get professionalCare => throw _privateConstructorUsedError;
  String? get symbolStandard => throw _privateConstructorUsedError;
  int? get intervalDays => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get nextReminderAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeCareUpdateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeCareUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeCareUpdateRequestCopyWith<WardrobeCareUpdateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeCareUpdateRequestCopyWith<$Res> {
  factory $WardrobeCareUpdateRequestCopyWith(
    WardrobeCareUpdateRequest value,
    $Res Function(WardrobeCareUpdateRequest) then,
  ) = _$WardrobeCareUpdateRequestCopyWithImpl<$Res, WardrobeCareUpdateRequest>;
  @useResult
  $Res call({
    String? washTemp,
    String? washProcess,
    String? bleach,
    String? dry,
    String? iron,
    String? professionalCare,
    String? symbolStandard,
    int? intervalDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? nextReminderAt,
  });
}

/// @nodoc
class _$WardrobeCareUpdateRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeCareUpdateRequest
>
    implements $WardrobeCareUpdateRequestCopyWith<$Res> {
  _$WardrobeCareUpdateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeCareUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? washTemp = freezed,
    Object? washProcess = freezed,
    Object? bleach = freezed,
    Object? dry = freezed,
    Object? iron = freezed,
    Object? professionalCare = freezed,
    Object? symbolStandard = freezed,
    Object? intervalDays = freezed,
    Object? nextReminderAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            washTemp: freezed == washTemp
                ? _value.washTemp
                : washTemp // ignore: cast_nullable_to_non_nullable
                      as String?,
            washProcess: freezed == washProcess
                ? _value.washProcess
                : washProcess // ignore: cast_nullable_to_non_nullable
                      as String?,
            bleach: freezed == bleach
                ? _value.bleach
                : bleach // ignore: cast_nullable_to_non_nullable
                      as String?,
            dry: freezed == dry
                ? _value.dry
                : dry // ignore: cast_nullable_to_non_nullable
                      as String?,
            iron: freezed == iron
                ? _value.iron
                : iron // ignore: cast_nullable_to_non_nullable
                      as String?,
            professionalCare: freezed == professionalCare
                ? _value.professionalCare
                : professionalCare // ignore: cast_nullable_to_non_nullable
                      as String?,
            symbolStandard: freezed == symbolStandard
                ? _value.symbolStandard
                : symbolStandard // ignore: cast_nullable_to_non_nullable
                      as String?,
            intervalDays: freezed == intervalDays
                ? _value.intervalDays
                : intervalDays // ignore: cast_nullable_to_non_nullable
                      as int?,
            nextReminderAt: freezed == nextReminderAt
                ? _value.nextReminderAt
                : nextReminderAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeCareUpdateRequestImplCopyWith<$Res>
    implements $WardrobeCareUpdateRequestCopyWith<$Res> {
  factory _$$WardrobeCareUpdateRequestImplCopyWith(
    _$WardrobeCareUpdateRequestImpl value,
    $Res Function(_$WardrobeCareUpdateRequestImpl) then,
  ) = __$$WardrobeCareUpdateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? washTemp,
    String? washProcess,
    String? bleach,
    String? dry,
    String? iron,
    String? professionalCare,
    String? symbolStandard,
    int? intervalDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? nextReminderAt,
  });
}

/// @nodoc
class __$$WardrobeCareUpdateRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeCareUpdateRequestCopyWithImpl<
          $Res,
          _$WardrobeCareUpdateRequestImpl
        >
    implements _$$WardrobeCareUpdateRequestImplCopyWith<$Res> {
  __$$WardrobeCareUpdateRequestImplCopyWithImpl(
    _$WardrobeCareUpdateRequestImpl _value,
    $Res Function(_$WardrobeCareUpdateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeCareUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? washTemp = freezed,
    Object? washProcess = freezed,
    Object? bleach = freezed,
    Object? dry = freezed,
    Object? iron = freezed,
    Object? professionalCare = freezed,
    Object? symbolStandard = freezed,
    Object? intervalDays = freezed,
    Object? nextReminderAt = freezed,
  }) {
    return _then(
      _$WardrobeCareUpdateRequestImpl(
        washTemp: freezed == washTemp
            ? _value.washTemp
            : washTemp // ignore: cast_nullable_to_non_nullable
                  as String?,
        washProcess: freezed == washProcess
            ? _value.washProcess
            : washProcess // ignore: cast_nullable_to_non_nullable
                  as String?,
        bleach: freezed == bleach
            ? _value.bleach
            : bleach // ignore: cast_nullable_to_non_nullable
                  as String?,
        dry: freezed == dry
            ? _value.dry
            : dry // ignore: cast_nullable_to_non_nullable
                  as String?,
        iron: freezed == iron
            ? _value.iron
            : iron // ignore: cast_nullable_to_non_nullable
                  as String?,
        professionalCare: freezed == professionalCare
            ? _value.professionalCare
            : professionalCare // ignore: cast_nullable_to_non_nullable
                  as String?,
        symbolStandard: freezed == symbolStandard
            ? _value.symbolStandard
            : symbolStandard // ignore: cast_nullable_to_non_nullable
                  as String?,
        intervalDays: freezed == intervalDays
            ? _value.intervalDays
            : intervalDays // ignore: cast_nullable_to_non_nullable
                  as int?,
        nextReminderAt: freezed == nextReminderAt
            ? _value.nextReminderAt
            : nextReminderAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeCareUpdateRequestImpl implements _WardrobeCareUpdateRequest {
  const _$WardrobeCareUpdateRequestImpl({
    this.washTemp,
    this.washProcess,
    this.bleach,
    this.dry,
    this.iron,
    this.professionalCare,
    this.symbolStandard,
    this.intervalDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.nextReminderAt,
  });

  factory _$WardrobeCareUpdateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeCareUpdateRequestImplFromJson(json);

  @override
  final String? washTemp;
  @override
  final String? washProcess;
  @override
  final String? bleach;
  @override
  final String? dry;
  @override
  final String? iron;
  @override
  final String? professionalCare;
  @override
  final String? symbolStandard;
  @override
  final int? intervalDays;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? nextReminderAt;

  @override
  String toString() {
    return 'WardrobeCareUpdateRequest(washTemp: $washTemp, washProcess: $washProcess, bleach: $bleach, dry: $dry, iron: $iron, professionalCare: $professionalCare, symbolStandard: $symbolStandard, intervalDays: $intervalDays, nextReminderAt: $nextReminderAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeCareUpdateRequestImpl &&
            (identical(other.washTemp, washTemp) ||
                other.washTemp == washTemp) &&
            (identical(other.washProcess, washProcess) ||
                other.washProcess == washProcess) &&
            (identical(other.bleach, bleach) || other.bleach == bleach) &&
            (identical(other.dry, dry) || other.dry == dry) &&
            (identical(other.iron, iron) || other.iron == iron) &&
            (identical(other.professionalCare, professionalCare) ||
                other.professionalCare == professionalCare) &&
            (identical(other.symbolStandard, symbolStandard) ||
                other.symbolStandard == symbolStandard) &&
            (identical(other.intervalDays, intervalDays) ||
                other.intervalDays == intervalDays) &&
            (identical(other.nextReminderAt, nextReminderAt) ||
                other.nextReminderAt == nextReminderAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    washTemp,
    washProcess,
    bleach,
    dry,
    iron,
    professionalCare,
    symbolStandard,
    intervalDays,
    nextReminderAt,
  );

  /// Create a copy of WardrobeCareUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeCareUpdateRequestImplCopyWith<_$WardrobeCareUpdateRequestImpl>
  get copyWith =>
      __$$WardrobeCareUpdateRequestImplCopyWithImpl<
        _$WardrobeCareUpdateRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeCareUpdateRequestImplToJson(this);
  }
}

abstract class _WardrobeCareUpdateRequest implements WardrobeCareUpdateRequest {
  const factory _WardrobeCareUpdateRequest({
    final String? washTemp,
    final String? washProcess,
    final String? bleach,
    final String? dry,
    final String? iron,
    final String? professionalCare,
    final String? symbolStandard,
    final int? intervalDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? nextReminderAt,
  }) = _$WardrobeCareUpdateRequestImpl;

  factory _WardrobeCareUpdateRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeCareUpdateRequestImpl.fromJson;

  @override
  String? get washTemp;
  @override
  String? get washProcess;
  @override
  String? get bleach;
  @override
  String? get dry;
  @override
  String? get iron;
  @override
  String? get professionalCare;
  @override
  String? get symbolStandard;
  @override
  int? get intervalDays;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get nextReminderAt;

  /// Create a copy of WardrobeCareUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeCareUpdateRequestImplCopyWith<_$WardrobeCareUpdateRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeWashEvent _$WardrobeWashEventFromJson(Map<String, dynamic> json) {
  return _WardrobeWashEvent.fromJson(json);
}

/// @nodoc
mixin _$WardrobeWashEvent {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String get wardrobeCareId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get washedAt => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this WardrobeWashEvent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeWashEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeWashEventCopyWith<WardrobeWashEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeWashEventCopyWith<$Res> {
  factory $WardrobeWashEventCopyWith(
    WardrobeWashEvent value,
    $Res Function(WardrobeWashEvent) then,
  ) = _$WardrobeWashEventCopyWithImpl<$Res, WardrobeWashEvent>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
    String groupId,
    String itemId,
    String wardrobeCareId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime washedAt,
    String? notes,
  });
}

/// @nodoc
class _$WardrobeWashEventCopyWithImpl<$Res, $Val extends WardrobeWashEvent>
    implements $WardrobeWashEventCopyWith<$Res> {
  _$WardrobeWashEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeWashEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? groupId = null,
    Object? itemId = null,
    Object? wardrobeCareId = null,
    Object? washedAt = null,
    Object? notes = freezed,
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
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            wardrobeCareId: null == wardrobeCareId
                ? _value.wardrobeCareId
                : wardrobeCareId // ignore: cast_nullable_to_non_nullable
                      as String,
            washedAt: null == washedAt
                ? _value.washedAt
                : washedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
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
abstract class _$$WardrobeWashEventImplCopyWith<$Res>
    implements $WardrobeWashEventCopyWith<$Res> {
  factory _$$WardrobeWashEventImplCopyWith(
    _$WardrobeWashEventImpl value,
    $Res Function(_$WardrobeWashEventImpl) then,
  ) = __$$WardrobeWashEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
    String groupId,
    String itemId,
    String wardrobeCareId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime washedAt,
    String? notes,
  });
}

/// @nodoc
class __$$WardrobeWashEventImplCopyWithImpl<$Res>
    extends _$WardrobeWashEventCopyWithImpl<$Res, _$WardrobeWashEventImpl>
    implements _$$WardrobeWashEventImplCopyWith<$Res> {
  __$$WardrobeWashEventImplCopyWithImpl(
    _$WardrobeWashEventImpl _value,
    $Res Function(_$WardrobeWashEventImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeWashEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? groupId = null,
    Object? itemId = null,
    Object? wardrobeCareId = null,
    Object? washedAt = null,
    Object? notes = freezed,
  }) {
    return _then(
      _$WardrobeWashEventImpl(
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
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        wardrobeCareId: null == wardrobeCareId
            ? _value.wardrobeCareId
            : wardrobeCareId // ignore: cast_nullable_to_non_nullable
                  as String,
        washedAt: null == washedAt
            ? _value.washedAt
            : washedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeWashEventImpl implements _WardrobeWashEvent {
  const _$WardrobeWashEventImpl({
    required this.id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.updatedAt,
    required this.groupId,
    required this.itemId,
    required this.wardrobeCareId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.washedAt,
    this.notes,
  });

  factory _$WardrobeWashEventImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeWashEventImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime updatedAt;
  @override
  final String groupId;
  @override
  final String itemId;
  @override
  final String wardrobeCareId;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime washedAt;
  @override
  final String? notes;

  @override
  String toString() {
    return 'WardrobeWashEvent(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, groupId: $groupId, itemId: $itemId, wardrobeCareId: $wardrobeCareId, washedAt: $washedAt, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeWashEventImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.wardrobeCareId, wardrobeCareId) ||
                other.wardrobeCareId == wardrobeCareId) &&
            (identical(other.washedAt, washedAt) ||
                other.washedAt == washedAt) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    createdAt,
    updatedAt,
    groupId,
    itemId,
    wardrobeCareId,
    washedAt,
    notes,
  );

  /// Create a copy of WardrobeWashEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeWashEventImplCopyWith<_$WardrobeWashEventImpl> get copyWith =>
      __$$WardrobeWashEventImplCopyWithImpl<_$WardrobeWashEventImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeWashEventImplToJson(this);
  }
}

abstract class _WardrobeWashEvent implements WardrobeWashEvent {
  const factory _WardrobeWashEvent({
    required final String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime updatedAt,
    required final String groupId,
    required final String itemId,
    required final String wardrobeCareId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime washedAt,
    final String? notes,
  }) = _$WardrobeWashEventImpl;

  factory _WardrobeWashEvent.fromJson(Map<String, dynamic> json) =
      _$WardrobeWashEventImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt;
  @override
  String get groupId;
  @override
  String get itemId;
  @override
  String get wardrobeCareId;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get washedAt;
  @override
  String? get notes;

  /// Create a copy of WardrobeWashEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeWashEventImplCopyWith<_$WardrobeWashEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeWashEventCreateRequest _$WardrobeWashEventCreateRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeWashEventCreateRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeWashEventCreateRequest {
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get washedAt => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this WardrobeWashEventCreateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeWashEventCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeWashEventCreateRequestCopyWith<WardrobeWashEventCreateRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeWashEventCreateRequestCopyWith<$Res> {
  factory $WardrobeWashEventCreateRequestCopyWith(
    WardrobeWashEventCreateRequest value,
    $Res Function(WardrobeWashEventCreateRequest) then,
  ) =
      _$WardrobeWashEventCreateRequestCopyWithImpl<
        $Res,
        WardrobeWashEventCreateRequest
      >;
  @useResult
  $Res call({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? washedAt,
    String? notes,
  });
}

/// @nodoc
class _$WardrobeWashEventCreateRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeWashEventCreateRequest
>
    implements $WardrobeWashEventCreateRequestCopyWith<$Res> {
  _$WardrobeWashEventCreateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeWashEventCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? washedAt = freezed, Object? notes = freezed}) {
    return _then(
      _value.copyWith(
            washedAt: freezed == washedAt
                ? _value.washedAt
                : washedAt // ignore: cast_nullable_to_non_nullable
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
abstract class _$$WardrobeWashEventCreateRequestImplCopyWith<$Res>
    implements $WardrobeWashEventCreateRequestCopyWith<$Res> {
  factory _$$WardrobeWashEventCreateRequestImplCopyWith(
    _$WardrobeWashEventCreateRequestImpl value,
    $Res Function(_$WardrobeWashEventCreateRequestImpl) then,
  ) = __$$WardrobeWashEventCreateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? washedAt,
    String? notes,
  });
}

/// @nodoc
class __$$WardrobeWashEventCreateRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeWashEventCreateRequestCopyWithImpl<
          $Res,
          _$WardrobeWashEventCreateRequestImpl
        >
    implements _$$WardrobeWashEventCreateRequestImplCopyWith<$Res> {
  __$$WardrobeWashEventCreateRequestImplCopyWithImpl(
    _$WardrobeWashEventCreateRequestImpl _value,
    $Res Function(_$WardrobeWashEventCreateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeWashEventCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? washedAt = freezed, Object? notes = freezed}) {
    return _then(
      _$WardrobeWashEventCreateRequestImpl(
        washedAt: freezed == washedAt
            ? _value.washedAt
            : washedAt // ignore: cast_nullable_to_non_nullable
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

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeWashEventCreateRequestImpl
    implements _WardrobeWashEventCreateRequest {
  const _$WardrobeWashEventCreateRequestImpl({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.washedAt,
    this.notes,
  });

  factory _$WardrobeWashEventCreateRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeWashEventCreateRequestImplFromJson(json);

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? washedAt;
  @override
  final String? notes;

  @override
  String toString() {
    return 'WardrobeWashEventCreateRequest(washedAt: $washedAt, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeWashEventCreateRequestImpl &&
            (identical(other.washedAt, washedAt) ||
                other.washedAt == washedAt) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, washedAt, notes);

  /// Create a copy of WardrobeWashEventCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeWashEventCreateRequestImplCopyWith<
    _$WardrobeWashEventCreateRequestImpl
  >
  get copyWith =>
      __$$WardrobeWashEventCreateRequestImplCopyWithImpl<
        _$WardrobeWashEventCreateRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeWashEventCreateRequestImplToJson(this);
  }
}

abstract class _WardrobeWashEventCreateRequest
    implements WardrobeWashEventCreateRequest {
  const factory _WardrobeWashEventCreateRequest({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? washedAt,
    final String? notes,
  }) = _$WardrobeWashEventCreateRequestImpl;

  factory _WardrobeWashEventCreateRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeWashEventCreateRequestImpl.fromJson;

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get washedAt;
  @override
  String? get notes;

  /// Create a copy of WardrobeWashEventCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeWashEventCreateRequestImplCopyWith<
    _$WardrobeWashEventCreateRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeWashEventsResponse _$WardrobeWashEventsResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeWashEventsResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeWashEventsResponse {
  List<WardrobeWashEvent> get events => throw _privateConstructorUsedError;

  /// Serializes this WardrobeWashEventsResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeWashEventsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeWashEventsResponseCopyWith<WardrobeWashEventsResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeWashEventsResponseCopyWith<$Res> {
  factory $WardrobeWashEventsResponseCopyWith(
    WardrobeWashEventsResponse value,
    $Res Function(WardrobeWashEventsResponse) then,
  ) =
      _$WardrobeWashEventsResponseCopyWithImpl<
        $Res,
        WardrobeWashEventsResponse
      >;
  @useResult
  $Res call({List<WardrobeWashEvent> events});
}

/// @nodoc
class _$WardrobeWashEventsResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeWashEventsResponse
>
    implements $WardrobeWashEventsResponseCopyWith<$Res> {
  _$WardrobeWashEventsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeWashEventsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? events = null}) {
    return _then(
      _value.copyWith(
            events: null == events
                ? _value.events
                : events // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeWashEvent>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeWashEventsResponseImplCopyWith<$Res>
    implements $WardrobeWashEventsResponseCopyWith<$Res> {
  factory _$$WardrobeWashEventsResponseImplCopyWith(
    _$WardrobeWashEventsResponseImpl value,
    $Res Function(_$WardrobeWashEventsResponseImpl) then,
  ) = __$$WardrobeWashEventsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WardrobeWashEvent> events});
}

/// @nodoc
class __$$WardrobeWashEventsResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeWashEventsResponseCopyWithImpl<
          $Res,
          _$WardrobeWashEventsResponseImpl
        >
    implements _$$WardrobeWashEventsResponseImplCopyWith<$Res> {
  __$$WardrobeWashEventsResponseImplCopyWithImpl(
    _$WardrobeWashEventsResponseImpl _value,
    $Res Function(_$WardrobeWashEventsResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeWashEventsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? events = null}) {
    return _then(
      _$WardrobeWashEventsResponseImpl(
        events: null == events
            ? _value._events
            : events // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeWashEvent>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeWashEventsResponseImpl implements _WardrobeWashEventsResponse {
  const _$WardrobeWashEventsResponseImpl({
    final List<WardrobeWashEvent> events = const <WardrobeWashEvent>[],
  }) : _events = events;

  factory _$WardrobeWashEventsResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeWashEventsResponseImplFromJson(json);

  final List<WardrobeWashEvent> _events;
  @override
  @JsonKey()
  List<WardrobeWashEvent> get events {
    if (_events is EqualUnmodifiableListView) return _events;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_events);
  }

  @override
  String toString() {
    return 'WardrobeWashEventsResponse(events: $events)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeWashEventsResponseImpl &&
            const DeepCollectionEquality().equals(other._events, _events));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_events));

  /// Create a copy of WardrobeWashEventsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeWashEventsResponseImplCopyWith<_$WardrobeWashEventsResponseImpl>
  get copyWith =>
      __$$WardrobeWashEventsResponseImplCopyWithImpl<
        _$WardrobeWashEventsResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeWashEventsResponseImplToJson(this);
  }
}

abstract class _WardrobeWashEventsResponse
    implements WardrobeWashEventsResponse {
  const factory _WardrobeWashEventsResponse({
    final List<WardrobeWashEvent> events,
  }) = _$WardrobeWashEventsResponseImpl;

  factory _WardrobeWashEventsResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeWashEventsResponseImpl.fromJson;

  @override
  List<WardrobeWashEvent> get events;

  /// Create a copy of WardrobeWashEventsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeWashEventsResponseImplCopyWith<_$WardrobeWashEventsResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeDamageNote _$WardrobeDamageNoteFromJson(Map<String, dynamic> json) {
  return _WardrobeDamageNote.fromJson(json);
}

/// @nodoc
mixin _$WardrobeDamageNote {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String get note => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get notedAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeDamageNote to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeDamageNote
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeDamageNoteCopyWith<WardrobeDamageNote> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeDamageNoteCopyWith<$Res> {
  factory $WardrobeDamageNoteCopyWith(
    WardrobeDamageNote value,
    $Res Function(WardrobeDamageNote) then,
  ) = _$WardrobeDamageNoteCopyWithImpl<$Res, WardrobeDamageNote>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
    String groupId,
    String itemId,
    String note,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime notedAt,
  });
}

/// @nodoc
class _$WardrobeDamageNoteCopyWithImpl<$Res, $Val extends WardrobeDamageNote>
    implements $WardrobeDamageNoteCopyWith<$Res> {
  _$WardrobeDamageNoteCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeDamageNote
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? groupId = null,
    Object? itemId = null,
    Object? note = null,
    Object? notedAt = null,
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
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            note: null == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String,
            notedAt: null == notedAt
                ? _value.notedAt
                : notedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeDamageNoteImplCopyWith<$Res>
    implements $WardrobeDamageNoteCopyWith<$Res> {
  factory _$$WardrobeDamageNoteImplCopyWith(
    _$WardrobeDamageNoteImpl value,
    $Res Function(_$WardrobeDamageNoteImpl) then,
  ) = __$$WardrobeDamageNoteImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
    String groupId,
    String itemId,
    String note,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime notedAt,
  });
}

/// @nodoc
class __$$WardrobeDamageNoteImplCopyWithImpl<$Res>
    extends _$WardrobeDamageNoteCopyWithImpl<$Res, _$WardrobeDamageNoteImpl>
    implements _$$WardrobeDamageNoteImplCopyWith<$Res> {
  __$$WardrobeDamageNoteImplCopyWithImpl(
    _$WardrobeDamageNoteImpl _value,
    $Res Function(_$WardrobeDamageNoteImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeDamageNote
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? groupId = null,
    Object? itemId = null,
    Object? note = null,
    Object? notedAt = null,
  }) {
    return _then(
      _$WardrobeDamageNoteImpl(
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
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        note: null == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String,
        notedAt: null == notedAt
            ? _value.notedAt
            : notedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeDamageNoteImpl implements _WardrobeDamageNote {
  const _$WardrobeDamageNoteImpl({
    required this.id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.updatedAt,
    required this.groupId,
    required this.itemId,
    required this.note,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.notedAt,
  });

  factory _$WardrobeDamageNoteImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeDamageNoteImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime updatedAt;
  @override
  final String groupId;
  @override
  final String itemId;
  @override
  final String note;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime notedAt;

  @override
  String toString() {
    return 'WardrobeDamageNote(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, groupId: $groupId, itemId: $itemId, note: $note, notedAt: $notedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeDamageNoteImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.notedAt, notedAt) || other.notedAt == notedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    createdAt,
    updatedAt,
    groupId,
    itemId,
    note,
    notedAt,
  );

  /// Create a copy of WardrobeDamageNote
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeDamageNoteImplCopyWith<_$WardrobeDamageNoteImpl> get copyWith =>
      __$$WardrobeDamageNoteImplCopyWithImpl<_$WardrobeDamageNoteImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeDamageNoteImplToJson(this);
  }
}

abstract class _WardrobeDamageNote implements WardrobeDamageNote {
  const factory _WardrobeDamageNote({
    required final String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime updatedAt,
    required final String groupId,
    required final String itemId,
    required final String note,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime notedAt,
  }) = _$WardrobeDamageNoteImpl;

  factory _WardrobeDamageNote.fromJson(Map<String, dynamic> json) =
      _$WardrobeDamageNoteImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt;
  @override
  String get groupId;
  @override
  String get itemId;
  @override
  String get note;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get notedAt;

  /// Create a copy of WardrobeDamageNote
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeDamageNoteImplCopyWith<_$WardrobeDamageNoteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeDamageNoteCreateRequest _$WardrobeDamageNoteCreateRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeDamageNoteCreateRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeDamageNoteCreateRequest {
  String get note => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get notedAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeDamageNoteCreateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeDamageNoteCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeDamageNoteCreateRequestCopyWith<WardrobeDamageNoteCreateRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeDamageNoteCreateRequestCopyWith<$Res> {
  factory $WardrobeDamageNoteCreateRequestCopyWith(
    WardrobeDamageNoteCreateRequest value,
    $Res Function(WardrobeDamageNoteCreateRequest) then,
  ) =
      _$WardrobeDamageNoteCreateRequestCopyWithImpl<
        $Res,
        WardrobeDamageNoteCreateRequest
      >;
  @useResult
  $Res call({
    String note,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? notedAt,
  });
}

/// @nodoc
class _$WardrobeDamageNoteCreateRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeDamageNoteCreateRequest
>
    implements $WardrobeDamageNoteCreateRequestCopyWith<$Res> {
  _$WardrobeDamageNoteCreateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeDamageNoteCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? note = null, Object? notedAt = freezed}) {
    return _then(
      _value.copyWith(
            note: null == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String,
            notedAt: freezed == notedAt
                ? _value.notedAt
                : notedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeDamageNoteCreateRequestImplCopyWith<$Res>
    implements $WardrobeDamageNoteCreateRequestCopyWith<$Res> {
  factory _$$WardrobeDamageNoteCreateRequestImplCopyWith(
    _$WardrobeDamageNoteCreateRequestImpl value,
    $Res Function(_$WardrobeDamageNoteCreateRequestImpl) then,
  ) = __$$WardrobeDamageNoteCreateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String note,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? notedAt,
  });
}

/// @nodoc
class __$$WardrobeDamageNoteCreateRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeDamageNoteCreateRequestCopyWithImpl<
          $Res,
          _$WardrobeDamageNoteCreateRequestImpl
        >
    implements _$$WardrobeDamageNoteCreateRequestImplCopyWith<$Res> {
  __$$WardrobeDamageNoteCreateRequestImplCopyWithImpl(
    _$WardrobeDamageNoteCreateRequestImpl _value,
    $Res Function(_$WardrobeDamageNoteCreateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeDamageNoteCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? note = null, Object? notedAt = freezed}) {
    return _then(
      _$WardrobeDamageNoteCreateRequestImpl(
        note: null == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String,
        notedAt: freezed == notedAt
            ? _value.notedAt
            : notedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeDamageNoteCreateRequestImpl
    implements _WardrobeDamageNoteCreateRequest {
  const _$WardrobeDamageNoteCreateRequestImpl({
    required this.note,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.notedAt,
  });

  factory _$WardrobeDamageNoteCreateRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeDamageNoteCreateRequestImplFromJson(json);

  @override
  final String note;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? notedAt;

  @override
  String toString() {
    return 'WardrobeDamageNoteCreateRequest(note: $note, notedAt: $notedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeDamageNoteCreateRequestImpl &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.notedAt, notedAt) || other.notedAt == notedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, note, notedAt);

  /// Create a copy of WardrobeDamageNoteCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeDamageNoteCreateRequestImplCopyWith<
    _$WardrobeDamageNoteCreateRequestImpl
  >
  get copyWith =>
      __$$WardrobeDamageNoteCreateRequestImplCopyWithImpl<
        _$WardrobeDamageNoteCreateRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeDamageNoteCreateRequestImplToJson(this);
  }
}

abstract class _WardrobeDamageNoteCreateRequest
    implements WardrobeDamageNoteCreateRequest {
  const factory _WardrobeDamageNoteCreateRequest({
    required final String note,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? notedAt,
  }) = _$WardrobeDamageNoteCreateRequestImpl;

  factory _WardrobeDamageNoteCreateRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeDamageNoteCreateRequestImpl.fromJson;

  @override
  String get note;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get notedAt;

  /// Create a copy of WardrobeDamageNoteCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeDamageNoteCreateRequestImplCopyWith<
    _$WardrobeDamageNoteCreateRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeDamageNotesResponse _$WardrobeDamageNotesResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeDamageNotesResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeDamageNotesResponse {
  List<WardrobeDamageNote> get notes => throw _privateConstructorUsedError;

  /// Serializes this WardrobeDamageNotesResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeDamageNotesResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeDamageNotesResponseCopyWith<WardrobeDamageNotesResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeDamageNotesResponseCopyWith<$Res> {
  factory $WardrobeDamageNotesResponseCopyWith(
    WardrobeDamageNotesResponse value,
    $Res Function(WardrobeDamageNotesResponse) then,
  ) =
      _$WardrobeDamageNotesResponseCopyWithImpl<
        $Res,
        WardrobeDamageNotesResponse
      >;
  @useResult
  $Res call({List<WardrobeDamageNote> notes});
}

/// @nodoc
class _$WardrobeDamageNotesResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeDamageNotesResponse
>
    implements $WardrobeDamageNotesResponseCopyWith<$Res> {
  _$WardrobeDamageNotesResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeDamageNotesResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? notes = null}) {
    return _then(
      _value.copyWith(
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeDamageNote>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeDamageNotesResponseImplCopyWith<$Res>
    implements $WardrobeDamageNotesResponseCopyWith<$Res> {
  factory _$$WardrobeDamageNotesResponseImplCopyWith(
    _$WardrobeDamageNotesResponseImpl value,
    $Res Function(_$WardrobeDamageNotesResponseImpl) then,
  ) = __$$WardrobeDamageNotesResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WardrobeDamageNote> notes});
}

/// @nodoc
class __$$WardrobeDamageNotesResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeDamageNotesResponseCopyWithImpl<
          $Res,
          _$WardrobeDamageNotesResponseImpl
        >
    implements _$$WardrobeDamageNotesResponseImplCopyWith<$Res> {
  __$$WardrobeDamageNotesResponseImplCopyWithImpl(
    _$WardrobeDamageNotesResponseImpl _value,
    $Res Function(_$WardrobeDamageNotesResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeDamageNotesResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? notes = null}) {
    return _then(
      _$WardrobeDamageNotesResponseImpl(
        notes: null == notes
            ? _value._notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeDamageNote>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeDamageNotesResponseImpl
    implements _WardrobeDamageNotesResponse {
  const _$WardrobeDamageNotesResponseImpl({
    final List<WardrobeDamageNote> notes = const <WardrobeDamageNote>[],
  }) : _notes = notes;

  factory _$WardrobeDamageNotesResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeDamageNotesResponseImplFromJson(json);

  final List<WardrobeDamageNote> _notes;
  @override
  @JsonKey()
  List<WardrobeDamageNote> get notes {
    if (_notes is EqualUnmodifiableListView) return _notes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_notes);
  }

  @override
  String toString() {
    return 'WardrobeDamageNotesResponse(notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeDamageNotesResponseImpl &&
            const DeepCollectionEquality().equals(other._notes, _notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_notes));

  /// Create a copy of WardrobeDamageNotesResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeDamageNotesResponseImplCopyWith<_$WardrobeDamageNotesResponseImpl>
  get copyWith =>
      __$$WardrobeDamageNotesResponseImplCopyWithImpl<
        _$WardrobeDamageNotesResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeDamageNotesResponseImplToJson(this);
  }
}

abstract class _WardrobeDamageNotesResponse
    implements WardrobeDamageNotesResponse {
  const factory _WardrobeDamageNotesResponse({
    final List<WardrobeDamageNote> notes,
  }) = _$WardrobeDamageNotesResponseImpl;

  factory _WardrobeDamageNotesResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeDamageNotesResponseImpl.fromJson;

  @override
  List<WardrobeDamageNote> get notes;

  /// Create a copy of WardrobeDamageNotesResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeDamageNotesResponseImplCopyWith<_$WardrobeDamageNotesResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeCareSearchResponse _$WardrobeCareSearchResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeCareSearchResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeCareSearchResponse {
  List<String> get itemIds => throw _privateConstructorUsedError;

  /// Serializes this WardrobeCareSearchResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeCareSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeCareSearchResponseCopyWith<WardrobeCareSearchResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeCareSearchResponseCopyWith<$Res> {
  factory $WardrobeCareSearchResponseCopyWith(
    WardrobeCareSearchResponse value,
    $Res Function(WardrobeCareSearchResponse) then,
  ) =
      _$WardrobeCareSearchResponseCopyWithImpl<
        $Res,
        WardrobeCareSearchResponse
      >;
  @useResult
  $Res call({List<String> itemIds});
}

/// @nodoc
class _$WardrobeCareSearchResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeCareSearchResponse
>
    implements $WardrobeCareSearchResponseCopyWith<$Res> {
  _$WardrobeCareSearchResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeCareSearchResponse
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
abstract class _$$WardrobeCareSearchResponseImplCopyWith<$Res>
    implements $WardrobeCareSearchResponseCopyWith<$Res> {
  factory _$$WardrobeCareSearchResponseImplCopyWith(
    _$WardrobeCareSearchResponseImpl value,
    $Res Function(_$WardrobeCareSearchResponseImpl) then,
  ) = __$$WardrobeCareSearchResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<String> itemIds});
}

/// @nodoc
class __$$WardrobeCareSearchResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeCareSearchResponseCopyWithImpl<
          $Res,
          _$WardrobeCareSearchResponseImpl
        >
    implements _$$WardrobeCareSearchResponseImplCopyWith<$Res> {
  __$$WardrobeCareSearchResponseImplCopyWithImpl(
    _$WardrobeCareSearchResponseImpl _value,
    $Res Function(_$WardrobeCareSearchResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeCareSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? itemIds = null}) {
    return _then(
      _$WardrobeCareSearchResponseImpl(
        itemIds: null == itemIds
            ? _value._itemIds
            : itemIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeCareSearchResponseImpl implements _WardrobeCareSearchResponse {
  const _$WardrobeCareSearchResponseImpl({
    final List<String> itemIds = const <String>[],
  }) : _itemIds = itemIds;

  factory _$WardrobeCareSearchResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeCareSearchResponseImplFromJson(json);

  final List<String> _itemIds;
  @override
  @JsonKey()
  List<String> get itemIds {
    if (_itemIds is EqualUnmodifiableListView) return _itemIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_itemIds);
  }

  @override
  String toString() {
    return 'WardrobeCareSearchResponse(itemIds: $itemIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeCareSearchResponseImpl &&
            const DeepCollectionEquality().equals(other._itemIds, _itemIds));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_itemIds));

  /// Create a copy of WardrobeCareSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeCareSearchResponseImplCopyWith<_$WardrobeCareSearchResponseImpl>
  get copyWith =>
      __$$WardrobeCareSearchResponseImplCopyWithImpl<
        _$WardrobeCareSearchResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeCareSearchResponseImplToJson(this);
  }
}

abstract class _WardrobeCareSearchResponse
    implements WardrobeCareSearchResponse {
  const factory _WardrobeCareSearchResponse({final List<String> itemIds}) =
      _$WardrobeCareSearchResponseImpl;

  factory _WardrobeCareSearchResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeCareSearchResponseImpl.fromJson;

  @override
  List<String> get itemIds;

  /// Create a copy of WardrobeCareSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeCareSearchResponseImplCopyWith<_$WardrobeCareSearchResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeLendingDetail _$WardrobeLendingDetailFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeLendingDetail.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLendingDetail {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String get hostLendingRecordId => throw _privateConstructorUsedError;
  int? get depositMinor => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;
  String? get conditionBefore => throw _privateConstructorUsedError;
  String? get conditionAfter => throw _privateConstructorUsedError;
  String? get conditionNotes => throw _privateConstructorUsedError;
  int? get reminderDays => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get nextReminderAt => throw _privateConstructorUsedError;

  /// Stored due-back instant (`due_back`). Older rows may lack it; read
  /// [dueBack] instead.
  @JsonKey(
    name: 'due_back',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get storedDueBack => throw _privateConstructorUsedError;

  /// Who the item was lent to.
  String? get contact => throw _privateConstructorUsedError;

  /// Notes written when the item came back (separate from the lend-time
  /// [conditionNotes]).
  String? get returnNotes => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLendingDetail to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLendingDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLendingDetailCopyWith<WardrobeLendingDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLendingDetailCopyWith<$Res> {
  factory $WardrobeLendingDetailCopyWith(
    WardrobeLendingDetail value,
    $Res Function(WardrobeLendingDetail) then,
  ) = _$WardrobeLendingDetailCopyWithImpl<$Res, WardrobeLendingDetail>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
    String groupId,
    String itemId,
    String hostLendingRecordId,
    int? depositMinor,
    String? currency,
    String? conditionBefore,
    String? conditionAfter,
    String? conditionNotes,
    int? reminderDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? nextReminderAt,
    @JsonKey(
      name: 'due_back',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? storedDueBack,
    String? contact,
    String? returnNotes,
  });
}

/// @nodoc
class _$WardrobeLendingDetailCopyWithImpl<
  $Res,
  $Val extends WardrobeLendingDetail
>
    implements $WardrobeLendingDetailCopyWith<$Res> {
  _$WardrobeLendingDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLendingDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? groupId = null,
    Object? itemId = null,
    Object? hostLendingRecordId = null,
    Object? depositMinor = freezed,
    Object? currency = freezed,
    Object? conditionBefore = freezed,
    Object? conditionAfter = freezed,
    Object? conditionNotes = freezed,
    Object? reminderDays = freezed,
    Object? nextReminderAt = freezed,
    Object? storedDueBack = freezed,
    Object? contact = freezed,
    Object? returnNotes = freezed,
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
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            hostLendingRecordId: null == hostLendingRecordId
                ? _value.hostLendingRecordId
                : hostLendingRecordId // ignore: cast_nullable_to_non_nullable
                      as String,
            depositMinor: freezed == depositMinor
                ? _value.depositMinor
                : depositMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
            conditionBefore: freezed == conditionBefore
                ? _value.conditionBefore
                : conditionBefore // ignore: cast_nullable_to_non_nullable
                      as String?,
            conditionAfter: freezed == conditionAfter
                ? _value.conditionAfter
                : conditionAfter // ignore: cast_nullable_to_non_nullable
                      as String?,
            conditionNotes: freezed == conditionNotes
                ? _value.conditionNotes
                : conditionNotes // ignore: cast_nullable_to_non_nullable
                      as String?,
            reminderDays: freezed == reminderDays
                ? _value.reminderDays
                : reminderDays // ignore: cast_nullable_to_non_nullable
                      as int?,
            nextReminderAt: freezed == nextReminderAt
                ? _value.nextReminderAt
                : nextReminderAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            storedDueBack: freezed == storedDueBack
                ? _value.storedDueBack
                : storedDueBack // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            contact: freezed == contact
                ? _value.contact
                : contact // ignore: cast_nullable_to_non_nullable
                      as String?,
            returnNotes: freezed == returnNotes
                ? _value.returnNotes
                : returnNotes // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeLendingDetailImplCopyWith<$Res>
    implements $WardrobeLendingDetailCopyWith<$Res> {
  factory _$$WardrobeLendingDetailImplCopyWith(
    _$WardrobeLendingDetailImpl value,
    $Res Function(_$WardrobeLendingDetailImpl) then,
  ) = __$$WardrobeLendingDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
    String groupId,
    String itemId,
    String hostLendingRecordId,
    int? depositMinor,
    String? currency,
    String? conditionBefore,
    String? conditionAfter,
    String? conditionNotes,
    int? reminderDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? nextReminderAt,
    @JsonKey(
      name: 'due_back',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? storedDueBack,
    String? contact,
    String? returnNotes,
  });
}

/// @nodoc
class __$$WardrobeLendingDetailImplCopyWithImpl<$Res>
    extends
        _$WardrobeLendingDetailCopyWithImpl<$Res, _$WardrobeLendingDetailImpl>
    implements _$$WardrobeLendingDetailImplCopyWith<$Res> {
  __$$WardrobeLendingDetailImplCopyWithImpl(
    _$WardrobeLendingDetailImpl _value,
    $Res Function(_$WardrobeLendingDetailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLendingDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? groupId = null,
    Object? itemId = null,
    Object? hostLendingRecordId = null,
    Object? depositMinor = freezed,
    Object? currency = freezed,
    Object? conditionBefore = freezed,
    Object? conditionAfter = freezed,
    Object? conditionNotes = freezed,
    Object? reminderDays = freezed,
    Object? nextReminderAt = freezed,
    Object? storedDueBack = freezed,
    Object? contact = freezed,
    Object? returnNotes = freezed,
  }) {
    return _then(
      _$WardrobeLendingDetailImpl(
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
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        hostLendingRecordId: null == hostLendingRecordId
            ? _value.hostLendingRecordId
            : hostLendingRecordId // ignore: cast_nullable_to_non_nullable
                  as String,
        depositMinor: freezed == depositMinor
            ? _value.depositMinor
            : depositMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
        conditionBefore: freezed == conditionBefore
            ? _value.conditionBefore
            : conditionBefore // ignore: cast_nullable_to_non_nullable
                  as String?,
        conditionAfter: freezed == conditionAfter
            ? _value.conditionAfter
            : conditionAfter // ignore: cast_nullable_to_non_nullable
                  as String?,
        conditionNotes: freezed == conditionNotes
            ? _value.conditionNotes
            : conditionNotes // ignore: cast_nullable_to_non_nullable
                  as String?,
        reminderDays: freezed == reminderDays
            ? _value.reminderDays
            : reminderDays // ignore: cast_nullable_to_non_nullable
                  as int?,
        nextReminderAt: freezed == nextReminderAt
            ? _value.nextReminderAt
            : nextReminderAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        storedDueBack: freezed == storedDueBack
            ? _value.storedDueBack
            : storedDueBack // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        contact: freezed == contact
            ? _value.contact
            : contact // ignore: cast_nullable_to_non_nullable
                  as String?,
        returnNotes: freezed == returnNotes
            ? _value.returnNotes
            : returnNotes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeLendingDetailImpl extends _WardrobeLendingDetail {
  const _$WardrobeLendingDetailImpl({
    required this.id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.updatedAt,
    required this.groupId,
    required this.itemId,
    required this.hostLendingRecordId,
    this.depositMinor,
    this.currency,
    this.conditionBefore,
    this.conditionAfter,
    this.conditionNotes,
    this.reminderDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.nextReminderAt,
    @JsonKey(
      name: 'due_back',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.storedDueBack,
    this.contact,
    this.returnNotes,
  }) : super._();

  factory _$WardrobeLendingDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeLendingDetailImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime updatedAt;
  @override
  final String groupId;
  @override
  final String itemId;
  @override
  final String hostLendingRecordId;
  @override
  final int? depositMinor;
  @override
  final String? currency;
  @override
  final String? conditionBefore;
  @override
  final String? conditionAfter;
  @override
  final String? conditionNotes;
  @override
  final int? reminderDays;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? nextReminderAt;

  /// Stored due-back instant (`due_back`). Older rows may lack it; read
  /// [dueBack] instead.
  @override
  @JsonKey(
    name: 'due_back',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  final DateTime? storedDueBack;

  /// Who the item was lent to.
  @override
  final String? contact;

  /// Notes written when the item came back (separate from the lend-time
  /// [conditionNotes]).
  @override
  final String? returnNotes;

  @override
  String toString() {
    return 'WardrobeLendingDetail(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, groupId: $groupId, itemId: $itemId, hostLendingRecordId: $hostLendingRecordId, depositMinor: $depositMinor, currency: $currency, conditionBefore: $conditionBefore, conditionAfter: $conditionAfter, conditionNotes: $conditionNotes, reminderDays: $reminderDays, nextReminderAt: $nextReminderAt, storedDueBack: $storedDueBack, contact: $contact, returnNotes: $returnNotes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLendingDetailImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.hostLendingRecordId, hostLendingRecordId) ||
                other.hostLendingRecordId == hostLendingRecordId) &&
            (identical(other.depositMinor, depositMinor) ||
                other.depositMinor == depositMinor) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.conditionBefore, conditionBefore) ||
                other.conditionBefore == conditionBefore) &&
            (identical(other.conditionAfter, conditionAfter) ||
                other.conditionAfter == conditionAfter) &&
            (identical(other.conditionNotes, conditionNotes) ||
                other.conditionNotes == conditionNotes) &&
            (identical(other.reminderDays, reminderDays) ||
                other.reminderDays == reminderDays) &&
            (identical(other.nextReminderAt, nextReminderAt) ||
                other.nextReminderAt == nextReminderAt) &&
            (identical(other.storedDueBack, storedDueBack) ||
                other.storedDueBack == storedDueBack) &&
            (identical(other.contact, contact) || other.contact == contact) &&
            (identical(other.returnNotes, returnNotes) ||
                other.returnNotes == returnNotes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    createdAt,
    updatedAt,
    groupId,
    itemId,
    hostLendingRecordId,
    depositMinor,
    currency,
    conditionBefore,
    conditionAfter,
    conditionNotes,
    reminderDays,
    nextReminderAt,
    storedDueBack,
    contact,
    returnNotes,
  );

  /// Create a copy of WardrobeLendingDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLendingDetailImplCopyWith<_$WardrobeLendingDetailImpl>
  get copyWith =>
      __$$WardrobeLendingDetailImplCopyWithImpl<_$WardrobeLendingDetailImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLendingDetailImplToJson(this);
  }
}

abstract class _WardrobeLendingDetail extends WardrobeLendingDetail {
  const factory _WardrobeLendingDetail({
    required final String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime updatedAt,
    required final String groupId,
    required final String itemId,
    required final String hostLendingRecordId,
    final int? depositMinor,
    final String? currency,
    final String? conditionBefore,
    final String? conditionAfter,
    final String? conditionNotes,
    final int? reminderDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? nextReminderAt,
    @JsonKey(
      name: 'due_back',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? storedDueBack,
    final String? contact,
    final String? returnNotes,
  }) = _$WardrobeLendingDetailImpl;
  const _WardrobeLendingDetail._() : super._();

  factory _WardrobeLendingDetail.fromJson(Map<String, dynamic> json) =
      _$WardrobeLendingDetailImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt;
  @override
  String get groupId;
  @override
  String get itemId;
  @override
  String get hostLendingRecordId;
  @override
  int? get depositMinor;
  @override
  String? get currency;
  @override
  String? get conditionBefore;
  @override
  String? get conditionAfter;
  @override
  String? get conditionNotes;
  @override
  int? get reminderDays;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get nextReminderAt;

  /// Stored due-back instant (`due_back`). Older rows may lack it; read
  /// [dueBack] instead.
  @override
  @JsonKey(
    name: 'due_back',
    fromJson: _nullableDateTimeFromJson,
    toJson: _nullableDateTimeToJson,
  )
  DateTime? get storedDueBack;

  /// Who the item was lent to.
  @override
  String? get contact;

  /// Notes written when the item came back (separate from the lend-time
  /// [conditionNotes]).
  @override
  String? get returnNotes;

  /// Create a copy of WardrobeLendingDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLendingDetailImplCopyWith<_$WardrobeLendingDetailImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeLendOutRequest _$WardrobeLendOutRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeLendOutRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLendOutRequest {
  String? get contact => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get lentOn => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get dueBack => throw _privateConstructorUsedError;
  String? get conditionBefore => throw _privateConstructorUsedError;
  int? get depositMinor => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  int? get reminderDays => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLendOutRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLendOutRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLendOutRequestCopyWith<WardrobeLendOutRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLendOutRequestCopyWith<$Res> {
  factory $WardrobeLendOutRequestCopyWith(
    WardrobeLendOutRequest value,
    $Res Function(WardrobeLendOutRequest) then,
  ) = _$WardrobeLendOutRequestCopyWithImpl<$Res, WardrobeLendOutRequest>;
  @useResult
  $Res call({
    String? contact,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lentOn,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime dueBack,
    String? conditionBefore,
    int? depositMinor,
    String? currency,
    String? notes,
    int? reminderDays,
  });
}

/// @nodoc
class _$WardrobeLendOutRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeLendOutRequest
>
    implements $WardrobeLendOutRequestCopyWith<$Res> {
  _$WardrobeLendOutRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLendOutRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contact = freezed,
    Object? lentOn = freezed,
    Object? dueBack = null,
    Object? conditionBefore = freezed,
    Object? depositMinor = freezed,
    Object? currency = freezed,
    Object? notes = freezed,
    Object? reminderDays = freezed,
  }) {
    return _then(
      _value.copyWith(
            contact: freezed == contact
                ? _value.contact
                : contact // ignore: cast_nullable_to_non_nullable
                      as String?,
            lentOn: freezed == lentOn
                ? _value.lentOn
                : lentOn // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            dueBack: null == dueBack
                ? _value.dueBack
                : dueBack // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            conditionBefore: freezed == conditionBefore
                ? _value.conditionBefore
                : conditionBefore // ignore: cast_nullable_to_non_nullable
                      as String?,
            depositMinor: freezed == depositMinor
                ? _value.depositMinor
                : depositMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            reminderDays: freezed == reminderDays
                ? _value.reminderDays
                : reminderDays // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeLendOutRequestImplCopyWith<$Res>
    implements $WardrobeLendOutRequestCopyWith<$Res> {
  factory _$$WardrobeLendOutRequestImplCopyWith(
    _$WardrobeLendOutRequestImpl value,
    $Res Function(_$WardrobeLendOutRequestImpl) then,
  ) = __$$WardrobeLendOutRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? contact,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lentOn,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime dueBack,
    String? conditionBefore,
    int? depositMinor,
    String? currency,
    String? notes,
    int? reminderDays,
  });
}

/// @nodoc
class __$$WardrobeLendOutRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeLendOutRequestCopyWithImpl<$Res, _$WardrobeLendOutRequestImpl>
    implements _$$WardrobeLendOutRequestImplCopyWith<$Res> {
  __$$WardrobeLendOutRequestImplCopyWithImpl(
    _$WardrobeLendOutRequestImpl _value,
    $Res Function(_$WardrobeLendOutRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLendOutRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contact = freezed,
    Object? lentOn = freezed,
    Object? dueBack = null,
    Object? conditionBefore = freezed,
    Object? depositMinor = freezed,
    Object? currency = freezed,
    Object? notes = freezed,
    Object? reminderDays = freezed,
  }) {
    return _then(
      _$WardrobeLendOutRequestImpl(
        contact: freezed == contact
            ? _value.contact
            : contact // ignore: cast_nullable_to_non_nullable
                  as String?,
        lentOn: freezed == lentOn
            ? _value.lentOn
            : lentOn // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        dueBack: null == dueBack
            ? _value.dueBack
            : dueBack // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        conditionBefore: freezed == conditionBefore
            ? _value.conditionBefore
            : conditionBefore // ignore: cast_nullable_to_non_nullable
                  as String?,
        depositMinor: freezed == depositMinor
            ? _value.depositMinor
            : depositMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        reminderDays: freezed == reminderDays
            ? _value.reminderDays
            : reminderDays // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeLendOutRequestImpl implements _WardrobeLendOutRequest {
  const _$WardrobeLendOutRequestImpl({
    this.contact,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.lentOn,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.dueBack,
    this.conditionBefore,
    this.depositMinor,
    this.currency,
    this.notes,
    this.reminderDays,
  });

  factory _$WardrobeLendOutRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeLendOutRequestImplFromJson(json);

  @override
  final String? contact;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? lentOn;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime dueBack;
  @override
  final String? conditionBefore;
  @override
  final int? depositMinor;
  @override
  final String? currency;
  @override
  final String? notes;
  @override
  final int? reminderDays;

  @override
  String toString() {
    return 'WardrobeLendOutRequest(contact: $contact, lentOn: $lentOn, dueBack: $dueBack, conditionBefore: $conditionBefore, depositMinor: $depositMinor, currency: $currency, notes: $notes, reminderDays: $reminderDays)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLendOutRequestImpl &&
            (identical(other.contact, contact) || other.contact == contact) &&
            (identical(other.lentOn, lentOn) || other.lentOn == lentOn) &&
            (identical(other.dueBack, dueBack) || other.dueBack == dueBack) &&
            (identical(other.conditionBefore, conditionBefore) ||
                other.conditionBefore == conditionBefore) &&
            (identical(other.depositMinor, depositMinor) ||
                other.depositMinor == depositMinor) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.reminderDays, reminderDays) ||
                other.reminderDays == reminderDays));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    contact,
    lentOn,
    dueBack,
    conditionBefore,
    depositMinor,
    currency,
    notes,
    reminderDays,
  );

  /// Create a copy of WardrobeLendOutRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLendOutRequestImplCopyWith<_$WardrobeLendOutRequestImpl>
  get copyWith =>
      __$$WardrobeLendOutRequestImplCopyWithImpl<_$WardrobeLendOutRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLendOutRequestImplToJson(this);
  }
}

abstract class _WardrobeLendOutRequest implements WardrobeLendOutRequest {
  const factory _WardrobeLendOutRequest({
    final String? contact,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? lentOn,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime dueBack,
    final String? conditionBefore,
    final int? depositMinor,
    final String? currency,
    final String? notes,
    final int? reminderDays,
  }) = _$WardrobeLendOutRequestImpl;

  factory _WardrobeLendOutRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeLendOutRequestImpl.fromJson;

  @override
  String? get contact;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get lentOn;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get dueBack;
  @override
  String? get conditionBefore;
  @override
  int? get depositMinor;
  @override
  String? get currency;
  @override
  String? get notes;
  @override
  int? get reminderDays;

  /// Create a copy of WardrobeLendOutRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLendOutRequestImplCopyWith<_$WardrobeLendOutRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeLendOutResponse _$WardrobeLendOutResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeLendOutResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLendOutResponse {
  WardrobeLendingDetail get detail => throw _privateConstructorUsedError;
  String get hostRecordId => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLendOutResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLendOutResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLendOutResponseCopyWith<WardrobeLendOutResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLendOutResponseCopyWith<$Res> {
  factory $WardrobeLendOutResponseCopyWith(
    WardrobeLendOutResponse value,
    $Res Function(WardrobeLendOutResponse) then,
  ) = _$WardrobeLendOutResponseCopyWithImpl<$Res, WardrobeLendOutResponse>;
  @useResult
  $Res call({WardrobeLendingDetail detail, String hostRecordId});

  $WardrobeLendingDetailCopyWith<$Res> get detail;
}

/// @nodoc
class _$WardrobeLendOutResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeLendOutResponse
>
    implements $WardrobeLendOutResponseCopyWith<$Res> {
  _$WardrobeLendOutResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLendOutResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? detail = null, Object? hostRecordId = null}) {
    return _then(
      _value.copyWith(
            detail: null == detail
                ? _value.detail
                : detail // ignore: cast_nullable_to_non_nullable
                      as WardrobeLendingDetail,
            hostRecordId: null == hostRecordId
                ? _value.hostRecordId
                : hostRecordId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }

  /// Create a copy of WardrobeLendOutResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeLendingDetailCopyWith<$Res> get detail {
    return $WardrobeLendingDetailCopyWith<$Res>(_value.detail, (value) {
      return _then(_value.copyWith(detail: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WardrobeLendOutResponseImplCopyWith<$Res>
    implements $WardrobeLendOutResponseCopyWith<$Res> {
  factory _$$WardrobeLendOutResponseImplCopyWith(
    _$WardrobeLendOutResponseImpl value,
    $Res Function(_$WardrobeLendOutResponseImpl) then,
  ) = __$$WardrobeLendOutResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({WardrobeLendingDetail detail, String hostRecordId});

  @override
  $WardrobeLendingDetailCopyWith<$Res> get detail;
}

/// @nodoc
class __$$WardrobeLendOutResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeLendOutResponseCopyWithImpl<
          $Res,
          _$WardrobeLendOutResponseImpl
        >
    implements _$$WardrobeLendOutResponseImplCopyWith<$Res> {
  __$$WardrobeLendOutResponseImplCopyWithImpl(
    _$WardrobeLendOutResponseImpl _value,
    $Res Function(_$WardrobeLendOutResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLendOutResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? detail = null, Object? hostRecordId = null}) {
    return _then(
      _$WardrobeLendOutResponseImpl(
        detail: null == detail
            ? _value.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as WardrobeLendingDetail,
        hostRecordId: null == hostRecordId
            ? _value.hostRecordId
            : hostRecordId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeLendOutResponseImpl implements _WardrobeLendOutResponse {
  const _$WardrobeLendOutResponseImpl({
    required this.detail,
    required this.hostRecordId,
  });

  factory _$WardrobeLendOutResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeLendOutResponseImplFromJson(json);

  @override
  final WardrobeLendingDetail detail;
  @override
  final String hostRecordId;

  @override
  String toString() {
    return 'WardrobeLendOutResponse(detail: $detail, hostRecordId: $hostRecordId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLendOutResponseImpl &&
            (identical(other.detail, detail) || other.detail == detail) &&
            (identical(other.hostRecordId, hostRecordId) ||
                other.hostRecordId == hostRecordId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, detail, hostRecordId);

  /// Create a copy of WardrobeLendOutResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLendOutResponseImplCopyWith<_$WardrobeLendOutResponseImpl>
  get copyWith =>
      __$$WardrobeLendOutResponseImplCopyWithImpl<
        _$WardrobeLendOutResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLendOutResponseImplToJson(this);
  }
}

abstract class _WardrobeLendOutResponse implements WardrobeLendOutResponse {
  const factory _WardrobeLendOutResponse({
    required final WardrobeLendingDetail detail,
    required final String hostRecordId,
  }) = _$WardrobeLendOutResponseImpl;

  factory _WardrobeLendOutResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeLendOutResponseImpl.fromJson;

  @override
  WardrobeLendingDetail get detail;
  @override
  String get hostRecordId;

  /// Create a copy of WardrobeLendOutResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLendOutResponseImplCopyWith<_$WardrobeLendOutResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeLendReturnRequest _$WardrobeLendReturnRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeLendReturnRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLendReturnRequest {
  String get lendingDetailId => throw _privateConstructorUsedError;
  String get hostRecordId => throw _privateConstructorUsedError;
  String? get conditionAfter => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLendReturnRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLendReturnRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLendReturnRequestCopyWith<WardrobeLendReturnRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLendReturnRequestCopyWith<$Res> {
  factory $WardrobeLendReturnRequestCopyWith(
    WardrobeLendReturnRequest value,
    $Res Function(WardrobeLendReturnRequest) then,
  ) = _$WardrobeLendReturnRequestCopyWithImpl<$Res, WardrobeLendReturnRequest>;
  @useResult
  $Res call({
    String lendingDetailId,
    String hostRecordId,
    String? conditionAfter,
    String? notes,
  });
}

/// @nodoc
class _$WardrobeLendReturnRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeLendReturnRequest
>
    implements $WardrobeLendReturnRequestCopyWith<$Res> {
  _$WardrobeLendReturnRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLendReturnRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lendingDetailId = null,
    Object? hostRecordId = null,
    Object? conditionAfter = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            lendingDetailId: null == lendingDetailId
                ? _value.lendingDetailId
                : lendingDetailId // ignore: cast_nullable_to_non_nullable
                      as String,
            hostRecordId: null == hostRecordId
                ? _value.hostRecordId
                : hostRecordId // ignore: cast_nullable_to_non_nullable
                      as String,
            conditionAfter: freezed == conditionAfter
                ? _value.conditionAfter
                : conditionAfter // ignore: cast_nullable_to_non_nullable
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
abstract class _$$WardrobeLendReturnRequestImplCopyWith<$Res>
    implements $WardrobeLendReturnRequestCopyWith<$Res> {
  factory _$$WardrobeLendReturnRequestImplCopyWith(
    _$WardrobeLendReturnRequestImpl value,
    $Res Function(_$WardrobeLendReturnRequestImpl) then,
  ) = __$$WardrobeLendReturnRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String lendingDetailId,
    String hostRecordId,
    String? conditionAfter,
    String? notes,
  });
}

/// @nodoc
class __$$WardrobeLendReturnRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeLendReturnRequestCopyWithImpl<
          $Res,
          _$WardrobeLendReturnRequestImpl
        >
    implements _$$WardrobeLendReturnRequestImplCopyWith<$Res> {
  __$$WardrobeLendReturnRequestImplCopyWithImpl(
    _$WardrobeLendReturnRequestImpl _value,
    $Res Function(_$WardrobeLendReturnRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLendReturnRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lendingDetailId = null,
    Object? hostRecordId = null,
    Object? conditionAfter = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$WardrobeLendReturnRequestImpl(
        lendingDetailId: null == lendingDetailId
            ? _value.lendingDetailId
            : lendingDetailId // ignore: cast_nullable_to_non_nullable
                  as String,
        hostRecordId: null == hostRecordId
            ? _value.hostRecordId
            : hostRecordId // ignore: cast_nullable_to_non_nullable
                  as String,
        conditionAfter: freezed == conditionAfter
            ? _value.conditionAfter
            : conditionAfter // ignore: cast_nullable_to_non_nullable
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

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeLendReturnRequestImpl implements _WardrobeLendReturnRequest {
  const _$WardrobeLendReturnRequestImpl({
    required this.lendingDetailId,
    required this.hostRecordId,
    this.conditionAfter,
    this.notes,
  });

  factory _$WardrobeLendReturnRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeLendReturnRequestImplFromJson(json);

  @override
  final String lendingDetailId;
  @override
  final String hostRecordId;
  @override
  final String? conditionAfter;
  @override
  final String? notes;

  @override
  String toString() {
    return 'WardrobeLendReturnRequest(lendingDetailId: $lendingDetailId, hostRecordId: $hostRecordId, conditionAfter: $conditionAfter, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLendReturnRequestImpl &&
            (identical(other.lendingDetailId, lendingDetailId) ||
                other.lendingDetailId == lendingDetailId) &&
            (identical(other.hostRecordId, hostRecordId) ||
                other.hostRecordId == hostRecordId) &&
            (identical(other.conditionAfter, conditionAfter) ||
                other.conditionAfter == conditionAfter) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    lendingDetailId,
    hostRecordId,
    conditionAfter,
    notes,
  );

  /// Create a copy of WardrobeLendReturnRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLendReturnRequestImplCopyWith<_$WardrobeLendReturnRequestImpl>
  get copyWith =>
      __$$WardrobeLendReturnRequestImplCopyWithImpl<
        _$WardrobeLendReturnRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLendReturnRequestImplToJson(this);
  }
}

abstract class _WardrobeLendReturnRequest implements WardrobeLendReturnRequest {
  const factory _WardrobeLendReturnRequest({
    required final String lendingDetailId,
    required final String hostRecordId,
    final String? conditionAfter,
    final String? notes,
  }) = _$WardrobeLendReturnRequestImpl;

  factory _WardrobeLendReturnRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeLendReturnRequestImpl.fromJson;

  @override
  String get lendingDetailId;
  @override
  String get hostRecordId;
  @override
  String? get conditionAfter;
  @override
  String? get notes;

  /// Create a copy of WardrobeLendReturnRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLendReturnRequestImplCopyWith<_$WardrobeLendReturnRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeActiveLendingsResponse _$WardrobeActiveLendingsResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeActiveLendingsResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeActiveLendingsResponse {
  List<WardrobeLendingDetail> get lendings =>
      throw _privateConstructorUsedError;

  /// Serializes this WardrobeActiveLendingsResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeActiveLendingsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeActiveLendingsResponseCopyWith<WardrobeActiveLendingsResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeActiveLendingsResponseCopyWith<$Res> {
  factory $WardrobeActiveLendingsResponseCopyWith(
    WardrobeActiveLendingsResponse value,
    $Res Function(WardrobeActiveLendingsResponse) then,
  ) =
      _$WardrobeActiveLendingsResponseCopyWithImpl<
        $Res,
        WardrobeActiveLendingsResponse
      >;
  @useResult
  $Res call({List<WardrobeLendingDetail> lendings});
}

/// @nodoc
class _$WardrobeActiveLendingsResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeActiveLendingsResponse
>
    implements $WardrobeActiveLendingsResponseCopyWith<$Res> {
  _$WardrobeActiveLendingsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeActiveLendingsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lendings = null}) {
    return _then(
      _value.copyWith(
            lendings: null == lendings
                ? _value.lendings
                : lendings // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeLendingDetail>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeActiveLendingsResponseImplCopyWith<$Res>
    implements $WardrobeActiveLendingsResponseCopyWith<$Res> {
  factory _$$WardrobeActiveLendingsResponseImplCopyWith(
    _$WardrobeActiveLendingsResponseImpl value,
    $Res Function(_$WardrobeActiveLendingsResponseImpl) then,
  ) = __$$WardrobeActiveLendingsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WardrobeLendingDetail> lendings});
}

/// @nodoc
class __$$WardrobeActiveLendingsResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeActiveLendingsResponseCopyWithImpl<
          $Res,
          _$WardrobeActiveLendingsResponseImpl
        >
    implements _$$WardrobeActiveLendingsResponseImplCopyWith<$Res> {
  __$$WardrobeActiveLendingsResponseImplCopyWithImpl(
    _$WardrobeActiveLendingsResponseImpl _value,
    $Res Function(_$WardrobeActiveLendingsResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeActiveLendingsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lendings = null}) {
    return _then(
      _$WardrobeActiveLendingsResponseImpl(
        lendings: null == lendings
            ? _value._lendings
            : lendings // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeLendingDetail>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeActiveLendingsResponseImpl
    implements _WardrobeActiveLendingsResponse {
  const _$WardrobeActiveLendingsResponseImpl({
    final List<WardrobeLendingDetail> lendings =
        const <WardrobeLendingDetail>[],
  }) : _lendings = lendings;

  factory _$WardrobeActiveLendingsResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeActiveLendingsResponseImplFromJson(json);

  final List<WardrobeLendingDetail> _lendings;
  @override
  @JsonKey()
  List<WardrobeLendingDetail> get lendings {
    if (_lendings is EqualUnmodifiableListView) return _lendings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lendings);
  }

  @override
  String toString() {
    return 'WardrobeActiveLendingsResponse(lendings: $lendings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeActiveLendingsResponseImpl &&
            const DeepCollectionEquality().equals(other._lendings, _lendings));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_lendings));

  /// Create a copy of WardrobeActiveLendingsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeActiveLendingsResponseImplCopyWith<
    _$WardrobeActiveLendingsResponseImpl
  >
  get copyWith =>
      __$$WardrobeActiveLendingsResponseImplCopyWithImpl<
        _$WardrobeActiveLendingsResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeActiveLendingsResponseImplToJson(this);
  }
}

abstract class _WardrobeActiveLendingsResponse
    implements WardrobeActiveLendingsResponse {
  const factory _WardrobeActiveLendingsResponse({
    final List<WardrobeLendingDetail> lendings,
  }) = _$WardrobeActiveLendingsResponseImpl;

  factory _WardrobeActiveLendingsResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeActiveLendingsResponseImpl.fromJson;

  @override
  List<WardrobeLendingDetail> get lendings;

  /// Create a copy of WardrobeActiveLendingsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeActiveLendingsResponseImplCopyWith<
    _$WardrobeActiveLendingsResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeBorrowingRecord _$WardrobeBorrowingRecordFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeBorrowingRecord.fromJson(json);
}

/// @nodoc
mixin _$WardrobeBorrowingRecord {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get lenderName => throw _privateConstructorUsedError;
  String? get lenderContact => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get borrowedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get dueBackAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get returnedAt => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String? get serialOrPhotoUrl => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this WardrobeBorrowingRecord to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeBorrowingRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeBorrowingRecordCopyWith<WardrobeBorrowingRecord> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeBorrowingRecordCopyWith<$Res> {
  factory $WardrobeBorrowingRecordCopyWith(
    WardrobeBorrowingRecord value,
    $Res Function(WardrobeBorrowingRecord) then,
  ) = _$WardrobeBorrowingRecordCopyWithImpl<$Res, WardrobeBorrowingRecord>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
    String groupId,
    String lenderName,
    String? lenderContact,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime borrowedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime dueBackAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? returnedAt,
    String description,
    String? serialOrPhotoUrl,
    String? notes,
  });
}

/// @nodoc
class _$WardrobeBorrowingRecordCopyWithImpl<
  $Res,
  $Val extends WardrobeBorrowingRecord
>
    implements $WardrobeBorrowingRecordCopyWith<$Res> {
  _$WardrobeBorrowingRecordCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeBorrowingRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? groupId = null,
    Object? lenderName = null,
    Object? lenderContact = freezed,
    Object? borrowedAt = null,
    Object? dueBackAt = null,
    Object? returnedAt = freezed,
    Object? description = null,
    Object? serialOrPhotoUrl = freezed,
    Object? notes = freezed,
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
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            lenderName: null == lenderName
                ? _value.lenderName
                : lenderName // ignore: cast_nullable_to_non_nullable
                      as String,
            lenderContact: freezed == lenderContact
                ? _value.lenderContact
                : lenderContact // ignore: cast_nullable_to_non_nullable
                      as String?,
            borrowedAt: null == borrowedAt
                ? _value.borrowedAt
                : borrowedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            dueBackAt: null == dueBackAt
                ? _value.dueBackAt
                : dueBackAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            returnedAt: freezed == returnedAt
                ? _value.returnedAt
                : returnedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            serialOrPhotoUrl: freezed == serialOrPhotoUrl
                ? _value.serialOrPhotoUrl
                : serialOrPhotoUrl // ignore: cast_nullable_to_non_nullable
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
abstract class _$$WardrobeBorrowingRecordImplCopyWith<$Res>
    implements $WardrobeBorrowingRecordCopyWith<$Res> {
  factory _$$WardrobeBorrowingRecordImplCopyWith(
    _$WardrobeBorrowingRecordImpl value,
    $Res Function(_$WardrobeBorrowingRecordImpl) then,
  ) = __$$WardrobeBorrowingRecordImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
    String groupId,
    String lenderName,
    String? lenderContact,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime borrowedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime dueBackAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? returnedAt,
    String description,
    String? serialOrPhotoUrl,
    String? notes,
  });
}

/// @nodoc
class __$$WardrobeBorrowingRecordImplCopyWithImpl<$Res>
    extends
        _$WardrobeBorrowingRecordCopyWithImpl<
          $Res,
          _$WardrobeBorrowingRecordImpl
        >
    implements _$$WardrobeBorrowingRecordImplCopyWith<$Res> {
  __$$WardrobeBorrowingRecordImplCopyWithImpl(
    _$WardrobeBorrowingRecordImpl _value,
    $Res Function(_$WardrobeBorrowingRecordImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeBorrowingRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? groupId = null,
    Object? lenderName = null,
    Object? lenderContact = freezed,
    Object? borrowedAt = null,
    Object? dueBackAt = null,
    Object? returnedAt = freezed,
    Object? description = null,
    Object? serialOrPhotoUrl = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$WardrobeBorrowingRecordImpl(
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
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        lenderName: null == lenderName
            ? _value.lenderName
            : lenderName // ignore: cast_nullable_to_non_nullable
                  as String,
        lenderContact: freezed == lenderContact
            ? _value.lenderContact
            : lenderContact // ignore: cast_nullable_to_non_nullable
                  as String?,
        borrowedAt: null == borrowedAt
            ? _value.borrowedAt
            : borrowedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        dueBackAt: null == dueBackAt
            ? _value.dueBackAt
            : dueBackAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        returnedAt: freezed == returnedAt
            ? _value.returnedAt
            : returnedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        serialOrPhotoUrl: freezed == serialOrPhotoUrl
            ? _value.serialOrPhotoUrl
            : serialOrPhotoUrl // ignore: cast_nullable_to_non_nullable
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

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeBorrowingRecordImpl implements _WardrobeBorrowingRecord {
  const _$WardrobeBorrowingRecordImpl({
    required this.id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.updatedAt,
    required this.groupId,
    required this.lenderName,
    this.lenderContact,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.borrowedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.dueBackAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.returnedAt,
    required this.description,
    this.serialOrPhotoUrl,
    this.notes,
  });

  factory _$WardrobeBorrowingRecordImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeBorrowingRecordImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime updatedAt;
  @override
  final String groupId;
  @override
  final String lenderName;
  @override
  final String? lenderContact;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime borrowedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime dueBackAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? returnedAt;
  @override
  final String description;
  @override
  final String? serialOrPhotoUrl;
  @override
  final String? notes;

  @override
  String toString() {
    return 'WardrobeBorrowingRecord(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, groupId: $groupId, lenderName: $lenderName, lenderContact: $lenderContact, borrowedAt: $borrowedAt, dueBackAt: $dueBackAt, returnedAt: $returnedAt, description: $description, serialOrPhotoUrl: $serialOrPhotoUrl, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeBorrowingRecordImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.lenderName, lenderName) ||
                other.lenderName == lenderName) &&
            (identical(other.lenderContact, lenderContact) ||
                other.lenderContact == lenderContact) &&
            (identical(other.borrowedAt, borrowedAt) ||
                other.borrowedAt == borrowedAt) &&
            (identical(other.dueBackAt, dueBackAt) ||
                other.dueBackAt == dueBackAt) &&
            (identical(other.returnedAt, returnedAt) ||
                other.returnedAt == returnedAt) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.serialOrPhotoUrl, serialOrPhotoUrl) ||
                other.serialOrPhotoUrl == serialOrPhotoUrl) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    createdAt,
    updatedAt,
    groupId,
    lenderName,
    lenderContact,
    borrowedAt,
    dueBackAt,
    returnedAt,
    description,
    serialOrPhotoUrl,
    notes,
  );

  /// Create a copy of WardrobeBorrowingRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeBorrowingRecordImplCopyWith<_$WardrobeBorrowingRecordImpl>
  get copyWith =>
      __$$WardrobeBorrowingRecordImplCopyWithImpl<
        _$WardrobeBorrowingRecordImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeBorrowingRecordImplToJson(this);
  }
}

abstract class _WardrobeBorrowingRecord implements WardrobeBorrowingRecord {
  const factory _WardrobeBorrowingRecord({
    required final String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime updatedAt,
    required final String groupId,
    required final String lenderName,
    final String? lenderContact,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime borrowedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime dueBackAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? returnedAt,
    required final String description,
    final String? serialOrPhotoUrl,
    final String? notes,
  }) = _$WardrobeBorrowingRecordImpl;

  factory _WardrobeBorrowingRecord.fromJson(Map<String, dynamic> json) =
      _$WardrobeBorrowingRecordImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt;
  @override
  String get groupId;
  @override
  String get lenderName;
  @override
  String? get lenderContact;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get borrowedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get dueBackAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get returnedAt;
  @override
  String get description;
  @override
  String? get serialOrPhotoUrl;
  @override
  String? get notes;

  /// Create a copy of WardrobeBorrowingRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeBorrowingRecordImplCopyWith<_$WardrobeBorrowingRecordImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeBorrowRequest _$WardrobeBorrowRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeBorrowRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeBorrowRequest {
  String get lenderName => throw _privateConstructorUsedError;
  String? get lenderContact => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get borrowedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get dueBackAt => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String? get serialOrPhotoUrl => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this WardrobeBorrowRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeBorrowRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeBorrowRequestCopyWith<WardrobeBorrowRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeBorrowRequestCopyWith<$Res> {
  factory $WardrobeBorrowRequestCopyWith(
    WardrobeBorrowRequest value,
    $Res Function(WardrobeBorrowRequest) then,
  ) = _$WardrobeBorrowRequestCopyWithImpl<$Res, WardrobeBorrowRequest>;
  @useResult
  $Res call({
    String lenderName,
    String? lenderContact,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? borrowedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime dueBackAt,
    String description,
    String? serialOrPhotoUrl,
    String? notes,
  });
}

/// @nodoc
class _$WardrobeBorrowRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeBorrowRequest
>
    implements $WardrobeBorrowRequestCopyWith<$Res> {
  _$WardrobeBorrowRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeBorrowRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lenderName = null,
    Object? lenderContact = freezed,
    Object? borrowedAt = freezed,
    Object? dueBackAt = null,
    Object? description = null,
    Object? serialOrPhotoUrl = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            lenderName: null == lenderName
                ? _value.lenderName
                : lenderName // ignore: cast_nullable_to_non_nullable
                      as String,
            lenderContact: freezed == lenderContact
                ? _value.lenderContact
                : lenderContact // ignore: cast_nullable_to_non_nullable
                      as String?,
            borrowedAt: freezed == borrowedAt
                ? _value.borrowedAt
                : borrowedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            dueBackAt: null == dueBackAt
                ? _value.dueBackAt
                : dueBackAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            serialOrPhotoUrl: freezed == serialOrPhotoUrl
                ? _value.serialOrPhotoUrl
                : serialOrPhotoUrl // ignore: cast_nullable_to_non_nullable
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
abstract class _$$WardrobeBorrowRequestImplCopyWith<$Res>
    implements $WardrobeBorrowRequestCopyWith<$Res> {
  factory _$$WardrobeBorrowRequestImplCopyWith(
    _$WardrobeBorrowRequestImpl value,
    $Res Function(_$WardrobeBorrowRequestImpl) then,
  ) = __$$WardrobeBorrowRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String lenderName,
    String? lenderContact,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? borrowedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime dueBackAt,
    String description,
    String? serialOrPhotoUrl,
    String? notes,
  });
}

/// @nodoc
class __$$WardrobeBorrowRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeBorrowRequestCopyWithImpl<$Res, _$WardrobeBorrowRequestImpl>
    implements _$$WardrobeBorrowRequestImplCopyWith<$Res> {
  __$$WardrobeBorrowRequestImplCopyWithImpl(
    _$WardrobeBorrowRequestImpl _value,
    $Res Function(_$WardrobeBorrowRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeBorrowRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lenderName = null,
    Object? lenderContact = freezed,
    Object? borrowedAt = freezed,
    Object? dueBackAt = null,
    Object? description = null,
    Object? serialOrPhotoUrl = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$WardrobeBorrowRequestImpl(
        lenderName: null == lenderName
            ? _value.lenderName
            : lenderName // ignore: cast_nullable_to_non_nullable
                  as String,
        lenderContact: freezed == lenderContact
            ? _value.lenderContact
            : lenderContact // ignore: cast_nullable_to_non_nullable
                  as String?,
        borrowedAt: freezed == borrowedAt
            ? _value.borrowedAt
            : borrowedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        dueBackAt: null == dueBackAt
            ? _value.dueBackAt
            : dueBackAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        serialOrPhotoUrl: freezed == serialOrPhotoUrl
            ? _value.serialOrPhotoUrl
            : serialOrPhotoUrl // ignore: cast_nullable_to_non_nullable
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

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeBorrowRequestImpl implements _WardrobeBorrowRequest {
  const _$WardrobeBorrowRequestImpl({
    required this.lenderName,
    this.lenderContact,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.borrowedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.dueBackAt,
    required this.description,
    this.serialOrPhotoUrl,
    this.notes,
  });

  factory _$WardrobeBorrowRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeBorrowRequestImplFromJson(json);

  @override
  final String lenderName;
  @override
  final String? lenderContact;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? borrowedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime dueBackAt;
  @override
  final String description;
  @override
  final String? serialOrPhotoUrl;
  @override
  final String? notes;

  @override
  String toString() {
    return 'WardrobeBorrowRequest(lenderName: $lenderName, lenderContact: $lenderContact, borrowedAt: $borrowedAt, dueBackAt: $dueBackAt, description: $description, serialOrPhotoUrl: $serialOrPhotoUrl, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeBorrowRequestImpl &&
            (identical(other.lenderName, lenderName) ||
                other.lenderName == lenderName) &&
            (identical(other.lenderContact, lenderContact) ||
                other.lenderContact == lenderContact) &&
            (identical(other.borrowedAt, borrowedAt) ||
                other.borrowedAt == borrowedAt) &&
            (identical(other.dueBackAt, dueBackAt) ||
                other.dueBackAt == dueBackAt) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.serialOrPhotoUrl, serialOrPhotoUrl) ||
                other.serialOrPhotoUrl == serialOrPhotoUrl) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    lenderName,
    lenderContact,
    borrowedAt,
    dueBackAt,
    description,
    serialOrPhotoUrl,
    notes,
  );

  /// Create a copy of WardrobeBorrowRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeBorrowRequestImplCopyWith<_$WardrobeBorrowRequestImpl>
  get copyWith =>
      __$$WardrobeBorrowRequestImplCopyWithImpl<_$WardrobeBorrowRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeBorrowRequestImplToJson(this);
  }
}

abstract class _WardrobeBorrowRequest implements WardrobeBorrowRequest {
  const factory _WardrobeBorrowRequest({
    required final String lenderName,
    final String? lenderContact,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? borrowedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime dueBackAt,
    required final String description,
    final String? serialOrPhotoUrl,
    final String? notes,
  }) = _$WardrobeBorrowRequestImpl;

  factory _WardrobeBorrowRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeBorrowRequestImpl.fromJson;

  @override
  String get lenderName;
  @override
  String? get lenderContact;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get borrowedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get dueBackAt;
  @override
  String get description;
  @override
  String? get serialOrPhotoUrl;
  @override
  String? get notes;

  /// Create a copy of WardrobeBorrowRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeBorrowRequestImplCopyWith<_$WardrobeBorrowRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeBorrowReturnRequest _$WardrobeBorrowReturnRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeBorrowReturnRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeBorrowReturnRequest {
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get returnedAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeBorrowReturnRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeBorrowReturnRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeBorrowReturnRequestCopyWith<WardrobeBorrowReturnRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeBorrowReturnRequestCopyWith<$Res> {
  factory $WardrobeBorrowReturnRequestCopyWith(
    WardrobeBorrowReturnRequest value,
    $Res Function(WardrobeBorrowReturnRequest) then,
  ) =
      _$WardrobeBorrowReturnRequestCopyWithImpl<
        $Res,
        WardrobeBorrowReturnRequest
      >;
  @useResult
  $Res call({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? returnedAt,
  });
}

/// @nodoc
class _$WardrobeBorrowReturnRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeBorrowReturnRequest
>
    implements $WardrobeBorrowReturnRequestCopyWith<$Res> {
  _$WardrobeBorrowReturnRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeBorrowReturnRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? returnedAt = freezed}) {
    return _then(
      _value.copyWith(
            returnedAt: freezed == returnedAt
                ? _value.returnedAt
                : returnedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeBorrowReturnRequestImplCopyWith<$Res>
    implements $WardrobeBorrowReturnRequestCopyWith<$Res> {
  factory _$$WardrobeBorrowReturnRequestImplCopyWith(
    _$WardrobeBorrowReturnRequestImpl value,
    $Res Function(_$WardrobeBorrowReturnRequestImpl) then,
  ) = __$$WardrobeBorrowReturnRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? returnedAt,
  });
}

/// @nodoc
class __$$WardrobeBorrowReturnRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeBorrowReturnRequestCopyWithImpl<
          $Res,
          _$WardrobeBorrowReturnRequestImpl
        >
    implements _$$WardrobeBorrowReturnRequestImplCopyWith<$Res> {
  __$$WardrobeBorrowReturnRequestImplCopyWithImpl(
    _$WardrobeBorrowReturnRequestImpl _value,
    $Res Function(_$WardrobeBorrowReturnRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeBorrowReturnRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? returnedAt = freezed}) {
    return _then(
      _$WardrobeBorrowReturnRequestImpl(
        returnedAt: freezed == returnedAt
            ? _value.returnedAt
            : returnedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeBorrowReturnRequestImpl
    implements _WardrobeBorrowReturnRequest {
  const _$WardrobeBorrowReturnRequestImpl({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.returnedAt,
  });

  factory _$WardrobeBorrowReturnRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeBorrowReturnRequestImplFromJson(json);

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? returnedAt;

  @override
  String toString() {
    return 'WardrobeBorrowReturnRequest(returnedAt: $returnedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeBorrowReturnRequestImpl &&
            (identical(other.returnedAt, returnedAt) ||
                other.returnedAt == returnedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, returnedAt);

  /// Create a copy of WardrobeBorrowReturnRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeBorrowReturnRequestImplCopyWith<_$WardrobeBorrowReturnRequestImpl>
  get copyWith =>
      __$$WardrobeBorrowReturnRequestImplCopyWithImpl<
        _$WardrobeBorrowReturnRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeBorrowReturnRequestImplToJson(this);
  }
}

abstract class _WardrobeBorrowReturnRequest
    implements WardrobeBorrowReturnRequest {
  const factory _WardrobeBorrowReturnRequest({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? returnedAt,
  }) = _$WardrobeBorrowReturnRequestImpl;

  factory _WardrobeBorrowReturnRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeBorrowReturnRequestImpl.fromJson;

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get returnedAt;

  /// Create a copy of WardrobeBorrowReturnRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeBorrowReturnRequestImplCopyWith<_$WardrobeBorrowReturnRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeActiveBorrowingResponse _$WardrobeActiveBorrowingResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeActiveBorrowingResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeActiveBorrowingResponse {
  List<WardrobeBorrowingRecord> get borrowed =>
      throw _privateConstructorUsedError;

  /// Serializes this WardrobeActiveBorrowingResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeActiveBorrowingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeActiveBorrowingResponseCopyWith<WardrobeActiveBorrowingResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeActiveBorrowingResponseCopyWith<$Res> {
  factory $WardrobeActiveBorrowingResponseCopyWith(
    WardrobeActiveBorrowingResponse value,
    $Res Function(WardrobeActiveBorrowingResponse) then,
  ) =
      _$WardrobeActiveBorrowingResponseCopyWithImpl<
        $Res,
        WardrobeActiveBorrowingResponse
      >;
  @useResult
  $Res call({List<WardrobeBorrowingRecord> borrowed});
}

/// @nodoc
class _$WardrobeActiveBorrowingResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeActiveBorrowingResponse
>
    implements $WardrobeActiveBorrowingResponseCopyWith<$Res> {
  _$WardrobeActiveBorrowingResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeActiveBorrowingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? borrowed = null}) {
    return _then(
      _value.copyWith(
            borrowed: null == borrowed
                ? _value.borrowed
                : borrowed // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeBorrowingRecord>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeActiveBorrowingResponseImplCopyWith<$Res>
    implements $WardrobeActiveBorrowingResponseCopyWith<$Res> {
  factory _$$WardrobeActiveBorrowingResponseImplCopyWith(
    _$WardrobeActiveBorrowingResponseImpl value,
    $Res Function(_$WardrobeActiveBorrowingResponseImpl) then,
  ) = __$$WardrobeActiveBorrowingResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WardrobeBorrowingRecord> borrowed});
}

/// @nodoc
class __$$WardrobeActiveBorrowingResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeActiveBorrowingResponseCopyWithImpl<
          $Res,
          _$WardrobeActiveBorrowingResponseImpl
        >
    implements _$$WardrobeActiveBorrowingResponseImplCopyWith<$Res> {
  __$$WardrobeActiveBorrowingResponseImplCopyWithImpl(
    _$WardrobeActiveBorrowingResponseImpl _value,
    $Res Function(_$WardrobeActiveBorrowingResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeActiveBorrowingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? borrowed = null}) {
    return _then(
      _$WardrobeActiveBorrowingResponseImpl(
        borrowed: null == borrowed
            ? _value._borrowed
            : borrowed // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeBorrowingRecord>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeActiveBorrowingResponseImpl
    implements _WardrobeActiveBorrowingResponse {
  const _$WardrobeActiveBorrowingResponseImpl({
    final List<WardrobeBorrowingRecord> borrowed =
        const <WardrobeBorrowingRecord>[],
  }) : _borrowed = borrowed;

  factory _$WardrobeActiveBorrowingResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeActiveBorrowingResponseImplFromJson(json);

  final List<WardrobeBorrowingRecord> _borrowed;
  @override
  @JsonKey()
  List<WardrobeBorrowingRecord> get borrowed {
    if (_borrowed is EqualUnmodifiableListView) return _borrowed;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_borrowed);
  }

  @override
  String toString() {
    return 'WardrobeActiveBorrowingResponse(borrowed: $borrowed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeActiveBorrowingResponseImpl &&
            const DeepCollectionEquality().equals(other._borrowed, _borrowed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_borrowed));

  /// Create a copy of WardrobeActiveBorrowingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeActiveBorrowingResponseImplCopyWith<
    _$WardrobeActiveBorrowingResponseImpl
  >
  get copyWith =>
      __$$WardrobeActiveBorrowingResponseImplCopyWithImpl<
        _$WardrobeActiveBorrowingResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeActiveBorrowingResponseImplToJson(this);
  }
}

abstract class _WardrobeActiveBorrowingResponse
    implements WardrobeActiveBorrowingResponse {
  const factory _WardrobeActiveBorrowingResponse({
    final List<WardrobeBorrowingRecord> borrowed,
  }) = _$WardrobeActiveBorrowingResponseImpl;

  factory _WardrobeActiveBorrowingResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeActiveBorrowingResponseImpl.fromJson;

  @override
  List<WardrobeBorrowingRecord> get borrowed;

  /// Create a copy of WardrobeActiveBorrowingResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeActiveBorrowingResponseImplCopyWith<
    _$WardrobeActiveBorrowingResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}
