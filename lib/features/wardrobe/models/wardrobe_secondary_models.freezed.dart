// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wardrobe_secondary_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WardrobeTrip _$WardrobeTripFromJson(Map<String, dynamic> json) {
  return _WardrobeTrip.fromJson(json);
}

/// @nodoc
mixin _$WardrobeTrip {
  String get id => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get destination => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get startDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get endDate => throw _privateConstructorUsedError;
  String? get weatherSnapshot => throw _privateConstructorUsedError;
  String? get activitiesJson => throw _privateConstructorUsedError;
  String get luggageCapacity => throw _privateConstructorUsedError;
  bool get laundryAvailable => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  int get packedCount => throw _privateConstructorUsedError;
  int get missingCount => throw _privateConstructorUsedError;
  int get returnedCount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeTrip to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeTrip
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeTripCopyWith<WardrobeTrip> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeTripCopyWith<$Res> {
  factory $WardrobeTripCopyWith(
    WardrobeTrip value,
    $Res Function(WardrobeTrip) then,
  ) = _$WardrobeTripCopyWithImpl<$Res, WardrobeTrip>;
  @useResult
  $Res call({
    String id,
    String groupId,
    String destination,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime startDate,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime endDate,
    String? weatherSnapshot,
    String? activitiesJson,
    String luggageCapacity,
    bool laundryAvailable,
    String? notes,
    int packedCount,
    int missingCount,
    int returnedCount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
  });
}

/// @nodoc
class _$WardrobeTripCopyWithImpl<$Res, $Val extends WardrobeTrip>
    implements $WardrobeTripCopyWith<$Res> {
  _$WardrobeTripCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeTrip
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? destination = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? weatherSnapshot = freezed,
    Object? activitiesJson = freezed,
    Object? luggageCapacity = null,
    Object? laundryAvailable = null,
    Object? notes = freezed,
    Object? packedCount = null,
    Object? missingCount = null,
    Object? returnedCount = null,
    Object? createdAt = null,
    Object? updatedAt = null,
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
            destination: null == destination
                ? _value.destination
                : destination // ignore: cast_nullable_to_non_nullable
                      as String,
            startDate: null == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            endDate: null == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            weatherSnapshot: freezed == weatherSnapshot
                ? _value.weatherSnapshot
                : weatherSnapshot // ignore: cast_nullable_to_non_nullable
                      as String?,
            activitiesJson: freezed == activitiesJson
                ? _value.activitiesJson
                : activitiesJson // ignore: cast_nullable_to_non_nullable
                      as String?,
            luggageCapacity: null == luggageCapacity
                ? _value.luggageCapacity
                : luggageCapacity // ignore: cast_nullable_to_non_nullable
                      as String,
            laundryAvailable: null == laundryAvailable
                ? _value.laundryAvailable
                : laundryAvailable // ignore: cast_nullable_to_non_nullable
                      as bool,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            packedCount: null == packedCount
                ? _value.packedCount
                : packedCount // ignore: cast_nullable_to_non_nullable
                      as int,
            missingCount: null == missingCount
                ? _value.missingCount
                : missingCount // ignore: cast_nullable_to_non_nullable
                      as int,
            returnedCount: null == returnedCount
                ? _value.returnedCount
                : returnedCount // ignore: cast_nullable_to_non_nullable
                      as int,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeTripImplCopyWith<$Res>
    implements $WardrobeTripCopyWith<$Res> {
  factory _$$WardrobeTripImplCopyWith(
    _$WardrobeTripImpl value,
    $Res Function(_$WardrobeTripImpl) then,
  ) = __$$WardrobeTripImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String groupId,
    String destination,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime startDate,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime endDate,
    String? weatherSnapshot,
    String? activitiesJson,
    String luggageCapacity,
    bool laundryAvailable,
    String? notes,
    int packedCount,
    int missingCount,
    int returnedCount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$WardrobeTripImplCopyWithImpl<$Res>
    extends _$WardrobeTripCopyWithImpl<$Res, _$WardrobeTripImpl>
    implements _$$WardrobeTripImplCopyWith<$Res> {
  __$$WardrobeTripImplCopyWithImpl(
    _$WardrobeTripImpl _value,
    $Res Function(_$WardrobeTripImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeTrip
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? destination = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? weatherSnapshot = freezed,
    Object? activitiesJson = freezed,
    Object? luggageCapacity = null,
    Object? laundryAvailable = null,
    Object? notes = freezed,
    Object? packedCount = null,
    Object? missingCount = null,
    Object? returnedCount = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$WardrobeTripImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        destination: null == destination
            ? _value.destination
            : destination // ignore: cast_nullable_to_non_nullable
                  as String,
        startDate: null == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        endDate: null == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        weatherSnapshot: freezed == weatherSnapshot
            ? _value.weatherSnapshot
            : weatherSnapshot // ignore: cast_nullable_to_non_nullable
                  as String?,
        activitiesJson: freezed == activitiesJson
            ? _value.activitiesJson
            : activitiesJson // ignore: cast_nullable_to_non_nullable
                  as String?,
        luggageCapacity: null == luggageCapacity
            ? _value.luggageCapacity
            : luggageCapacity // ignore: cast_nullable_to_non_nullable
                  as String,
        laundryAvailable: null == laundryAvailable
            ? _value.laundryAvailable
            : laundryAvailable // ignore: cast_nullable_to_non_nullable
                  as bool,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        packedCount: null == packedCount
            ? _value.packedCount
            : packedCount // ignore: cast_nullable_to_non_nullable
                  as int,
        missingCount: null == missingCount
            ? _value.missingCount
            : missingCount // ignore: cast_nullable_to_non_nullable
                  as int,
        returnedCount: null == returnedCount
            ? _value.returnedCount
            : returnedCount // ignore: cast_nullable_to_non_nullable
                  as int,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeTripImpl implements _WardrobeTrip {
  const _$WardrobeTripImpl({
    required this.id,
    required this.groupId,
    required this.destination,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.startDate,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.endDate,
    this.weatherSnapshot,
    this.activitiesJson,
    this.luggageCapacity = WardrobeLuggageCapacity.carryOn,
    this.laundryAvailable = false,
    this.notes,
    this.packedCount = 0,
    this.missingCount = 0,
    this.returnedCount = 0,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.updatedAt,
  });

  factory _$WardrobeTripImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeTripImplFromJson(json);

  @override
  final String id;
  @override
  final String groupId;
  @override
  final String destination;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime startDate;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime endDate;
  @override
  final String? weatherSnapshot;
  @override
  final String? activitiesJson;
  @override
  @JsonKey()
  final String luggageCapacity;
  @override
  @JsonKey()
  final bool laundryAvailable;
  @override
  final String? notes;
  @override
  @JsonKey()
  final int packedCount;
  @override
  @JsonKey()
  final int missingCount;
  @override
  @JsonKey()
  final int returnedCount;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime updatedAt;

  @override
  String toString() {
    return 'WardrobeTrip(id: $id, groupId: $groupId, destination: $destination, startDate: $startDate, endDate: $endDate, weatherSnapshot: $weatherSnapshot, activitiesJson: $activitiesJson, luggageCapacity: $luggageCapacity, laundryAvailable: $laundryAvailable, notes: $notes, packedCount: $packedCount, missingCount: $missingCount, returnedCount: $returnedCount, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeTripImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.destination, destination) ||
                other.destination == destination) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.weatherSnapshot, weatherSnapshot) ||
                other.weatherSnapshot == weatherSnapshot) &&
            (identical(other.activitiesJson, activitiesJson) ||
                other.activitiesJson == activitiesJson) &&
            (identical(other.luggageCapacity, luggageCapacity) ||
                other.luggageCapacity == luggageCapacity) &&
            (identical(other.laundryAvailable, laundryAvailable) ||
                other.laundryAvailable == laundryAvailable) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.packedCount, packedCount) ||
                other.packedCount == packedCount) &&
            (identical(other.missingCount, missingCount) ||
                other.missingCount == missingCount) &&
            (identical(other.returnedCount, returnedCount) ||
                other.returnedCount == returnedCount) &&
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
    destination,
    startDate,
    endDate,
    weatherSnapshot,
    activitiesJson,
    luggageCapacity,
    laundryAvailable,
    notes,
    packedCount,
    missingCount,
    returnedCount,
    createdAt,
    updatedAt,
  );

  /// Create a copy of WardrobeTrip
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeTripImplCopyWith<_$WardrobeTripImpl> get copyWith =>
      __$$WardrobeTripImplCopyWithImpl<_$WardrobeTripImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeTripImplToJson(this);
  }
}

abstract class _WardrobeTrip implements WardrobeTrip {
  const factory _WardrobeTrip({
    required final String id,
    required final String groupId,
    required final String destination,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime startDate,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime endDate,
    final String? weatherSnapshot,
    final String? activitiesJson,
    final String luggageCapacity,
    final bool laundryAvailable,
    final String? notes,
    final int packedCount,
    final int missingCount,
    final int returnedCount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime updatedAt,
  }) = _$WardrobeTripImpl;

  factory _WardrobeTrip.fromJson(Map<String, dynamic> json) =
      _$WardrobeTripImpl.fromJson;

  @override
  String get id;
  @override
  String get groupId;
  @override
  String get destination;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get startDate;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get endDate;
  @override
  String? get weatherSnapshot;
  @override
  String? get activitiesJson;
  @override
  String get luggageCapacity;
  @override
  bool get laundryAvailable;
  @override
  String? get notes;
  @override
  int get packedCount;
  @override
  int get missingCount;
  @override
  int get returnedCount;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt;

  /// Create a copy of WardrobeTrip
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeTripImplCopyWith<_$WardrobeTripImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeTripWriteRequest _$WardrobeTripWriteRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeTripWriteRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeTripWriteRequest {
  String get destination => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get startDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get endDate => throw _privateConstructorUsedError;
  String? get weatherSnapshot => throw _privateConstructorUsedError;
  String? get activitiesJson => throw _privateConstructorUsedError;
  String get luggageCapacity => throw _privateConstructorUsedError;
  bool get laundryAvailable => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this WardrobeTripWriteRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeTripWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeTripWriteRequestCopyWith<WardrobeTripWriteRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeTripWriteRequestCopyWith<$Res> {
  factory $WardrobeTripWriteRequestCopyWith(
    WardrobeTripWriteRequest value,
    $Res Function(WardrobeTripWriteRequest) then,
  ) = _$WardrobeTripWriteRequestCopyWithImpl<$Res, WardrobeTripWriteRequest>;
  @useResult
  $Res call({
    String destination,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime startDate,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime endDate,
    String? weatherSnapshot,
    String? activitiesJson,
    String luggageCapacity,
    bool laundryAvailable,
    String? notes,
  });
}

/// @nodoc
class _$WardrobeTripWriteRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeTripWriteRequest
>
    implements $WardrobeTripWriteRequestCopyWith<$Res> {
  _$WardrobeTripWriteRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeTripWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? destination = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? weatherSnapshot = freezed,
    Object? activitiesJson = freezed,
    Object? luggageCapacity = null,
    Object? laundryAvailable = null,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            destination: null == destination
                ? _value.destination
                : destination // ignore: cast_nullable_to_non_nullable
                      as String,
            startDate: null == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            endDate: null == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            weatherSnapshot: freezed == weatherSnapshot
                ? _value.weatherSnapshot
                : weatherSnapshot // ignore: cast_nullable_to_non_nullable
                      as String?,
            activitiesJson: freezed == activitiesJson
                ? _value.activitiesJson
                : activitiesJson // ignore: cast_nullable_to_non_nullable
                      as String?,
            luggageCapacity: null == luggageCapacity
                ? _value.luggageCapacity
                : luggageCapacity // ignore: cast_nullable_to_non_nullable
                      as String,
            laundryAvailable: null == laundryAvailable
                ? _value.laundryAvailable
                : laundryAvailable // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$WardrobeTripWriteRequestImplCopyWith<$Res>
    implements $WardrobeTripWriteRequestCopyWith<$Res> {
  factory _$$WardrobeTripWriteRequestImplCopyWith(
    _$WardrobeTripWriteRequestImpl value,
    $Res Function(_$WardrobeTripWriteRequestImpl) then,
  ) = __$$WardrobeTripWriteRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String destination,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime startDate,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime endDate,
    String? weatherSnapshot,
    String? activitiesJson,
    String luggageCapacity,
    bool laundryAvailable,
    String? notes,
  });
}

/// @nodoc
class __$$WardrobeTripWriteRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeTripWriteRequestCopyWithImpl<
          $Res,
          _$WardrobeTripWriteRequestImpl
        >
    implements _$$WardrobeTripWriteRequestImplCopyWith<$Res> {
  __$$WardrobeTripWriteRequestImplCopyWithImpl(
    _$WardrobeTripWriteRequestImpl _value,
    $Res Function(_$WardrobeTripWriteRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeTripWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? destination = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? weatherSnapshot = freezed,
    Object? activitiesJson = freezed,
    Object? luggageCapacity = null,
    Object? laundryAvailable = null,
    Object? notes = freezed,
  }) {
    return _then(
      _$WardrobeTripWriteRequestImpl(
        destination: null == destination
            ? _value.destination
            : destination // ignore: cast_nullable_to_non_nullable
                  as String,
        startDate: null == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        endDate: null == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        weatherSnapshot: freezed == weatherSnapshot
            ? _value.weatherSnapshot
            : weatherSnapshot // ignore: cast_nullable_to_non_nullable
                  as String?,
        activitiesJson: freezed == activitiesJson
            ? _value.activitiesJson
            : activitiesJson // ignore: cast_nullable_to_non_nullable
                  as String?,
        luggageCapacity: null == luggageCapacity
            ? _value.luggageCapacity
            : luggageCapacity // ignore: cast_nullable_to_non_nullable
                  as String,
        laundryAvailable: null == laundryAvailable
            ? _value.laundryAvailable
            : laundryAvailable // ignore: cast_nullable_to_non_nullable
                  as bool,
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
class _$WardrobeTripWriteRequestImpl implements _WardrobeTripWriteRequest {
  const _$WardrobeTripWriteRequestImpl({
    required this.destination,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.startDate,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.endDate,
    this.weatherSnapshot,
    this.activitiesJson,
    this.luggageCapacity = WardrobeLuggageCapacity.carryOn,
    this.laundryAvailable = false,
    this.notes,
  });

  factory _$WardrobeTripWriteRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeTripWriteRequestImplFromJson(json);

  @override
  final String destination;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime startDate;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime endDate;
  @override
  final String? weatherSnapshot;
  @override
  final String? activitiesJson;
  @override
  @JsonKey()
  final String luggageCapacity;
  @override
  @JsonKey()
  final bool laundryAvailable;
  @override
  final String? notes;

  @override
  String toString() {
    return 'WardrobeTripWriteRequest(destination: $destination, startDate: $startDate, endDate: $endDate, weatherSnapshot: $weatherSnapshot, activitiesJson: $activitiesJson, luggageCapacity: $luggageCapacity, laundryAvailable: $laundryAvailable, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeTripWriteRequestImpl &&
            (identical(other.destination, destination) ||
                other.destination == destination) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.weatherSnapshot, weatherSnapshot) ||
                other.weatherSnapshot == weatherSnapshot) &&
            (identical(other.activitiesJson, activitiesJson) ||
                other.activitiesJson == activitiesJson) &&
            (identical(other.luggageCapacity, luggageCapacity) ||
                other.luggageCapacity == luggageCapacity) &&
            (identical(other.laundryAvailable, laundryAvailable) ||
                other.laundryAvailable == laundryAvailable) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    destination,
    startDate,
    endDate,
    weatherSnapshot,
    activitiesJson,
    luggageCapacity,
    laundryAvailable,
    notes,
  );

  /// Create a copy of WardrobeTripWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeTripWriteRequestImplCopyWith<_$WardrobeTripWriteRequestImpl>
  get copyWith =>
      __$$WardrobeTripWriteRequestImplCopyWithImpl<
        _$WardrobeTripWriteRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeTripWriteRequestImplToJson(this);
  }
}

abstract class _WardrobeTripWriteRequest implements WardrobeTripWriteRequest {
  const factory _WardrobeTripWriteRequest({
    required final String destination,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime startDate,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime endDate,
    final String? weatherSnapshot,
    final String? activitiesJson,
    final String luggageCapacity,
    final bool laundryAvailable,
    final String? notes,
  }) = _$WardrobeTripWriteRequestImpl;

  factory _WardrobeTripWriteRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeTripWriteRequestImpl.fromJson;

  @override
  String get destination;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get startDate;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get endDate;
  @override
  String? get weatherSnapshot;
  @override
  String? get activitiesJson;
  @override
  String get luggageCapacity;
  @override
  bool get laundryAvailable;
  @override
  String? get notes;

  /// Create a copy of WardrobeTripWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeTripWriteRequestImplCopyWith<_$WardrobeTripWriteRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeTripUpdateRequest _$WardrobeTripUpdateRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeTripUpdateRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeTripUpdateRequest {
  String? get destination => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get endDate => throw _privateConstructorUsedError;
  String? get weatherSnapshot => throw _privateConstructorUsedError;
  String? get activitiesJson => throw _privateConstructorUsedError;
  String? get luggageCapacity => throw _privateConstructorUsedError;
  bool? get laundryAvailable => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this WardrobeTripUpdateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeTripUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeTripUpdateRequestCopyWith<WardrobeTripUpdateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeTripUpdateRequestCopyWith<$Res> {
  factory $WardrobeTripUpdateRequestCopyWith(
    WardrobeTripUpdateRequest value,
    $Res Function(WardrobeTripUpdateRequest) then,
  ) = _$WardrobeTripUpdateRequestCopyWithImpl<$Res, WardrobeTripUpdateRequest>;
  @useResult
  $Res call({
    String? destination,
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
    String? weatherSnapshot,
    String? activitiesJson,
    String? luggageCapacity,
    bool? laundryAvailable,
    String? notes,
  });
}

/// @nodoc
class _$WardrobeTripUpdateRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeTripUpdateRequest
>
    implements $WardrobeTripUpdateRequestCopyWith<$Res> {
  _$WardrobeTripUpdateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeTripUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? destination = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? weatherSnapshot = freezed,
    Object? activitiesJson = freezed,
    Object? luggageCapacity = freezed,
    Object? laundryAvailable = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            destination: freezed == destination
                ? _value.destination
                : destination // ignore: cast_nullable_to_non_nullable
                      as String?,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            weatherSnapshot: freezed == weatherSnapshot
                ? _value.weatherSnapshot
                : weatherSnapshot // ignore: cast_nullable_to_non_nullable
                      as String?,
            activitiesJson: freezed == activitiesJson
                ? _value.activitiesJson
                : activitiesJson // ignore: cast_nullable_to_non_nullable
                      as String?,
            luggageCapacity: freezed == luggageCapacity
                ? _value.luggageCapacity
                : luggageCapacity // ignore: cast_nullable_to_non_nullable
                      as String?,
            laundryAvailable: freezed == laundryAvailable
                ? _value.laundryAvailable
                : laundryAvailable // ignore: cast_nullable_to_non_nullable
                      as bool?,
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
abstract class _$$WardrobeTripUpdateRequestImplCopyWith<$Res>
    implements $WardrobeTripUpdateRequestCopyWith<$Res> {
  factory _$$WardrobeTripUpdateRequestImplCopyWith(
    _$WardrobeTripUpdateRequestImpl value,
    $Res Function(_$WardrobeTripUpdateRequestImpl) then,
  ) = __$$WardrobeTripUpdateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? destination,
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
    String? weatherSnapshot,
    String? activitiesJson,
    String? luggageCapacity,
    bool? laundryAvailable,
    String? notes,
  });
}

/// @nodoc
class __$$WardrobeTripUpdateRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeTripUpdateRequestCopyWithImpl<
          $Res,
          _$WardrobeTripUpdateRequestImpl
        >
    implements _$$WardrobeTripUpdateRequestImplCopyWith<$Res> {
  __$$WardrobeTripUpdateRequestImplCopyWithImpl(
    _$WardrobeTripUpdateRequestImpl _value,
    $Res Function(_$WardrobeTripUpdateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeTripUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? destination = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? weatherSnapshot = freezed,
    Object? activitiesJson = freezed,
    Object? luggageCapacity = freezed,
    Object? laundryAvailable = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$WardrobeTripUpdateRequestImpl(
        destination: freezed == destination
            ? _value.destination
            : destination // ignore: cast_nullable_to_non_nullable
                  as String?,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        weatherSnapshot: freezed == weatherSnapshot
            ? _value.weatherSnapshot
            : weatherSnapshot // ignore: cast_nullable_to_non_nullable
                  as String?,
        activitiesJson: freezed == activitiesJson
            ? _value.activitiesJson
            : activitiesJson // ignore: cast_nullable_to_non_nullable
                  as String?,
        luggageCapacity: freezed == luggageCapacity
            ? _value.luggageCapacity
            : luggageCapacity // ignore: cast_nullable_to_non_nullable
                  as String?,
        laundryAvailable: freezed == laundryAvailable
            ? _value.laundryAvailable
            : laundryAvailable // ignore: cast_nullable_to_non_nullable
                  as bool?,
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
class _$WardrobeTripUpdateRequestImpl implements _WardrobeTripUpdateRequest {
  const _$WardrobeTripUpdateRequestImpl({
    this.destination,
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
    this.weatherSnapshot,
    this.activitiesJson,
    this.luggageCapacity,
    this.laundryAvailable,
    this.notes,
  });

  factory _$WardrobeTripUpdateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeTripUpdateRequestImplFromJson(json);

  @override
  final String? destination;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? startDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? endDate;
  @override
  final String? weatherSnapshot;
  @override
  final String? activitiesJson;
  @override
  final String? luggageCapacity;
  @override
  final bool? laundryAvailable;
  @override
  final String? notes;

  @override
  String toString() {
    return 'WardrobeTripUpdateRequest(destination: $destination, startDate: $startDate, endDate: $endDate, weatherSnapshot: $weatherSnapshot, activitiesJson: $activitiesJson, luggageCapacity: $luggageCapacity, laundryAvailable: $laundryAvailable, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeTripUpdateRequestImpl &&
            (identical(other.destination, destination) ||
                other.destination == destination) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.weatherSnapshot, weatherSnapshot) ||
                other.weatherSnapshot == weatherSnapshot) &&
            (identical(other.activitiesJson, activitiesJson) ||
                other.activitiesJson == activitiesJson) &&
            (identical(other.luggageCapacity, luggageCapacity) ||
                other.luggageCapacity == luggageCapacity) &&
            (identical(other.laundryAvailable, laundryAvailable) ||
                other.laundryAvailable == laundryAvailable) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    destination,
    startDate,
    endDate,
    weatherSnapshot,
    activitiesJson,
    luggageCapacity,
    laundryAvailable,
    notes,
  );

  /// Create a copy of WardrobeTripUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeTripUpdateRequestImplCopyWith<_$WardrobeTripUpdateRequestImpl>
  get copyWith =>
      __$$WardrobeTripUpdateRequestImplCopyWithImpl<
        _$WardrobeTripUpdateRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeTripUpdateRequestImplToJson(this);
  }
}

abstract class _WardrobeTripUpdateRequest implements WardrobeTripUpdateRequest {
  const factory _WardrobeTripUpdateRequest({
    final String? destination,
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
    final String? weatherSnapshot,
    final String? activitiesJson,
    final String? luggageCapacity,
    final bool? laundryAvailable,
    final String? notes,
  }) = _$WardrobeTripUpdateRequestImpl;

  factory _WardrobeTripUpdateRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeTripUpdateRequestImpl.fromJson;

  @override
  String? get destination;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get startDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get endDate;
  @override
  String? get weatherSnapshot;
  @override
  String? get activitiesJson;
  @override
  String? get luggageCapacity;
  @override
  bool? get laundryAvailable;
  @override
  String? get notes;

  /// Create a copy of WardrobeTripUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeTripUpdateRequestImplCopyWith<_$WardrobeTripUpdateRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobePackListItem _$WardrobePackListItemFromJson(Map<String, dynamic> json) {
  return _WardrobePackListItem.fromJson(json);
}

/// @nodoc
mixin _$WardrobePackListItem {
  String get id => throw _privateConstructorUsedError;
  String get tripId => throw _privateConstructorUsedError;
  String? get itemId => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  String? get lookId => throw _privateConstructorUsedError;
  String get state => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get packedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get returnedAt => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;
  int get position => throw _privateConstructorUsedError;

  /// Serializes this WardrobePackListItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePackListItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePackListItemCopyWith<WardrobePackListItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePackListItemCopyWith<$Res> {
  factory $WardrobePackListItemCopyWith(
    WardrobePackListItem value,
    $Res Function(WardrobePackListItem) then,
  ) = _$WardrobePackListItemCopyWithImpl<$Res, WardrobePackListItem>;
  @useResult
  $Res call({
    String id,
    String tripId,
    String? itemId,
    String source,
    String? lookId,
    String state,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? packedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? returnedAt,
    String? note,
    int position,
  });
}

/// @nodoc
class _$WardrobePackListItemCopyWithImpl<
  $Res,
  $Val extends WardrobePackListItem
>
    implements $WardrobePackListItemCopyWith<$Res> {
  _$WardrobePackListItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePackListItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tripId = null,
    Object? itemId = freezed,
    Object? source = null,
    Object? lookId = freezed,
    Object? state = null,
    Object? packedAt = freezed,
    Object? returnedAt = freezed,
    Object? note = freezed,
    Object? position = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            tripId: null == tripId
                ? _value.tripId
                : tripId // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: freezed == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
            lookId: freezed == lookId
                ? _value.lookId
                : lookId // ignore: cast_nullable_to_non_nullable
                      as String?,
            state: null == state
                ? _value.state
                : state // ignore: cast_nullable_to_non_nullable
                      as String,
            packedAt: freezed == packedAt
                ? _value.packedAt
                : packedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            returnedAt: freezed == returnedAt
                ? _value.returnedAt
                : returnedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            note: freezed == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String?,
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
abstract class _$$WardrobePackListItemImplCopyWith<$Res>
    implements $WardrobePackListItemCopyWith<$Res> {
  factory _$$WardrobePackListItemImplCopyWith(
    _$WardrobePackListItemImpl value,
    $Res Function(_$WardrobePackListItemImpl) then,
  ) = __$$WardrobePackListItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String tripId,
    String? itemId,
    String source,
    String? lookId,
    String state,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? packedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? returnedAt,
    String? note,
    int position,
  });
}

/// @nodoc
class __$$WardrobePackListItemImplCopyWithImpl<$Res>
    extends _$WardrobePackListItemCopyWithImpl<$Res, _$WardrobePackListItemImpl>
    implements _$$WardrobePackListItemImplCopyWith<$Res> {
  __$$WardrobePackListItemImplCopyWithImpl(
    _$WardrobePackListItemImpl _value,
    $Res Function(_$WardrobePackListItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePackListItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tripId = null,
    Object? itemId = freezed,
    Object? source = null,
    Object? lookId = freezed,
    Object? state = null,
    Object? packedAt = freezed,
    Object? returnedAt = freezed,
    Object? note = freezed,
    Object? position = null,
  }) {
    return _then(
      _$WardrobePackListItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        tripId: null == tripId
            ? _value.tripId
            : tripId // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: freezed == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
        lookId: freezed == lookId
            ? _value.lookId
            : lookId // ignore: cast_nullable_to_non_nullable
                  as String?,
        state: null == state
            ? _value.state
            : state // ignore: cast_nullable_to_non_nullable
                  as String,
        packedAt: freezed == packedAt
            ? _value.packedAt
            : packedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        returnedAt: freezed == returnedAt
            ? _value.returnedAt
            : returnedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
        position: null == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobePackListItemImpl implements _WardrobePackListItem {
  const _$WardrobePackListItemImpl({
    required this.id,
    required this.tripId,
    this.itemId,
    this.source = WardrobePackSource.manual,
    this.lookId,
    this.state = WardrobePackState.planned,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.packedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.returnedAt,
    this.note,
    this.position = 0,
  });

  factory _$WardrobePackListItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobePackListItemImplFromJson(json);

  @override
  final String id;
  @override
  final String tripId;
  @override
  final String? itemId;
  @override
  @JsonKey()
  final String source;
  @override
  final String? lookId;
  @override
  @JsonKey()
  final String state;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? packedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? returnedAt;
  @override
  final String? note;
  @override
  @JsonKey()
  final int position;

  @override
  String toString() {
    return 'WardrobePackListItem(id: $id, tripId: $tripId, itemId: $itemId, source: $source, lookId: $lookId, state: $state, packedAt: $packedAt, returnedAt: $returnedAt, note: $note, position: $position)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePackListItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.tripId, tripId) || other.tripId == tripId) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.lookId, lookId) || other.lookId == lookId) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.packedAt, packedAt) ||
                other.packedAt == packedAt) &&
            (identical(other.returnedAt, returnedAt) ||
                other.returnedAt == returnedAt) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.position, position) ||
                other.position == position));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    tripId,
    itemId,
    source,
    lookId,
    state,
    packedAt,
    returnedAt,
    note,
    position,
  );

  /// Create a copy of WardrobePackListItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePackListItemImplCopyWith<_$WardrobePackListItemImpl>
  get copyWith =>
      __$$WardrobePackListItemImplCopyWithImpl<_$WardrobePackListItemImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePackListItemImplToJson(this);
  }
}

abstract class _WardrobePackListItem implements WardrobePackListItem {
  const factory _WardrobePackListItem({
    required final String id,
    required final String tripId,
    final String? itemId,
    final String source,
    final String? lookId,
    final String state,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? packedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? returnedAt,
    final String? note,
    final int position,
  }) = _$WardrobePackListItemImpl;

  factory _WardrobePackListItem.fromJson(Map<String, dynamic> json) =
      _$WardrobePackListItemImpl.fromJson;

  @override
  String get id;
  @override
  String get tripId;
  @override
  String? get itemId;
  @override
  String get source;
  @override
  String? get lookId;
  @override
  String get state;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get packedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get returnedAt;
  @override
  String? get note;
  @override
  int get position;

  /// Create a copy of WardrobePackListItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePackListItemImplCopyWith<_$WardrobePackListItemImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeAddPackItemRequest _$WardrobeAddPackItemRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeAddPackItemRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeAddPackItemRequest {
  String? get itemId => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  String? get lookId => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;
  int get position => throw _privateConstructorUsedError;

  /// Serializes this WardrobeAddPackItemRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeAddPackItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeAddPackItemRequestCopyWith<WardrobeAddPackItemRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeAddPackItemRequestCopyWith<$Res> {
  factory $WardrobeAddPackItemRequestCopyWith(
    WardrobeAddPackItemRequest value,
    $Res Function(WardrobeAddPackItemRequest) then,
  ) =
      _$WardrobeAddPackItemRequestCopyWithImpl<
        $Res,
        WardrobeAddPackItemRequest
      >;
  @useResult
  $Res call({
    String? itemId,
    String source,
    String? lookId,
    String? note,
    int position,
  });
}

/// @nodoc
class _$WardrobeAddPackItemRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeAddPackItemRequest
>
    implements $WardrobeAddPackItemRequestCopyWith<$Res> {
  _$WardrobeAddPackItemRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeAddPackItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = freezed,
    Object? source = null,
    Object? lookId = freezed,
    Object? note = freezed,
    Object? position = null,
  }) {
    return _then(
      _value.copyWith(
            itemId: freezed == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
            lookId: freezed == lookId
                ? _value.lookId
                : lookId // ignore: cast_nullable_to_non_nullable
                      as String?,
            note: freezed == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String?,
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
abstract class _$$WardrobeAddPackItemRequestImplCopyWith<$Res>
    implements $WardrobeAddPackItemRequestCopyWith<$Res> {
  factory _$$WardrobeAddPackItemRequestImplCopyWith(
    _$WardrobeAddPackItemRequestImpl value,
    $Res Function(_$WardrobeAddPackItemRequestImpl) then,
  ) = __$$WardrobeAddPackItemRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? itemId,
    String source,
    String? lookId,
    String? note,
    int position,
  });
}

/// @nodoc
class __$$WardrobeAddPackItemRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeAddPackItemRequestCopyWithImpl<
          $Res,
          _$WardrobeAddPackItemRequestImpl
        >
    implements _$$WardrobeAddPackItemRequestImplCopyWith<$Res> {
  __$$WardrobeAddPackItemRequestImplCopyWithImpl(
    _$WardrobeAddPackItemRequestImpl _value,
    $Res Function(_$WardrobeAddPackItemRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeAddPackItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = freezed,
    Object? source = null,
    Object? lookId = freezed,
    Object? note = freezed,
    Object? position = null,
  }) {
    return _then(
      _$WardrobeAddPackItemRequestImpl(
        itemId: freezed == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
        lookId: freezed == lookId
            ? _value.lookId
            : lookId // ignore: cast_nullable_to_non_nullable
                  as String?,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
        position: null == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeAddPackItemRequestImpl implements _WardrobeAddPackItemRequest {
  const _$WardrobeAddPackItemRequestImpl({
    this.itemId,
    this.source = WardrobePackSource.manual,
    this.lookId,
    this.note,
    this.position = 0,
  });

  factory _$WardrobeAddPackItemRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeAddPackItemRequestImplFromJson(json);

  @override
  final String? itemId;
  @override
  @JsonKey()
  final String source;
  @override
  final String? lookId;
  @override
  final String? note;
  @override
  @JsonKey()
  final int position;

  @override
  String toString() {
    return 'WardrobeAddPackItemRequest(itemId: $itemId, source: $source, lookId: $lookId, note: $note, position: $position)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeAddPackItemRequestImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.lookId, lookId) || other.lookId == lookId) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.position, position) ||
                other.position == position));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, itemId, source, lookId, note, position);

  /// Create a copy of WardrobeAddPackItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeAddPackItemRequestImplCopyWith<_$WardrobeAddPackItemRequestImpl>
  get copyWith =>
      __$$WardrobeAddPackItemRequestImplCopyWithImpl<
        _$WardrobeAddPackItemRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeAddPackItemRequestImplToJson(this);
  }
}

abstract class _WardrobeAddPackItemRequest
    implements WardrobeAddPackItemRequest {
  const factory _WardrobeAddPackItemRequest({
    final String? itemId,
    final String source,
    final String? lookId,
    final String? note,
    final int position,
  }) = _$WardrobeAddPackItemRequestImpl;

  factory _WardrobeAddPackItemRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeAddPackItemRequestImpl.fromJson;

  @override
  String? get itemId;
  @override
  String get source;
  @override
  String? get lookId;
  @override
  String? get note;
  @override
  int get position;

  /// Create a copy of WardrobeAddPackItemRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeAddPackItemRequestImplCopyWith<_$WardrobeAddPackItemRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeUpdatePackItemStateRequest _$WardrobeUpdatePackItemStateRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeUpdatePackItemStateRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeUpdatePackItemStateRequest {
  String get state => throw _privateConstructorUsedError;

  /// Serializes this WardrobeUpdatePackItemStateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeUpdatePackItemStateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeUpdatePackItemStateRequestCopyWith<
    WardrobeUpdatePackItemStateRequest
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeUpdatePackItemStateRequestCopyWith<$Res> {
  factory $WardrobeUpdatePackItemStateRequestCopyWith(
    WardrobeUpdatePackItemStateRequest value,
    $Res Function(WardrobeUpdatePackItemStateRequest) then,
  ) =
      _$WardrobeUpdatePackItemStateRequestCopyWithImpl<
        $Res,
        WardrobeUpdatePackItemStateRequest
      >;
  @useResult
  $Res call({String state});
}

/// @nodoc
class _$WardrobeUpdatePackItemStateRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeUpdatePackItemStateRequest
>
    implements $WardrobeUpdatePackItemStateRequestCopyWith<$Res> {
  _$WardrobeUpdatePackItemStateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeUpdatePackItemStateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? state = null}) {
    return _then(
      _value.copyWith(
            state: null == state
                ? _value.state
                : state // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeUpdatePackItemStateRequestImplCopyWith<$Res>
    implements $WardrobeUpdatePackItemStateRequestCopyWith<$Res> {
  factory _$$WardrobeUpdatePackItemStateRequestImplCopyWith(
    _$WardrobeUpdatePackItemStateRequestImpl value,
    $Res Function(_$WardrobeUpdatePackItemStateRequestImpl) then,
  ) = __$$WardrobeUpdatePackItemStateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String state});
}

/// @nodoc
class __$$WardrobeUpdatePackItemStateRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeUpdatePackItemStateRequestCopyWithImpl<
          $Res,
          _$WardrobeUpdatePackItemStateRequestImpl
        >
    implements _$$WardrobeUpdatePackItemStateRequestImplCopyWith<$Res> {
  __$$WardrobeUpdatePackItemStateRequestImplCopyWithImpl(
    _$WardrobeUpdatePackItemStateRequestImpl _value,
    $Res Function(_$WardrobeUpdatePackItemStateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeUpdatePackItemStateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? state = null}) {
    return _then(
      _$WardrobeUpdatePackItemStateRequestImpl(
        state: null == state
            ? _value.state
            : state // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeUpdatePackItemStateRequestImpl
    implements _WardrobeUpdatePackItemStateRequest {
  const _$WardrobeUpdatePackItemStateRequestImpl({required this.state});

  factory _$WardrobeUpdatePackItemStateRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeUpdatePackItemStateRequestImplFromJson(json);

  @override
  final String state;

  @override
  String toString() {
    return 'WardrobeUpdatePackItemStateRequest(state: $state)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeUpdatePackItemStateRequestImpl &&
            (identical(other.state, state) || other.state == state));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, state);

  /// Create a copy of WardrobeUpdatePackItemStateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeUpdatePackItemStateRequestImplCopyWith<
    _$WardrobeUpdatePackItemStateRequestImpl
  >
  get copyWith =>
      __$$WardrobeUpdatePackItemStateRequestImplCopyWithImpl<
        _$WardrobeUpdatePackItemStateRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeUpdatePackItemStateRequestImplToJson(this);
  }
}

abstract class _WardrobeUpdatePackItemStateRequest
    implements WardrobeUpdatePackItemStateRequest {
  const factory _WardrobeUpdatePackItemStateRequest({
    required final String state,
  }) = _$WardrobeUpdatePackItemStateRequestImpl;

  factory _WardrobeUpdatePackItemStateRequest.fromJson(
    Map<String, dynamic> json,
  ) = _$WardrobeUpdatePackItemStateRequestImpl.fromJson;

  @override
  String get state;

  /// Create a copy of WardrobeUpdatePackItemStateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeUpdatePackItemStateRequestImplCopyWith<
    _$WardrobeUpdatePackItemStateRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeAddFromLookRequest _$WardrobeAddFromLookRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeAddFromLookRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeAddFromLookRequest {
  String get lookId => throw _privateConstructorUsedError;

  /// Serializes this WardrobeAddFromLookRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeAddFromLookRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeAddFromLookRequestCopyWith<WardrobeAddFromLookRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeAddFromLookRequestCopyWith<$Res> {
  factory $WardrobeAddFromLookRequestCopyWith(
    WardrobeAddFromLookRequest value,
    $Res Function(WardrobeAddFromLookRequest) then,
  ) =
      _$WardrobeAddFromLookRequestCopyWithImpl<
        $Res,
        WardrobeAddFromLookRequest
      >;
  @useResult
  $Res call({String lookId});
}

/// @nodoc
class _$WardrobeAddFromLookRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeAddFromLookRequest
>
    implements $WardrobeAddFromLookRequestCopyWith<$Res> {
  _$WardrobeAddFromLookRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeAddFromLookRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lookId = null}) {
    return _then(
      _value.copyWith(
            lookId: null == lookId
                ? _value.lookId
                : lookId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeAddFromLookRequestImplCopyWith<$Res>
    implements $WardrobeAddFromLookRequestCopyWith<$Res> {
  factory _$$WardrobeAddFromLookRequestImplCopyWith(
    _$WardrobeAddFromLookRequestImpl value,
    $Res Function(_$WardrobeAddFromLookRequestImpl) then,
  ) = __$$WardrobeAddFromLookRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String lookId});
}

/// @nodoc
class __$$WardrobeAddFromLookRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeAddFromLookRequestCopyWithImpl<
          $Res,
          _$WardrobeAddFromLookRequestImpl
        >
    implements _$$WardrobeAddFromLookRequestImplCopyWith<$Res> {
  __$$WardrobeAddFromLookRequestImplCopyWithImpl(
    _$WardrobeAddFromLookRequestImpl _value,
    $Res Function(_$WardrobeAddFromLookRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeAddFromLookRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lookId = null}) {
    return _then(
      _$WardrobeAddFromLookRequestImpl(
        lookId: null == lookId
            ? _value.lookId
            : lookId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeAddFromLookRequestImpl implements _WardrobeAddFromLookRequest {
  const _$WardrobeAddFromLookRequestImpl({required this.lookId});

  factory _$WardrobeAddFromLookRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeAddFromLookRequestImplFromJson(json);

  @override
  final String lookId;

  @override
  String toString() {
    return 'WardrobeAddFromLookRequest(lookId: $lookId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeAddFromLookRequestImpl &&
            (identical(other.lookId, lookId) || other.lookId == lookId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, lookId);

  /// Create a copy of WardrobeAddFromLookRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeAddFromLookRequestImplCopyWith<_$WardrobeAddFromLookRequestImpl>
  get copyWith =>
      __$$WardrobeAddFromLookRequestImplCopyWithImpl<
        _$WardrobeAddFromLookRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeAddFromLookRequestImplToJson(this);
  }
}

abstract class _WardrobeAddFromLookRequest
    implements WardrobeAddFromLookRequest {
  const factory _WardrobeAddFromLookRequest({required final String lookId}) =
      _$WardrobeAddFromLookRequestImpl;

  factory _WardrobeAddFromLookRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeAddFromLookRequestImpl.fromJson;

  @override
  String get lookId;

  /// Create a copy of WardrobeAddFromLookRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeAddFromLookRequestImplCopyWith<_$WardrobeAddFromLookRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobePackingFinding _$WardrobePackingFindingFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobePackingFinding.fromJson(json);
}

/// @nodoc
mixin _$WardrobePackingFinding {
  String get id => throw _privateConstructorUsedError;
  String get tripId => throw _privateConstructorUsedError;
  String? get itemId => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  String get severity => throw _privateConstructorUsedError;
  String get subjectSummary => throw _privateConstructorUsedError;
  String get explanation => throw _privateConstructorUsedError;
  bool get dismissed => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get dismissedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get evaluatedAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobePackingFinding to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePackingFinding
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePackingFindingCopyWith<WardrobePackingFinding> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePackingFindingCopyWith<$Res> {
  factory $WardrobePackingFindingCopyWith(
    WardrobePackingFinding value,
    $Res Function(WardrobePackingFinding) then,
  ) = _$WardrobePackingFindingCopyWithImpl<$Res, WardrobePackingFinding>;
  @useResult
  $Res call({
    String id,
    String tripId,
    String? itemId,
    String source,
    String severity,
    String subjectSummary,
    String explanation,
    bool dismissed,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? dismissedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime evaluatedAt,
  });
}

/// @nodoc
class _$WardrobePackingFindingCopyWithImpl<
  $Res,
  $Val extends WardrobePackingFinding
>
    implements $WardrobePackingFindingCopyWith<$Res> {
  _$WardrobePackingFindingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePackingFinding
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tripId = null,
    Object? itemId = freezed,
    Object? source = null,
    Object? severity = null,
    Object? subjectSummary = null,
    Object? explanation = null,
    Object? dismissed = null,
    Object? dismissedAt = freezed,
    Object? evaluatedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            tripId: null == tripId
                ? _value.tripId
                : tripId // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: freezed == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
            severity: null == severity
                ? _value.severity
                : severity // ignore: cast_nullable_to_non_nullable
                      as String,
            subjectSummary: null == subjectSummary
                ? _value.subjectSummary
                : subjectSummary // ignore: cast_nullable_to_non_nullable
                      as String,
            explanation: null == explanation
                ? _value.explanation
                : explanation // ignore: cast_nullable_to_non_nullable
                      as String,
            dismissed: null == dismissed
                ? _value.dismissed
                : dismissed // ignore: cast_nullable_to_non_nullable
                      as bool,
            dismissedAt: freezed == dismissedAt
                ? _value.dismissedAt
                : dismissedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            evaluatedAt: null == evaluatedAt
                ? _value.evaluatedAt
                : evaluatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobePackingFindingImplCopyWith<$Res>
    implements $WardrobePackingFindingCopyWith<$Res> {
  factory _$$WardrobePackingFindingImplCopyWith(
    _$WardrobePackingFindingImpl value,
    $Res Function(_$WardrobePackingFindingImpl) then,
  ) = __$$WardrobePackingFindingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String tripId,
    String? itemId,
    String source,
    String severity,
    String subjectSummary,
    String explanation,
    bool dismissed,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? dismissedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime evaluatedAt,
  });
}

/// @nodoc
class __$$WardrobePackingFindingImplCopyWithImpl<$Res>
    extends
        _$WardrobePackingFindingCopyWithImpl<$Res, _$WardrobePackingFindingImpl>
    implements _$$WardrobePackingFindingImplCopyWith<$Res> {
  __$$WardrobePackingFindingImplCopyWithImpl(
    _$WardrobePackingFindingImpl _value,
    $Res Function(_$WardrobePackingFindingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePackingFinding
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tripId = null,
    Object? itemId = freezed,
    Object? source = null,
    Object? severity = null,
    Object? subjectSummary = null,
    Object? explanation = null,
    Object? dismissed = null,
    Object? dismissedAt = freezed,
    Object? evaluatedAt = null,
  }) {
    return _then(
      _$WardrobePackingFindingImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        tripId: null == tripId
            ? _value.tripId
            : tripId // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: freezed == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
        severity: null == severity
            ? _value.severity
            : severity // ignore: cast_nullable_to_non_nullable
                  as String,
        subjectSummary: null == subjectSummary
            ? _value.subjectSummary
            : subjectSummary // ignore: cast_nullable_to_non_nullable
                  as String,
        explanation: null == explanation
            ? _value.explanation
            : explanation // ignore: cast_nullable_to_non_nullable
                  as String,
        dismissed: null == dismissed
            ? _value.dismissed
            : dismissed // ignore: cast_nullable_to_non_nullable
                  as bool,
        dismissedAt: freezed == dismissedAt
            ? _value.dismissedAt
            : dismissedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        evaluatedAt: null == evaluatedAt
            ? _value.evaluatedAt
            : evaluatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobePackingFindingImpl implements _WardrobePackingFinding {
  const _$WardrobePackingFindingImpl({
    required this.id,
    required this.tripId,
    this.itemId,
    required this.source,
    required this.severity,
    required this.subjectSummary,
    required this.explanation,
    this.dismissed = false,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.dismissedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.evaluatedAt,
  });

  factory _$WardrobePackingFindingImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobePackingFindingImplFromJson(json);

  @override
  final String id;
  @override
  final String tripId;
  @override
  final String? itemId;
  @override
  final String source;
  @override
  final String severity;
  @override
  final String subjectSummary;
  @override
  final String explanation;
  @override
  @JsonKey()
  final bool dismissed;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? dismissedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime evaluatedAt;

  @override
  String toString() {
    return 'WardrobePackingFinding(id: $id, tripId: $tripId, itemId: $itemId, source: $source, severity: $severity, subjectSummary: $subjectSummary, explanation: $explanation, dismissed: $dismissed, dismissedAt: $dismissedAt, evaluatedAt: $evaluatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePackingFindingImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.tripId, tripId) || other.tripId == tripId) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.subjectSummary, subjectSummary) ||
                other.subjectSummary == subjectSummary) &&
            (identical(other.explanation, explanation) ||
                other.explanation == explanation) &&
            (identical(other.dismissed, dismissed) ||
                other.dismissed == dismissed) &&
            (identical(other.dismissedAt, dismissedAt) ||
                other.dismissedAt == dismissedAt) &&
            (identical(other.evaluatedAt, evaluatedAt) ||
                other.evaluatedAt == evaluatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    tripId,
    itemId,
    source,
    severity,
    subjectSummary,
    explanation,
    dismissed,
    dismissedAt,
    evaluatedAt,
  );

  /// Create a copy of WardrobePackingFinding
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePackingFindingImplCopyWith<_$WardrobePackingFindingImpl>
  get copyWith =>
      __$$WardrobePackingFindingImplCopyWithImpl<_$WardrobePackingFindingImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePackingFindingImplToJson(this);
  }
}

abstract class _WardrobePackingFinding implements WardrobePackingFinding {
  const factory _WardrobePackingFinding({
    required final String id,
    required final String tripId,
    final String? itemId,
    required final String source,
    required final String severity,
    required final String subjectSummary,
    required final String explanation,
    final bool dismissed,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? dismissedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime evaluatedAt,
  }) = _$WardrobePackingFindingImpl;

  factory _WardrobePackingFinding.fromJson(Map<String, dynamic> json) =
      _$WardrobePackingFindingImpl.fromJson;

  @override
  String get id;
  @override
  String get tripId;
  @override
  String? get itemId;
  @override
  String get source;
  @override
  String get severity;
  @override
  String get subjectSummary;
  @override
  String get explanation;
  @override
  bool get dismissed;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get dismissedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get evaluatedAt;

  /// Create a copy of WardrobePackingFinding
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePackingFindingImplCopyWith<_$WardrobePackingFindingImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeTripDetailResponse _$WardrobeTripDetailResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeTripDetailResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeTripDetailResponse {
  WardrobeTrip get trip => throw _privateConstructorUsedError;
  List<WardrobePackListItem> get items => throw _privateConstructorUsedError;
  List<WardrobePackingFinding> get findings =>
      throw _privateConstructorUsedError;

  /// Serializes this WardrobeTripDetailResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeTripDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeTripDetailResponseCopyWith<WardrobeTripDetailResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeTripDetailResponseCopyWith<$Res> {
  factory $WardrobeTripDetailResponseCopyWith(
    WardrobeTripDetailResponse value,
    $Res Function(WardrobeTripDetailResponse) then,
  ) =
      _$WardrobeTripDetailResponseCopyWithImpl<
        $Res,
        WardrobeTripDetailResponse
      >;
  @useResult
  $Res call({
    WardrobeTrip trip,
    List<WardrobePackListItem> items,
    List<WardrobePackingFinding> findings,
  });

  $WardrobeTripCopyWith<$Res> get trip;
}

/// @nodoc
class _$WardrobeTripDetailResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeTripDetailResponse
>
    implements $WardrobeTripDetailResponseCopyWith<$Res> {
  _$WardrobeTripDetailResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeTripDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? trip = null,
    Object? items = null,
    Object? findings = null,
  }) {
    return _then(
      _value.copyWith(
            trip: null == trip
                ? _value.trip
                : trip // ignore: cast_nullable_to_non_nullable
                      as WardrobeTrip,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<WardrobePackListItem>,
            findings: null == findings
                ? _value.findings
                : findings // ignore: cast_nullable_to_non_nullable
                      as List<WardrobePackingFinding>,
          )
          as $Val,
    );
  }

  /// Create a copy of WardrobeTripDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeTripCopyWith<$Res> get trip {
    return $WardrobeTripCopyWith<$Res>(_value.trip, (value) {
      return _then(_value.copyWith(trip: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WardrobeTripDetailResponseImplCopyWith<$Res>
    implements $WardrobeTripDetailResponseCopyWith<$Res> {
  factory _$$WardrobeTripDetailResponseImplCopyWith(
    _$WardrobeTripDetailResponseImpl value,
    $Res Function(_$WardrobeTripDetailResponseImpl) then,
  ) = __$$WardrobeTripDetailResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    WardrobeTrip trip,
    List<WardrobePackListItem> items,
    List<WardrobePackingFinding> findings,
  });

  @override
  $WardrobeTripCopyWith<$Res> get trip;
}

/// @nodoc
class __$$WardrobeTripDetailResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeTripDetailResponseCopyWithImpl<
          $Res,
          _$WardrobeTripDetailResponseImpl
        >
    implements _$$WardrobeTripDetailResponseImplCopyWith<$Res> {
  __$$WardrobeTripDetailResponseImplCopyWithImpl(
    _$WardrobeTripDetailResponseImpl _value,
    $Res Function(_$WardrobeTripDetailResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeTripDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? trip = null,
    Object? items = null,
    Object? findings = null,
  }) {
    return _then(
      _$WardrobeTripDetailResponseImpl(
        trip: null == trip
            ? _value.trip
            : trip // ignore: cast_nullable_to_non_nullable
                  as WardrobeTrip,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<WardrobePackListItem>,
        findings: null == findings
            ? _value._findings
            : findings // ignore: cast_nullable_to_non_nullable
                  as List<WardrobePackingFinding>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeTripDetailResponseImpl implements _WardrobeTripDetailResponse {
  const _$WardrobeTripDetailResponseImpl({
    required this.trip,
    final List<WardrobePackListItem> items = const <WardrobePackListItem>[],
    final List<WardrobePackingFinding> findings =
        const <WardrobePackingFinding>[],
  }) : _items = items,
       _findings = findings;

  factory _$WardrobeTripDetailResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeTripDetailResponseImplFromJson(json);

  @override
  final WardrobeTrip trip;
  final List<WardrobePackListItem> _items;
  @override
  @JsonKey()
  List<WardrobePackListItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  final List<WardrobePackingFinding> _findings;
  @override
  @JsonKey()
  List<WardrobePackingFinding> get findings {
    if (_findings is EqualUnmodifiableListView) return _findings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_findings);
  }

  @override
  String toString() {
    return 'WardrobeTripDetailResponse(trip: $trip, items: $items, findings: $findings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeTripDetailResponseImpl &&
            (identical(other.trip, trip) || other.trip == trip) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            const DeepCollectionEquality().equals(other._findings, _findings));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    trip,
    const DeepCollectionEquality().hash(_items),
    const DeepCollectionEquality().hash(_findings),
  );

  /// Create a copy of WardrobeTripDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeTripDetailResponseImplCopyWith<_$WardrobeTripDetailResponseImpl>
  get copyWith =>
      __$$WardrobeTripDetailResponseImplCopyWithImpl<
        _$WardrobeTripDetailResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeTripDetailResponseImplToJson(this);
  }
}

abstract class _WardrobeTripDetailResponse
    implements WardrobeTripDetailResponse {
  const factory _WardrobeTripDetailResponse({
    required final WardrobeTrip trip,
    final List<WardrobePackListItem> items,
    final List<WardrobePackingFinding> findings,
  }) = _$WardrobeTripDetailResponseImpl;

  factory _WardrobeTripDetailResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeTripDetailResponseImpl.fromJson;

  @override
  WardrobeTrip get trip;
  @override
  List<WardrobePackListItem> get items;
  @override
  List<WardrobePackingFinding> get findings;

  /// Create a copy of WardrobeTripDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeTripDetailResponseImplCopyWith<_$WardrobeTripDetailResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeTripsListResponse _$WardrobeTripsListResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeTripsListResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeTripsListResponse {
  List<WardrobeTrip> get trips => throw _privateConstructorUsedError;

  /// Serializes this WardrobeTripsListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeTripsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeTripsListResponseCopyWith<WardrobeTripsListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeTripsListResponseCopyWith<$Res> {
  factory $WardrobeTripsListResponseCopyWith(
    WardrobeTripsListResponse value,
    $Res Function(WardrobeTripsListResponse) then,
  ) = _$WardrobeTripsListResponseCopyWithImpl<$Res, WardrobeTripsListResponse>;
  @useResult
  $Res call({List<WardrobeTrip> trips});
}

/// @nodoc
class _$WardrobeTripsListResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeTripsListResponse
>
    implements $WardrobeTripsListResponseCopyWith<$Res> {
  _$WardrobeTripsListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeTripsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? trips = null}) {
    return _then(
      _value.copyWith(
            trips: null == trips
                ? _value.trips
                : trips // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeTrip>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeTripsListResponseImplCopyWith<$Res>
    implements $WardrobeTripsListResponseCopyWith<$Res> {
  factory _$$WardrobeTripsListResponseImplCopyWith(
    _$WardrobeTripsListResponseImpl value,
    $Res Function(_$WardrobeTripsListResponseImpl) then,
  ) = __$$WardrobeTripsListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WardrobeTrip> trips});
}

/// @nodoc
class __$$WardrobeTripsListResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeTripsListResponseCopyWithImpl<
          $Res,
          _$WardrobeTripsListResponseImpl
        >
    implements _$$WardrobeTripsListResponseImplCopyWith<$Res> {
  __$$WardrobeTripsListResponseImplCopyWithImpl(
    _$WardrobeTripsListResponseImpl _value,
    $Res Function(_$WardrobeTripsListResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeTripsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? trips = null}) {
    return _then(
      _$WardrobeTripsListResponseImpl(
        trips: null == trips
            ? _value._trips
            : trips // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeTrip>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeTripsListResponseImpl implements _WardrobeTripsListResponse {
  const _$WardrobeTripsListResponseImpl({
    final List<WardrobeTrip> trips = const <WardrobeTrip>[],
  }) : _trips = trips;

  factory _$WardrobeTripsListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeTripsListResponseImplFromJson(json);

  final List<WardrobeTrip> _trips;
  @override
  @JsonKey()
  List<WardrobeTrip> get trips {
    if (_trips is EqualUnmodifiableListView) return _trips;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_trips);
  }

  @override
  String toString() {
    return 'WardrobeTripsListResponse(trips: $trips)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeTripsListResponseImpl &&
            const DeepCollectionEquality().equals(other._trips, _trips));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_trips));

  /// Create a copy of WardrobeTripsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeTripsListResponseImplCopyWith<_$WardrobeTripsListResponseImpl>
  get copyWith =>
      __$$WardrobeTripsListResponseImplCopyWithImpl<
        _$WardrobeTripsListResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeTripsListResponseImplToJson(this);
  }
}

abstract class _WardrobeTripsListResponse implements WardrobeTripsListResponse {
  const factory _WardrobeTripsListResponse({final List<WardrobeTrip> trips}) =
      _$WardrobeTripsListResponseImpl;

  factory _WardrobeTripsListResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeTripsListResponseImpl.fromJson;

  @override
  List<WardrobeTrip> get trips;

  /// Create a copy of WardrobeTripsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeTripsListResponseImplCopyWith<_$WardrobeTripsListResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeTripDeleteResponse _$WardrobeTripDeleteResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeTripDeleteResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeTripDeleteResponse {
  bool get deleted => throw _privateConstructorUsedError;
  String get id => throw _privateConstructorUsedError;

  /// Serializes this WardrobeTripDeleteResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeTripDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeTripDeleteResponseCopyWith<WardrobeTripDeleteResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeTripDeleteResponseCopyWith<$Res> {
  factory $WardrobeTripDeleteResponseCopyWith(
    WardrobeTripDeleteResponse value,
    $Res Function(WardrobeTripDeleteResponse) then,
  ) =
      _$WardrobeTripDeleteResponseCopyWithImpl<
        $Res,
        WardrobeTripDeleteResponse
      >;
  @useResult
  $Res call({bool deleted, String id});
}

/// @nodoc
class _$WardrobeTripDeleteResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeTripDeleteResponse
>
    implements $WardrobeTripDeleteResponseCopyWith<$Res> {
  _$WardrobeTripDeleteResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeTripDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deleted = null, Object? id = null}) {
    return _then(
      _value.copyWith(
            deleted: null == deleted
                ? _value.deleted
                : deleted // ignore: cast_nullable_to_non_nullable
                      as bool,
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeTripDeleteResponseImplCopyWith<$Res>
    implements $WardrobeTripDeleteResponseCopyWith<$Res> {
  factory _$$WardrobeTripDeleteResponseImplCopyWith(
    _$WardrobeTripDeleteResponseImpl value,
    $Res Function(_$WardrobeTripDeleteResponseImpl) then,
  ) = __$$WardrobeTripDeleteResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool deleted, String id});
}

/// @nodoc
class __$$WardrobeTripDeleteResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeTripDeleteResponseCopyWithImpl<
          $Res,
          _$WardrobeTripDeleteResponseImpl
        >
    implements _$$WardrobeTripDeleteResponseImplCopyWith<$Res> {
  __$$WardrobeTripDeleteResponseImplCopyWithImpl(
    _$WardrobeTripDeleteResponseImpl _value,
    $Res Function(_$WardrobeTripDeleteResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeTripDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deleted = null, Object? id = null}) {
    return _then(
      _$WardrobeTripDeleteResponseImpl(
        deleted: null == deleted
            ? _value.deleted
            : deleted // ignore: cast_nullable_to_non_nullable
                  as bool,
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeTripDeleteResponseImpl implements _WardrobeTripDeleteResponse {
  const _$WardrobeTripDeleteResponseImpl({
    required this.deleted,
    required this.id,
  });

  factory _$WardrobeTripDeleteResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeTripDeleteResponseImplFromJson(json);

  @override
  final bool deleted;
  @override
  final String id;

  @override
  String toString() {
    return 'WardrobeTripDeleteResponse(deleted: $deleted, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeTripDeleteResponseImpl &&
            (identical(other.deleted, deleted) || other.deleted == deleted) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deleted, id);

  /// Create a copy of WardrobeTripDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeTripDeleteResponseImplCopyWith<_$WardrobeTripDeleteResponseImpl>
  get copyWith =>
      __$$WardrobeTripDeleteResponseImplCopyWithImpl<
        _$WardrobeTripDeleteResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeTripDeleteResponseImplToJson(this);
  }
}

abstract class _WardrobeTripDeleteResponse
    implements WardrobeTripDeleteResponse {
  const factory _WardrobeTripDeleteResponse({
    required final bool deleted,
    required final String id,
  }) = _$WardrobeTripDeleteResponseImpl;

  factory _WardrobeTripDeleteResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeTripDeleteResponseImpl.fromJson;

  @override
  bool get deleted;
  @override
  String get id;

  /// Create a copy of WardrobeTripDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeTripDeleteResponseImplCopyWith<_$WardrobeTripDeleteResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobePackItemDeleteResponse _$WardrobePackItemDeleteResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobePackItemDeleteResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobePackItemDeleteResponse {
  bool get deleted => throw _privateConstructorUsedError;
  String get id => throw _privateConstructorUsedError;

  /// Serializes this WardrobePackItemDeleteResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePackItemDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePackItemDeleteResponseCopyWith<WardrobePackItemDeleteResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePackItemDeleteResponseCopyWith<$Res> {
  factory $WardrobePackItemDeleteResponseCopyWith(
    WardrobePackItemDeleteResponse value,
    $Res Function(WardrobePackItemDeleteResponse) then,
  ) =
      _$WardrobePackItemDeleteResponseCopyWithImpl<
        $Res,
        WardrobePackItemDeleteResponse
      >;
  @useResult
  $Res call({bool deleted, String id});
}

/// @nodoc
class _$WardrobePackItemDeleteResponseCopyWithImpl<
  $Res,
  $Val extends WardrobePackItemDeleteResponse
>
    implements $WardrobePackItemDeleteResponseCopyWith<$Res> {
  _$WardrobePackItemDeleteResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePackItemDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deleted = null, Object? id = null}) {
    return _then(
      _value.copyWith(
            deleted: null == deleted
                ? _value.deleted
                : deleted // ignore: cast_nullable_to_non_nullable
                      as bool,
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobePackItemDeleteResponseImplCopyWith<$Res>
    implements $WardrobePackItemDeleteResponseCopyWith<$Res> {
  factory _$$WardrobePackItemDeleteResponseImplCopyWith(
    _$WardrobePackItemDeleteResponseImpl value,
    $Res Function(_$WardrobePackItemDeleteResponseImpl) then,
  ) = __$$WardrobePackItemDeleteResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool deleted, String id});
}

/// @nodoc
class __$$WardrobePackItemDeleteResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobePackItemDeleteResponseCopyWithImpl<
          $Res,
          _$WardrobePackItemDeleteResponseImpl
        >
    implements _$$WardrobePackItemDeleteResponseImplCopyWith<$Res> {
  __$$WardrobePackItemDeleteResponseImplCopyWithImpl(
    _$WardrobePackItemDeleteResponseImpl _value,
    $Res Function(_$WardrobePackItemDeleteResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePackItemDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deleted = null, Object? id = null}) {
    return _then(
      _$WardrobePackItemDeleteResponseImpl(
        deleted: null == deleted
            ? _value.deleted
            : deleted // ignore: cast_nullable_to_non_nullable
                  as bool,
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobePackItemDeleteResponseImpl
    implements _WardrobePackItemDeleteResponse {
  const _$WardrobePackItemDeleteResponseImpl({
    required this.deleted,
    required this.id,
  });

  factory _$WardrobePackItemDeleteResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobePackItemDeleteResponseImplFromJson(json);

  @override
  final bool deleted;
  @override
  final String id;

  @override
  String toString() {
    return 'WardrobePackItemDeleteResponse(deleted: $deleted, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePackItemDeleteResponseImpl &&
            (identical(other.deleted, deleted) || other.deleted == deleted) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deleted, id);

  /// Create a copy of WardrobePackItemDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePackItemDeleteResponseImplCopyWith<
    _$WardrobePackItemDeleteResponseImpl
  >
  get copyWith =>
      __$$WardrobePackItemDeleteResponseImplCopyWithImpl<
        _$WardrobePackItemDeleteResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePackItemDeleteResponseImplToJson(this);
  }
}

abstract class _WardrobePackItemDeleteResponse
    implements WardrobePackItemDeleteResponse {
  const factory _WardrobePackItemDeleteResponse({
    required final bool deleted,
    required final String id,
  }) = _$WardrobePackItemDeleteResponseImpl;

  factory _WardrobePackItemDeleteResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobePackItemDeleteResponseImpl.fromJson;

  @override
  bool get deleted;
  @override
  String get id;

  /// Create a copy of WardrobePackItemDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePackItemDeleteResponseImplCopyWith<
    _$WardrobePackItemDeleteResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeDismissFindingRequest _$WardrobeDismissFindingRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeDismissFindingRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeDismissFindingRequest {
  String get findingId => throw _privateConstructorUsedError;

  /// Serializes this WardrobeDismissFindingRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeDismissFindingRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeDismissFindingRequestCopyWith<WardrobeDismissFindingRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeDismissFindingRequestCopyWith<$Res> {
  factory $WardrobeDismissFindingRequestCopyWith(
    WardrobeDismissFindingRequest value,
    $Res Function(WardrobeDismissFindingRequest) then,
  ) =
      _$WardrobeDismissFindingRequestCopyWithImpl<
        $Res,
        WardrobeDismissFindingRequest
      >;
  @useResult
  $Res call({String findingId});
}

/// @nodoc
class _$WardrobeDismissFindingRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeDismissFindingRequest
>
    implements $WardrobeDismissFindingRequestCopyWith<$Res> {
  _$WardrobeDismissFindingRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeDismissFindingRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? findingId = null}) {
    return _then(
      _value.copyWith(
            findingId: null == findingId
                ? _value.findingId
                : findingId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeDismissFindingRequestImplCopyWith<$Res>
    implements $WardrobeDismissFindingRequestCopyWith<$Res> {
  factory _$$WardrobeDismissFindingRequestImplCopyWith(
    _$WardrobeDismissFindingRequestImpl value,
    $Res Function(_$WardrobeDismissFindingRequestImpl) then,
  ) = __$$WardrobeDismissFindingRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String findingId});
}

/// @nodoc
class __$$WardrobeDismissFindingRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeDismissFindingRequestCopyWithImpl<
          $Res,
          _$WardrobeDismissFindingRequestImpl
        >
    implements _$$WardrobeDismissFindingRequestImplCopyWith<$Res> {
  __$$WardrobeDismissFindingRequestImplCopyWithImpl(
    _$WardrobeDismissFindingRequestImpl _value,
    $Res Function(_$WardrobeDismissFindingRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeDismissFindingRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? findingId = null}) {
    return _then(
      _$WardrobeDismissFindingRequestImpl(
        findingId: null == findingId
            ? _value.findingId
            : findingId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeDismissFindingRequestImpl
    implements _WardrobeDismissFindingRequest {
  const _$WardrobeDismissFindingRequestImpl({required this.findingId});

  factory _$WardrobeDismissFindingRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeDismissFindingRequestImplFromJson(json);

  @override
  final String findingId;

  @override
  String toString() {
    return 'WardrobeDismissFindingRequest(findingId: $findingId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeDismissFindingRequestImpl &&
            (identical(other.findingId, findingId) ||
                other.findingId == findingId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, findingId);

  /// Create a copy of WardrobeDismissFindingRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeDismissFindingRequestImplCopyWith<
    _$WardrobeDismissFindingRequestImpl
  >
  get copyWith =>
      __$$WardrobeDismissFindingRequestImplCopyWithImpl<
        _$WardrobeDismissFindingRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeDismissFindingRequestImplToJson(this);
  }
}

abstract class _WardrobeDismissFindingRequest
    implements WardrobeDismissFindingRequest {
  const factory _WardrobeDismissFindingRequest({
    required final String findingId,
  }) = _$WardrobeDismissFindingRequestImpl;

  factory _WardrobeDismissFindingRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeDismissFindingRequestImpl.fromJson;

  @override
  String get findingId;

  /// Create a copy of WardrobeDismissFindingRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeDismissFindingRequestImplCopyWith<
    _$WardrobeDismissFindingRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeDismissFindingResponse _$WardrobeDismissFindingResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeDismissFindingResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeDismissFindingResponse {
  bool get dismissed => throw _privateConstructorUsedError;

  /// Serializes this WardrobeDismissFindingResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeDismissFindingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeDismissFindingResponseCopyWith<WardrobeDismissFindingResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeDismissFindingResponseCopyWith<$Res> {
  factory $WardrobeDismissFindingResponseCopyWith(
    WardrobeDismissFindingResponse value,
    $Res Function(WardrobeDismissFindingResponse) then,
  ) =
      _$WardrobeDismissFindingResponseCopyWithImpl<
        $Res,
        WardrobeDismissFindingResponse
      >;
  @useResult
  $Res call({bool dismissed});
}

/// @nodoc
class _$WardrobeDismissFindingResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeDismissFindingResponse
>
    implements $WardrobeDismissFindingResponseCopyWith<$Res> {
  _$WardrobeDismissFindingResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeDismissFindingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? dismissed = null}) {
    return _then(
      _value.copyWith(
            dismissed: null == dismissed
                ? _value.dismissed
                : dismissed // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeDismissFindingResponseImplCopyWith<$Res>
    implements $WardrobeDismissFindingResponseCopyWith<$Res> {
  factory _$$WardrobeDismissFindingResponseImplCopyWith(
    _$WardrobeDismissFindingResponseImpl value,
    $Res Function(_$WardrobeDismissFindingResponseImpl) then,
  ) = __$$WardrobeDismissFindingResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool dismissed});
}

/// @nodoc
class __$$WardrobeDismissFindingResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeDismissFindingResponseCopyWithImpl<
          $Res,
          _$WardrobeDismissFindingResponseImpl
        >
    implements _$$WardrobeDismissFindingResponseImplCopyWith<$Res> {
  __$$WardrobeDismissFindingResponseImplCopyWithImpl(
    _$WardrobeDismissFindingResponseImpl _value,
    $Res Function(_$WardrobeDismissFindingResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeDismissFindingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? dismissed = null}) {
    return _then(
      _$WardrobeDismissFindingResponseImpl(
        dismissed: null == dismissed
            ? _value.dismissed
            : dismissed // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeDismissFindingResponseImpl
    implements _WardrobeDismissFindingResponse {
  const _$WardrobeDismissFindingResponseImpl({this.dismissed = true});

  factory _$WardrobeDismissFindingResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeDismissFindingResponseImplFromJson(json);

  @override
  @JsonKey()
  final bool dismissed;

  @override
  String toString() {
    return 'WardrobeDismissFindingResponse(dismissed: $dismissed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeDismissFindingResponseImpl &&
            (identical(other.dismissed, dismissed) ||
                other.dismissed == dismissed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, dismissed);

  /// Create a copy of WardrobeDismissFindingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeDismissFindingResponseImplCopyWith<
    _$WardrobeDismissFindingResponseImpl
  >
  get copyWith =>
      __$$WardrobeDismissFindingResponseImplCopyWithImpl<
        _$WardrobeDismissFindingResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeDismissFindingResponseImplToJson(this);
  }
}

abstract class _WardrobeDismissFindingResponse
    implements WardrobeDismissFindingResponse {
  const factory _WardrobeDismissFindingResponse({final bool dismissed}) =
      _$WardrobeDismissFindingResponseImpl;

  factory _WardrobeDismissFindingResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeDismissFindingResponseImpl.fromJson;

  @override
  bool get dismissed;

  /// Create a copy of WardrobeDismissFindingResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeDismissFindingResponseImplCopyWith<
    _$WardrobeDismissFindingResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeEvaluateTripResponse _$WardrobeEvaluateTripResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeEvaluateTripResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeEvaluateTripResponse {
  @JsonKey(name: 'findings')
  List<WardrobeRuleFinding> get findings => throw _privateConstructorUsedError;

  /// Serializes this WardrobeEvaluateTripResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeEvaluateTripResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeEvaluateTripResponseCopyWith<WardrobeEvaluateTripResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeEvaluateTripResponseCopyWith<$Res> {
  factory $WardrobeEvaluateTripResponseCopyWith(
    WardrobeEvaluateTripResponse value,
    $Res Function(WardrobeEvaluateTripResponse) then,
  ) =
      _$WardrobeEvaluateTripResponseCopyWithImpl<
        $Res,
        WardrobeEvaluateTripResponse
      >;
  @useResult
  $Res call({@JsonKey(name: 'findings') List<WardrobeRuleFinding> findings});
}

/// @nodoc
class _$WardrobeEvaluateTripResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeEvaluateTripResponse
>
    implements $WardrobeEvaluateTripResponseCopyWith<$Res> {
  _$WardrobeEvaluateTripResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeEvaluateTripResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? findings = null}) {
    return _then(
      _value.copyWith(
            findings: null == findings
                ? _value.findings
                : findings // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeRuleFinding>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeEvaluateTripResponseImplCopyWith<$Res>
    implements $WardrobeEvaluateTripResponseCopyWith<$Res> {
  factory _$$WardrobeEvaluateTripResponseImplCopyWith(
    _$WardrobeEvaluateTripResponseImpl value,
    $Res Function(_$WardrobeEvaluateTripResponseImpl) then,
  ) = __$$WardrobeEvaluateTripResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'findings') List<WardrobeRuleFinding> findings});
}

/// @nodoc
class __$$WardrobeEvaluateTripResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeEvaluateTripResponseCopyWithImpl<
          $Res,
          _$WardrobeEvaluateTripResponseImpl
        >
    implements _$$WardrobeEvaluateTripResponseImplCopyWith<$Res> {
  __$$WardrobeEvaluateTripResponseImplCopyWithImpl(
    _$WardrobeEvaluateTripResponseImpl _value,
    $Res Function(_$WardrobeEvaluateTripResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeEvaluateTripResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? findings = null}) {
    return _then(
      _$WardrobeEvaluateTripResponseImpl(
        findings: null == findings
            ? _value._findings
            : findings // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeRuleFinding>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$WardrobeEvaluateTripResponseImpl
    implements _WardrobeEvaluateTripResponse {
  const _$WardrobeEvaluateTripResponseImpl({
    @JsonKey(name: 'findings')
    final List<WardrobeRuleFinding> findings = const <WardrobeRuleFinding>[],
  }) : _findings = findings;

  factory _$WardrobeEvaluateTripResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeEvaluateTripResponseImplFromJson(json);

  final List<WardrobeRuleFinding> _findings;
  @override
  @JsonKey(name: 'findings')
  List<WardrobeRuleFinding> get findings {
    if (_findings is EqualUnmodifiableListView) return _findings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_findings);
  }

  @override
  String toString() {
    return 'WardrobeEvaluateTripResponse(findings: $findings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeEvaluateTripResponseImpl &&
            const DeepCollectionEquality().equals(other._findings, _findings));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_findings));

  /// Create a copy of WardrobeEvaluateTripResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeEvaluateTripResponseImplCopyWith<
    _$WardrobeEvaluateTripResponseImpl
  >
  get copyWith =>
      __$$WardrobeEvaluateTripResponseImplCopyWithImpl<
        _$WardrobeEvaluateTripResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeEvaluateTripResponseImplToJson(this);
  }
}

abstract class _WardrobeEvaluateTripResponse
    implements WardrobeEvaluateTripResponse {
  const factory _WardrobeEvaluateTripResponse({
    @JsonKey(name: 'findings') final List<WardrobeRuleFinding> findings,
  }) = _$WardrobeEvaluateTripResponseImpl;

  factory _WardrobeEvaluateTripResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeEvaluateTripResponseImpl.fromJson;

  @override
  @JsonKey(name: 'findings')
  List<WardrobeRuleFinding> get findings;

  /// Create a copy of WardrobeEvaluateTripResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeEvaluateTripResponseImplCopyWith<
    _$WardrobeEvaluateTripResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeWishlistItem _$WardrobeWishlistItemFromJson(Map<String, dynamic> json) {
  return _WardrobeWishlistItem.fromJson(json);
}

/// @nodoc
mixin _$WardrobeWishlistItem {
  String get id => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get product => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  String? get desiredSize => throw _privateConstructorUsedError;
  String? get desiredColour => throw _privateConstructorUsedError;
  String? get fabricNote => throw _privateConstructorUsedError;
  int get targetPriceMinor => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get priority => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;
  int get expectedOutfitCount => throw _privateConstructorUsedError;
  String get availability => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get purchaseDeadline => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get fulfilledAt => throw _privateConstructorUsedError;
  String? get sourceFulfillmentItemId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeWishlistItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeWishlistItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeWishlistItemCopyWith<WardrobeWishlistItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeWishlistItemCopyWith<$Res> {
  factory $WardrobeWishlistItemCopyWith(
    WardrobeWishlistItem value,
    $Res Function(WardrobeWishlistItem) then,
  ) = _$WardrobeWishlistItemCopyWithImpl<$Res, WardrobeWishlistItem>;
  @useResult
  $Res call({
    String id,
    String groupId,
    String product,
    String? url,
    String? desiredSize,
    String? desiredColour,
    String? fabricNote,
    int targetPriceMinor,
    String currency,
    String priority,
    String? reason,
    int expectedOutfitCount,
    String availability,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? purchaseDeadline,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? fulfilledAt,
    String? sourceFulfillmentItemId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
  });
}

/// @nodoc
class _$WardrobeWishlistItemCopyWithImpl<
  $Res,
  $Val extends WardrobeWishlistItem
>
    implements $WardrobeWishlistItemCopyWith<$Res> {
  _$WardrobeWishlistItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeWishlistItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? product = null,
    Object? url = freezed,
    Object? desiredSize = freezed,
    Object? desiredColour = freezed,
    Object? fabricNote = freezed,
    Object? targetPriceMinor = null,
    Object? currency = null,
    Object? priority = null,
    Object? reason = freezed,
    Object? expectedOutfitCount = null,
    Object? availability = null,
    Object? purchaseDeadline = freezed,
    Object? fulfilledAt = freezed,
    Object? sourceFulfillmentItemId = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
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
            product: null == product
                ? _value.product
                : product // ignore: cast_nullable_to_non_nullable
                      as String,
            url: freezed == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String?,
            desiredSize: freezed == desiredSize
                ? _value.desiredSize
                : desiredSize // ignore: cast_nullable_to_non_nullable
                      as String?,
            desiredColour: freezed == desiredColour
                ? _value.desiredColour
                : desiredColour // ignore: cast_nullable_to_non_nullable
                      as String?,
            fabricNote: freezed == fabricNote
                ? _value.fabricNote
                : fabricNote // ignore: cast_nullable_to_non_nullable
                      as String?,
            targetPriceMinor: null == targetPriceMinor
                ? _value.targetPriceMinor
                : targetPriceMinor // ignore: cast_nullable_to_non_nullable
                      as int,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            priority: null == priority
                ? _value.priority
                : priority // ignore: cast_nullable_to_non_nullable
                      as String,
            reason: freezed == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String?,
            expectedOutfitCount: null == expectedOutfitCount
                ? _value.expectedOutfitCount
                : expectedOutfitCount // ignore: cast_nullable_to_non_nullable
                      as int,
            availability: null == availability
                ? _value.availability
                : availability // ignore: cast_nullable_to_non_nullable
                      as String,
            purchaseDeadline: freezed == purchaseDeadline
                ? _value.purchaseDeadline
                : purchaseDeadline // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            fulfilledAt: freezed == fulfilledAt
                ? _value.fulfilledAt
                : fulfilledAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            sourceFulfillmentItemId: freezed == sourceFulfillmentItemId
                ? _value.sourceFulfillmentItemId
                : sourceFulfillmentItemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeWishlistItemImplCopyWith<$Res>
    implements $WardrobeWishlistItemCopyWith<$Res> {
  factory _$$WardrobeWishlistItemImplCopyWith(
    _$WardrobeWishlistItemImpl value,
    $Res Function(_$WardrobeWishlistItemImpl) then,
  ) = __$$WardrobeWishlistItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String groupId,
    String product,
    String? url,
    String? desiredSize,
    String? desiredColour,
    String? fabricNote,
    int targetPriceMinor,
    String currency,
    String priority,
    String? reason,
    int expectedOutfitCount,
    String availability,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? purchaseDeadline,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? fulfilledAt,
    String? sourceFulfillmentItemId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$WardrobeWishlistItemImplCopyWithImpl<$Res>
    extends _$WardrobeWishlistItemCopyWithImpl<$Res, _$WardrobeWishlistItemImpl>
    implements _$$WardrobeWishlistItemImplCopyWith<$Res> {
  __$$WardrobeWishlistItemImplCopyWithImpl(
    _$WardrobeWishlistItemImpl _value,
    $Res Function(_$WardrobeWishlistItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeWishlistItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? product = null,
    Object? url = freezed,
    Object? desiredSize = freezed,
    Object? desiredColour = freezed,
    Object? fabricNote = freezed,
    Object? targetPriceMinor = null,
    Object? currency = null,
    Object? priority = null,
    Object? reason = freezed,
    Object? expectedOutfitCount = null,
    Object? availability = null,
    Object? purchaseDeadline = freezed,
    Object? fulfilledAt = freezed,
    Object? sourceFulfillmentItemId = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$WardrobeWishlistItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        product: null == product
            ? _value.product
            : product // ignore: cast_nullable_to_non_nullable
                  as String,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        desiredSize: freezed == desiredSize
            ? _value.desiredSize
            : desiredSize // ignore: cast_nullable_to_non_nullable
                  as String?,
        desiredColour: freezed == desiredColour
            ? _value.desiredColour
            : desiredColour // ignore: cast_nullable_to_non_nullable
                  as String?,
        fabricNote: freezed == fabricNote
            ? _value.fabricNote
            : fabricNote // ignore: cast_nullable_to_non_nullable
                  as String?,
        targetPriceMinor: null == targetPriceMinor
            ? _value.targetPriceMinor
            : targetPriceMinor // ignore: cast_nullable_to_non_nullable
                  as int,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        priority: null == priority
            ? _value.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: freezed == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        expectedOutfitCount: null == expectedOutfitCount
            ? _value.expectedOutfitCount
            : expectedOutfitCount // ignore: cast_nullable_to_non_nullable
                  as int,
        availability: null == availability
            ? _value.availability
            : availability // ignore: cast_nullable_to_non_nullable
                  as String,
        purchaseDeadline: freezed == purchaseDeadline
            ? _value.purchaseDeadline
            : purchaseDeadline // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        fulfilledAt: freezed == fulfilledAt
            ? _value.fulfilledAt
            : fulfilledAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        sourceFulfillmentItemId: freezed == sourceFulfillmentItemId
            ? _value.sourceFulfillmentItemId
            : sourceFulfillmentItemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeWishlistItemImpl implements _WardrobeWishlistItem {
  const _$WardrobeWishlistItemImpl({
    required this.id,
    required this.groupId,
    required this.product,
    this.url,
    this.desiredSize,
    this.desiredColour,
    this.fabricNote,
    this.targetPriceMinor = 0,
    this.currency = 'EUR',
    this.priority = WardrobeWishlistPriority.medium,
    this.reason,
    this.expectedOutfitCount = 0,
    this.availability = WardrobeWishlistAvailability.inStock,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.purchaseDeadline,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.fulfilledAt,
    this.sourceFulfillmentItemId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.updatedAt,
  });

  factory _$WardrobeWishlistItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeWishlistItemImplFromJson(json);

  @override
  final String id;
  @override
  final String groupId;
  @override
  final String product;
  @override
  final String? url;
  @override
  final String? desiredSize;
  @override
  final String? desiredColour;
  @override
  final String? fabricNote;
  @override
  @JsonKey()
  final int targetPriceMinor;
  @override
  @JsonKey()
  final String currency;
  @override
  @JsonKey()
  final String priority;
  @override
  final String? reason;
  @override
  @JsonKey()
  final int expectedOutfitCount;
  @override
  @JsonKey()
  final String availability;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? purchaseDeadline;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? fulfilledAt;
  @override
  final String? sourceFulfillmentItemId;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime updatedAt;

  @override
  String toString() {
    return 'WardrobeWishlistItem(id: $id, groupId: $groupId, product: $product, url: $url, desiredSize: $desiredSize, desiredColour: $desiredColour, fabricNote: $fabricNote, targetPriceMinor: $targetPriceMinor, currency: $currency, priority: $priority, reason: $reason, expectedOutfitCount: $expectedOutfitCount, availability: $availability, purchaseDeadline: $purchaseDeadline, fulfilledAt: $fulfilledAt, sourceFulfillmentItemId: $sourceFulfillmentItemId, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeWishlistItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.product, product) || other.product == product) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.desiredSize, desiredSize) ||
                other.desiredSize == desiredSize) &&
            (identical(other.desiredColour, desiredColour) ||
                other.desiredColour == desiredColour) &&
            (identical(other.fabricNote, fabricNote) ||
                other.fabricNote == fabricNote) &&
            (identical(other.targetPriceMinor, targetPriceMinor) ||
                other.targetPriceMinor == targetPriceMinor) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.expectedOutfitCount, expectedOutfitCount) ||
                other.expectedOutfitCount == expectedOutfitCount) &&
            (identical(other.availability, availability) ||
                other.availability == availability) &&
            (identical(other.purchaseDeadline, purchaseDeadline) ||
                other.purchaseDeadline == purchaseDeadline) &&
            (identical(other.fulfilledAt, fulfilledAt) ||
                other.fulfilledAt == fulfilledAt) &&
            (identical(
                  other.sourceFulfillmentItemId,
                  sourceFulfillmentItemId,
                ) ||
                other.sourceFulfillmentItemId == sourceFulfillmentItemId) &&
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
    product,
    url,
    desiredSize,
    desiredColour,
    fabricNote,
    targetPriceMinor,
    currency,
    priority,
    reason,
    expectedOutfitCount,
    availability,
    purchaseDeadline,
    fulfilledAt,
    sourceFulfillmentItemId,
    createdAt,
    updatedAt,
  );

  /// Create a copy of WardrobeWishlistItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeWishlistItemImplCopyWith<_$WardrobeWishlistItemImpl>
  get copyWith =>
      __$$WardrobeWishlistItemImplCopyWithImpl<_$WardrobeWishlistItemImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeWishlistItemImplToJson(this);
  }
}

abstract class _WardrobeWishlistItem implements WardrobeWishlistItem {
  const factory _WardrobeWishlistItem({
    required final String id,
    required final String groupId,
    required final String product,
    final String? url,
    final String? desiredSize,
    final String? desiredColour,
    final String? fabricNote,
    final int targetPriceMinor,
    final String currency,
    final String priority,
    final String? reason,
    final int expectedOutfitCount,
    final String availability,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? purchaseDeadline,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? fulfilledAt,
    final String? sourceFulfillmentItemId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime updatedAt,
  }) = _$WardrobeWishlistItemImpl;

  factory _WardrobeWishlistItem.fromJson(Map<String, dynamic> json) =
      _$WardrobeWishlistItemImpl.fromJson;

  @override
  String get id;
  @override
  String get groupId;
  @override
  String get product;
  @override
  String? get url;
  @override
  String? get desiredSize;
  @override
  String? get desiredColour;
  @override
  String? get fabricNote;
  @override
  int get targetPriceMinor;
  @override
  String get currency;
  @override
  String get priority;
  @override
  String? get reason;
  @override
  int get expectedOutfitCount;
  @override
  String get availability;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get purchaseDeadline;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get fulfilledAt;
  @override
  String? get sourceFulfillmentItemId;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt;

  /// Create a copy of WardrobeWishlistItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeWishlistItemImplCopyWith<_$WardrobeWishlistItemImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeWishlistWriteRequest _$WardrobeWishlistWriteRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeWishlistWriteRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeWishlistWriteRequest {
  String get product => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  String? get desiredSize => throw _privateConstructorUsedError;
  String? get desiredColour => throw _privateConstructorUsedError;
  String? get fabricNote => throw _privateConstructorUsedError;
  int get targetPriceMinor => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get priority => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;
  int get expectedOutfitCount => throw _privateConstructorUsedError;
  String get availability => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get purchaseDeadline => throw _privateConstructorUsedError;

  /// Serializes this WardrobeWishlistWriteRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeWishlistWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeWishlistWriteRequestCopyWith<WardrobeWishlistWriteRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeWishlistWriteRequestCopyWith<$Res> {
  factory $WardrobeWishlistWriteRequestCopyWith(
    WardrobeWishlistWriteRequest value,
    $Res Function(WardrobeWishlistWriteRequest) then,
  ) =
      _$WardrobeWishlistWriteRequestCopyWithImpl<
        $Res,
        WardrobeWishlistWriteRequest
      >;
  @useResult
  $Res call({
    String product,
    String? url,
    String? desiredSize,
    String? desiredColour,
    String? fabricNote,
    int targetPriceMinor,
    String currency,
    String priority,
    String? reason,
    int expectedOutfitCount,
    String availability,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? purchaseDeadline,
  });
}

/// @nodoc
class _$WardrobeWishlistWriteRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeWishlistWriteRequest
>
    implements $WardrobeWishlistWriteRequestCopyWith<$Res> {
  _$WardrobeWishlistWriteRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeWishlistWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product = null,
    Object? url = freezed,
    Object? desiredSize = freezed,
    Object? desiredColour = freezed,
    Object? fabricNote = freezed,
    Object? targetPriceMinor = null,
    Object? currency = null,
    Object? priority = null,
    Object? reason = freezed,
    Object? expectedOutfitCount = null,
    Object? availability = null,
    Object? purchaseDeadline = freezed,
  }) {
    return _then(
      _value.copyWith(
            product: null == product
                ? _value.product
                : product // ignore: cast_nullable_to_non_nullable
                      as String,
            url: freezed == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String?,
            desiredSize: freezed == desiredSize
                ? _value.desiredSize
                : desiredSize // ignore: cast_nullable_to_non_nullable
                      as String?,
            desiredColour: freezed == desiredColour
                ? _value.desiredColour
                : desiredColour // ignore: cast_nullable_to_non_nullable
                      as String?,
            fabricNote: freezed == fabricNote
                ? _value.fabricNote
                : fabricNote // ignore: cast_nullable_to_non_nullable
                      as String?,
            targetPriceMinor: null == targetPriceMinor
                ? _value.targetPriceMinor
                : targetPriceMinor // ignore: cast_nullable_to_non_nullable
                      as int,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            priority: null == priority
                ? _value.priority
                : priority // ignore: cast_nullable_to_non_nullable
                      as String,
            reason: freezed == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String?,
            expectedOutfitCount: null == expectedOutfitCount
                ? _value.expectedOutfitCount
                : expectedOutfitCount // ignore: cast_nullable_to_non_nullable
                      as int,
            availability: null == availability
                ? _value.availability
                : availability // ignore: cast_nullable_to_non_nullable
                      as String,
            purchaseDeadline: freezed == purchaseDeadline
                ? _value.purchaseDeadline
                : purchaseDeadline // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeWishlistWriteRequestImplCopyWith<$Res>
    implements $WardrobeWishlistWriteRequestCopyWith<$Res> {
  factory _$$WardrobeWishlistWriteRequestImplCopyWith(
    _$WardrobeWishlistWriteRequestImpl value,
    $Res Function(_$WardrobeWishlistWriteRequestImpl) then,
  ) = __$$WardrobeWishlistWriteRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String product,
    String? url,
    String? desiredSize,
    String? desiredColour,
    String? fabricNote,
    int targetPriceMinor,
    String currency,
    String priority,
    String? reason,
    int expectedOutfitCount,
    String availability,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? purchaseDeadline,
  });
}

/// @nodoc
class __$$WardrobeWishlistWriteRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeWishlistWriteRequestCopyWithImpl<
          $Res,
          _$WardrobeWishlistWriteRequestImpl
        >
    implements _$$WardrobeWishlistWriteRequestImplCopyWith<$Res> {
  __$$WardrobeWishlistWriteRequestImplCopyWithImpl(
    _$WardrobeWishlistWriteRequestImpl _value,
    $Res Function(_$WardrobeWishlistWriteRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeWishlistWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product = null,
    Object? url = freezed,
    Object? desiredSize = freezed,
    Object? desiredColour = freezed,
    Object? fabricNote = freezed,
    Object? targetPriceMinor = null,
    Object? currency = null,
    Object? priority = null,
    Object? reason = freezed,
    Object? expectedOutfitCount = null,
    Object? availability = null,
    Object? purchaseDeadline = freezed,
  }) {
    return _then(
      _$WardrobeWishlistWriteRequestImpl(
        product: null == product
            ? _value.product
            : product // ignore: cast_nullable_to_non_nullable
                  as String,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        desiredSize: freezed == desiredSize
            ? _value.desiredSize
            : desiredSize // ignore: cast_nullable_to_non_nullable
                  as String?,
        desiredColour: freezed == desiredColour
            ? _value.desiredColour
            : desiredColour // ignore: cast_nullable_to_non_nullable
                  as String?,
        fabricNote: freezed == fabricNote
            ? _value.fabricNote
            : fabricNote // ignore: cast_nullable_to_non_nullable
                  as String?,
        targetPriceMinor: null == targetPriceMinor
            ? _value.targetPriceMinor
            : targetPriceMinor // ignore: cast_nullable_to_non_nullable
                  as int,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        priority: null == priority
            ? _value.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: freezed == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        expectedOutfitCount: null == expectedOutfitCount
            ? _value.expectedOutfitCount
            : expectedOutfitCount // ignore: cast_nullable_to_non_nullable
                  as int,
        availability: null == availability
            ? _value.availability
            : availability // ignore: cast_nullable_to_non_nullable
                  as String,
        purchaseDeadline: freezed == purchaseDeadline
            ? _value.purchaseDeadline
            : purchaseDeadline // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeWishlistWriteRequestImpl
    implements _WardrobeWishlistWriteRequest {
  const _$WardrobeWishlistWriteRequestImpl({
    required this.product,
    this.url,
    this.desiredSize,
    this.desiredColour,
    this.fabricNote,
    this.targetPriceMinor = 0,
    this.currency = 'EUR',
    this.priority = WardrobeWishlistPriority.medium,
    this.reason,
    this.expectedOutfitCount = 0,
    this.availability = WardrobeWishlistAvailability.inStock,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.purchaseDeadline,
  });

  factory _$WardrobeWishlistWriteRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeWishlistWriteRequestImplFromJson(json);

  @override
  final String product;
  @override
  final String? url;
  @override
  final String? desiredSize;
  @override
  final String? desiredColour;
  @override
  final String? fabricNote;
  @override
  @JsonKey()
  final int targetPriceMinor;
  @override
  @JsonKey()
  final String currency;
  @override
  @JsonKey()
  final String priority;
  @override
  final String? reason;
  @override
  @JsonKey()
  final int expectedOutfitCount;
  @override
  @JsonKey()
  final String availability;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? purchaseDeadline;

  @override
  String toString() {
    return 'WardrobeWishlistWriteRequest(product: $product, url: $url, desiredSize: $desiredSize, desiredColour: $desiredColour, fabricNote: $fabricNote, targetPriceMinor: $targetPriceMinor, currency: $currency, priority: $priority, reason: $reason, expectedOutfitCount: $expectedOutfitCount, availability: $availability, purchaseDeadline: $purchaseDeadline)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeWishlistWriteRequestImpl &&
            (identical(other.product, product) || other.product == product) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.desiredSize, desiredSize) ||
                other.desiredSize == desiredSize) &&
            (identical(other.desiredColour, desiredColour) ||
                other.desiredColour == desiredColour) &&
            (identical(other.fabricNote, fabricNote) ||
                other.fabricNote == fabricNote) &&
            (identical(other.targetPriceMinor, targetPriceMinor) ||
                other.targetPriceMinor == targetPriceMinor) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.expectedOutfitCount, expectedOutfitCount) ||
                other.expectedOutfitCount == expectedOutfitCount) &&
            (identical(other.availability, availability) ||
                other.availability == availability) &&
            (identical(other.purchaseDeadline, purchaseDeadline) ||
                other.purchaseDeadline == purchaseDeadline));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    product,
    url,
    desiredSize,
    desiredColour,
    fabricNote,
    targetPriceMinor,
    currency,
    priority,
    reason,
    expectedOutfitCount,
    availability,
    purchaseDeadline,
  );

  /// Create a copy of WardrobeWishlistWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeWishlistWriteRequestImplCopyWith<
    _$WardrobeWishlistWriteRequestImpl
  >
  get copyWith =>
      __$$WardrobeWishlistWriteRequestImplCopyWithImpl<
        _$WardrobeWishlistWriteRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeWishlistWriteRequestImplToJson(this);
  }
}

abstract class _WardrobeWishlistWriteRequest
    implements WardrobeWishlistWriteRequest {
  const factory _WardrobeWishlistWriteRequest({
    required final String product,
    final String? url,
    final String? desiredSize,
    final String? desiredColour,
    final String? fabricNote,
    final int targetPriceMinor,
    final String currency,
    final String priority,
    final String? reason,
    final int expectedOutfitCount,
    final String availability,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? purchaseDeadline,
  }) = _$WardrobeWishlistWriteRequestImpl;

  factory _WardrobeWishlistWriteRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeWishlistWriteRequestImpl.fromJson;

  @override
  String get product;
  @override
  String? get url;
  @override
  String? get desiredSize;
  @override
  String? get desiredColour;
  @override
  String? get fabricNote;
  @override
  int get targetPriceMinor;
  @override
  String get currency;
  @override
  String get priority;
  @override
  String? get reason;
  @override
  int get expectedOutfitCount;
  @override
  String get availability;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get purchaseDeadline;

  /// Create a copy of WardrobeWishlistWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeWishlistWriteRequestImplCopyWith<
    _$WardrobeWishlistWriteRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeWishlistUpdateRequest _$WardrobeWishlistUpdateRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeWishlistUpdateRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeWishlistUpdateRequest {
  String? get product => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  String? get desiredSize => throw _privateConstructorUsedError;
  String? get desiredColour => throw _privateConstructorUsedError;
  String? get fabricNote => throw _privateConstructorUsedError;
  int? get targetPriceMinor => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;
  String? get priority => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;
  int? get expectedOutfitCount => throw _privateConstructorUsedError;
  String? get availability => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get purchaseDeadline => throw _privateConstructorUsedError;

  /// Serializes this WardrobeWishlistUpdateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeWishlistUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeWishlistUpdateRequestCopyWith<WardrobeWishlistUpdateRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeWishlistUpdateRequestCopyWith<$Res> {
  factory $WardrobeWishlistUpdateRequestCopyWith(
    WardrobeWishlistUpdateRequest value,
    $Res Function(WardrobeWishlistUpdateRequest) then,
  ) =
      _$WardrobeWishlistUpdateRequestCopyWithImpl<
        $Res,
        WardrobeWishlistUpdateRequest
      >;
  @useResult
  $Res call({
    String? product,
    String? url,
    String? desiredSize,
    String? desiredColour,
    String? fabricNote,
    int? targetPriceMinor,
    String? currency,
    String? priority,
    String? reason,
    int? expectedOutfitCount,
    String? availability,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? purchaseDeadline,
  });
}

/// @nodoc
class _$WardrobeWishlistUpdateRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeWishlistUpdateRequest
>
    implements $WardrobeWishlistUpdateRequestCopyWith<$Res> {
  _$WardrobeWishlistUpdateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeWishlistUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product = freezed,
    Object? url = freezed,
    Object? desiredSize = freezed,
    Object? desiredColour = freezed,
    Object? fabricNote = freezed,
    Object? targetPriceMinor = freezed,
    Object? currency = freezed,
    Object? priority = freezed,
    Object? reason = freezed,
    Object? expectedOutfitCount = freezed,
    Object? availability = freezed,
    Object? purchaseDeadline = freezed,
  }) {
    return _then(
      _value.copyWith(
            product: freezed == product
                ? _value.product
                : product // ignore: cast_nullable_to_non_nullable
                      as String?,
            url: freezed == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String?,
            desiredSize: freezed == desiredSize
                ? _value.desiredSize
                : desiredSize // ignore: cast_nullable_to_non_nullable
                      as String?,
            desiredColour: freezed == desiredColour
                ? _value.desiredColour
                : desiredColour // ignore: cast_nullable_to_non_nullable
                      as String?,
            fabricNote: freezed == fabricNote
                ? _value.fabricNote
                : fabricNote // ignore: cast_nullable_to_non_nullable
                      as String?,
            targetPriceMinor: freezed == targetPriceMinor
                ? _value.targetPriceMinor
                : targetPriceMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
            priority: freezed == priority
                ? _value.priority
                : priority // ignore: cast_nullable_to_non_nullable
                      as String?,
            reason: freezed == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String?,
            expectedOutfitCount: freezed == expectedOutfitCount
                ? _value.expectedOutfitCount
                : expectedOutfitCount // ignore: cast_nullable_to_non_nullable
                      as int?,
            availability: freezed == availability
                ? _value.availability
                : availability // ignore: cast_nullable_to_non_nullable
                      as String?,
            purchaseDeadline: freezed == purchaseDeadline
                ? _value.purchaseDeadline
                : purchaseDeadline // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeWishlistUpdateRequestImplCopyWith<$Res>
    implements $WardrobeWishlistUpdateRequestCopyWith<$Res> {
  factory _$$WardrobeWishlistUpdateRequestImplCopyWith(
    _$WardrobeWishlistUpdateRequestImpl value,
    $Res Function(_$WardrobeWishlistUpdateRequestImpl) then,
  ) = __$$WardrobeWishlistUpdateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? product,
    String? url,
    String? desiredSize,
    String? desiredColour,
    String? fabricNote,
    int? targetPriceMinor,
    String? currency,
    String? priority,
    String? reason,
    int? expectedOutfitCount,
    String? availability,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? purchaseDeadline,
  });
}

/// @nodoc
class __$$WardrobeWishlistUpdateRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeWishlistUpdateRequestCopyWithImpl<
          $Res,
          _$WardrobeWishlistUpdateRequestImpl
        >
    implements _$$WardrobeWishlistUpdateRequestImplCopyWith<$Res> {
  __$$WardrobeWishlistUpdateRequestImplCopyWithImpl(
    _$WardrobeWishlistUpdateRequestImpl _value,
    $Res Function(_$WardrobeWishlistUpdateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeWishlistUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product = freezed,
    Object? url = freezed,
    Object? desiredSize = freezed,
    Object? desiredColour = freezed,
    Object? fabricNote = freezed,
    Object? targetPriceMinor = freezed,
    Object? currency = freezed,
    Object? priority = freezed,
    Object? reason = freezed,
    Object? expectedOutfitCount = freezed,
    Object? availability = freezed,
    Object? purchaseDeadline = freezed,
  }) {
    return _then(
      _$WardrobeWishlistUpdateRequestImpl(
        product: freezed == product
            ? _value.product
            : product // ignore: cast_nullable_to_non_nullable
                  as String?,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        desiredSize: freezed == desiredSize
            ? _value.desiredSize
            : desiredSize // ignore: cast_nullable_to_non_nullable
                  as String?,
        desiredColour: freezed == desiredColour
            ? _value.desiredColour
            : desiredColour // ignore: cast_nullable_to_non_nullable
                  as String?,
        fabricNote: freezed == fabricNote
            ? _value.fabricNote
            : fabricNote // ignore: cast_nullable_to_non_nullable
                  as String?,
        targetPriceMinor: freezed == targetPriceMinor
            ? _value.targetPriceMinor
            : targetPriceMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
        priority: freezed == priority
            ? _value.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as String?,
        reason: freezed == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        expectedOutfitCount: freezed == expectedOutfitCount
            ? _value.expectedOutfitCount
            : expectedOutfitCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        availability: freezed == availability
            ? _value.availability
            : availability // ignore: cast_nullable_to_non_nullable
                  as String?,
        purchaseDeadline: freezed == purchaseDeadline
            ? _value.purchaseDeadline
            : purchaseDeadline // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeWishlistUpdateRequestImpl
    implements _WardrobeWishlistUpdateRequest {
  const _$WardrobeWishlistUpdateRequestImpl({
    this.product,
    this.url,
    this.desiredSize,
    this.desiredColour,
    this.fabricNote,
    this.targetPriceMinor,
    this.currency,
    this.priority,
    this.reason,
    this.expectedOutfitCount,
    this.availability,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.purchaseDeadline,
  });

  factory _$WardrobeWishlistUpdateRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeWishlistUpdateRequestImplFromJson(json);

  @override
  final String? product;
  @override
  final String? url;
  @override
  final String? desiredSize;
  @override
  final String? desiredColour;
  @override
  final String? fabricNote;
  @override
  final int? targetPriceMinor;
  @override
  final String? currency;
  @override
  final String? priority;
  @override
  final String? reason;
  @override
  final int? expectedOutfitCount;
  @override
  final String? availability;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? purchaseDeadline;

  @override
  String toString() {
    return 'WardrobeWishlistUpdateRequest(product: $product, url: $url, desiredSize: $desiredSize, desiredColour: $desiredColour, fabricNote: $fabricNote, targetPriceMinor: $targetPriceMinor, currency: $currency, priority: $priority, reason: $reason, expectedOutfitCount: $expectedOutfitCount, availability: $availability, purchaseDeadline: $purchaseDeadline)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeWishlistUpdateRequestImpl &&
            (identical(other.product, product) || other.product == product) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.desiredSize, desiredSize) ||
                other.desiredSize == desiredSize) &&
            (identical(other.desiredColour, desiredColour) ||
                other.desiredColour == desiredColour) &&
            (identical(other.fabricNote, fabricNote) ||
                other.fabricNote == fabricNote) &&
            (identical(other.targetPriceMinor, targetPriceMinor) ||
                other.targetPriceMinor == targetPriceMinor) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.expectedOutfitCount, expectedOutfitCount) ||
                other.expectedOutfitCount == expectedOutfitCount) &&
            (identical(other.availability, availability) ||
                other.availability == availability) &&
            (identical(other.purchaseDeadline, purchaseDeadline) ||
                other.purchaseDeadline == purchaseDeadline));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    product,
    url,
    desiredSize,
    desiredColour,
    fabricNote,
    targetPriceMinor,
    currency,
    priority,
    reason,
    expectedOutfitCount,
    availability,
    purchaseDeadline,
  );

  /// Create a copy of WardrobeWishlistUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeWishlistUpdateRequestImplCopyWith<
    _$WardrobeWishlistUpdateRequestImpl
  >
  get copyWith =>
      __$$WardrobeWishlistUpdateRequestImplCopyWithImpl<
        _$WardrobeWishlistUpdateRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeWishlistUpdateRequestImplToJson(this);
  }
}

abstract class _WardrobeWishlistUpdateRequest
    implements WardrobeWishlistUpdateRequest {
  const factory _WardrobeWishlistUpdateRequest({
    final String? product,
    final String? url,
    final String? desiredSize,
    final String? desiredColour,
    final String? fabricNote,
    final int? targetPriceMinor,
    final String? currency,
    final String? priority,
    final String? reason,
    final int? expectedOutfitCount,
    final String? availability,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? purchaseDeadline,
  }) = _$WardrobeWishlistUpdateRequestImpl;

  factory _WardrobeWishlistUpdateRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeWishlistUpdateRequestImpl.fromJson;

  @override
  String? get product;
  @override
  String? get url;
  @override
  String? get desiredSize;
  @override
  String? get desiredColour;
  @override
  String? get fabricNote;
  @override
  int? get targetPriceMinor;
  @override
  String? get currency;
  @override
  String? get priority;
  @override
  String? get reason;
  @override
  int? get expectedOutfitCount;
  @override
  String? get availability;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get purchaseDeadline;

  /// Create a copy of WardrobeWishlistUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeWishlistUpdateRequestImplCopyWith<
    _$WardrobeWishlistUpdateRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobePriceEvent _$WardrobePriceEventFromJson(Map<String, dynamic> json) {
  return _WardrobePriceEvent.fromJson(json);
}

/// @nodoc
mixin _$WardrobePriceEvent {
  String get id => throw _privateConstructorUsedError;
  String get wishlistItemId => throw _privateConstructorUsedError;
  int get priceMinor => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get observedAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobePriceEvent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePriceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePriceEventCopyWith<WardrobePriceEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePriceEventCopyWith<$Res> {
  factory $WardrobePriceEventCopyWith(
    WardrobePriceEvent value,
    $Res Function(WardrobePriceEvent) then,
  ) = _$WardrobePriceEventCopyWithImpl<$Res, WardrobePriceEvent>;
  @useResult
  $Res call({
    String id,
    String wishlistItemId,
    int priceMinor,
    String currency,
    String source,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime observedAt,
  });
}

/// @nodoc
class _$WardrobePriceEventCopyWithImpl<$Res, $Val extends WardrobePriceEvent>
    implements $WardrobePriceEventCopyWith<$Res> {
  _$WardrobePriceEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePriceEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? wishlistItemId = null,
    Object? priceMinor = null,
    Object? currency = null,
    Object? source = null,
    Object? observedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            wishlistItemId: null == wishlistItemId
                ? _value.wishlistItemId
                : wishlistItemId // ignore: cast_nullable_to_non_nullable
                      as String,
            priceMinor: null == priceMinor
                ? _value.priceMinor
                : priceMinor // ignore: cast_nullable_to_non_nullable
                      as int,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
            observedAt: null == observedAt
                ? _value.observedAt
                : observedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobePriceEventImplCopyWith<$Res>
    implements $WardrobePriceEventCopyWith<$Res> {
  factory _$$WardrobePriceEventImplCopyWith(
    _$WardrobePriceEventImpl value,
    $Res Function(_$WardrobePriceEventImpl) then,
  ) = __$$WardrobePriceEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String wishlistItemId,
    int priceMinor,
    String currency,
    String source,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime observedAt,
  });
}

/// @nodoc
class __$$WardrobePriceEventImplCopyWithImpl<$Res>
    extends _$WardrobePriceEventCopyWithImpl<$Res, _$WardrobePriceEventImpl>
    implements _$$WardrobePriceEventImplCopyWith<$Res> {
  __$$WardrobePriceEventImplCopyWithImpl(
    _$WardrobePriceEventImpl _value,
    $Res Function(_$WardrobePriceEventImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePriceEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? wishlistItemId = null,
    Object? priceMinor = null,
    Object? currency = null,
    Object? source = null,
    Object? observedAt = null,
  }) {
    return _then(
      _$WardrobePriceEventImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        wishlistItemId: null == wishlistItemId
            ? _value.wishlistItemId
            : wishlistItemId // ignore: cast_nullable_to_non_nullable
                  as String,
        priceMinor: null == priceMinor
            ? _value.priceMinor
            : priceMinor // ignore: cast_nullable_to_non_nullable
                  as int,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
        observedAt: null == observedAt
            ? _value.observedAt
            : observedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobePriceEventImpl implements _WardrobePriceEvent {
  const _$WardrobePriceEventImpl({
    required this.id,
    required this.wishlistItemId,
    required this.priceMinor,
    required this.currency,
    required this.source,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.observedAt,
  });

  factory _$WardrobePriceEventImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobePriceEventImplFromJson(json);

  @override
  final String id;
  @override
  final String wishlistItemId;
  @override
  final int priceMinor;
  @override
  final String currency;
  @override
  final String source;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime observedAt;

  @override
  String toString() {
    return 'WardrobePriceEvent(id: $id, wishlistItemId: $wishlistItemId, priceMinor: $priceMinor, currency: $currency, source: $source, observedAt: $observedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePriceEventImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.wishlistItemId, wishlistItemId) ||
                other.wishlistItemId == wishlistItemId) &&
            (identical(other.priceMinor, priceMinor) ||
                other.priceMinor == priceMinor) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.observedAt, observedAt) ||
                other.observedAt == observedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    wishlistItemId,
    priceMinor,
    currency,
    source,
    observedAt,
  );

  /// Create a copy of WardrobePriceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePriceEventImplCopyWith<_$WardrobePriceEventImpl> get copyWith =>
      __$$WardrobePriceEventImplCopyWithImpl<_$WardrobePriceEventImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePriceEventImplToJson(this);
  }
}

abstract class _WardrobePriceEvent implements WardrobePriceEvent {
  const factory _WardrobePriceEvent({
    required final String id,
    required final String wishlistItemId,
    required final int priceMinor,
    required final String currency,
    required final String source,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime observedAt,
  }) = _$WardrobePriceEventImpl;

  factory _WardrobePriceEvent.fromJson(Map<String, dynamic> json) =
      _$WardrobePriceEventImpl.fromJson;

  @override
  String get id;
  @override
  String get wishlistItemId;
  @override
  int get priceMinor;
  @override
  String get currency;
  @override
  String get source;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get observedAt;

  /// Create a copy of WardrobePriceEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePriceEventImplCopyWith<_$WardrobePriceEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeAddPriceEventRequest _$WardrobeAddPriceEventRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeAddPriceEventRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeAddPriceEventRequest {
  int get priceMinor => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get observedAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeAddPriceEventRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeAddPriceEventRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeAddPriceEventRequestCopyWith<WardrobeAddPriceEventRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeAddPriceEventRequestCopyWith<$Res> {
  factory $WardrobeAddPriceEventRequestCopyWith(
    WardrobeAddPriceEventRequest value,
    $Res Function(WardrobeAddPriceEventRequest) then,
  ) =
      _$WardrobeAddPriceEventRequestCopyWithImpl<
        $Res,
        WardrobeAddPriceEventRequest
      >;
  @useResult
  $Res call({
    int priceMinor,
    String currency,
    String source,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? observedAt,
  });
}

/// @nodoc
class _$WardrobeAddPriceEventRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeAddPriceEventRequest
>
    implements $WardrobeAddPriceEventRequestCopyWith<$Res> {
  _$WardrobeAddPriceEventRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeAddPriceEventRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? priceMinor = null,
    Object? currency = null,
    Object? source = null,
    Object? observedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            priceMinor: null == priceMinor
                ? _value.priceMinor
                : priceMinor // ignore: cast_nullable_to_non_nullable
                      as int,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
            observedAt: freezed == observedAt
                ? _value.observedAt
                : observedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeAddPriceEventRequestImplCopyWith<$Res>
    implements $WardrobeAddPriceEventRequestCopyWith<$Res> {
  factory _$$WardrobeAddPriceEventRequestImplCopyWith(
    _$WardrobeAddPriceEventRequestImpl value,
    $Res Function(_$WardrobeAddPriceEventRequestImpl) then,
  ) = __$$WardrobeAddPriceEventRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int priceMinor,
    String currency,
    String source,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? observedAt,
  });
}

/// @nodoc
class __$$WardrobeAddPriceEventRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeAddPriceEventRequestCopyWithImpl<
          $Res,
          _$WardrobeAddPriceEventRequestImpl
        >
    implements _$$WardrobeAddPriceEventRequestImplCopyWith<$Res> {
  __$$WardrobeAddPriceEventRequestImplCopyWithImpl(
    _$WardrobeAddPriceEventRequestImpl _value,
    $Res Function(_$WardrobeAddPriceEventRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeAddPriceEventRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? priceMinor = null,
    Object? currency = null,
    Object? source = null,
    Object? observedAt = freezed,
  }) {
    return _then(
      _$WardrobeAddPriceEventRequestImpl(
        priceMinor: null == priceMinor
            ? _value.priceMinor
            : priceMinor // ignore: cast_nullable_to_non_nullable
                  as int,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
        observedAt: freezed == observedAt
            ? _value.observedAt
            : observedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeAddPriceEventRequestImpl
    implements _WardrobeAddPriceEventRequest {
  const _$WardrobeAddPriceEventRequestImpl({
    required this.priceMinor,
    required this.currency,
    required this.source,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.observedAt,
  });

  factory _$WardrobeAddPriceEventRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeAddPriceEventRequestImplFromJson(json);

  @override
  final int priceMinor;
  @override
  final String currency;
  @override
  final String source;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? observedAt;

  @override
  String toString() {
    return 'WardrobeAddPriceEventRequest(priceMinor: $priceMinor, currency: $currency, source: $source, observedAt: $observedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeAddPriceEventRequestImpl &&
            (identical(other.priceMinor, priceMinor) ||
                other.priceMinor == priceMinor) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.observedAt, observedAt) ||
                other.observedAt == observedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, priceMinor, currency, source, observedAt);

  /// Create a copy of WardrobeAddPriceEventRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeAddPriceEventRequestImplCopyWith<
    _$WardrobeAddPriceEventRequestImpl
  >
  get copyWith =>
      __$$WardrobeAddPriceEventRequestImplCopyWithImpl<
        _$WardrobeAddPriceEventRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeAddPriceEventRequestImplToJson(this);
  }
}

abstract class _WardrobeAddPriceEventRequest
    implements WardrobeAddPriceEventRequest {
  const factory _WardrobeAddPriceEventRequest({
    required final int priceMinor,
    required final String currency,
    required final String source,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? observedAt,
  }) = _$WardrobeAddPriceEventRequestImpl;

  factory _WardrobeAddPriceEventRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeAddPriceEventRequestImpl.fromJson;

  @override
  int get priceMinor;
  @override
  String get currency;
  @override
  String get source;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get observedAt;

  /// Create a copy of WardrobeAddPriceEventRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeAddPriceEventRequestImplCopyWith<
    _$WardrobeAddPriceEventRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeWishlistDetailResponse _$WardrobeWishlistDetailResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeWishlistDetailResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeWishlistDetailResponse {
  WardrobeWishlistItem get item => throw _privateConstructorUsedError;
  List<WardrobePriceEvent> get priceLog => throw _privateConstructorUsedError;
  List<WardrobeRuleFinding> get advice => throw _privateConstructorUsedError;

  /// Serializes this WardrobeWishlistDetailResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeWishlistDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeWishlistDetailResponseCopyWith<WardrobeWishlistDetailResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeWishlistDetailResponseCopyWith<$Res> {
  factory $WardrobeWishlistDetailResponseCopyWith(
    WardrobeWishlistDetailResponse value,
    $Res Function(WardrobeWishlistDetailResponse) then,
  ) =
      _$WardrobeWishlistDetailResponseCopyWithImpl<
        $Res,
        WardrobeWishlistDetailResponse
      >;
  @useResult
  $Res call({
    WardrobeWishlistItem item,
    List<WardrobePriceEvent> priceLog,
    List<WardrobeRuleFinding> advice,
  });

  $WardrobeWishlistItemCopyWith<$Res> get item;
}

/// @nodoc
class _$WardrobeWishlistDetailResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeWishlistDetailResponse
>
    implements $WardrobeWishlistDetailResponseCopyWith<$Res> {
  _$WardrobeWishlistDetailResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeWishlistDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? item = null,
    Object? priceLog = null,
    Object? advice = null,
  }) {
    return _then(
      _value.copyWith(
            item: null == item
                ? _value.item
                : item // ignore: cast_nullable_to_non_nullable
                      as WardrobeWishlistItem,
            priceLog: null == priceLog
                ? _value.priceLog
                : priceLog // ignore: cast_nullable_to_non_nullable
                      as List<WardrobePriceEvent>,
            advice: null == advice
                ? _value.advice
                : advice // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeRuleFinding>,
          )
          as $Val,
    );
  }

  /// Create a copy of WardrobeWishlistDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeWishlistItemCopyWith<$Res> get item {
    return $WardrobeWishlistItemCopyWith<$Res>(_value.item, (value) {
      return _then(_value.copyWith(item: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WardrobeWishlistDetailResponseImplCopyWith<$Res>
    implements $WardrobeWishlistDetailResponseCopyWith<$Res> {
  factory _$$WardrobeWishlistDetailResponseImplCopyWith(
    _$WardrobeWishlistDetailResponseImpl value,
    $Res Function(_$WardrobeWishlistDetailResponseImpl) then,
  ) = __$$WardrobeWishlistDetailResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    WardrobeWishlistItem item,
    List<WardrobePriceEvent> priceLog,
    List<WardrobeRuleFinding> advice,
  });

  @override
  $WardrobeWishlistItemCopyWith<$Res> get item;
}

/// @nodoc
class __$$WardrobeWishlistDetailResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeWishlistDetailResponseCopyWithImpl<
          $Res,
          _$WardrobeWishlistDetailResponseImpl
        >
    implements _$$WardrobeWishlistDetailResponseImplCopyWith<$Res> {
  __$$WardrobeWishlistDetailResponseImplCopyWithImpl(
    _$WardrobeWishlistDetailResponseImpl _value,
    $Res Function(_$WardrobeWishlistDetailResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeWishlistDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? item = null,
    Object? priceLog = null,
    Object? advice = null,
  }) {
    return _then(
      _$WardrobeWishlistDetailResponseImpl(
        item: null == item
            ? _value.item
            : item // ignore: cast_nullable_to_non_nullable
                  as WardrobeWishlistItem,
        priceLog: null == priceLog
            ? _value._priceLog
            : priceLog // ignore: cast_nullable_to_non_nullable
                  as List<WardrobePriceEvent>,
        advice: null == advice
            ? _value._advice
            : advice // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeRuleFinding>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeWishlistDetailResponseImpl
    implements _WardrobeWishlistDetailResponse {
  const _$WardrobeWishlistDetailResponseImpl({
    required this.item,
    final List<WardrobePriceEvent> priceLog = const <WardrobePriceEvent>[],
    final List<WardrobeRuleFinding> advice = const <WardrobeRuleFinding>[],
  }) : _priceLog = priceLog,
       _advice = advice;

  factory _$WardrobeWishlistDetailResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeWishlistDetailResponseImplFromJson(json);

  @override
  final WardrobeWishlistItem item;
  final List<WardrobePriceEvent> _priceLog;
  @override
  @JsonKey()
  List<WardrobePriceEvent> get priceLog {
    if (_priceLog is EqualUnmodifiableListView) return _priceLog;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_priceLog);
  }

  final List<WardrobeRuleFinding> _advice;
  @override
  @JsonKey()
  List<WardrobeRuleFinding> get advice {
    if (_advice is EqualUnmodifiableListView) return _advice;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_advice);
  }

  @override
  String toString() {
    return 'WardrobeWishlistDetailResponse(item: $item, priceLog: $priceLog, advice: $advice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeWishlistDetailResponseImpl &&
            (identical(other.item, item) || other.item == item) &&
            const DeepCollectionEquality().equals(other._priceLog, _priceLog) &&
            const DeepCollectionEquality().equals(other._advice, _advice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    item,
    const DeepCollectionEquality().hash(_priceLog),
    const DeepCollectionEquality().hash(_advice),
  );

  /// Create a copy of WardrobeWishlistDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeWishlistDetailResponseImplCopyWith<
    _$WardrobeWishlistDetailResponseImpl
  >
  get copyWith =>
      __$$WardrobeWishlistDetailResponseImplCopyWithImpl<
        _$WardrobeWishlistDetailResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeWishlistDetailResponseImplToJson(this);
  }
}

abstract class _WardrobeWishlistDetailResponse
    implements WardrobeWishlistDetailResponse {
  const factory _WardrobeWishlistDetailResponse({
    required final WardrobeWishlistItem item,
    final List<WardrobePriceEvent> priceLog,
    final List<WardrobeRuleFinding> advice,
  }) = _$WardrobeWishlistDetailResponseImpl;

  factory _WardrobeWishlistDetailResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeWishlistDetailResponseImpl.fromJson;

  @override
  WardrobeWishlistItem get item;
  @override
  List<WardrobePriceEvent> get priceLog;
  @override
  List<WardrobeRuleFinding> get advice;

  /// Create a copy of WardrobeWishlistDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeWishlistDetailResponseImplCopyWith<
    _$WardrobeWishlistDetailResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeWishlistListResponse _$WardrobeWishlistListResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeWishlistListResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeWishlistListResponse {
  List<WardrobeWishlistItem> get items => throw _privateConstructorUsedError;

  /// Serializes this WardrobeWishlistListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeWishlistListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeWishlistListResponseCopyWith<WardrobeWishlistListResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeWishlistListResponseCopyWith<$Res> {
  factory $WardrobeWishlistListResponseCopyWith(
    WardrobeWishlistListResponse value,
    $Res Function(WardrobeWishlistListResponse) then,
  ) =
      _$WardrobeWishlistListResponseCopyWithImpl<
        $Res,
        WardrobeWishlistListResponse
      >;
  @useResult
  $Res call({List<WardrobeWishlistItem> items});
}

/// @nodoc
class _$WardrobeWishlistListResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeWishlistListResponse
>
    implements $WardrobeWishlistListResponseCopyWith<$Res> {
  _$WardrobeWishlistListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeWishlistListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null}) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeWishlistItem>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeWishlistListResponseImplCopyWith<$Res>
    implements $WardrobeWishlistListResponseCopyWith<$Res> {
  factory _$$WardrobeWishlistListResponseImplCopyWith(
    _$WardrobeWishlistListResponseImpl value,
    $Res Function(_$WardrobeWishlistListResponseImpl) then,
  ) = __$$WardrobeWishlistListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WardrobeWishlistItem> items});
}

/// @nodoc
class __$$WardrobeWishlistListResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeWishlistListResponseCopyWithImpl<
          $Res,
          _$WardrobeWishlistListResponseImpl
        >
    implements _$$WardrobeWishlistListResponseImplCopyWith<$Res> {
  __$$WardrobeWishlistListResponseImplCopyWithImpl(
    _$WardrobeWishlistListResponseImpl _value,
    $Res Function(_$WardrobeWishlistListResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeWishlistListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null}) {
    return _then(
      _$WardrobeWishlistListResponseImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeWishlistItem>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeWishlistListResponseImpl
    implements _WardrobeWishlistListResponse {
  const _$WardrobeWishlistListResponseImpl({
    final List<WardrobeWishlistItem> items = const <WardrobeWishlistItem>[],
  }) : _items = items;

  factory _$WardrobeWishlistListResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeWishlistListResponseImplFromJson(json);

  final List<WardrobeWishlistItem> _items;
  @override
  @JsonKey()
  List<WardrobeWishlistItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'WardrobeWishlistListResponse(items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeWishlistListResponseImpl &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  /// Create a copy of WardrobeWishlistListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeWishlistListResponseImplCopyWith<
    _$WardrobeWishlistListResponseImpl
  >
  get copyWith =>
      __$$WardrobeWishlistListResponseImplCopyWithImpl<
        _$WardrobeWishlistListResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeWishlistListResponseImplToJson(this);
  }
}

abstract class _WardrobeWishlistListResponse
    implements WardrobeWishlistListResponse {
  const factory _WardrobeWishlistListResponse({
    final List<WardrobeWishlistItem> items,
  }) = _$WardrobeWishlistListResponseImpl;

  factory _WardrobeWishlistListResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeWishlistListResponseImpl.fromJson;

  @override
  List<WardrobeWishlistItem> get items;

  /// Create a copy of WardrobeWishlistListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeWishlistListResponseImplCopyWith<
    _$WardrobeWishlistListResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeWishlistDeleteResponse _$WardrobeWishlistDeleteResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeWishlistDeleteResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeWishlistDeleteResponse {
  bool get deleted => throw _privateConstructorUsedError;
  String get id => throw _privateConstructorUsedError;

  /// Serializes this WardrobeWishlistDeleteResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeWishlistDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeWishlistDeleteResponseCopyWith<WardrobeWishlistDeleteResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeWishlistDeleteResponseCopyWith<$Res> {
  factory $WardrobeWishlistDeleteResponseCopyWith(
    WardrobeWishlistDeleteResponse value,
    $Res Function(WardrobeWishlistDeleteResponse) then,
  ) =
      _$WardrobeWishlistDeleteResponseCopyWithImpl<
        $Res,
        WardrobeWishlistDeleteResponse
      >;
  @useResult
  $Res call({bool deleted, String id});
}

/// @nodoc
class _$WardrobeWishlistDeleteResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeWishlistDeleteResponse
>
    implements $WardrobeWishlistDeleteResponseCopyWith<$Res> {
  _$WardrobeWishlistDeleteResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeWishlistDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deleted = null, Object? id = null}) {
    return _then(
      _value.copyWith(
            deleted: null == deleted
                ? _value.deleted
                : deleted // ignore: cast_nullable_to_non_nullable
                      as bool,
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeWishlistDeleteResponseImplCopyWith<$Res>
    implements $WardrobeWishlistDeleteResponseCopyWith<$Res> {
  factory _$$WardrobeWishlistDeleteResponseImplCopyWith(
    _$WardrobeWishlistDeleteResponseImpl value,
    $Res Function(_$WardrobeWishlistDeleteResponseImpl) then,
  ) = __$$WardrobeWishlistDeleteResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool deleted, String id});
}

/// @nodoc
class __$$WardrobeWishlistDeleteResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeWishlistDeleteResponseCopyWithImpl<
          $Res,
          _$WardrobeWishlistDeleteResponseImpl
        >
    implements _$$WardrobeWishlistDeleteResponseImplCopyWith<$Res> {
  __$$WardrobeWishlistDeleteResponseImplCopyWithImpl(
    _$WardrobeWishlistDeleteResponseImpl _value,
    $Res Function(_$WardrobeWishlistDeleteResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeWishlistDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deleted = null, Object? id = null}) {
    return _then(
      _$WardrobeWishlistDeleteResponseImpl(
        deleted: null == deleted
            ? _value.deleted
            : deleted // ignore: cast_nullable_to_non_nullable
                  as bool,
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeWishlistDeleteResponseImpl
    implements _WardrobeWishlistDeleteResponse {
  const _$WardrobeWishlistDeleteResponseImpl({
    required this.deleted,
    required this.id,
  });

  factory _$WardrobeWishlistDeleteResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeWishlistDeleteResponseImplFromJson(json);

  @override
  final bool deleted;
  @override
  final String id;

  @override
  String toString() {
    return 'WardrobeWishlistDeleteResponse(deleted: $deleted, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeWishlistDeleteResponseImpl &&
            (identical(other.deleted, deleted) || other.deleted == deleted) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deleted, id);

  /// Create a copy of WardrobeWishlistDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeWishlistDeleteResponseImplCopyWith<
    _$WardrobeWishlistDeleteResponseImpl
  >
  get copyWith =>
      __$$WardrobeWishlistDeleteResponseImplCopyWithImpl<
        _$WardrobeWishlistDeleteResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeWishlistDeleteResponseImplToJson(this);
  }
}

abstract class _WardrobeWishlistDeleteResponse
    implements WardrobeWishlistDeleteResponse {
  const factory _WardrobeWishlistDeleteResponse({
    required final bool deleted,
    required final String id,
  }) = _$WardrobeWishlistDeleteResponseImpl;

  factory _WardrobeWishlistDeleteResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeWishlistDeleteResponseImpl.fromJson;

  @override
  bool get deleted;
  @override
  String get id;

  /// Create a copy of WardrobeWishlistDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeWishlistDeleteResponseImplCopyWith<
    _$WardrobeWishlistDeleteResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeWishlistPriceEventsResponse
_$WardrobeWishlistPriceEventsResponseFromJson(Map<String, dynamic> json) {
  return _WardrobeWishlistPriceEventsResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeWishlistPriceEventsResponse {
  List<WardrobePriceEvent> get priceEvents =>
      throw _privateConstructorUsedError;

  /// Serializes this WardrobeWishlistPriceEventsResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeWishlistPriceEventsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeWishlistPriceEventsResponseCopyWith<
    WardrobeWishlistPriceEventsResponse
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeWishlistPriceEventsResponseCopyWith<$Res> {
  factory $WardrobeWishlistPriceEventsResponseCopyWith(
    WardrobeWishlistPriceEventsResponse value,
    $Res Function(WardrobeWishlistPriceEventsResponse) then,
  ) =
      _$WardrobeWishlistPriceEventsResponseCopyWithImpl<
        $Res,
        WardrobeWishlistPriceEventsResponse
      >;
  @useResult
  $Res call({List<WardrobePriceEvent> priceEvents});
}

/// @nodoc
class _$WardrobeWishlistPriceEventsResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeWishlistPriceEventsResponse
>
    implements $WardrobeWishlistPriceEventsResponseCopyWith<$Res> {
  _$WardrobeWishlistPriceEventsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeWishlistPriceEventsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? priceEvents = null}) {
    return _then(
      _value.copyWith(
            priceEvents: null == priceEvents
                ? _value.priceEvents
                : priceEvents // ignore: cast_nullable_to_non_nullable
                      as List<WardrobePriceEvent>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeWishlistPriceEventsResponseImplCopyWith<$Res>
    implements $WardrobeWishlistPriceEventsResponseCopyWith<$Res> {
  factory _$$WardrobeWishlistPriceEventsResponseImplCopyWith(
    _$WardrobeWishlistPriceEventsResponseImpl value,
    $Res Function(_$WardrobeWishlistPriceEventsResponseImpl) then,
  ) = __$$WardrobeWishlistPriceEventsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WardrobePriceEvent> priceEvents});
}

/// @nodoc
class __$$WardrobeWishlistPriceEventsResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeWishlistPriceEventsResponseCopyWithImpl<
          $Res,
          _$WardrobeWishlistPriceEventsResponseImpl
        >
    implements _$$WardrobeWishlistPriceEventsResponseImplCopyWith<$Res> {
  __$$WardrobeWishlistPriceEventsResponseImplCopyWithImpl(
    _$WardrobeWishlistPriceEventsResponseImpl _value,
    $Res Function(_$WardrobeWishlistPriceEventsResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeWishlistPriceEventsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? priceEvents = null}) {
    return _then(
      _$WardrobeWishlistPriceEventsResponseImpl(
        priceEvents: null == priceEvents
            ? _value._priceEvents
            : priceEvents // ignore: cast_nullable_to_non_nullable
                  as List<WardrobePriceEvent>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeWishlistPriceEventsResponseImpl
    implements _WardrobeWishlistPriceEventsResponse {
  const _$WardrobeWishlistPriceEventsResponseImpl({
    final List<WardrobePriceEvent> priceEvents = const <WardrobePriceEvent>[],
  }) : _priceEvents = priceEvents;

  factory _$WardrobeWishlistPriceEventsResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeWishlistPriceEventsResponseImplFromJson(json);

  final List<WardrobePriceEvent> _priceEvents;
  @override
  @JsonKey()
  List<WardrobePriceEvent> get priceEvents {
    if (_priceEvents is EqualUnmodifiableListView) return _priceEvents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_priceEvents);
  }

  @override
  String toString() {
    return 'WardrobeWishlistPriceEventsResponse(priceEvents: $priceEvents)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeWishlistPriceEventsResponseImpl &&
            const DeepCollectionEquality().equals(
              other._priceEvents,
              _priceEvents,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_priceEvents),
  );

  /// Create a copy of WardrobeWishlistPriceEventsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeWishlistPriceEventsResponseImplCopyWith<
    _$WardrobeWishlistPriceEventsResponseImpl
  >
  get copyWith =>
      __$$WardrobeWishlistPriceEventsResponseImplCopyWithImpl<
        _$WardrobeWishlistPriceEventsResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeWishlistPriceEventsResponseImplToJson(this);
  }
}

abstract class _WardrobeWishlistPriceEventsResponse
    implements WardrobeWishlistPriceEventsResponse {
  const factory _WardrobeWishlistPriceEventsResponse({
    final List<WardrobePriceEvent> priceEvents,
  }) = _$WardrobeWishlistPriceEventsResponseImpl;

  factory _WardrobeWishlistPriceEventsResponse.fromJson(
    Map<String, dynamic> json,
  ) = _$WardrobeWishlistPriceEventsResponseImpl.fromJson;

  @override
  List<WardrobePriceEvent> get priceEvents;

  /// Create a copy of WardrobeWishlistPriceEventsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeWishlistPriceEventsResponseImplCopyWith<
    _$WardrobeWishlistPriceEventsResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeWishlistAdviceResponse _$WardrobeWishlistAdviceResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeWishlistAdviceResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeWishlistAdviceResponse {
  List<WardrobeRuleFinding> get advice => throw _privateConstructorUsedError;

  /// Serializes this WardrobeWishlistAdviceResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeWishlistAdviceResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeWishlistAdviceResponseCopyWith<WardrobeWishlistAdviceResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeWishlistAdviceResponseCopyWith<$Res> {
  factory $WardrobeWishlistAdviceResponseCopyWith(
    WardrobeWishlistAdviceResponse value,
    $Res Function(WardrobeWishlistAdviceResponse) then,
  ) =
      _$WardrobeWishlistAdviceResponseCopyWithImpl<
        $Res,
        WardrobeWishlistAdviceResponse
      >;
  @useResult
  $Res call({List<WardrobeRuleFinding> advice});
}

/// @nodoc
class _$WardrobeWishlistAdviceResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeWishlistAdviceResponse
>
    implements $WardrobeWishlistAdviceResponseCopyWith<$Res> {
  _$WardrobeWishlistAdviceResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeWishlistAdviceResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? advice = null}) {
    return _then(
      _value.copyWith(
            advice: null == advice
                ? _value.advice
                : advice // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeRuleFinding>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeWishlistAdviceResponseImplCopyWith<$Res>
    implements $WardrobeWishlistAdviceResponseCopyWith<$Res> {
  factory _$$WardrobeWishlistAdviceResponseImplCopyWith(
    _$WardrobeWishlistAdviceResponseImpl value,
    $Res Function(_$WardrobeWishlistAdviceResponseImpl) then,
  ) = __$$WardrobeWishlistAdviceResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WardrobeRuleFinding> advice});
}

/// @nodoc
class __$$WardrobeWishlistAdviceResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeWishlistAdviceResponseCopyWithImpl<
          $Res,
          _$WardrobeWishlistAdviceResponseImpl
        >
    implements _$$WardrobeWishlistAdviceResponseImplCopyWith<$Res> {
  __$$WardrobeWishlistAdviceResponseImplCopyWithImpl(
    _$WardrobeWishlistAdviceResponseImpl _value,
    $Res Function(_$WardrobeWishlistAdviceResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeWishlistAdviceResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? advice = null}) {
    return _then(
      _$WardrobeWishlistAdviceResponseImpl(
        advice: null == advice
            ? _value._advice
            : advice // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeRuleFinding>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeWishlistAdviceResponseImpl
    implements _WardrobeWishlistAdviceResponse {
  const _$WardrobeWishlistAdviceResponseImpl({
    final List<WardrobeRuleFinding> advice = const <WardrobeRuleFinding>[],
  }) : _advice = advice;

  factory _$WardrobeWishlistAdviceResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeWishlistAdviceResponseImplFromJson(json);

  final List<WardrobeRuleFinding> _advice;
  @override
  @JsonKey()
  List<WardrobeRuleFinding> get advice {
    if (_advice is EqualUnmodifiableListView) return _advice;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_advice);
  }

  @override
  String toString() {
    return 'WardrobeWishlistAdviceResponse(advice: $advice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeWishlistAdviceResponseImpl &&
            const DeepCollectionEquality().equals(other._advice, _advice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_advice));

  /// Create a copy of WardrobeWishlistAdviceResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeWishlistAdviceResponseImplCopyWith<
    _$WardrobeWishlistAdviceResponseImpl
  >
  get copyWith =>
      __$$WardrobeWishlistAdviceResponseImplCopyWithImpl<
        _$WardrobeWishlistAdviceResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeWishlistAdviceResponseImplToJson(this);
  }
}

abstract class _WardrobeWishlistAdviceResponse
    implements WardrobeWishlistAdviceResponse {
  const factory _WardrobeWishlistAdviceResponse({
    final List<WardrobeRuleFinding> advice,
  }) = _$WardrobeWishlistAdviceResponseImpl;

  factory _WardrobeWishlistAdviceResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeWishlistAdviceResponseImpl.fromJson;

  @override
  List<WardrobeRuleFinding> get advice;

  /// Create a copy of WardrobeWishlistAdviceResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeWishlistAdviceResponseImplCopyWith<
    _$WardrobeWishlistAdviceResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeWishlistFulfillRequest _$WardrobeWishlistFulfillRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeWishlistFulfillRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeWishlistFulfillRequest {
  String get sourceItemId => throw _privateConstructorUsedError;

  /// Serializes this WardrobeWishlistFulfillRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeWishlistFulfillRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeWishlistFulfillRequestCopyWith<WardrobeWishlistFulfillRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeWishlistFulfillRequestCopyWith<$Res> {
  factory $WardrobeWishlistFulfillRequestCopyWith(
    WardrobeWishlistFulfillRequest value,
    $Res Function(WardrobeWishlistFulfillRequest) then,
  ) =
      _$WardrobeWishlistFulfillRequestCopyWithImpl<
        $Res,
        WardrobeWishlistFulfillRequest
      >;
  @useResult
  $Res call({String sourceItemId});
}

/// @nodoc
class _$WardrobeWishlistFulfillRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeWishlistFulfillRequest
>
    implements $WardrobeWishlistFulfillRequestCopyWith<$Res> {
  _$WardrobeWishlistFulfillRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeWishlistFulfillRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? sourceItemId = null}) {
    return _then(
      _value.copyWith(
            sourceItemId: null == sourceItemId
                ? _value.sourceItemId
                : sourceItemId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeWishlistFulfillRequestImplCopyWith<$Res>
    implements $WardrobeWishlistFulfillRequestCopyWith<$Res> {
  factory _$$WardrobeWishlistFulfillRequestImplCopyWith(
    _$WardrobeWishlistFulfillRequestImpl value,
    $Res Function(_$WardrobeWishlistFulfillRequestImpl) then,
  ) = __$$WardrobeWishlistFulfillRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String sourceItemId});
}

/// @nodoc
class __$$WardrobeWishlistFulfillRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeWishlistFulfillRequestCopyWithImpl<
          $Res,
          _$WardrobeWishlistFulfillRequestImpl
        >
    implements _$$WardrobeWishlistFulfillRequestImplCopyWith<$Res> {
  __$$WardrobeWishlistFulfillRequestImplCopyWithImpl(
    _$WardrobeWishlistFulfillRequestImpl _value,
    $Res Function(_$WardrobeWishlistFulfillRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeWishlistFulfillRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? sourceItemId = null}) {
    return _then(
      _$WardrobeWishlistFulfillRequestImpl(
        sourceItemId: null == sourceItemId
            ? _value.sourceItemId
            : sourceItemId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeWishlistFulfillRequestImpl
    implements _WardrobeWishlistFulfillRequest {
  const _$WardrobeWishlistFulfillRequestImpl({required this.sourceItemId});

  factory _$WardrobeWishlistFulfillRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeWishlistFulfillRequestImplFromJson(json);

  @override
  final String sourceItemId;

  @override
  String toString() {
    return 'WardrobeWishlistFulfillRequest(sourceItemId: $sourceItemId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeWishlistFulfillRequestImpl &&
            (identical(other.sourceItemId, sourceItemId) ||
                other.sourceItemId == sourceItemId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, sourceItemId);

  /// Create a copy of WardrobeWishlistFulfillRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeWishlistFulfillRequestImplCopyWith<
    _$WardrobeWishlistFulfillRequestImpl
  >
  get copyWith =>
      __$$WardrobeWishlistFulfillRequestImplCopyWithImpl<
        _$WardrobeWishlistFulfillRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeWishlistFulfillRequestImplToJson(this);
  }
}

abstract class _WardrobeWishlistFulfillRequest
    implements WardrobeWishlistFulfillRequest {
  const factory _WardrobeWishlistFulfillRequest({
    required final String sourceItemId,
  }) = _$WardrobeWishlistFulfillRequestImpl;

  factory _WardrobeWishlistFulfillRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeWishlistFulfillRequestImpl.fromJson;

  @override
  String get sourceItemId;

  /// Create a copy of WardrobeWishlistFulfillRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeWishlistFulfillRequestImplCopyWith<
    _$WardrobeWishlistFulfillRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeResaleListing _$WardrobeResaleListingFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeResaleListing.fromJson(json);
}

/// @nodoc
mixin _$WardrobeResaleListing {
  String get id => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get customDescription => throw _privateConstructorUsedError;
  String? get platform => throw _privateConstructorUsedError;
  String? get listingUrl => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get listingDate => throw _privateConstructorUsedError;
  int get initialAskingPriceMinor => throw _privateConstructorUsedError;
  int get currentAskingPriceMinor => throw _privateConstructorUsedError;
  int? get minPriceMinor => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  int? get salePriceMinor => throw _privateConstructorUsedError;
  int? get feesMinor => throw _privateConstructorUsedError;
  int? get shippingMinor => throw _privateConstructorUsedError;
  int? get netProceedsMinor => throw _privateConstructorUsedError;
  int? get profitLossMinor => throw _privateConstructorUsedError;
  bool get hasPurchase => throw _privateConstructorUsedError;
  int? get originalPurchasePriceMinor => throw _privateConstructorUsedError;
  String? get buyer => throw _privateConstructorUsedError;
  String? get tracking => throw _privateConstructorUsedError;
  String? get paymentStatus => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get soldAt => throw _privateConstructorUsedError;
  bool get forced => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get delistedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeResaleListing to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeResaleListing
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeResaleListingCopyWith<WardrobeResaleListing> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeResaleListingCopyWith<$Res> {
  factory $WardrobeResaleListingCopyWith(
    WardrobeResaleListing value,
    $Res Function(WardrobeResaleListing) then,
  ) = _$WardrobeResaleListingCopyWithImpl<$Res, WardrobeResaleListing>;
  @useResult
  $Res call({
    String id,
    String itemId,
    String groupId,
    String status,
    String? title,
    String? description,
    String? customDescription,
    String? platform,
    String? listingUrl,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? listingDate,
    int initialAskingPriceMinor,
    int currentAskingPriceMinor,
    int? minPriceMinor,
    String currency,
    int? salePriceMinor,
    int? feesMinor,
    int? shippingMinor,
    int? netProceedsMinor,
    int? profitLossMinor,
    bool hasPurchase,
    int? originalPurchasePriceMinor,
    String? buyer,
    String? tracking,
    String? paymentStatus,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? soldAt,
    bool forced,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? delistedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
  });
}

/// @nodoc
class _$WardrobeResaleListingCopyWithImpl<
  $Res,
  $Val extends WardrobeResaleListing
>
    implements $WardrobeResaleListingCopyWith<$Res> {
  _$WardrobeResaleListingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeResaleListing
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? groupId = null,
    Object? status = null,
    Object? title = freezed,
    Object? description = freezed,
    Object? customDescription = freezed,
    Object? platform = freezed,
    Object? listingUrl = freezed,
    Object? listingDate = freezed,
    Object? initialAskingPriceMinor = null,
    Object? currentAskingPriceMinor = null,
    Object? minPriceMinor = freezed,
    Object? currency = null,
    Object? salePriceMinor = freezed,
    Object? feesMinor = freezed,
    Object? shippingMinor = freezed,
    Object? netProceedsMinor = freezed,
    Object? profitLossMinor = freezed,
    Object? hasPurchase = null,
    Object? originalPurchasePriceMinor = freezed,
    Object? buyer = freezed,
    Object? tracking = freezed,
    Object? paymentStatus = freezed,
    Object? soldAt = freezed,
    Object? forced = null,
    Object? delistedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            title: freezed == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            customDescription: freezed == customDescription
                ? _value.customDescription
                : customDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            platform: freezed == platform
                ? _value.platform
                : platform // ignore: cast_nullable_to_non_nullable
                      as String?,
            listingUrl: freezed == listingUrl
                ? _value.listingUrl
                : listingUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            listingDate: freezed == listingDate
                ? _value.listingDate
                : listingDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            initialAskingPriceMinor: null == initialAskingPriceMinor
                ? _value.initialAskingPriceMinor
                : initialAskingPriceMinor // ignore: cast_nullable_to_non_nullable
                      as int,
            currentAskingPriceMinor: null == currentAskingPriceMinor
                ? _value.currentAskingPriceMinor
                : currentAskingPriceMinor // ignore: cast_nullable_to_non_nullable
                      as int,
            minPriceMinor: freezed == minPriceMinor
                ? _value.minPriceMinor
                : minPriceMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            salePriceMinor: freezed == salePriceMinor
                ? _value.salePriceMinor
                : salePriceMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            feesMinor: freezed == feesMinor
                ? _value.feesMinor
                : feesMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            shippingMinor: freezed == shippingMinor
                ? _value.shippingMinor
                : shippingMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            netProceedsMinor: freezed == netProceedsMinor
                ? _value.netProceedsMinor
                : netProceedsMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            profitLossMinor: freezed == profitLossMinor
                ? _value.profitLossMinor
                : profitLossMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            hasPurchase: null == hasPurchase
                ? _value.hasPurchase
                : hasPurchase // ignore: cast_nullable_to_non_nullable
                      as bool,
            originalPurchasePriceMinor: freezed == originalPurchasePriceMinor
                ? _value.originalPurchasePriceMinor
                : originalPurchasePriceMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            buyer: freezed == buyer
                ? _value.buyer
                : buyer // ignore: cast_nullable_to_non_nullable
                      as String?,
            tracking: freezed == tracking
                ? _value.tracking
                : tracking // ignore: cast_nullable_to_non_nullable
                      as String?,
            paymentStatus: freezed == paymentStatus
                ? _value.paymentStatus
                : paymentStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            soldAt: freezed == soldAt
                ? _value.soldAt
                : soldAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            forced: null == forced
                ? _value.forced
                : forced // ignore: cast_nullable_to_non_nullable
                      as bool,
            delistedAt: freezed == delistedAt
                ? _value.delistedAt
                : delistedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeResaleListingImplCopyWith<$Res>
    implements $WardrobeResaleListingCopyWith<$Res> {
  factory _$$WardrobeResaleListingImplCopyWith(
    _$WardrobeResaleListingImpl value,
    $Res Function(_$WardrobeResaleListingImpl) then,
  ) = __$$WardrobeResaleListingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String itemId,
    String groupId,
    String status,
    String? title,
    String? description,
    String? customDescription,
    String? platform,
    String? listingUrl,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? listingDate,
    int initialAskingPriceMinor,
    int currentAskingPriceMinor,
    int? minPriceMinor,
    String currency,
    int? salePriceMinor,
    int? feesMinor,
    int? shippingMinor,
    int? netProceedsMinor,
    int? profitLossMinor,
    bool hasPurchase,
    int? originalPurchasePriceMinor,
    String? buyer,
    String? tracking,
    String? paymentStatus,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? soldAt,
    bool forced,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? delistedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$WardrobeResaleListingImplCopyWithImpl<$Res>
    extends
        _$WardrobeResaleListingCopyWithImpl<$Res, _$WardrobeResaleListingImpl>
    implements _$$WardrobeResaleListingImplCopyWith<$Res> {
  __$$WardrobeResaleListingImplCopyWithImpl(
    _$WardrobeResaleListingImpl _value,
    $Res Function(_$WardrobeResaleListingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeResaleListing
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? groupId = null,
    Object? status = null,
    Object? title = freezed,
    Object? description = freezed,
    Object? customDescription = freezed,
    Object? platform = freezed,
    Object? listingUrl = freezed,
    Object? listingDate = freezed,
    Object? initialAskingPriceMinor = null,
    Object? currentAskingPriceMinor = null,
    Object? minPriceMinor = freezed,
    Object? currency = null,
    Object? salePriceMinor = freezed,
    Object? feesMinor = freezed,
    Object? shippingMinor = freezed,
    Object? netProceedsMinor = freezed,
    Object? profitLossMinor = freezed,
    Object? hasPurchase = null,
    Object? originalPurchasePriceMinor = freezed,
    Object? buyer = freezed,
    Object? tracking = freezed,
    Object? paymentStatus = freezed,
    Object? soldAt = freezed,
    Object? forced = null,
    Object? delistedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$WardrobeResaleListingImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        customDescription: freezed == customDescription
            ? _value.customDescription
            : customDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        platform: freezed == platform
            ? _value.platform
            : platform // ignore: cast_nullable_to_non_nullable
                  as String?,
        listingUrl: freezed == listingUrl
            ? _value.listingUrl
            : listingUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        listingDate: freezed == listingDate
            ? _value.listingDate
            : listingDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        initialAskingPriceMinor: null == initialAskingPriceMinor
            ? _value.initialAskingPriceMinor
            : initialAskingPriceMinor // ignore: cast_nullable_to_non_nullable
                  as int,
        currentAskingPriceMinor: null == currentAskingPriceMinor
            ? _value.currentAskingPriceMinor
            : currentAskingPriceMinor // ignore: cast_nullable_to_non_nullable
                  as int,
        minPriceMinor: freezed == minPriceMinor
            ? _value.minPriceMinor
            : minPriceMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        salePriceMinor: freezed == salePriceMinor
            ? _value.salePriceMinor
            : salePriceMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        feesMinor: freezed == feesMinor
            ? _value.feesMinor
            : feesMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        shippingMinor: freezed == shippingMinor
            ? _value.shippingMinor
            : shippingMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        netProceedsMinor: freezed == netProceedsMinor
            ? _value.netProceedsMinor
            : netProceedsMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        profitLossMinor: freezed == profitLossMinor
            ? _value.profitLossMinor
            : profitLossMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        hasPurchase: null == hasPurchase
            ? _value.hasPurchase
            : hasPurchase // ignore: cast_nullable_to_non_nullable
                  as bool,
        originalPurchasePriceMinor: freezed == originalPurchasePriceMinor
            ? _value.originalPurchasePriceMinor
            : originalPurchasePriceMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        buyer: freezed == buyer
            ? _value.buyer
            : buyer // ignore: cast_nullable_to_non_nullable
                  as String?,
        tracking: freezed == tracking
            ? _value.tracking
            : tracking // ignore: cast_nullable_to_non_nullable
                  as String?,
        paymentStatus: freezed == paymentStatus
            ? _value.paymentStatus
            : paymentStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        soldAt: freezed == soldAt
            ? _value.soldAt
            : soldAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        forced: null == forced
            ? _value.forced
            : forced // ignore: cast_nullable_to_non_nullable
                  as bool,
        delistedAt: freezed == delistedAt
            ? _value.delistedAt
            : delistedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeResaleListingImpl implements _WardrobeResaleListing {
  const _$WardrobeResaleListingImpl({
    required this.id,
    required this.itemId,
    required this.groupId,
    this.status = WardrobeResaleStatus.draft,
    this.title,
    this.description,
    this.customDescription,
    this.platform,
    this.listingUrl,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.listingDate,
    this.initialAskingPriceMinor = 0,
    this.currentAskingPriceMinor = 0,
    this.minPriceMinor,
    this.currency = 'EUR',
    this.salePriceMinor,
    this.feesMinor,
    this.shippingMinor,
    this.netProceedsMinor,
    this.profitLossMinor,
    this.hasPurchase = false,
    this.originalPurchasePriceMinor,
    this.buyer,
    this.tracking,
    this.paymentStatus,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.soldAt,
    this.forced = false,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.delistedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.updatedAt,
  });

  factory _$WardrobeResaleListingImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeResaleListingImplFromJson(json);

  @override
  final String id;
  @override
  final String itemId;
  @override
  final String groupId;
  @override
  @JsonKey()
  final String status;
  @override
  final String? title;
  @override
  final String? description;
  @override
  final String? customDescription;
  @override
  final String? platform;
  @override
  final String? listingUrl;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? listingDate;
  @override
  @JsonKey()
  final int initialAskingPriceMinor;
  @override
  @JsonKey()
  final int currentAskingPriceMinor;
  @override
  final int? minPriceMinor;
  @override
  @JsonKey()
  final String currency;
  @override
  final int? salePriceMinor;
  @override
  final int? feesMinor;
  @override
  final int? shippingMinor;
  @override
  final int? netProceedsMinor;
  @override
  final int? profitLossMinor;
  @override
  @JsonKey()
  final bool hasPurchase;
  @override
  final int? originalPurchasePriceMinor;
  @override
  final String? buyer;
  @override
  final String? tracking;
  @override
  final String? paymentStatus;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? soldAt;
  @override
  @JsonKey()
  final bool forced;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? delistedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime updatedAt;

  @override
  String toString() {
    return 'WardrobeResaleListing(id: $id, itemId: $itemId, groupId: $groupId, status: $status, title: $title, description: $description, customDescription: $customDescription, platform: $platform, listingUrl: $listingUrl, listingDate: $listingDate, initialAskingPriceMinor: $initialAskingPriceMinor, currentAskingPriceMinor: $currentAskingPriceMinor, minPriceMinor: $minPriceMinor, currency: $currency, salePriceMinor: $salePriceMinor, feesMinor: $feesMinor, shippingMinor: $shippingMinor, netProceedsMinor: $netProceedsMinor, profitLossMinor: $profitLossMinor, hasPurchase: $hasPurchase, originalPurchasePriceMinor: $originalPurchasePriceMinor, buyer: $buyer, tracking: $tracking, paymentStatus: $paymentStatus, soldAt: $soldAt, forced: $forced, delistedAt: $delistedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeResaleListingImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.customDescription, customDescription) ||
                other.customDescription == customDescription) &&
            (identical(other.platform, platform) ||
                other.platform == platform) &&
            (identical(other.listingUrl, listingUrl) ||
                other.listingUrl == listingUrl) &&
            (identical(other.listingDate, listingDate) ||
                other.listingDate == listingDate) &&
            (identical(
                  other.initialAskingPriceMinor,
                  initialAskingPriceMinor,
                ) ||
                other.initialAskingPriceMinor == initialAskingPriceMinor) &&
            (identical(
                  other.currentAskingPriceMinor,
                  currentAskingPriceMinor,
                ) ||
                other.currentAskingPriceMinor == currentAskingPriceMinor) &&
            (identical(other.minPriceMinor, minPriceMinor) ||
                other.minPriceMinor == minPriceMinor) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.salePriceMinor, salePriceMinor) ||
                other.salePriceMinor == salePriceMinor) &&
            (identical(other.feesMinor, feesMinor) ||
                other.feesMinor == feesMinor) &&
            (identical(other.shippingMinor, shippingMinor) ||
                other.shippingMinor == shippingMinor) &&
            (identical(other.netProceedsMinor, netProceedsMinor) ||
                other.netProceedsMinor == netProceedsMinor) &&
            (identical(other.profitLossMinor, profitLossMinor) ||
                other.profitLossMinor == profitLossMinor) &&
            (identical(other.hasPurchase, hasPurchase) ||
                other.hasPurchase == hasPurchase) &&
            (identical(
                  other.originalPurchasePriceMinor,
                  originalPurchasePriceMinor,
                ) ||
                other.originalPurchasePriceMinor ==
                    originalPurchasePriceMinor) &&
            (identical(other.buyer, buyer) || other.buyer == buyer) &&
            (identical(other.tracking, tracking) ||
                other.tracking == tracking) &&
            (identical(other.paymentStatus, paymentStatus) ||
                other.paymentStatus == paymentStatus) &&
            (identical(other.soldAt, soldAt) || other.soldAt == soldAt) &&
            (identical(other.forced, forced) || other.forced == forced) &&
            (identical(other.delistedAt, delistedAt) ||
                other.delistedAt == delistedAt) &&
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
    itemId,
    groupId,
    status,
    title,
    description,
    customDescription,
    platform,
    listingUrl,
    listingDate,
    initialAskingPriceMinor,
    currentAskingPriceMinor,
    minPriceMinor,
    currency,
    salePriceMinor,
    feesMinor,
    shippingMinor,
    netProceedsMinor,
    profitLossMinor,
    hasPurchase,
    originalPurchasePriceMinor,
    buyer,
    tracking,
    paymentStatus,
    soldAt,
    forced,
    delistedAt,
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of WardrobeResaleListing
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeResaleListingImplCopyWith<_$WardrobeResaleListingImpl>
  get copyWith =>
      __$$WardrobeResaleListingImplCopyWithImpl<_$WardrobeResaleListingImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeResaleListingImplToJson(this);
  }
}

abstract class _WardrobeResaleListing implements WardrobeResaleListing {
  const factory _WardrobeResaleListing({
    required final String id,
    required final String itemId,
    required final String groupId,
    final String status,
    final String? title,
    final String? description,
    final String? customDescription,
    final String? platform,
    final String? listingUrl,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? listingDate,
    final int initialAskingPriceMinor,
    final int currentAskingPriceMinor,
    final int? minPriceMinor,
    final String currency,
    final int? salePriceMinor,
    final int? feesMinor,
    final int? shippingMinor,
    final int? netProceedsMinor,
    final int? profitLossMinor,
    final bool hasPurchase,
    final int? originalPurchasePriceMinor,
    final String? buyer,
    final String? tracking,
    final String? paymentStatus,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? soldAt,
    final bool forced,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? delistedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime updatedAt,
  }) = _$WardrobeResaleListingImpl;

  factory _WardrobeResaleListing.fromJson(Map<String, dynamic> json) =
      _$WardrobeResaleListingImpl.fromJson;

  @override
  String get id;
  @override
  String get itemId;
  @override
  String get groupId;
  @override
  String get status;
  @override
  String? get title;
  @override
  String? get description;
  @override
  String? get customDescription;
  @override
  String? get platform;
  @override
  String? get listingUrl;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get listingDate;
  @override
  int get initialAskingPriceMinor;
  @override
  int get currentAskingPriceMinor;
  @override
  int? get minPriceMinor;
  @override
  String get currency;
  @override
  int? get salePriceMinor;
  @override
  int? get feesMinor;
  @override
  int? get shippingMinor;
  @override
  int? get netProceedsMinor;
  @override
  int? get profitLossMinor;
  @override
  bool get hasPurchase;
  @override
  int? get originalPurchasePriceMinor;
  @override
  String? get buyer;
  @override
  String? get tracking;
  @override
  String? get paymentStatus;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get soldAt;
  @override
  bool get forced;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get delistedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt;

  /// Create a copy of WardrobeResaleListing
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeResaleListingImplCopyWith<_$WardrobeResaleListingImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeResalePriceEvent _$WardrobeResalePriceEventFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeResalePriceEvent.fromJson(json);
}

/// @nodoc
mixin _$WardrobeResalePriceEvent {
  String get id => throw _privateConstructorUsedError;
  String get listingId => throw _privateConstructorUsedError;
  int get askingPriceMinor => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get changedAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeResalePriceEvent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeResalePriceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeResalePriceEventCopyWith<WardrobeResalePriceEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeResalePriceEventCopyWith<$Res> {
  factory $WardrobeResalePriceEventCopyWith(
    WardrobeResalePriceEvent value,
    $Res Function(WardrobeResalePriceEvent) then,
  ) = _$WardrobeResalePriceEventCopyWithImpl<$Res, WardrobeResalePriceEvent>;
  @useResult
  $Res call({
    String id,
    String listingId,
    int askingPriceMinor,
    String? reason,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime changedAt,
  });
}

/// @nodoc
class _$WardrobeResalePriceEventCopyWithImpl<
  $Res,
  $Val extends WardrobeResalePriceEvent
>
    implements $WardrobeResalePriceEventCopyWith<$Res> {
  _$WardrobeResalePriceEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeResalePriceEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? listingId = null,
    Object? askingPriceMinor = null,
    Object? reason = freezed,
    Object? changedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            listingId: null == listingId
                ? _value.listingId
                : listingId // ignore: cast_nullable_to_non_nullable
                      as String,
            askingPriceMinor: null == askingPriceMinor
                ? _value.askingPriceMinor
                : askingPriceMinor // ignore: cast_nullable_to_non_nullable
                      as int,
            reason: freezed == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String?,
            changedAt: null == changedAt
                ? _value.changedAt
                : changedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeResalePriceEventImplCopyWith<$Res>
    implements $WardrobeResalePriceEventCopyWith<$Res> {
  factory _$$WardrobeResalePriceEventImplCopyWith(
    _$WardrobeResalePriceEventImpl value,
    $Res Function(_$WardrobeResalePriceEventImpl) then,
  ) = __$$WardrobeResalePriceEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String listingId,
    int askingPriceMinor,
    String? reason,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime changedAt,
  });
}

/// @nodoc
class __$$WardrobeResalePriceEventImplCopyWithImpl<$Res>
    extends
        _$WardrobeResalePriceEventCopyWithImpl<
          $Res,
          _$WardrobeResalePriceEventImpl
        >
    implements _$$WardrobeResalePriceEventImplCopyWith<$Res> {
  __$$WardrobeResalePriceEventImplCopyWithImpl(
    _$WardrobeResalePriceEventImpl _value,
    $Res Function(_$WardrobeResalePriceEventImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeResalePriceEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? listingId = null,
    Object? askingPriceMinor = null,
    Object? reason = freezed,
    Object? changedAt = null,
  }) {
    return _then(
      _$WardrobeResalePriceEventImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        listingId: null == listingId
            ? _value.listingId
            : listingId // ignore: cast_nullable_to_non_nullable
                  as String,
        askingPriceMinor: null == askingPriceMinor
            ? _value.askingPriceMinor
            : askingPriceMinor // ignore: cast_nullable_to_non_nullable
                  as int,
        reason: freezed == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        changedAt: null == changedAt
            ? _value.changedAt
            : changedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeResalePriceEventImpl implements _WardrobeResalePriceEvent {
  const _$WardrobeResalePriceEventImpl({
    required this.id,
    required this.listingId,
    required this.askingPriceMinor,
    this.reason,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.changedAt,
  });

  factory _$WardrobeResalePriceEventImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeResalePriceEventImplFromJson(json);

  @override
  final String id;
  @override
  final String listingId;
  @override
  final int askingPriceMinor;
  @override
  final String? reason;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime changedAt;

  @override
  String toString() {
    return 'WardrobeResalePriceEvent(id: $id, listingId: $listingId, askingPriceMinor: $askingPriceMinor, reason: $reason, changedAt: $changedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeResalePriceEventImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.listingId, listingId) ||
                other.listingId == listingId) &&
            (identical(other.askingPriceMinor, askingPriceMinor) ||
                other.askingPriceMinor == askingPriceMinor) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.changedAt, changedAt) ||
                other.changedAt == changedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    listingId,
    askingPriceMinor,
    reason,
    changedAt,
  );

  /// Create a copy of WardrobeResalePriceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeResalePriceEventImplCopyWith<_$WardrobeResalePriceEventImpl>
  get copyWith =>
      __$$WardrobeResalePriceEventImplCopyWithImpl<
        _$WardrobeResalePriceEventImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeResalePriceEventImplToJson(this);
  }
}

abstract class _WardrobeResalePriceEvent implements WardrobeResalePriceEvent {
  const factory _WardrobeResalePriceEvent({
    required final String id,
    required final String listingId,
    required final int askingPriceMinor,
    final String? reason,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime changedAt,
  }) = _$WardrobeResalePriceEventImpl;

  factory _WardrobeResalePriceEvent.fromJson(Map<String, dynamic> json) =
      _$WardrobeResalePriceEventImpl.fromJson;

  @override
  String get id;
  @override
  String get listingId;
  @override
  int get askingPriceMinor;
  @override
  String? get reason;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get changedAt;

  /// Create a copy of WardrobeResalePriceEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeResalePriceEventImplCopyWith<_$WardrobeResalePriceEventImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeResaleGetListingResponse _$WardrobeResaleGetListingResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeResaleGetListingResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeResaleGetListingResponse {
  WardrobeResaleListing? get listing => throw _privateConstructorUsedError;
  List<WardrobeResalePriceEvent> get priceHistory =>
      throw _privateConstructorUsedError;

  /// Serializes this WardrobeResaleGetListingResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeResaleGetListingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeResaleGetListingResponseCopyWith<WardrobeResaleGetListingResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeResaleGetListingResponseCopyWith<$Res> {
  factory $WardrobeResaleGetListingResponseCopyWith(
    WardrobeResaleGetListingResponse value,
    $Res Function(WardrobeResaleGetListingResponse) then,
  ) =
      _$WardrobeResaleGetListingResponseCopyWithImpl<
        $Res,
        WardrobeResaleGetListingResponse
      >;
  @useResult
  $Res call({
    WardrobeResaleListing? listing,
    List<WardrobeResalePriceEvent> priceHistory,
  });

  $WardrobeResaleListingCopyWith<$Res>? get listing;
}

/// @nodoc
class _$WardrobeResaleGetListingResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeResaleGetListingResponse
>
    implements $WardrobeResaleGetListingResponseCopyWith<$Res> {
  _$WardrobeResaleGetListingResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeResaleGetListingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? listing = freezed, Object? priceHistory = null}) {
    return _then(
      _value.copyWith(
            listing: freezed == listing
                ? _value.listing
                : listing // ignore: cast_nullable_to_non_nullable
                      as WardrobeResaleListing?,
            priceHistory: null == priceHistory
                ? _value.priceHistory
                : priceHistory // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeResalePriceEvent>,
          )
          as $Val,
    );
  }

  /// Create a copy of WardrobeResaleGetListingResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeResaleListingCopyWith<$Res>? get listing {
    if (_value.listing == null) {
      return null;
    }

    return $WardrobeResaleListingCopyWith<$Res>(_value.listing!, (value) {
      return _then(_value.copyWith(listing: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WardrobeResaleGetListingResponseImplCopyWith<$Res>
    implements $WardrobeResaleGetListingResponseCopyWith<$Res> {
  factory _$$WardrobeResaleGetListingResponseImplCopyWith(
    _$WardrobeResaleGetListingResponseImpl value,
    $Res Function(_$WardrobeResaleGetListingResponseImpl) then,
  ) = __$$WardrobeResaleGetListingResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    WardrobeResaleListing? listing,
    List<WardrobeResalePriceEvent> priceHistory,
  });

  @override
  $WardrobeResaleListingCopyWith<$Res>? get listing;
}

/// @nodoc
class __$$WardrobeResaleGetListingResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeResaleGetListingResponseCopyWithImpl<
          $Res,
          _$WardrobeResaleGetListingResponseImpl
        >
    implements _$$WardrobeResaleGetListingResponseImplCopyWith<$Res> {
  __$$WardrobeResaleGetListingResponseImplCopyWithImpl(
    _$WardrobeResaleGetListingResponseImpl _value,
    $Res Function(_$WardrobeResaleGetListingResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeResaleGetListingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? listing = freezed, Object? priceHistory = null}) {
    return _then(
      _$WardrobeResaleGetListingResponseImpl(
        listing: freezed == listing
            ? _value.listing
            : listing // ignore: cast_nullable_to_non_nullable
                  as WardrobeResaleListing?,
        priceHistory: null == priceHistory
            ? _value._priceHistory
            : priceHistory // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeResalePriceEvent>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeResaleGetListingResponseImpl
    implements _WardrobeResaleGetListingResponse {
  const _$WardrobeResaleGetListingResponseImpl({
    this.listing,
    final List<WardrobeResalePriceEvent> priceHistory =
        const <WardrobeResalePriceEvent>[],
  }) : _priceHistory = priceHistory;

  factory _$WardrobeResaleGetListingResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeResaleGetListingResponseImplFromJson(json);

  @override
  final WardrobeResaleListing? listing;
  final List<WardrobeResalePriceEvent> _priceHistory;
  @override
  @JsonKey()
  List<WardrobeResalePriceEvent> get priceHistory {
    if (_priceHistory is EqualUnmodifiableListView) return _priceHistory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_priceHistory);
  }

  @override
  String toString() {
    return 'WardrobeResaleGetListingResponse(listing: $listing, priceHistory: $priceHistory)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeResaleGetListingResponseImpl &&
            (identical(other.listing, listing) || other.listing == listing) &&
            const DeepCollectionEquality().equals(
              other._priceHistory,
              _priceHistory,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    listing,
    const DeepCollectionEquality().hash(_priceHistory),
  );

  /// Create a copy of WardrobeResaleGetListingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeResaleGetListingResponseImplCopyWith<
    _$WardrobeResaleGetListingResponseImpl
  >
  get copyWith =>
      __$$WardrobeResaleGetListingResponseImplCopyWithImpl<
        _$WardrobeResaleGetListingResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeResaleGetListingResponseImplToJson(this);
  }
}

abstract class _WardrobeResaleGetListingResponse
    implements WardrobeResaleGetListingResponse {
  const factory _WardrobeResaleGetListingResponse({
    final WardrobeResaleListing? listing,
    final List<WardrobeResalePriceEvent> priceHistory,
  }) = _$WardrobeResaleGetListingResponseImpl;

  factory _WardrobeResaleGetListingResponse.fromJson(
    Map<String, dynamic> json,
  ) = _$WardrobeResaleGetListingResponseImpl.fromJson;

  @override
  WardrobeResaleListing? get listing;
  @override
  List<WardrobeResalePriceEvent> get priceHistory;

  /// Create a copy of WardrobeResaleGetListingResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeResaleGetListingResponseImplCopyWith<
    _$WardrobeResaleGetListingResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeResaleCreateListingRequest _$WardrobeResaleCreateListingRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeResaleCreateListingRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeResaleCreateListingRequest {
  String? get itemId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get customDescription => throw _privateConstructorUsedError;
  String get platform => throw _privateConstructorUsedError;
  String get listingUrl => throw _privateConstructorUsedError;
  int get initialAskingPriceMinor => throw _privateConstructorUsedError;
  int? get minPriceMinor => throw _privateConstructorUsedError;

  /// Serializes this WardrobeResaleCreateListingRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeResaleCreateListingRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeResaleCreateListingRequestCopyWith<
    WardrobeResaleCreateListingRequest
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeResaleCreateListingRequestCopyWith<$Res> {
  factory $WardrobeResaleCreateListingRequestCopyWith(
    WardrobeResaleCreateListingRequest value,
    $Res Function(WardrobeResaleCreateListingRequest) then,
  ) =
      _$WardrobeResaleCreateListingRequestCopyWithImpl<
        $Res,
        WardrobeResaleCreateListingRequest
      >;
  @useResult
  $Res call({
    String? itemId,
    String title,
    String description,
    String customDescription,
    String platform,
    String listingUrl,
    int initialAskingPriceMinor,
    int? minPriceMinor,
  });
}

/// @nodoc
class _$WardrobeResaleCreateListingRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeResaleCreateListingRequest
>
    implements $WardrobeResaleCreateListingRequestCopyWith<$Res> {
  _$WardrobeResaleCreateListingRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeResaleCreateListingRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = freezed,
    Object? title = null,
    Object? description = null,
    Object? customDescription = null,
    Object? platform = null,
    Object? listingUrl = null,
    Object? initialAskingPriceMinor = null,
    Object? minPriceMinor = freezed,
  }) {
    return _then(
      _value.copyWith(
            itemId: freezed == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            customDescription: null == customDescription
                ? _value.customDescription
                : customDescription // ignore: cast_nullable_to_non_nullable
                      as String,
            platform: null == platform
                ? _value.platform
                : platform // ignore: cast_nullable_to_non_nullable
                      as String,
            listingUrl: null == listingUrl
                ? _value.listingUrl
                : listingUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            initialAskingPriceMinor: null == initialAskingPriceMinor
                ? _value.initialAskingPriceMinor
                : initialAskingPriceMinor // ignore: cast_nullable_to_non_nullable
                      as int,
            minPriceMinor: freezed == minPriceMinor
                ? _value.minPriceMinor
                : minPriceMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeResaleCreateListingRequestImplCopyWith<$Res>
    implements $WardrobeResaleCreateListingRequestCopyWith<$Res> {
  factory _$$WardrobeResaleCreateListingRequestImplCopyWith(
    _$WardrobeResaleCreateListingRequestImpl value,
    $Res Function(_$WardrobeResaleCreateListingRequestImpl) then,
  ) = __$$WardrobeResaleCreateListingRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? itemId,
    String title,
    String description,
    String customDescription,
    String platform,
    String listingUrl,
    int initialAskingPriceMinor,
    int? minPriceMinor,
  });
}

/// @nodoc
class __$$WardrobeResaleCreateListingRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeResaleCreateListingRequestCopyWithImpl<
          $Res,
          _$WardrobeResaleCreateListingRequestImpl
        >
    implements _$$WardrobeResaleCreateListingRequestImplCopyWith<$Res> {
  __$$WardrobeResaleCreateListingRequestImplCopyWithImpl(
    _$WardrobeResaleCreateListingRequestImpl _value,
    $Res Function(_$WardrobeResaleCreateListingRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeResaleCreateListingRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = freezed,
    Object? title = null,
    Object? description = null,
    Object? customDescription = null,
    Object? platform = null,
    Object? listingUrl = null,
    Object? initialAskingPriceMinor = null,
    Object? minPriceMinor = freezed,
  }) {
    return _then(
      _$WardrobeResaleCreateListingRequestImpl(
        itemId: freezed == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        customDescription: null == customDescription
            ? _value.customDescription
            : customDescription // ignore: cast_nullable_to_non_nullable
                  as String,
        platform: null == platform
            ? _value.platform
            : platform // ignore: cast_nullable_to_non_nullable
                  as String,
        listingUrl: null == listingUrl
            ? _value.listingUrl
            : listingUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        initialAskingPriceMinor: null == initialAskingPriceMinor
            ? _value.initialAskingPriceMinor
            : initialAskingPriceMinor // ignore: cast_nullable_to_non_nullable
                  as int,
        minPriceMinor: freezed == minPriceMinor
            ? _value.minPriceMinor
            : minPriceMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeResaleCreateListingRequestImpl
    implements _WardrobeResaleCreateListingRequest {
  const _$WardrobeResaleCreateListingRequestImpl({
    this.itemId,
    required this.title,
    this.description = '',
    this.customDescription = '',
    this.platform = '',
    this.listingUrl = '',
    required this.initialAskingPriceMinor,
    this.minPriceMinor,
  });

  factory _$WardrobeResaleCreateListingRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeResaleCreateListingRequestImplFromJson(json);

  @override
  final String? itemId;
  @override
  final String title;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String customDescription;
  @override
  @JsonKey()
  final String platform;
  @override
  @JsonKey()
  final String listingUrl;
  @override
  final int initialAskingPriceMinor;
  @override
  final int? minPriceMinor;

  @override
  String toString() {
    return 'WardrobeResaleCreateListingRequest(itemId: $itemId, title: $title, description: $description, customDescription: $customDescription, platform: $platform, listingUrl: $listingUrl, initialAskingPriceMinor: $initialAskingPriceMinor, minPriceMinor: $minPriceMinor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeResaleCreateListingRequestImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.customDescription, customDescription) ||
                other.customDescription == customDescription) &&
            (identical(other.platform, platform) ||
                other.platform == platform) &&
            (identical(other.listingUrl, listingUrl) ||
                other.listingUrl == listingUrl) &&
            (identical(
                  other.initialAskingPriceMinor,
                  initialAskingPriceMinor,
                ) ||
                other.initialAskingPriceMinor == initialAskingPriceMinor) &&
            (identical(other.minPriceMinor, minPriceMinor) ||
                other.minPriceMinor == minPriceMinor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    itemId,
    title,
    description,
    customDescription,
    platform,
    listingUrl,
    initialAskingPriceMinor,
    minPriceMinor,
  );

  /// Create a copy of WardrobeResaleCreateListingRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeResaleCreateListingRequestImplCopyWith<
    _$WardrobeResaleCreateListingRequestImpl
  >
  get copyWith =>
      __$$WardrobeResaleCreateListingRequestImplCopyWithImpl<
        _$WardrobeResaleCreateListingRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeResaleCreateListingRequestImplToJson(this);
  }
}

abstract class _WardrobeResaleCreateListingRequest
    implements WardrobeResaleCreateListingRequest {
  const factory _WardrobeResaleCreateListingRequest({
    final String? itemId,
    required final String title,
    final String description,
    final String customDescription,
    final String platform,
    final String listingUrl,
    required final int initialAskingPriceMinor,
    final int? minPriceMinor,
  }) = _$WardrobeResaleCreateListingRequestImpl;

  factory _WardrobeResaleCreateListingRequest.fromJson(
    Map<String, dynamic> json,
  ) = _$WardrobeResaleCreateListingRequestImpl.fromJson;

  @override
  String? get itemId;
  @override
  String get title;
  @override
  String get description;
  @override
  String get customDescription;
  @override
  String get platform;
  @override
  String get listingUrl;
  @override
  int get initialAskingPriceMinor;
  @override
  int? get minPriceMinor;

  /// Create a copy of WardrobeResaleCreateListingRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeResaleCreateListingRequestImplCopyWith<
    _$WardrobeResaleCreateListingRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeResaleUpdateListingRequest _$WardrobeResaleUpdateListingRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeResaleUpdateListingRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeResaleUpdateListingRequest {
  String? get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get customDescription => throw _privateConstructorUsedError;
  String? get platform => throw _privateConstructorUsedError;
  String? get listingUrl => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get listingDate => throw _privateConstructorUsedError;
  int? get minPriceMinor => throw _privateConstructorUsedError;

  /// Serializes this WardrobeResaleUpdateListingRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeResaleUpdateListingRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeResaleUpdateListingRequestCopyWith<
    WardrobeResaleUpdateListingRequest
  >
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeResaleUpdateListingRequestCopyWith<$Res> {
  factory $WardrobeResaleUpdateListingRequestCopyWith(
    WardrobeResaleUpdateListingRequest value,
    $Res Function(WardrobeResaleUpdateListingRequest) then,
  ) =
      _$WardrobeResaleUpdateListingRequestCopyWithImpl<
        $Res,
        WardrobeResaleUpdateListingRequest
      >;
  @useResult
  $Res call({
    String? title,
    String? description,
    String? customDescription,
    String? platform,
    String? listingUrl,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? listingDate,
    int? minPriceMinor,
  });
}

/// @nodoc
class _$WardrobeResaleUpdateListingRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeResaleUpdateListingRequest
>
    implements $WardrobeResaleUpdateListingRequestCopyWith<$Res> {
  _$WardrobeResaleUpdateListingRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeResaleUpdateListingRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? description = freezed,
    Object? customDescription = freezed,
    Object? platform = freezed,
    Object? listingUrl = freezed,
    Object? listingDate = freezed,
    Object? minPriceMinor = freezed,
  }) {
    return _then(
      _value.copyWith(
            title: freezed == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            customDescription: freezed == customDescription
                ? _value.customDescription
                : customDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            platform: freezed == platform
                ? _value.platform
                : platform // ignore: cast_nullable_to_non_nullable
                      as String?,
            listingUrl: freezed == listingUrl
                ? _value.listingUrl
                : listingUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            listingDate: freezed == listingDate
                ? _value.listingDate
                : listingDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            minPriceMinor: freezed == minPriceMinor
                ? _value.minPriceMinor
                : minPriceMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeResaleUpdateListingRequestImplCopyWith<$Res>
    implements $WardrobeResaleUpdateListingRequestCopyWith<$Res> {
  factory _$$WardrobeResaleUpdateListingRequestImplCopyWith(
    _$WardrobeResaleUpdateListingRequestImpl value,
    $Res Function(_$WardrobeResaleUpdateListingRequestImpl) then,
  ) = __$$WardrobeResaleUpdateListingRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? title,
    String? description,
    String? customDescription,
    String? platform,
    String? listingUrl,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? listingDate,
    int? minPriceMinor,
  });
}

/// @nodoc
class __$$WardrobeResaleUpdateListingRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeResaleUpdateListingRequestCopyWithImpl<
          $Res,
          _$WardrobeResaleUpdateListingRequestImpl
        >
    implements _$$WardrobeResaleUpdateListingRequestImplCopyWith<$Res> {
  __$$WardrobeResaleUpdateListingRequestImplCopyWithImpl(
    _$WardrobeResaleUpdateListingRequestImpl _value,
    $Res Function(_$WardrobeResaleUpdateListingRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeResaleUpdateListingRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? description = freezed,
    Object? customDescription = freezed,
    Object? platform = freezed,
    Object? listingUrl = freezed,
    Object? listingDate = freezed,
    Object? minPriceMinor = freezed,
  }) {
    return _then(
      _$WardrobeResaleUpdateListingRequestImpl(
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        customDescription: freezed == customDescription
            ? _value.customDescription
            : customDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        platform: freezed == platform
            ? _value.platform
            : platform // ignore: cast_nullable_to_non_nullable
                  as String?,
        listingUrl: freezed == listingUrl
            ? _value.listingUrl
            : listingUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        listingDate: freezed == listingDate
            ? _value.listingDate
            : listingDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        minPriceMinor: freezed == minPriceMinor
            ? _value.minPriceMinor
            : minPriceMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeResaleUpdateListingRequestImpl
    implements _WardrobeResaleUpdateListingRequest {
  const _$WardrobeResaleUpdateListingRequestImpl({
    this.title,
    this.description,
    this.customDescription,
    this.platform,
    this.listingUrl,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.listingDate,
    this.minPriceMinor,
  });

  factory _$WardrobeResaleUpdateListingRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeResaleUpdateListingRequestImplFromJson(json);

  @override
  final String? title;
  @override
  final String? description;
  @override
  final String? customDescription;
  @override
  final String? platform;
  @override
  final String? listingUrl;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? listingDate;
  @override
  final int? minPriceMinor;

  @override
  String toString() {
    return 'WardrobeResaleUpdateListingRequest(title: $title, description: $description, customDescription: $customDescription, platform: $platform, listingUrl: $listingUrl, listingDate: $listingDate, minPriceMinor: $minPriceMinor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeResaleUpdateListingRequestImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.customDescription, customDescription) ||
                other.customDescription == customDescription) &&
            (identical(other.platform, platform) ||
                other.platform == platform) &&
            (identical(other.listingUrl, listingUrl) ||
                other.listingUrl == listingUrl) &&
            (identical(other.listingDate, listingDate) ||
                other.listingDate == listingDate) &&
            (identical(other.minPriceMinor, minPriceMinor) ||
                other.minPriceMinor == minPriceMinor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    title,
    description,
    customDescription,
    platform,
    listingUrl,
    listingDate,
    minPriceMinor,
  );

  /// Create a copy of WardrobeResaleUpdateListingRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeResaleUpdateListingRequestImplCopyWith<
    _$WardrobeResaleUpdateListingRequestImpl
  >
  get copyWith =>
      __$$WardrobeResaleUpdateListingRequestImplCopyWithImpl<
        _$WardrobeResaleUpdateListingRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeResaleUpdateListingRequestImplToJson(this);
  }
}

abstract class _WardrobeResaleUpdateListingRequest
    implements WardrobeResaleUpdateListingRequest {
  const factory _WardrobeResaleUpdateListingRequest({
    final String? title,
    final String? description,
    final String? customDescription,
    final String? platform,
    final String? listingUrl,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? listingDate,
    final int? minPriceMinor,
  }) = _$WardrobeResaleUpdateListingRequestImpl;

  factory _WardrobeResaleUpdateListingRequest.fromJson(
    Map<String, dynamic> json,
  ) = _$WardrobeResaleUpdateListingRequestImpl.fromJson;

  @override
  String? get title;
  @override
  String? get description;
  @override
  String? get customDescription;
  @override
  String? get platform;
  @override
  String? get listingUrl;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get listingDate;
  @override
  int? get minPriceMinor;

  /// Create a copy of WardrobeResaleUpdateListingRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeResaleUpdateListingRequestImplCopyWith<
    _$WardrobeResaleUpdateListingRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeResaleReducePriceRequest _$WardrobeResaleReducePriceRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeResaleReducePriceRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeResaleReducePriceRequest {
  int get newAskingPriceMinor => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;

  /// Serializes this WardrobeResaleReducePriceRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeResaleReducePriceRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeResaleReducePriceRequestCopyWith<WardrobeResaleReducePriceRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeResaleReducePriceRequestCopyWith<$Res> {
  factory $WardrobeResaleReducePriceRequestCopyWith(
    WardrobeResaleReducePriceRequest value,
    $Res Function(WardrobeResaleReducePriceRequest) then,
  ) =
      _$WardrobeResaleReducePriceRequestCopyWithImpl<
        $Res,
        WardrobeResaleReducePriceRequest
      >;
  @useResult
  $Res call({int newAskingPriceMinor, String reason});
}

/// @nodoc
class _$WardrobeResaleReducePriceRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeResaleReducePriceRequest
>
    implements $WardrobeResaleReducePriceRequestCopyWith<$Res> {
  _$WardrobeResaleReducePriceRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeResaleReducePriceRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? newAskingPriceMinor = null, Object? reason = null}) {
    return _then(
      _value.copyWith(
            newAskingPriceMinor: null == newAskingPriceMinor
                ? _value.newAskingPriceMinor
                : newAskingPriceMinor // ignore: cast_nullable_to_non_nullable
                      as int,
            reason: null == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeResaleReducePriceRequestImplCopyWith<$Res>
    implements $WardrobeResaleReducePriceRequestCopyWith<$Res> {
  factory _$$WardrobeResaleReducePriceRequestImplCopyWith(
    _$WardrobeResaleReducePriceRequestImpl value,
    $Res Function(_$WardrobeResaleReducePriceRequestImpl) then,
  ) = __$$WardrobeResaleReducePriceRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int newAskingPriceMinor, String reason});
}

/// @nodoc
class __$$WardrobeResaleReducePriceRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeResaleReducePriceRequestCopyWithImpl<
          $Res,
          _$WardrobeResaleReducePriceRequestImpl
        >
    implements _$$WardrobeResaleReducePriceRequestImplCopyWith<$Res> {
  __$$WardrobeResaleReducePriceRequestImplCopyWithImpl(
    _$WardrobeResaleReducePriceRequestImpl _value,
    $Res Function(_$WardrobeResaleReducePriceRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeResaleReducePriceRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? newAskingPriceMinor = null, Object? reason = null}) {
    return _then(
      _$WardrobeResaleReducePriceRequestImpl(
        newAskingPriceMinor: null == newAskingPriceMinor
            ? _value.newAskingPriceMinor
            : newAskingPriceMinor // ignore: cast_nullable_to_non_nullable
                  as int,
        reason: null == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeResaleReducePriceRequestImpl
    implements _WardrobeResaleReducePriceRequest {
  const _$WardrobeResaleReducePriceRequestImpl({
    required this.newAskingPriceMinor,
    required this.reason,
  });

  factory _$WardrobeResaleReducePriceRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeResaleReducePriceRequestImplFromJson(json);

  @override
  final int newAskingPriceMinor;
  @override
  final String reason;

  @override
  String toString() {
    return 'WardrobeResaleReducePriceRequest(newAskingPriceMinor: $newAskingPriceMinor, reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeResaleReducePriceRequestImpl &&
            (identical(other.newAskingPriceMinor, newAskingPriceMinor) ||
                other.newAskingPriceMinor == newAskingPriceMinor) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, newAskingPriceMinor, reason);

  /// Create a copy of WardrobeResaleReducePriceRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeResaleReducePriceRequestImplCopyWith<
    _$WardrobeResaleReducePriceRequestImpl
  >
  get copyWith =>
      __$$WardrobeResaleReducePriceRequestImplCopyWithImpl<
        _$WardrobeResaleReducePriceRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeResaleReducePriceRequestImplToJson(this);
  }
}

abstract class _WardrobeResaleReducePriceRequest
    implements WardrobeResaleReducePriceRequest {
  const factory _WardrobeResaleReducePriceRequest({
    required final int newAskingPriceMinor,
    required final String reason,
  }) = _$WardrobeResaleReducePriceRequestImpl;

  factory _WardrobeResaleReducePriceRequest.fromJson(
    Map<String, dynamic> json,
  ) = _$WardrobeResaleReducePriceRequestImpl.fromJson;

  @override
  int get newAskingPriceMinor;
  @override
  String get reason;

  /// Create a copy of WardrobeResaleReducePriceRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeResaleReducePriceRequestImplCopyWith<
    _$WardrobeResaleReducePriceRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeResaleMarkSoldRequest _$WardrobeResaleMarkSoldRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeResaleMarkSoldRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeResaleMarkSoldRequest {
  int get salePriceMinor => throw _privateConstructorUsedError;
  int get feesMinor => throw _privateConstructorUsedError;
  int get shippingMinor => throw _privateConstructorUsedError;
  String get buyer => throw _privateConstructorUsedError;
  String get tracking => throw _privateConstructorUsedError;
  String get paymentStatus => throw _privateConstructorUsedError;
  bool get forceSell => throw _privateConstructorUsedError;
  String? get actorId => throw _privateConstructorUsedError;

  /// Serializes this WardrobeResaleMarkSoldRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeResaleMarkSoldRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeResaleMarkSoldRequestCopyWith<WardrobeResaleMarkSoldRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeResaleMarkSoldRequestCopyWith<$Res> {
  factory $WardrobeResaleMarkSoldRequestCopyWith(
    WardrobeResaleMarkSoldRequest value,
    $Res Function(WardrobeResaleMarkSoldRequest) then,
  ) =
      _$WardrobeResaleMarkSoldRequestCopyWithImpl<
        $Res,
        WardrobeResaleMarkSoldRequest
      >;
  @useResult
  $Res call({
    int salePriceMinor,
    int feesMinor,
    int shippingMinor,
    String buyer,
    String tracking,
    String paymentStatus,
    bool forceSell,
    String? actorId,
  });
}

/// @nodoc
class _$WardrobeResaleMarkSoldRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeResaleMarkSoldRequest
>
    implements $WardrobeResaleMarkSoldRequestCopyWith<$Res> {
  _$WardrobeResaleMarkSoldRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeResaleMarkSoldRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? salePriceMinor = null,
    Object? feesMinor = null,
    Object? shippingMinor = null,
    Object? buyer = null,
    Object? tracking = null,
    Object? paymentStatus = null,
    Object? forceSell = null,
    Object? actorId = freezed,
  }) {
    return _then(
      _value.copyWith(
            salePriceMinor: null == salePriceMinor
                ? _value.salePriceMinor
                : salePriceMinor // ignore: cast_nullable_to_non_nullable
                      as int,
            feesMinor: null == feesMinor
                ? _value.feesMinor
                : feesMinor // ignore: cast_nullable_to_non_nullable
                      as int,
            shippingMinor: null == shippingMinor
                ? _value.shippingMinor
                : shippingMinor // ignore: cast_nullable_to_non_nullable
                      as int,
            buyer: null == buyer
                ? _value.buyer
                : buyer // ignore: cast_nullable_to_non_nullable
                      as String,
            tracking: null == tracking
                ? _value.tracking
                : tracking // ignore: cast_nullable_to_non_nullable
                      as String,
            paymentStatus: null == paymentStatus
                ? _value.paymentStatus
                : paymentStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            forceSell: null == forceSell
                ? _value.forceSell
                : forceSell // ignore: cast_nullable_to_non_nullable
                      as bool,
            actorId: freezed == actorId
                ? _value.actorId
                : actorId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeResaleMarkSoldRequestImplCopyWith<$Res>
    implements $WardrobeResaleMarkSoldRequestCopyWith<$Res> {
  factory _$$WardrobeResaleMarkSoldRequestImplCopyWith(
    _$WardrobeResaleMarkSoldRequestImpl value,
    $Res Function(_$WardrobeResaleMarkSoldRequestImpl) then,
  ) = __$$WardrobeResaleMarkSoldRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int salePriceMinor,
    int feesMinor,
    int shippingMinor,
    String buyer,
    String tracking,
    String paymentStatus,
    bool forceSell,
    String? actorId,
  });
}

/// @nodoc
class __$$WardrobeResaleMarkSoldRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeResaleMarkSoldRequestCopyWithImpl<
          $Res,
          _$WardrobeResaleMarkSoldRequestImpl
        >
    implements _$$WardrobeResaleMarkSoldRequestImplCopyWith<$Res> {
  __$$WardrobeResaleMarkSoldRequestImplCopyWithImpl(
    _$WardrobeResaleMarkSoldRequestImpl _value,
    $Res Function(_$WardrobeResaleMarkSoldRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeResaleMarkSoldRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? salePriceMinor = null,
    Object? feesMinor = null,
    Object? shippingMinor = null,
    Object? buyer = null,
    Object? tracking = null,
    Object? paymentStatus = null,
    Object? forceSell = null,
    Object? actorId = freezed,
  }) {
    return _then(
      _$WardrobeResaleMarkSoldRequestImpl(
        salePriceMinor: null == salePriceMinor
            ? _value.salePriceMinor
            : salePriceMinor // ignore: cast_nullable_to_non_nullable
                  as int,
        feesMinor: null == feesMinor
            ? _value.feesMinor
            : feesMinor // ignore: cast_nullable_to_non_nullable
                  as int,
        shippingMinor: null == shippingMinor
            ? _value.shippingMinor
            : shippingMinor // ignore: cast_nullable_to_non_nullable
                  as int,
        buyer: null == buyer
            ? _value.buyer
            : buyer // ignore: cast_nullable_to_non_nullable
                  as String,
        tracking: null == tracking
            ? _value.tracking
            : tracking // ignore: cast_nullable_to_non_nullable
                  as String,
        paymentStatus: null == paymentStatus
            ? _value.paymentStatus
            : paymentStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        forceSell: null == forceSell
            ? _value.forceSell
            : forceSell // ignore: cast_nullable_to_non_nullable
                  as bool,
        actorId: freezed == actorId
            ? _value.actorId
            : actorId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeResaleMarkSoldRequestImpl
    implements _WardrobeResaleMarkSoldRequest {
  const _$WardrobeResaleMarkSoldRequestImpl({
    required this.salePriceMinor,
    this.feesMinor = 0,
    this.shippingMinor = 0,
    this.buyer = '',
    this.tracking = '',
    this.paymentStatus = '',
    this.forceSell = false,
    this.actorId,
  });

  factory _$WardrobeResaleMarkSoldRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeResaleMarkSoldRequestImplFromJson(json);

  @override
  final int salePriceMinor;
  @override
  @JsonKey()
  final int feesMinor;
  @override
  @JsonKey()
  final int shippingMinor;
  @override
  @JsonKey()
  final String buyer;
  @override
  @JsonKey()
  final String tracking;
  @override
  @JsonKey()
  final String paymentStatus;
  @override
  @JsonKey()
  final bool forceSell;
  @override
  final String? actorId;

  @override
  String toString() {
    return 'WardrobeResaleMarkSoldRequest(salePriceMinor: $salePriceMinor, feesMinor: $feesMinor, shippingMinor: $shippingMinor, buyer: $buyer, tracking: $tracking, paymentStatus: $paymentStatus, forceSell: $forceSell, actorId: $actorId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeResaleMarkSoldRequestImpl &&
            (identical(other.salePriceMinor, salePriceMinor) ||
                other.salePriceMinor == salePriceMinor) &&
            (identical(other.feesMinor, feesMinor) ||
                other.feesMinor == feesMinor) &&
            (identical(other.shippingMinor, shippingMinor) ||
                other.shippingMinor == shippingMinor) &&
            (identical(other.buyer, buyer) || other.buyer == buyer) &&
            (identical(other.tracking, tracking) ||
                other.tracking == tracking) &&
            (identical(other.paymentStatus, paymentStatus) ||
                other.paymentStatus == paymentStatus) &&
            (identical(other.forceSell, forceSell) ||
                other.forceSell == forceSell) &&
            (identical(other.actorId, actorId) || other.actorId == actorId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    salePriceMinor,
    feesMinor,
    shippingMinor,
    buyer,
    tracking,
    paymentStatus,
    forceSell,
    actorId,
  );

  /// Create a copy of WardrobeResaleMarkSoldRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeResaleMarkSoldRequestImplCopyWith<
    _$WardrobeResaleMarkSoldRequestImpl
  >
  get copyWith =>
      __$$WardrobeResaleMarkSoldRequestImplCopyWithImpl<
        _$WardrobeResaleMarkSoldRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeResaleMarkSoldRequestImplToJson(this);
  }
}

abstract class _WardrobeResaleMarkSoldRequest
    implements WardrobeResaleMarkSoldRequest {
  const factory _WardrobeResaleMarkSoldRequest({
    required final int salePriceMinor,
    final int feesMinor,
    final int shippingMinor,
    final String buyer,
    final String tracking,
    final String paymentStatus,
    final bool forceSell,
    final String? actorId,
  }) = _$WardrobeResaleMarkSoldRequestImpl;

  factory _WardrobeResaleMarkSoldRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeResaleMarkSoldRequestImpl.fromJson;

  @override
  int get salePriceMinor;
  @override
  int get feesMinor;
  @override
  int get shippingMinor;
  @override
  String get buyer;
  @override
  String get tracking;
  @override
  String get paymentStatus;
  @override
  bool get forceSell;
  @override
  String? get actorId;

  /// Create a copy of WardrobeResaleMarkSoldRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeResaleMarkSoldRequestImplCopyWith<
    _$WardrobeResaleMarkSoldRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeResaleWarning _$WardrobeResaleWarningFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeResaleWarning.fromJson(json);
}

/// @nodoc
mixin _$WardrobeResaleWarning {
  String get code => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  int? get netMinor => throw _privateConstructorUsedError;
  int? get minMinor => throw _privateConstructorUsedError;

  /// Serializes this WardrobeResaleWarning to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeResaleWarning
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeResaleWarningCopyWith<WardrobeResaleWarning> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeResaleWarningCopyWith<$Res> {
  factory $WardrobeResaleWarningCopyWith(
    WardrobeResaleWarning value,
    $Res Function(WardrobeResaleWarning) then,
  ) = _$WardrobeResaleWarningCopyWithImpl<$Res, WardrobeResaleWarning>;
  @useResult
  $Res call({String code, String message, int? netMinor, int? minMinor});
}

/// @nodoc
class _$WardrobeResaleWarningCopyWithImpl<
  $Res,
  $Val extends WardrobeResaleWarning
>
    implements $WardrobeResaleWarningCopyWith<$Res> {
  _$WardrobeResaleWarningCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeResaleWarning
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? message = null,
    Object? netMinor = freezed,
    Object? minMinor = freezed,
  }) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            netMinor: freezed == netMinor
                ? _value.netMinor
                : netMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            minMinor: freezed == minMinor
                ? _value.minMinor
                : minMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeResaleWarningImplCopyWith<$Res>
    implements $WardrobeResaleWarningCopyWith<$Res> {
  factory _$$WardrobeResaleWarningImplCopyWith(
    _$WardrobeResaleWarningImpl value,
    $Res Function(_$WardrobeResaleWarningImpl) then,
  ) = __$$WardrobeResaleWarningImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String code, String message, int? netMinor, int? minMinor});
}

/// @nodoc
class __$$WardrobeResaleWarningImplCopyWithImpl<$Res>
    extends
        _$WardrobeResaleWarningCopyWithImpl<$Res, _$WardrobeResaleWarningImpl>
    implements _$$WardrobeResaleWarningImplCopyWith<$Res> {
  __$$WardrobeResaleWarningImplCopyWithImpl(
    _$WardrobeResaleWarningImpl _value,
    $Res Function(_$WardrobeResaleWarningImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeResaleWarning
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? message = null,
    Object? netMinor = freezed,
    Object? minMinor = freezed,
  }) {
    return _then(
      _$WardrobeResaleWarningImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        netMinor: freezed == netMinor
            ? _value.netMinor
            : netMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        minMinor: freezed == minMinor
            ? _value.minMinor
            : minMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeResaleWarningImpl implements _WardrobeResaleWarning {
  const _$WardrobeResaleWarningImpl({
    required this.code,
    required this.message,
    this.netMinor,
    this.minMinor,
  });

  factory _$WardrobeResaleWarningImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeResaleWarningImplFromJson(json);

  @override
  final String code;
  @override
  final String message;
  @override
  final int? netMinor;
  @override
  final int? minMinor;

  @override
  String toString() {
    return 'WardrobeResaleWarning(code: $code, message: $message, netMinor: $netMinor, minMinor: $minMinor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeResaleWarningImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.netMinor, netMinor) ||
                other.netMinor == netMinor) &&
            (identical(other.minMinor, minMinor) ||
                other.minMinor == minMinor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, code, message, netMinor, minMinor);

  /// Create a copy of WardrobeResaleWarning
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeResaleWarningImplCopyWith<_$WardrobeResaleWarningImpl>
  get copyWith =>
      __$$WardrobeResaleWarningImplCopyWithImpl<_$WardrobeResaleWarningImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeResaleWarningImplToJson(this);
  }
}

abstract class _WardrobeResaleWarning implements WardrobeResaleWarning {
  const factory _WardrobeResaleWarning({
    required final String code,
    required final String message,
    final int? netMinor,
    final int? minMinor,
  }) = _$WardrobeResaleWarningImpl;

  factory _WardrobeResaleWarning.fromJson(Map<String, dynamic> json) =
      _$WardrobeResaleWarningImpl.fromJson;

  @override
  String get code;
  @override
  String get message;
  @override
  int? get netMinor;
  @override
  int? get minMinor;

  /// Create a copy of WardrobeResaleWarning
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeResaleWarningImplCopyWith<_$WardrobeResaleWarningImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeResaleMarkSoldResponse _$WardrobeResaleMarkSoldResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeResaleMarkSoldResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeResaleMarkSoldResponse {
  WardrobeResaleListing? get listing => throw _privateConstructorUsedError;
  List<WardrobeResaleWarning> get warnings =>
      throw _privateConstructorUsedError;

  /// Serializes this WardrobeResaleMarkSoldResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeResaleMarkSoldResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeResaleMarkSoldResponseCopyWith<WardrobeResaleMarkSoldResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeResaleMarkSoldResponseCopyWith<$Res> {
  factory $WardrobeResaleMarkSoldResponseCopyWith(
    WardrobeResaleMarkSoldResponse value,
    $Res Function(WardrobeResaleMarkSoldResponse) then,
  ) =
      _$WardrobeResaleMarkSoldResponseCopyWithImpl<
        $Res,
        WardrobeResaleMarkSoldResponse
      >;
  @useResult
  $Res call({
    WardrobeResaleListing? listing,
    List<WardrobeResaleWarning> warnings,
  });

  $WardrobeResaleListingCopyWith<$Res>? get listing;
}

/// @nodoc
class _$WardrobeResaleMarkSoldResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeResaleMarkSoldResponse
>
    implements $WardrobeResaleMarkSoldResponseCopyWith<$Res> {
  _$WardrobeResaleMarkSoldResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeResaleMarkSoldResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? listing = freezed, Object? warnings = null}) {
    return _then(
      _value.copyWith(
            listing: freezed == listing
                ? _value.listing
                : listing // ignore: cast_nullable_to_non_nullable
                      as WardrobeResaleListing?,
            warnings: null == warnings
                ? _value.warnings
                : warnings // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeResaleWarning>,
          )
          as $Val,
    );
  }

  /// Create a copy of WardrobeResaleMarkSoldResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeResaleListingCopyWith<$Res>? get listing {
    if (_value.listing == null) {
      return null;
    }

    return $WardrobeResaleListingCopyWith<$Res>(_value.listing!, (value) {
      return _then(_value.copyWith(listing: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WardrobeResaleMarkSoldResponseImplCopyWith<$Res>
    implements $WardrobeResaleMarkSoldResponseCopyWith<$Res> {
  factory _$$WardrobeResaleMarkSoldResponseImplCopyWith(
    _$WardrobeResaleMarkSoldResponseImpl value,
    $Res Function(_$WardrobeResaleMarkSoldResponseImpl) then,
  ) = __$$WardrobeResaleMarkSoldResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    WardrobeResaleListing? listing,
    List<WardrobeResaleWarning> warnings,
  });

  @override
  $WardrobeResaleListingCopyWith<$Res>? get listing;
}

/// @nodoc
class __$$WardrobeResaleMarkSoldResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeResaleMarkSoldResponseCopyWithImpl<
          $Res,
          _$WardrobeResaleMarkSoldResponseImpl
        >
    implements _$$WardrobeResaleMarkSoldResponseImplCopyWith<$Res> {
  __$$WardrobeResaleMarkSoldResponseImplCopyWithImpl(
    _$WardrobeResaleMarkSoldResponseImpl _value,
    $Res Function(_$WardrobeResaleMarkSoldResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeResaleMarkSoldResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? listing = freezed, Object? warnings = null}) {
    return _then(
      _$WardrobeResaleMarkSoldResponseImpl(
        listing: freezed == listing
            ? _value.listing
            : listing // ignore: cast_nullable_to_non_nullable
                  as WardrobeResaleListing?,
        warnings: null == warnings
            ? _value._warnings
            : warnings // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeResaleWarning>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeResaleMarkSoldResponseImpl
    implements _WardrobeResaleMarkSoldResponse {
  const _$WardrobeResaleMarkSoldResponseImpl({
    this.listing,
    final List<WardrobeResaleWarning> warnings =
        const <WardrobeResaleWarning>[],
  }) : _warnings = warnings;

  factory _$WardrobeResaleMarkSoldResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeResaleMarkSoldResponseImplFromJson(json);

  @override
  final WardrobeResaleListing? listing;
  final List<WardrobeResaleWarning> _warnings;
  @override
  @JsonKey()
  List<WardrobeResaleWarning> get warnings {
    if (_warnings is EqualUnmodifiableListView) return _warnings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_warnings);
  }

  @override
  String toString() {
    return 'WardrobeResaleMarkSoldResponse(listing: $listing, warnings: $warnings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeResaleMarkSoldResponseImpl &&
            (identical(other.listing, listing) || other.listing == listing) &&
            const DeepCollectionEquality().equals(other._warnings, _warnings));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    listing,
    const DeepCollectionEquality().hash(_warnings),
  );

  /// Create a copy of WardrobeResaleMarkSoldResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeResaleMarkSoldResponseImplCopyWith<
    _$WardrobeResaleMarkSoldResponseImpl
  >
  get copyWith =>
      __$$WardrobeResaleMarkSoldResponseImplCopyWithImpl<
        _$WardrobeResaleMarkSoldResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeResaleMarkSoldResponseImplToJson(this);
  }
}

abstract class _WardrobeResaleMarkSoldResponse
    implements WardrobeResaleMarkSoldResponse {
  const factory _WardrobeResaleMarkSoldResponse({
    final WardrobeResaleListing? listing,
    final List<WardrobeResaleWarning> warnings,
  }) = _$WardrobeResaleMarkSoldResponseImpl;

  factory _WardrobeResaleMarkSoldResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeResaleMarkSoldResponseImpl.fromJson;

  @override
  WardrobeResaleListing? get listing;
  @override
  List<WardrobeResaleWarning> get warnings;

  /// Create a copy of WardrobeResaleMarkSoldResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeResaleMarkSoldResponseImplCopyWith<
    _$WardrobeResaleMarkSoldResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeResaleAddPhotoRequest _$WardrobeResaleAddPhotoRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeResaleAddPhotoRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeResaleAddPhotoRequest {
  String get photoMetaId => throw _privateConstructorUsedError;

  /// Serializes this WardrobeResaleAddPhotoRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeResaleAddPhotoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeResaleAddPhotoRequestCopyWith<WardrobeResaleAddPhotoRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeResaleAddPhotoRequestCopyWith<$Res> {
  factory $WardrobeResaleAddPhotoRequestCopyWith(
    WardrobeResaleAddPhotoRequest value,
    $Res Function(WardrobeResaleAddPhotoRequest) then,
  ) =
      _$WardrobeResaleAddPhotoRequestCopyWithImpl<
        $Res,
        WardrobeResaleAddPhotoRequest
      >;
  @useResult
  $Res call({String photoMetaId});
}

/// @nodoc
class _$WardrobeResaleAddPhotoRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeResaleAddPhotoRequest
>
    implements $WardrobeResaleAddPhotoRequestCopyWith<$Res> {
  _$WardrobeResaleAddPhotoRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeResaleAddPhotoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? photoMetaId = null}) {
    return _then(
      _value.copyWith(
            photoMetaId: null == photoMetaId
                ? _value.photoMetaId
                : photoMetaId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeResaleAddPhotoRequestImplCopyWith<$Res>
    implements $WardrobeResaleAddPhotoRequestCopyWith<$Res> {
  factory _$$WardrobeResaleAddPhotoRequestImplCopyWith(
    _$WardrobeResaleAddPhotoRequestImpl value,
    $Res Function(_$WardrobeResaleAddPhotoRequestImpl) then,
  ) = __$$WardrobeResaleAddPhotoRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String photoMetaId});
}

/// @nodoc
class __$$WardrobeResaleAddPhotoRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeResaleAddPhotoRequestCopyWithImpl<
          $Res,
          _$WardrobeResaleAddPhotoRequestImpl
        >
    implements _$$WardrobeResaleAddPhotoRequestImplCopyWith<$Res> {
  __$$WardrobeResaleAddPhotoRequestImplCopyWithImpl(
    _$WardrobeResaleAddPhotoRequestImpl _value,
    $Res Function(_$WardrobeResaleAddPhotoRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeResaleAddPhotoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? photoMetaId = null}) {
    return _then(
      _$WardrobeResaleAddPhotoRequestImpl(
        photoMetaId: null == photoMetaId
            ? _value.photoMetaId
            : photoMetaId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeResaleAddPhotoRequestImpl
    implements _WardrobeResaleAddPhotoRequest {
  const _$WardrobeResaleAddPhotoRequestImpl({required this.photoMetaId});

  factory _$WardrobeResaleAddPhotoRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeResaleAddPhotoRequestImplFromJson(json);

  @override
  final String photoMetaId;

  @override
  String toString() {
    return 'WardrobeResaleAddPhotoRequest(photoMetaId: $photoMetaId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeResaleAddPhotoRequestImpl &&
            (identical(other.photoMetaId, photoMetaId) ||
                other.photoMetaId == photoMetaId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, photoMetaId);

  /// Create a copy of WardrobeResaleAddPhotoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeResaleAddPhotoRequestImplCopyWith<
    _$WardrobeResaleAddPhotoRequestImpl
  >
  get copyWith =>
      __$$WardrobeResaleAddPhotoRequestImplCopyWithImpl<
        _$WardrobeResaleAddPhotoRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeResaleAddPhotoRequestImplToJson(this);
  }
}

abstract class _WardrobeResaleAddPhotoRequest
    implements WardrobeResaleAddPhotoRequest {
  const factory _WardrobeResaleAddPhotoRequest({
    required final String photoMetaId,
  }) = _$WardrobeResaleAddPhotoRequestImpl;

  factory _WardrobeResaleAddPhotoRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeResaleAddPhotoRequestImpl.fromJson;

  @override
  String get photoMetaId;

  /// Create a copy of WardrobeResaleAddPhotoRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeResaleAddPhotoRequestImplCopyWith<
    _$WardrobeResaleAddPhotoRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeDedupCompareRequest _$WardrobeDedupCompareRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeDedupCompareRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeDedupCompareRequest {
  String get itemId => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;
  String get productCode => throw _privateConstructorUsedError;
  String get barcode => throw _privateConstructorUsedError;

  /// Serializes this WardrobeDedupCompareRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeDedupCompareRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeDedupCompareRequestCopyWith<WardrobeDedupCompareRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeDedupCompareRequestCopyWith<$Res> {
  factory $WardrobeDedupCompareRequestCopyWith(
    WardrobeDedupCompareRequest value,
    $Res Function(WardrobeDedupCompareRequest) then,
  ) =
      _$WardrobeDedupCompareRequestCopyWithImpl<
        $Res,
        WardrobeDedupCompareRequest
      >;
  @useResult
  $Res call({String itemId, String url, String productCode, String barcode});
}

/// @nodoc
class _$WardrobeDedupCompareRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeDedupCompareRequest
>
    implements $WardrobeDedupCompareRequestCopyWith<$Res> {
  _$WardrobeDedupCompareRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeDedupCompareRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? url = null,
    Object? productCode = null,
    Object? barcode = null,
  }) {
    return _then(
      _value.copyWith(
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
            productCode: null == productCode
                ? _value.productCode
                : productCode // ignore: cast_nullable_to_non_nullable
                      as String,
            barcode: null == barcode
                ? _value.barcode
                : barcode // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeDedupCompareRequestImplCopyWith<$Res>
    implements $WardrobeDedupCompareRequestCopyWith<$Res> {
  factory _$$WardrobeDedupCompareRequestImplCopyWith(
    _$WardrobeDedupCompareRequestImpl value,
    $Res Function(_$WardrobeDedupCompareRequestImpl) then,
  ) = __$$WardrobeDedupCompareRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String itemId, String url, String productCode, String barcode});
}

/// @nodoc
class __$$WardrobeDedupCompareRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeDedupCompareRequestCopyWithImpl<
          $Res,
          _$WardrobeDedupCompareRequestImpl
        >
    implements _$$WardrobeDedupCompareRequestImplCopyWith<$Res> {
  __$$WardrobeDedupCompareRequestImplCopyWithImpl(
    _$WardrobeDedupCompareRequestImpl _value,
    $Res Function(_$WardrobeDedupCompareRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeDedupCompareRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? url = null,
    Object? productCode = null,
    Object? barcode = null,
  }) {
    return _then(
      _$WardrobeDedupCompareRequestImpl(
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        productCode: null == productCode
            ? _value.productCode
            : productCode // ignore: cast_nullable_to_non_nullable
                  as String,
        barcode: null == barcode
            ? _value.barcode
            : barcode // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeDedupCompareRequestImpl
    implements _WardrobeDedupCompareRequest {
  const _$WardrobeDedupCompareRequestImpl({
    required this.itemId,
    this.url = '',
    this.productCode = '',
    this.barcode = '',
  });

  factory _$WardrobeDedupCompareRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeDedupCompareRequestImplFromJson(json);

  @override
  final String itemId;
  @override
  @JsonKey()
  final String url;
  @override
  @JsonKey()
  final String productCode;
  @override
  @JsonKey()
  final String barcode;

  @override
  String toString() {
    return 'WardrobeDedupCompareRequest(itemId: $itemId, url: $url, productCode: $productCode, barcode: $barcode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeDedupCompareRequestImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.productCode, productCode) ||
                other.productCode == productCode) &&
            (identical(other.barcode, barcode) || other.barcode == barcode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, itemId, url, productCode, barcode);

  /// Create a copy of WardrobeDedupCompareRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeDedupCompareRequestImplCopyWith<_$WardrobeDedupCompareRequestImpl>
  get copyWith =>
      __$$WardrobeDedupCompareRequestImplCopyWithImpl<
        _$WardrobeDedupCompareRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeDedupCompareRequestImplToJson(this);
  }
}

abstract class _WardrobeDedupCompareRequest
    implements WardrobeDedupCompareRequest {
  const factory _WardrobeDedupCompareRequest({
    required final String itemId,
    final String url,
    final String productCode,
    final String barcode,
  }) = _$WardrobeDedupCompareRequestImpl;

  factory _WardrobeDedupCompareRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeDedupCompareRequestImpl.fromJson;

  @override
  String get itemId;
  @override
  String get url;
  @override
  String get productCode;
  @override
  String get barcode;

  /// Create a copy of WardrobeDedupCompareRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeDedupCompareRequestImplCopyWith<_$WardrobeDedupCompareRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeDedupEvidence _$WardrobeDedupEvidenceFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeDedupEvidence.fromJson(json);
}

/// @nodoc
mixin _$WardrobeDedupEvidence {
  String get key => throw _privateConstructorUsedError;
  String get canonical => throw _privateConstructorUsedError;
  String get onSource => throw _privateConstructorUsedError;
  String get onMatch => throw _privateConstructorUsedError;

  /// Serializes this WardrobeDedupEvidence to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeDedupEvidence
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeDedupEvidenceCopyWith<WardrobeDedupEvidence> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeDedupEvidenceCopyWith<$Res> {
  factory $WardrobeDedupEvidenceCopyWith(
    WardrobeDedupEvidence value,
    $Res Function(WardrobeDedupEvidence) then,
  ) = _$WardrobeDedupEvidenceCopyWithImpl<$Res, WardrobeDedupEvidence>;
  @useResult
  $Res call({String key, String canonical, String onSource, String onMatch});
}

/// @nodoc
class _$WardrobeDedupEvidenceCopyWithImpl<
  $Res,
  $Val extends WardrobeDedupEvidence
>
    implements $WardrobeDedupEvidenceCopyWith<$Res> {
  _$WardrobeDedupEvidenceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeDedupEvidence
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? canonical = null,
    Object? onSource = null,
    Object? onMatch = null,
  }) {
    return _then(
      _value.copyWith(
            key: null == key
                ? _value.key
                : key // ignore: cast_nullable_to_non_nullable
                      as String,
            canonical: null == canonical
                ? _value.canonical
                : canonical // ignore: cast_nullable_to_non_nullable
                      as String,
            onSource: null == onSource
                ? _value.onSource
                : onSource // ignore: cast_nullable_to_non_nullable
                      as String,
            onMatch: null == onMatch
                ? _value.onMatch
                : onMatch // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeDedupEvidenceImplCopyWith<$Res>
    implements $WardrobeDedupEvidenceCopyWith<$Res> {
  factory _$$WardrobeDedupEvidenceImplCopyWith(
    _$WardrobeDedupEvidenceImpl value,
    $Res Function(_$WardrobeDedupEvidenceImpl) then,
  ) = __$$WardrobeDedupEvidenceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String key, String canonical, String onSource, String onMatch});
}

/// @nodoc
class __$$WardrobeDedupEvidenceImplCopyWithImpl<$Res>
    extends
        _$WardrobeDedupEvidenceCopyWithImpl<$Res, _$WardrobeDedupEvidenceImpl>
    implements _$$WardrobeDedupEvidenceImplCopyWith<$Res> {
  __$$WardrobeDedupEvidenceImplCopyWithImpl(
    _$WardrobeDedupEvidenceImpl _value,
    $Res Function(_$WardrobeDedupEvidenceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeDedupEvidence
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? canonical = null,
    Object? onSource = null,
    Object? onMatch = null,
  }) {
    return _then(
      _$WardrobeDedupEvidenceImpl(
        key: null == key
            ? _value.key
            : key // ignore: cast_nullable_to_non_nullable
                  as String,
        canonical: null == canonical
            ? _value.canonical
            : canonical // ignore: cast_nullable_to_non_nullable
                  as String,
        onSource: null == onSource
            ? _value.onSource
            : onSource // ignore: cast_nullable_to_non_nullable
                  as String,
        onMatch: null == onMatch
            ? _value.onMatch
            : onMatch // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeDedupEvidenceImpl implements _WardrobeDedupEvidence {
  const _$WardrobeDedupEvidenceImpl({
    required this.key,
    required this.canonical,
    required this.onSource,
    required this.onMatch,
  });

  factory _$WardrobeDedupEvidenceImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeDedupEvidenceImplFromJson(json);

  @override
  final String key;
  @override
  final String canonical;
  @override
  final String onSource;
  @override
  final String onMatch;

  @override
  String toString() {
    return 'WardrobeDedupEvidence(key: $key, canonical: $canonical, onSource: $onSource, onMatch: $onMatch)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeDedupEvidenceImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.canonical, canonical) ||
                other.canonical == canonical) &&
            (identical(other.onSource, onSource) ||
                other.onSource == onSource) &&
            (identical(other.onMatch, onMatch) || other.onMatch == onMatch));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, key, canonical, onSource, onMatch);

  /// Create a copy of WardrobeDedupEvidence
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeDedupEvidenceImplCopyWith<_$WardrobeDedupEvidenceImpl>
  get copyWith =>
      __$$WardrobeDedupEvidenceImplCopyWithImpl<_$WardrobeDedupEvidenceImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeDedupEvidenceImplToJson(this);
  }
}

abstract class _WardrobeDedupEvidence implements WardrobeDedupEvidence {
  const factory _WardrobeDedupEvidence({
    required final String key,
    required final String canonical,
    required final String onSource,
    required final String onMatch,
  }) = _$WardrobeDedupEvidenceImpl;

  factory _WardrobeDedupEvidence.fromJson(Map<String, dynamic> json) =
      _$WardrobeDedupEvidenceImpl.fromJson;

  @override
  String get key;
  @override
  String get canonical;
  @override
  String get onSource;
  @override
  String get onMatch;

  /// Create a copy of WardrobeDedupEvidence
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeDedupEvidenceImplCopyWith<_$WardrobeDedupEvidenceImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeDedupMatch _$WardrobeDedupMatchFromJson(Map<String, dynamic> json) {
  return _WardrobeDedupMatch.fromJson(json);
}

/// @nodoc
mixin _$WardrobeDedupMatch {
  String get signalKind => throw _privateConstructorUsedError;
  String get candidateId => throw _privateConstructorUsedError;
  String get candidateName => throw _privateConstructorUsedError;
  List<WardrobeDedupEvidence> get evidence =>
      throw _privateConstructorUsedError;
  bool get isDismissed => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get dismissedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get detectedAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeDedupMatch to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeDedupMatch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeDedupMatchCopyWith<WardrobeDedupMatch> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeDedupMatchCopyWith<$Res> {
  factory $WardrobeDedupMatchCopyWith(
    WardrobeDedupMatch value,
    $Res Function(WardrobeDedupMatch) then,
  ) = _$WardrobeDedupMatchCopyWithImpl<$Res, WardrobeDedupMatch>;
  @useResult
  $Res call({
    String signalKind,
    String candidateId,
    String candidateName,
    List<WardrobeDedupEvidence> evidence,
    bool isDismissed,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? dismissedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime detectedAt,
  });
}

/// @nodoc
class _$WardrobeDedupMatchCopyWithImpl<$Res, $Val extends WardrobeDedupMatch>
    implements $WardrobeDedupMatchCopyWith<$Res> {
  _$WardrobeDedupMatchCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeDedupMatch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? signalKind = null,
    Object? candidateId = null,
    Object? candidateName = null,
    Object? evidence = null,
    Object? isDismissed = null,
    Object? dismissedAt = freezed,
    Object? detectedAt = null,
  }) {
    return _then(
      _value.copyWith(
            signalKind: null == signalKind
                ? _value.signalKind
                : signalKind // ignore: cast_nullable_to_non_nullable
                      as String,
            candidateId: null == candidateId
                ? _value.candidateId
                : candidateId // ignore: cast_nullable_to_non_nullable
                      as String,
            candidateName: null == candidateName
                ? _value.candidateName
                : candidateName // ignore: cast_nullable_to_non_nullable
                      as String,
            evidence: null == evidence
                ? _value.evidence
                : evidence // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeDedupEvidence>,
            isDismissed: null == isDismissed
                ? _value.isDismissed
                : isDismissed // ignore: cast_nullable_to_non_nullable
                      as bool,
            dismissedAt: freezed == dismissedAt
                ? _value.dismissedAt
                : dismissedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            detectedAt: null == detectedAt
                ? _value.detectedAt
                : detectedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeDedupMatchImplCopyWith<$Res>
    implements $WardrobeDedupMatchCopyWith<$Res> {
  factory _$$WardrobeDedupMatchImplCopyWith(
    _$WardrobeDedupMatchImpl value,
    $Res Function(_$WardrobeDedupMatchImpl) then,
  ) = __$$WardrobeDedupMatchImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String signalKind,
    String candidateId,
    String candidateName,
    List<WardrobeDedupEvidence> evidence,
    bool isDismissed,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? dismissedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime detectedAt,
  });
}

/// @nodoc
class __$$WardrobeDedupMatchImplCopyWithImpl<$Res>
    extends _$WardrobeDedupMatchCopyWithImpl<$Res, _$WardrobeDedupMatchImpl>
    implements _$$WardrobeDedupMatchImplCopyWith<$Res> {
  __$$WardrobeDedupMatchImplCopyWithImpl(
    _$WardrobeDedupMatchImpl _value,
    $Res Function(_$WardrobeDedupMatchImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeDedupMatch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? signalKind = null,
    Object? candidateId = null,
    Object? candidateName = null,
    Object? evidence = null,
    Object? isDismissed = null,
    Object? dismissedAt = freezed,
    Object? detectedAt = null,
  }) {
    return _then(
      _$WardrobeDedupMatchImpl(
        signalKind: null == signalKind
            ? _value.signalKind
            : signalKind // ignore: cast_nullable_to_non_nullable
                  as String,
        candidateId: null == candidateId
            ? _value.candidateId
            : candidateId // ignore: cast_nullable_to_non_nullable
                  as String,
        candidateName: null == candidateName
            ? _value.candidateName
            : candidateName // ignore: cast_nullable_to_non_nullable
                  as String,
        evidence: null == evidence
            ? _value._evidence
            : evidence // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeDedupEvidence>,
        isDismissed: null == isDismissed
            ? _value.isDismissed
            : isDismissed // ignore: cast_nullable_to_non_nullable
                  as bool,
        dismissedAt: freezed == dismissedAt
            ? _value.dismissedAt
            : dismissedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        detectedAt: null == detectedAt
            ? _value.detectedAt
            : detectedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeDedupMatchImpl implements _WardrobeDedupMatch {
  const _$WardrobeDedupMatchImpl({
    this.signalKind = WardrobeDedupSignalKind.exact,
    required this.candidateId,
    required this.candidateName,
    final List<WardrobeDedupEvidence> evidence =
        const <WardrobeDedupEvidence>[],
    this.isDismissed = false,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.dismissedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.detectedAt,
  }) : _evidence = evidence;

  factory _$WardrobeDedupMatchImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeDedupMatchImplFromJson(json);

  @override
  @JsonKey()
  final String signalKind;
  @override
  final String candidateId;
  @override
  final String candidateName;
  final List<WardrobeDedupEvidence> _evidence;
  @override
  @JsonKey()
  List<WardrobeDedupEvidence> get evidence {
    if (_evidence is EqualUnmodifiableListView) return _evidence;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_evidence);
  }

  @override
  @JsonKey()
  final bool isDismissed;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? dismissedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime detectedAt;

  @override
  String toString() {
    return 'WardrobeDedupMatch(signalKind: $signalKind, candidateId: $candidateId, candidateName: $candidateName, evidence: $evidence, isDismissed: $isDismissed, dismissedAt: $dismissedAt, detectedAt: $detectedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeDedupMatchImpl &&
            (identical(other.signalKind, signalKind) ||
                other.signalKind == signalKind) &&
            (identical(other.candidateId, candidateId) ||
                other.candidateId == candidateId) &&
            (identical(other.candidateName, candidateName) ||
                other.candidateName == candidateName) &&
            const DeepCollectionEquality().equals(other._evidence, _evidence) &&
            (identical(other.isDismissed, isDismissed) ||
                other.isDismissed == isDismissed) &&
            (identical(other.dismissedAt, dismissedAt) ||
                other.dismissedAt == dismissedAt) &&
            (identical(other.detectedAt, detectedAt) ||
                other.detectedAt == detectedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    signalKind,
    candidateId,
    candidateName,
    const DeepCollectionEquality().hash(_evidence),
    isDismissed,
    dismissedAt,
    detectedAt,
  );

  /// Create a copy of WardrobeDedupMatch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeDedupMatchImplCopyWith<_$WardrobeDedupMatchImpl> get copyWith =>
      __$$WardrobeDedupMatchImplCopyWithImpl<_$WardrobeDedupMatchImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeDedupMatchImplToJson(this);
  }
}

abstract class _WardrobeDedupMatch implements WardrobeDedupMatch {
  const factory _WardrobeDedupMatch({
    final String signalKind,
    required final String candidateId,
    required final String candidateName,
    final List<WardrobeDedupEvidence> evidence,
    final bool isDismissed,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? dismissedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime detectedAt,
  }) = _$WardrobeDedupMatchImpl;

  factory _WardrobeDedupMatch.fromJson(Map<String, dynamic> json) =
      _$WardrobeDedupMatchImpl.fromJson;

  @override
  String get signalKind;
  @override
  String get candidateId;
  @override
  String get candidateName;
  @override
  List<WardrobeDedupEvidence> get evidence;
  @override
  bool get isDismissed;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get dismissedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get detectedAt;

  /// Create a copy of WardrobeDedupMatch
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeDedupMatchImplCopyWith<_$WardrobeDedupMatchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeDedupDismissRequest _$WardrobeDedupDismissRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeDedupDismissRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeDedupDismissRequest {
  String get sourceItemId => throw _privateConstructorUsedError;
  String get candidateItemId => throw _privateConstructorUsedError;
  String get signalKind => throw _privateConstructorUsedError;

  /// Serializes this WardrobeDedupDismissRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeDedupDismissRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeDedupDismissRequestCopyWith<WardrobeDedupDismissRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeDedupDismissRequestCopyWith<$Res> {
  factory $WardrobeDedupDismissRequestCopyWith(
    WardrobeDedupDismissRequest value,
    $Res Function(WardrobeDedupDismissRequest) then,
  ) =
      _$WardrobeDedupDismissRequestCopyWithImpl<
        $Res,
        WardrobeDedupDismissRequest
      >;
  @useResult
  $Res call({String sourceItemId, String candidateItemId, String signalKind});
}

/// @nodoc
class _$WardrobeDedupDismissRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeDedupDismissRequest
>
    implements $WardrobeDedupDismissRequestCopyWith<$Res> {
  _$WardrobeDedupDismissRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeDedupDismissRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sourceItemId = null,
    Object? candidateItemId = null,
    Object? signalKind = null,
  }) {
    return _then(
      _value.copyWith(
            sourceItemId: null == sourceItemId
                ? _value.sourceItemId
                : sourceItemId // ignore: cast_nullable_to_non_nullable
                      as String,
            candidateItemId: null == candidateItemId
                ? _value.candidateItemId
                : candidateItemId // ignore: cast_nullable_to_non_nullable
                      as String,
            signalKind: null == signalKind
                ? _value.signalKind
                : signalKind // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeDedupDismissRequestImplCopyWith<$Res>
    implements $WardrobeDedupDismissRequestCopyWith<$Res> {
  factory _$$WardrobeDedupDismissRequestImplCopyWith(
    _$WardrobeDedupDismissRequestImpl value,
    $Res Function(_$WardrobeDedupDismissRequestImpl) then,
  ) = __$$WardrobeDedupDismissRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String sourceItemId, String candidateItemId, String signalKind});
}

/// @nodoc
class __$$WardrobeDedupDismissRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeDedupDismissRequestCopyWithImpl<
          $Res,
          _$WardrobeDedupDismissRequestImpl
        >
    implements _$$WardrobeDedupDismissRequestImplCopyWith<$Res> {
  __$$WardrobeDedupDismissRequestImplCopyWithImpl(
    _$WardrobeDedupDismissRequestImpl _value,
    $Res Function(_$WardrobeDedupDismissRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeDedupDismissRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sourceItemId = null,
    Object? candidateItemId = null,
    Object? signalKind = null,
  }) {
    return _then(
      _$WardrobeDedupDismissRequestImpl(
        sourceItemId: null == sourceItemId
            ? _value.sourceItemId
            : sourceItemId // ignore: cast_nullable_to_non_nullable
                  as String,
        candidateItemId: null == candidateItemId
            ? _value.candidateItemId
            : candidateItemId // ignore: cast_nullable_to_non_nullable
                  as String,
        signalKind: null == signalKind
            ? _value.signalKind
            : signalKind // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeDedupDismissRequestImpl
    implements _WardrobeDedupDismissRequest {
  const _$WardrobeDedupDismissRequestImpl({
    required this.sourceItemId,
    required this.candidateItemId,
    this.signalKind = WardrobeDedupSignalKind.exact,
  });

  factory _$WardrobeDedupDismissRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeDedupDismissRequestImplFromJson(json);

  @override
  final String sourceItemId;
  @override
  final String candidateItemId;
  @override
  @JsonKey()
  final String signalKind;

  @override
  String toString() {
    return 'WardrobeDedupDismissRequest(sourceItemId: $sourceItemId, candidateItemId: $candidateItemId, signalKind: $signalKind)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeDedupDismissRequestImpl &&
            (identical(other.sourceItemId, sourceItemId) ||
                other.sourceItemId == sourceItemId) &&
            (identical(other.candidateItemId, candidateItemId) ||
                other.candidateItemId == candidateItemId) &&
            (identical(other.signalKind, signalKind) ||
                other.signalKind == signalKind));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, sourceItemId, candidateItemId, signalKind);

  /// Create a copy of WardrobeDedupDismissRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeDedupDismissRequestImplCopyWith<_$WardrobeDedupDismissRequestImpl>
  get copyWith =>
      __$$WardrobeDedupDismissRequestImplCopyWithImpl<
        _$WardrobeDedupDismissRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeDedupDismissRequestImplToJson(this);
  }
}

abstract class _WardrobeDedupDismissRequest
    implements WardrobeDedupDismissRequest {
  const factory _WardrobeDedupDismissRequest({
    required final String sourceItemId,
    required final String candidateItemId,
    final String signalKind,
  }) = _$WardrobeDedupDismissRequestImpl;

  factory _WardrobeDedupDismissRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeDedupDismissRequestImpl.fromJson;

  @override
  String get sourceItemId;
  @override
  String get candidateItemId;
  @override
  String get signalKind;

  /// Create a copy of WardrobeDedupDismissRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeDedupDismissRequestImplCopyWith<_$WardrobeDedupDismissRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeDedupFlagStatus _$WardrobeDedupFlagStatusFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeDedupFlagStatus.fromJson(json);
}

/// @nodoc
mixin _$WardrobeDedupFlagStatus {
  bool get enabled => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get lastMeasuredAt => throw _privateConstructorUsedError;
  double? get lastPrecision => throw _privateConstructorUsedError;
  double? get lastRecall => throw _privateConstructorUsedError;
  int? get lastCorpusSize => throw _privateConstructorUsedError;
  int? get lastThreshold => throw _privateConstructorUsedError;
  bool get qualifiesToEnable => throw _privateConstructorUsedError;

  /// Serializes this WardrobeDedupFlagStatus to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeDedupFlagStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeDedupFlagStatusCopyWith<WardrobeDedupFlagStatus> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeDedupFlagStatusCopyWith<$Res> {
  factory $WardrobeDedupFlagStatusCopyWith(
    WardrobeDedupFlagStatus value,
    $Res Function(WardrobeDedupFlagStatus) then,
  ) = _$WardrobeDedupFlagStatusCopyWithImpl<$Res, WardrobeDedupFlagStatus>;
  @useResult
  $Res call({
    bool enabled,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastMeasuredAt,
    double? lastPrecision,
    double? lastRecall,
    int? lastCorpusSize,
    int? lastThreshold,
    bool qualifiesToEnable,
  });
}

/// @nodoc
class _$WardrobeDedupFlagStatusCopyWithImpl<
  $Res,
  $Val extends WardrobeDedupFlagStatus
>
    implements $WardrobeDedupFlagStatusCopyWith<$Res> {
  _$WardrobeDedupFlagStatusCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeDedupFlagStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enabled = null,
    Object? lastMeasuredAt = freezed,
    Object? lastPrecision = freezed,
    Object? lastRecall = freezed,
    Object? lastCorpusSize = freezed,
    Object? lastThreshold = freezed,
    Object? qualifiesToEnable = null,
  }) {
    return _then(
      _value.copyWith(
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            lastMeasuredAt: freezed == lastMeasuredAt
                ? _value.lastMeasuredAt
                : lastMeasuredAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            lastPrecision: freezed == lastPrecision
                ? _value.lastPrecision
                : lastPrecision // ignore: cast_nullable_to_non_nullable
                      as double?,
            lastRecall: freezed == lastRecall
                ? _value.lastRecall
                : lastRecall // ignore: cast_nullable_to_non_nullable
                      as double?,
            lastCorpusSize: freezed == lastCorpusSize
                ? _value.lastCorpusSize
                : lastCorpusSize // ignore: cast_nullable_to_non_nullable
                      as int?,
            lastThreshold: freezed == lastThreshold
                ? _value.lastThreshold
                : lastThreshold // ignore: cast_nullable_to_non_nullable
                      as int?,
            qualifiesToEnable: null == qualifiesToEnable
                ? _value.qualifiesToEnable
                : qualifiesToEnable // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeDedupFlagStatusImplCopyWith<$Res>
    implements $WardrobeDedupFlagStatusCopyWith<$Res> {
  factory _$$WardrobeDedupFlagStatusImplCopyWith(
    _$WardrobeDedupFlagStatusImpl value,
    $Res Function(_$WardrobeDedupFlagStatusImpl) then,
  ) = __$$WardrobeDedupFlagStatusImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool enabled,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastMeasuredAt,
    double? lastPrecision,
    double? lastRecall,
    int? lastCorpusSize,
    int? lastThreshold,
    bool qualifiesToEnable,
  });
}

/// @nodoc
class __$$WardrobeDedupFlagStatusImplCopyWithImpl<$Res>
    extends
        _$WardrobeDedupFlagStatusCopyWithImpl<
          $Res,
          _$WardrobeDedupFlagStatusImpl
        >
    implements _$$WardrobeDedupFlagStatusImplCopyWith<$Res> {
  __$$WardrobeDedupFlagStatusImplCopyWithImpl(
    _$WardrobeDedupFlagStatusImpl _value,
    $Res Function(_$WardrobeDedupFlagStatusImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeDedupFlagStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enabled = null,
    Object? lastMeasuredAt = freezed,
    Object? lastPrecision = freezed,
    Object? lastRecall = freezed,
    Object? lastCorpusSize = freezed,
    Object? lastThreshold = freezed,
    Object? qualifiesToEnable = null,
  }) {
    return _then(
      _$WardrobeDedupFlagStatusImpl(
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        lastMeasuredAt: freezed == lastMeasuredAt
            ? _value.lastMeasuredAt
            : lastMeasuredAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        lastPrecision: freezed == lastPrecision
            ? _value.lastPrecision
            : lastPrecision // ignore: cast_nullable_to_non_nullable
                  as double?,
        lastRecall: freezed == lastRecall
            ? _value.lastRecall
            : lastRecall // ignore: cast_nullable_to_non_nullable
                  as double?,
        lastCorpusSize: freezed == lastCorpusSize
            ? _value.lastCorpusSize
            : lastCorpusSize // ignore: cast_nullable_to_non_nullable
                  as int?,
        lastThreshold: freezed == lastThreshold
            ? _value.lastThreshold
            : lastThreshold // ignore: cast_nullable_to_non_nullable
                  as int?,
        qualifiesToEnable: null == qualifiesToEnable
            ? _value.qualifiesToEnable
            : qualifiesToEnable // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeDedupFlagStatusImpl implements _WardrobeDedupFlagStatus {
  const _$WardrobeDedupFlagStatusImpl({
    this.enabled = false,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.lastMeasuredAt,
    this.lastPrecision,
    this.lastRecall,
    this.lastCorpusSize,
    this.lastThreshold,
    this.qualifiesToEnable = false,
  });

  factory _$WardrobeDedupFlagStatusImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeDedupFlagStatusImplFromJson(json);

  @override
  @JsonKey()
  final bool enabled;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? lastMeasuredAt;
  @override
  final double? lastPrecision;
  @override
  final double? lastRecall;
  @override
  final int? lastCorpusSize;
  @override
  final int? lastThreshold;
  @override
  @JsonKey()
  final bool qualifiesToEnable;

  @override
  String toString() {
    return 'WardrobeDedupFlagStatus(enabled: $enabled, lastMeasuredAt: $lastMeasuredAt, lastPrecision: $lastPrecision, lastRecall: $lastRecall, lastCorpusSize: $lastCorpusSize, lastThreshold: $lastThreshold, qualifiesToEnable: $qualifiesToEnable)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeDedupFlagStatusImpl &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.lastMeasuredAt, lastMeasuredAt) ||
                other.lastMeasuredAt == lastMeasuredAt) &&
            (identical(other.lastPrecision, lastPrecision) ||
                other.lastPrecision == lastPrecision) &&
            (identical(other.lastRecall, lastRecall) ||
                other.lastRecall == lastRecall) &&
            (identical(other.lastCorpusSize, lastCorpusSize) ||
                other.lastCorpusSize == lastCorpusSize) &&
            (identical(other.lastThreshold, lastThreshold) ||
                other.lastThreshold == lastThreshold) &&
            (identical(other.qualifiesToEnable, qualifiesToEnable) ||
                other.qualifiesToEnable == qualifiesToEnable));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    enabled,
    lastMeasuredAt,
    lastPrecision,
    lastRecall,
    lastCorpusSize,
    lastThreshold,
    qualifiesToEnable,
  );

  /// Create a copy of WardrobeDedupFlagStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeDedupFlagStatusImplCopyWith<_$WardrobeDedupFlagStatusImpl>
  get copyWith =>
      __$$WardrobeDedupFlagStatusImplCopyWithImpl<
        _$WardrobeDedupFlagStatusImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeDedupFlagStatusImplToJson(this);
  }
}

abstract class _WardrobeDedupFlagStatus implements WardrobeDedupFlagStatus {
  const factory _WardrobeDedupFlagStatus({
    final bool enabled,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? lastMeasuredAt,
    final double? lastPrecision,
    final double? lastRecall,
    final int? lastCorpusSize,
    final int? lastThreshold,
    final bool qualifiesToEnable,
  }) = _$WardrobeDedupFlagStatusImpl;

  factory _WardrobeDedupFlagStatus.fromJson(Map<String, dynamic> json) =
      _$WardrobeDedupFlagStatusImpl.fromJson;

  @override
  bool get enabled;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get lastMeasuredAt;
  @override
  double? get lastPrecision;
  @override
  double? get lastRecall;
  @override
  int? get lastCorpusSize;
  @override
  int? get lastThreshold;
  @override
  bool get qualifiesToEnable;

  /// Create a copy of WardrobeDedupFlagStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeDedupFlagStatusImplCopyWith<_$WardrobeDedupFlagStatusImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeDedupFlagRequest _$WardrobeDedupFlagRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeDedupFlagRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeDedupFlagRequest {
  bool get enabled => throw _privateConstructorUsedError;

  /// Serializes this WardrobeDedupFlagRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeDedupFlagRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeDedupFlagRequestCopyWith<WardrobeDedupFlagRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeDedupFlagRequestCopyWith<$Res> {
  factory $WardrobeDedupFlagRequestCopyWith(
    WardrobeDedupFlagRequest value,
    $Res Function(WardrobeDedupFlagRequest) then,
  ) = _$WardrobeDedupFlagRequestCopyWithImpl<$Res, WardrobeDedupFlagRequest>;
  @useResult
  $Res call({bool enabled});
}

/// @nodoc
class _$WardrobeDedupFlagRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeDedupFlagRequest
>
    implements $WardrobeDedupFlagRequestCopyWith<$Res> {
  _$WardrobeDedupFlagRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeDedupFlagRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? enabled = null}) {
    return _then(
      _value.copyWith(
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeDedupFlagRequestImplCopyWith<$Res>
    implements $WardrobeDedupFlagRequestCopyWith<$Res> {
  factory _$$WardrobeDedupFlagRequestImplCopyWith(
    _$WardrobeDedupFlagRequestImpl value,
    $Res Function(_$WardrobeDedupFlagRequestImpl) then,
  ) = __$$WardrobeDedupFlagRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool enabled});
}

/// @nodoc
class __$$WardrobeDedupFlagRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeDedupFlagRequestCopyWithImpl<
          $Res,
          _$WardrobeDedupFlagRequestImpl
        >
    implements _$$WardrobeDedupFlagRequestImplCopyWith<$Res> {
  __$$WardrobeDedupFlagRequestImplCopyWithImpl(
    _$WardrobeDedupFlagRequestImpl _value,
    $Res Function(_$WardrobeDedupFlagRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeDedupFlagRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? enabled = null}) {
    return _then(
      _$WardrobeDedupFlagRequestImpl(
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeDedupFlagRequestImpl implements _WardrobeDedupFlagRequest {
  const _$WardrobeDedupFlagRequestImpl({required this.enabled});

  factory _$WardrobeDedupFlagRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeDedupFlagRequestImplFromJson(json);

  @override
  final bool enabled;

  @override
  String toString() {
    return 'WardrobeDedupFlagRequest(enabled: $enabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeDedupFlagRequestImpl &&
            (identical(other.enabled, enabled) || other.enabled == enabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, enabled);

  /// Create a copy of WardrobeDedupFlagRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeDedupFlagRequestImplCopyWith<_$WardrobeDedupFlagRequestImpl>
  get copyWith =>
      __$$WardrobeDedupFlagRequestImplCopyWithImpl<
        _$WardrobeDedupFlagRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeDedupFlagRequestImplToJson(this);
  }
}

abstract class _WardrobeDedupFlagRequest implements WardrobeDedupFlagRequest {
  const factory _WardrobeDedupFlagRequest({required final bool enabled}) =
      _$WardrobeDedupFlagRequestImpl;

  factory _WardrobeDedupFlagRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeDedupFlagRequestImpl.fromJson;

  @override
  bool get enabled;

  /// Create a copy of WardrobeDedupFlagRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeDedupFlagRequestImplCopyWith<_$WardrobeDedupFlagRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeDedupLogPrecisionRequest _$WardrobeDedupLogPrecisionRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeDedupLogPrecisionRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeDedupLogPrecisionRequest {
  int get corpusSize => throw _privateConstructorUsedError;
  int get thresholdDhash => throw _privateConstructorUsedError;
  double get precision => throw _privateConstructorUsedError;
  double get recall => throw _privateConstructorUsedError;
  int get truePositive => throw _privateConstructorUsedError;
  int get falsePositive => throw _privateConstructorUsedError;
  int get trueNegative => throw _privateConstructorUsedError;
  int get falseNegative => throw _privateConstructorUsedError;
  String get corpusSource => throw _privateConstructorUsedError;

  /// Serializes this WardrobeDedupLogPrecisionRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeDedupLogPrecisionRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeDedupLogPrecisionRequestCopyWith<WardrobeDedupLogPrecisionRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeDedupLogPrecisionRequestCopyWith<$Res> {
  factory $WardrobeDedupLogPrecisionRequestCopyWith(
    WardrobeDedupLogPrecisionRequest value,
    $Res Function(WardrobeDedupLogPrecisionRequest) then,
  ) =
      _$WardrobeDedupLogPrecisionRequestCopyWithImpl<
        $Res,
        WardrobeDedupLogPrecisionRequest
      >;
  @useResult
  $Res call({
    int corpusSize,
    int thresholdDhash,
    double precision,
    double recall,
    int truePositive,
    int falsePositive,
    int trueNegative,
    int falseNegative,
    String corpusSource,
  });
}

/// @nodoc
class _$WardrobeDedupLogPrecisionRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeDedupLogPrecisionRequest
>
    implements $WardrobeDedupLogPrecisionRequestCopyWith<$Res> {
  _$WardrobeDedupLogPrecisionRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeDedupLogPrecisionRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? corpusSize = null,
    Object? thresholdDhash = null,
    Object? precision = null,
    Object? recall = null,
    Object? truePositive = null,
    Object? falsePositive = null,
    Object? trueNegative = null,
    Object? falseNegative = null,
    Object? corpusSource = null,
  }) {
    return _then(
      _value.copyWith(
            corpusSize: null == corpusSize
                ? _value.corpusSize
                : corpusSize // ignore: cast_nullable_to_non_nullable
                      as int,
            thresholdDhash: null == thresholdDhash
                ? _value.thresholdDhash
                : thresholdDhash // ignore: cast_nullable_to_non_nullable
                      as int,
            precision: null == precision
                ? _value.precision
                : precision // ignore: cast_nullable_to_non_nullable
                      as double,
            recall: null == recall
                ? _value.recall
                : recall // ignore: cast_nullable_to_non_nullable
                      as double,
            truePositive: null == truePositive
                ? _value.truePositive
                : truePositive // ignore: cast_nullable_to_non_nullable
                      as int,
            falsePositive: null == falsePositive
                ? _value.falsePositive
                : falsePositive // ignore: cast_nullable_to_non_nullable
                      as int,
            trueNegative: null == trueNegative
                ? _value.trueNegative
                : trueNegative // ignore: cast_nullable_to_non_nullable
                      as int,
            falseNegative: null == falseNegative
                ? _value.falseNegative
                : falseNegative // ignore: cast_nullable_to_non_nullable
                      as int,
            corpusSource: null == corpusSource
                ? _value.corpusSource
                : corpusSource // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeDedupLogPrecisionRequestImplCopyWith<$Res>
    implements $WardrobeDedupLogPrecisionRequestCopyWith<$Res> {
  factory _$$WardrobeDedupLogPrecisionRequestImplCopyWith(
    _$WardrobeDedupLogPrecisionRequestImpl value,
    $Res Function(_$WardrobeDedupLogPrecisionRequestImpl) then,
  ) = __$$WardrobeDedupLogPrecisionRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int corpusSize,
    int thresholdDhash,
    double precision,
    double recall,
    int truePositive,
    int falsePositive,
    int trueNegative,
    int falseNegative,
    String corpusSource,
  });
}

/// @nodoc
class __$$WardrobeDedupLogPrecisionRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeDedupLogPrecisionRequestCopyWithImpl<
          $Res,
          _$WardrobeDedupLogPrecisionRequestImpl
        >
    implements _$$WardrobeDedupLogPrecisionRequestImplCopyWith<$Res> {
  __$$WardrobeDedupLogPrecisionRequestImplCopyWithImpl(
    _$WardrobeDedupLogPrecisionRequestImpl _value,
    $Res Function(_$WardrobeDedupLogPrecisionRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeDedupLogPrecisionRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? corpusSize = null,
    Object? thresholdDhash = null,
    Object? precision = null,
    Object? recall = null,
    Object? truePositive = null,
    Object? falsePositive = null,
    Object? trueNegative = null,
    Object? falseNegative = null,
    Object? corpusSource = null,
  }) {
    return _then(
      _$WardrobeDedupLogPrecisionRequestImpl(
        corpusSize: null == corpusSize
            ? _value.corpusSize
            : corpusSize // ignore: cast_nullable_to_non_nullable
                  as int,
        thresholdDhash: null == thresholdDhash
            ? _value.thresholdDhash
            : thresholdDhash // ignore: cast_nullable_to_non_nullable
                  as int,
        precision: null == precision
            ? _value.precision
            : precision // ignore: cast_nullable_to_non_nullable
                  as double,
        recall: null == recall
            ? _value.recall
            : recall // ignore: cast_nullable_to_non_nullable
                  as double,
        truePositive: null == truePositive
            ? _value.truePositive
            : truePositive // ignore: cast_nullable_to_non_nullable
                  as int,
        falsePositive: null == falsePositive
            ? _value.falsePositive
            : falsePositive // ignore: cast_nullable_to_non_nullable
                  as int,
        trueNegative: null == trueNegative
            ? _value.trueNegative
            : trueNegative // ignore: cast_nullable_to_non_nullable
                  as int,
        falseNegative: null == falseNegative
            ? _value.falseNegative
            : falseNegative // ignore: cast_nullable_to_non_nullable
                  as int,
        corpusSource: null == corpusSource
            ? _value.corpusSource
            : corpusSource // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeDedupLogPrecisionRequestImpl
    implements _WardrobeDedupLogPrecisionRequest {
  const _$WardrobeDedupLogPrecisionRequestImpl({
    required this.corpusSize,
    required this.thresholdDhash,
    required this.precision,
    required this.recall,
    required this.truePositive,
    required this.falsePositive,
    required this.trueNegative,
    required this.falseNegative,
    required this.corpusSource,
  });

  factory _$WardrobeDedupLogPrecisionRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeDedupLogPrecisionRequestImplFromJson(json);

  @override
  final int corpusSize;
  @override
  final int thresholdDhash;
  @override
  final double precision;
  @override
  final double recall;
  @override
  final int truePositive;
  @override
  final int falsePositive;
  @override
  final int trueNegative;
  @override
  final int falseNegative;
  @override
  final String corpusSource;

  @override
  String toString() {
    return 'WardrobeDedupLogPrecisionRequest(corpusSize: $corpusSize, thresholdDhash: $thresholdDhash, precision: $precision, recall: $recall, truePositive: $truePositive, falsePositive: $falsePositive, trueNegative: $trueNegative, falseNegative: $falseNegative, corpusSource: $corpusSource)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeDedupLogPrecisionRequestImpl &&
            (identical(other.corpusSize, corpusSize) ||
                other.corpusSize == corpusSize) &&
            (identical(other.thresholdDhash, thresholdDhash) ||
                other.thresholdDhash == thresholdDhash) &&
            (identical(other.precision, precision) ||
                other.precision == precision) &&
            (identical(other.recall, recall) || other.recall == recall) &&
            (identical(other.truePositive, truePositive) ||
                other.truePositive == truePositive) &&
            (identical(other.falsePositive, falsePositive) ||
                other.falsePositive == falsePositive) &&
            (identical(other.trueNegative, trueNegative) ||
                other.trueNegative == trueNegative) &&
            (identical(other.falseNegative, falseNegative) ||
                other.falseNegative == falseNegative) &&
            (identical(other.corpusSource, corpusSource) ||
                other.corpusSource == corpusSource));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    corpusSize,
    thresholdDhash,
    precision,
    recall,
    truePositive,
    falsePositive,
    trueNegative,
    falseNegative,
    corpusSource,
  );

  /// Create a copy of WardrobeDedupLogPrecisionRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeDedupLogPrecisionRequestImplCopyWith<
    _$WardrobeDedupLogPrecisionRequestImpl
  >
  get copyWith =>
      __$$WardrobeDedupLogPrecisionRequestImplCopyWithImpl<
        _$WardrobeDedupLogPrecisionRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeDedupLogPrecisionRequestImplToJson(this);
  }
}

abstract class _WardrobeDedupLogPrecisionRequest
    implements WardrobeDedupLogPrecisionRequest {
  const factory _WardrobeDedupLogPrecisionRequest({
    required final int corpusSize,
    required final int thresholdDhash,
    required final double precision,
    required final double recall,
    required final int truePositive,
    required final int falsePositive,
    required final int trueNegative,
    required final int falseNegative,
    required final String corpusSource,
  }) = _$WardrobeDedupLogPrecisionRequestImpl;

  factory _WardrobeDedupLogPrecisionRequest.fromJson(
    Map<String, dynamic> json,
  ) = _$WardrobeDedupLogPrecisionRequestImpl.fromJson;

  @override
  int get corpusSize;
  @override
  int get thresholdDhash;
  @override
  double get precision;
  @override
  double get recall;
  @override
  int get truePositive;
  @override
  int get falsePositive;
  @override
  int get trueNegative;
  @override
  int get falseNegative;
  @override
  String get corpusSource;

  /// Create a copy of WardrobeDedupLogPrecisionRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeDedupLogPrecisionRequestImplCopyWith<
    _$WardrobeDedupLogPrecisionRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}
