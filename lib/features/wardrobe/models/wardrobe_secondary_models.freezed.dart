// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wardrobe_secondary_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WardrobeTrip {

 String get id; String get groupId; String get destination;@JsonKey(readValue: _readStartDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson) DateTime get startDate;@JsonKey(readValue: _readEndDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson) DateTime get endDate; String? get weatherSnapshot; String? get activitiesJson; String get luggageCapacity; bool get laundryAvailable; String? get notes; int get packedCount; int get missingCount; int get returnedCount;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get createdAt;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get updatedAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get lastEvaluatedAt;
/// Create a copy of WardrobeTrip
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeTripCopyWith<WardrobeTrip> get copyWith => _$WardrobeTripCopyWithImpl<WardrobeTrip>(this as WardrobeTrip, _$identity);

  /// Serializes this WardrobeTrip to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeTrip;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeTrip&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.destination, _this.destination) || other.destination == _this.destination)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.weatherSnapshot, _this.weatherSnapshot) || other.weatherSnapshot == _this.weatherSnapshot)&&(identical(other.activitiesJson, _this.activitiesJson) || other.activitiesJson == _this.activitiesJson)&&(identical(other.luggageCapacity, _this.luggageCapacity) || other.luggageCapacity == _this.luggageCapacity)&&(identical(other.laundryAvailable, _this.laundryAvailable) || other.laundryAvailable == _this.laundryAvailable)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.packedCount, _this.packedCount) || other.packedCount == _this.packedCount)&&(identical(other.missingCount, _this.missingCount) || other.missingCount == _this.missingCount)&&(identical(other.returnedCount, _this.returnedCount) || other.returnedCount == _this.returnedCount)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.lastEvaluatedAt, _this.lastEvaluatedAt) || other.lastEvaluatedAt == _this.lastEvaluatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeTrip;
  return Object.hash(runtimeType,_this.id,_this.groupId,_this.destination,_this.startDate,_this.endDate,_this.weatherSnapshot,_this.activitiesJson,_this.luggageCapacity,_this.laundryAvailable,_this.notes,_this.packedCount,_this.missingCount,_this.returnedCount,_this.createdAt,_this.updatedAt,_this.lastEvaluatedAt);
}

@override
String toString() {
  final _this = this as WardrobeTrip;
  return 'WardrobeTrip(id: ${_this.id}, groupId: ${_this.groupId}, destination: ${_this.destination}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, weatherSnapshot: ${_this.weatherSnapshot}, activitiesJson: ${_this.activitiesJson}, luggageCapacity: ${_this.luggageCapacity}, laundryAvailable: ${_this.laundryAvailable}, notes: ${_this.notes}, packedCount: ${_this.packedCount}, missingCount: ${_this.missingCount}, returnedCount: ${_this.returnedCount}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, lastEvaluatedAt: ${_this.lastEvaluatedAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeTripCopyWith<$Res>  {
  factory $WardrobeTripCopyWith(WardrobeTrip value, $Res Function(WardrobeTrip) _then) = _$WardrobeTripCopyWithImpl;
@useResult
$Res call({
 String id, String groupId, String destination,@JsonKey(readValue: _readStartDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson) DateTime startDate,@JsonKey(readValue: _readEndDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson) DateTime endDate, String? weatherSnapshot, String? activitiesJson, String luggageCapacity, bool laundryAvailable, String? notes, int packedCount, int missingCount, int returnedCount,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? lastEvaluatedAt
});




}
/// @nodoc
class _$WardrobeTripCopyWithImpl<$Res>
    implements $WardrobeTripCopyWith<$Res> {
  _$WardrobeTripCopyWithImpl(this._self, this._then);

  final WardrobeTrip _self;
  final $Res Function(WardrobeTrip) _then;

/// Create a copy of WardrobeTrip
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? groupId = null,Object? destination = null,Object? startDate = null,Object? endDate = null,Object? weatherSnapshot = freezed,Object? activitiesJson = freezed,Object? luggageCapacity = null,Object? laundryAvailable = null,Object? notes = freezed,Object? packedCount = null,Object? missingCount = null,Object? returnedCount = null,Object? createdAt = null,Object? updatedAt = null,Object? lastEvaluatedAt = freezed,}) {
  return _then(WardrobeTrip(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,weatherSnapshot: freezed == weatherSnapshot ? _self.weatherSnapshot : weatherSnapshot // ignore: cast_nullable_to_non_nullable
as String?,activitiesJson: freezed == activitiesJson ? _self.activitiesJson : activitiesJson // ignore: cast_nullable_to_non_nullable
as String?,luggageCapacity: null == luggageCapacity ? _self.luggageCapacity : luggageCapacity // ignore: cast_nullable_to_non_nullable
as String,laundryAvailable: null == laundryAvailable ? _self.laundryAvailable : laundryAvailable // ignore: cast_nullable_to_non_nullable
as bool,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,packedCount: null == packedCount ? _self.packedCount : packedCount // ignore: cast_nullable_to_non_nullable
as int,missingCount: null == missingCount ? _self.missingCount : missingCount // ignore: cast_nullable_to_non_nullable
as int,returnedCount: null == returnedCount ? _self.returnedCount : returnedCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastEvaluatedAt: freezed == lastEvaluatedAt ? _self.lastEvaluatedAt : lastEvaluatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeTrip].
extension WardrobeTripPatterns on WardrobeTrip {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeTrip value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeTrip() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeTrip value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeTrip():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeTrip value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeTrip() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String groupId,  String destination, @JsonKey(readValue: _readStartDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson)  DateTime startDate, @JsonKey(readValue: _readEndDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson)  DateTime endDate,  String? weatherSnapshot,  String? activitiesJson,  String luggageCapacity,  bool laundryAvailable,  String? notes,  int packedCount,  int missingCount,  int returnedCount, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastEvaluatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeTrip() when $default != null:
return $default(_that.id,_that.groupId,_that.destination,_that.startDate,_that.endDate,_that.weatherSnapshot,_that.activitiesJson,_that.luggageCapacity,_that.laundryAvailable,_that.notes,_that.packedCount,_that.missingCount,_that.returnedCount,_that.createdAt,_that.updatedAt,_that.lastEvaluatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String groupId,  String destination, @JsonKey(readValue: _readStartDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson)  DateTime startDate, @JsonKey(readValue: _readEndDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson)  DateTime endDate,  String? weatherSnapshot,  String? activitiesJson,  String luggageCapacity,  bool laundryAvailable,  String? notes,  int packedCount,  int missingCount,  int returnedCount, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastEvaluatedAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeTrip():
return $default(_that.id,_that.groupId,_that.destination,_that.startDate,_that.endDate,_that.weatherSnapshot,_that.activitiesJson,_that.luggageCapacity,_that.laundryAvailable,_that.notes,_that.packedCount,_that.missingCount,_that.returnedCount,_that.createdAt,_that.updatedAt,_that.lastEvaluatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String groupId,  String destination, @JsonKey(readValue: _readStartDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson)  DateTime startDate, @JsonKey(readValue: _readEndDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson)  DateTime endDate,  String? weatherSnapshot,  String? activitiesJson,  String luggageCapacity,  bool laundryAvailable,  String? notes,  int packedCount,  int missingCount,  int returnedCount, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastEvaluatedAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeTrip() when $default != null:
return $default(_that.id,_that.groupId,_that.destination,_that.startDate,_that.endDate,_that.weatherSnapshot,_that.activitiesJson,_that.luggageCapacity,_that.laundryAvailable,_that.notes,_that.packedCount,_that.missingCount,_that.returnedCount,_that.createdAt,_that.updatedAt,_that.lastEvaluatedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeTrip implements WardrobeTrip {
  const _WardrobeTrip({required this.id, required this.groupId, required this.destination, @JsonKey(readValue: _readStartDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson) required this.startDate, @JsonKey(readValue: _readEndDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson) required this.endDate, this.weatherSnapshot, this.activitiesJson, this.luggageCapacity = WardrobeLuggageCapacity.carryOn, this.laundryAvailable = false, this.notes, this.packedCount = 0, this.missingCount = 0, this.returnedCount = 0, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.updatedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.lastEvaluatedAt});
  factory _WardrobeTrip.fromJson(Map<String, dynamic> json) => _$WardrobeTripFromJson(json);

@override final  String id;
@override final  String groupId;
@override final  String destination;
@override@JsonKey(readValue: _readStartDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson) final  DateTime startDate;
@override@JsonKey(readValue: _readEndDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson) final  DateTime endDate;
@override final  String? weatherSnapshot;
@override final  String? activitiesJson;
@override@JsonKey() final  String luggageCapacity;
@override@JsonKey() final  bool laundryAvailable;
@override final  String? notes;
@override@JsonKey() final  int packedCount;
@override@JsonKey() final  int missingCount;
@override@JsonKey() final  int returnedCount;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime createdAt;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime updatedAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? lastEvaluatedAt;

/// Create a copy of WardrobeTrip
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeTripCopyWith<_WardrobeTrip> get copyWith => __$WardrobeTripCopyWithImpl<_WardrobeTrip>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeTripToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeTrip&&(identical(other.id, id) || other.id == id)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.weatherSnapshot, weatherSnapshot) || other.weatherSnapshot == weatherSnapshot)&&(identical(other.activitiesJson, activitiesJson) || other.activitiesJson == activitiesJson)&&(identical(other.luggageCapacity, luggageCapacity) || other.luggageCapacity == luggageCapacity)&&(identical(other.laundryAvailable, laundryAvailable) || other.laundryAvailable == laundryAvailable)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.packedCount, packedCount) || other.packedCount == packedCount)&&(identical(other.missingCount, missingCount) || other.missingCount == missingCount)&&(identical(other.returnedCount, returnedCount) || other.returnedCount == returnedCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.lastEvaluatedAt, lastEvaluatedAt) || other.lastEvaluatedAt == lastEvaluatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,groupId,destination,startDate,endDate,weatherSnapshot,activitiesJson,luggageCapacity,laundryAvailable,notes,packedCount,missingCount,returnedCount,createdAt,updatedAt,lastEvaluatedAt);
}

@override
String toString() {
    return 'WardrobeTrip(id: $id, groupId: $groupId, destination: $destination, startDate: $startDate, endDate: $endDate, weatherSnapshot: $weatherSnapshot, activitiesJson: $activitiesJson, luggageCapacity: $luggageCapacity, laundryAvailable: $laundryAvailable, notes: $notes, packedCount: $packedCount, missingCount: $missingCount, returnedCount: $returnedCount, createdAt: $createdAt, updatedAt: $updatedAt, lastEvaluatedAt: $lastEvaluatedAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeTripCopyWith<$Res> implements $WardrobeTripCopyWith<$Res> {
  factory _$WardrobeTripCopyWith(_WardrobeTrip value, $Res Function(_WardrobeTrip) _then) = __$WardrobeTripCopyWithImpl;
@override @useResult
$Res call({
 String id, String groupId, String destination,@JsonKey(readValue: _readStartDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson) DateTime startDate,@JsonKey(readValue: _readEndDay, fromJson: _tripDayFromJson, toJson: _tripDayToJson) DateTime endDate, String? weatherSnapshot, String? activitiesJson, String luggageCapacity, bool laundryAvailable, String? notes, int packedCount, int missingCount, int returnedCount,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? lastEvaluatedAt
});




}
/// @nodoc
class __$WardrobeTripCopyWithImpl<$Res>
    implements _$WardrobeTripCopyWith<$Res> {
  __$WardrobeTripCopyWithImpl(this._self, this._then);

  final _WardrobeTrip _self;
  final $Res Function(_WardrobeTrip) _then;

/// Create a copy of WardrobeTrip
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? groupId = null,Object? destination = null,Object? startDate = null,Object? endDate = null,Object? weatherSnapshot = freezed,Object? activitiesJson = freezed,Object? luggageCapacity = null,Object? laundryAvailable = null,Object? notes = freezed,Object? packedCount = null,Object? missingCount = null,Object? returnedCount = null,Object? createdAt = null,Object? updatedAt = null,Object? lastEvaluatedAt = freezed,}) {
  return _then(_WardrobeTrip(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,weatherSnapshot: freezed == weatherSnapshot ? _self.weatherSnapshot : weatherSnapshot // ignore: cast_nullable_to_non_nullable
as String?,activitiesJson: freezed == activitiesJson ? _self.activitiesJson : activitiesJson // ignore: cast_nullable_to_non_nullable
as String?,luggageCapacity: null == luggageCapacity ? _self.luggageCapacity : luggageCapacity // ignore: cast_nullable_to_non_nullable
as String,laundryAvailable: null == laundryAvailable ? _self.laundryAvailable : laundryAvailable // ignore: cast_nullable_to_non_nullable
as bool,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,packedCount: null == packedCount ? _self.packedCount : packedCount // ignore: cast_nullable_to_non_nullable
as int,missingCount: null == missingCount ? _self.missingCount : missingCount // ignore: cast_nullable_to_non_nullable
as int,returnedCount: null == returnedCount ? _self.returnedCount : returnedCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastEvaluatedAt: freezed == lastEvaluatedAt ? _self.lastEvaluatedAt : lastEvaluatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$WardrobeTripWriteRequest {

 String get destination;@JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson) DateTime get startDate;@JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson) DateTime get endDate; String? get weatherSnapshot; String? get activitiesJson; String get luggageCapacity; bool get laundryAvailable; String? get notes;
/// Create a copy of WardrobeTripWriteRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeTripWriteRequestCopyWith<WardrobeTripWriteRequest> get copyWith => _$WardrobeTripWriteRequestCopyWithImpl<WardrobeTripWriteRequest>(this as WardrobeTripWriteRequest, _$identity);

  /// Serializes this WardrobeTripWriteRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeTripWriteRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeTripWriteRequest&&(identical(other.destination, _this.destination) || other.destination == _this.destination)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.weatherSnapshot, _this.weatherSnapshot) || other.weatherSnapshot == _this.weatherSnapshot)&&(identical(other.activitiesJson, _this.activitiesJson) || other.activitiesJson == _this.activitiesJson)&&(identical(other.luggageCapacity, _this.luggageCapacity) || other.luggageCapacity == _this.luggageCapacity)&&(identical(other.laundryAvailable, _this.laundryAvailable) || other.laundryAvailable == _this.laundryAvailable)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeTripWriteRequest;
  return Object.hash(runtimeType,_this.destination,_this.startDate,_this.endDate,_this.weatherSnapshot,_this.activitiesJson,_this.luggageCapacity,_this.laundryAvailable,_this.notes);
}

@override
String toString() {
  final _this = this as WardrobeTripWriteRequest;
  return 'WardrobeTripWriteRequest(destination: ${_this.destination}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, weatherSnapshot: ${_this.weatherSnapshot}, activitiesJson: ${_this.activitiesJson}, luggageCapacity: ${_this.luggageCapacity}, laundryAvailable: ${_this.laundryAvailable}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $WardrobeTripWriteRequestCopyWith<$Res>  {
  factory $WardrobeTripWriteRequestCopyWith(WardrobeTripWriteRequest value, $Res Function(WardrobeTripWriteRequest) _then) = _$WardrobeTripWriteRequestCopyWithImpl;
@useResult
$Res call({
 String destination,@JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson) DateTime startDate,@JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson) DateTime endDate, String? weatherSnapshot, String? activitiesJson, String luggageCapacity, bool laundryAvailable, String? notes
});




}
/// @nodoc
class _$WardrobeTripWriteRequestCopyWithImpl<$Res>
    implements $WardrobeTripWriteRequestCopyWith<$Res> {
  _$WardrobeTripWriteRequestCopyWithImpl(this._self, this._then);

  final WardrobeTripWriteRequest _self;
  final $Res Function(WardrobeTripWriteRequest) _then;

/// Create a copy of WardrobeTripWriteRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? destination = null,Object? startDate = null,Object? endDate = null,Object? weatherSnapshot = freezed,Object? activitiesJson = freezed,Object? luggageCapacity = null,Object? laundryAvailable = null,Object? notes = freezed,}) {
  return _then(WardrobeTripWriteRequest(
destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,weatherSnapshot: freezed == weatherSnapshot ? _self.weatherSnapshot : weatherSnapshot // ignore: cast_nullable_to_non_nullable
as String?,activitiesJson: freezed == activitiesJson ? _self.activitiesJson : activitiesJson // ignore: cast_nullable_to_non_nullable
as String?,luggageCapacity: null == luggageCapacity ? _self.luggageCapacity : luggageCapacity // ignore: cast_nullable_to_non_nullable
as String,laundryAvailable: null == laundryAvailable ? _self.laundryAvailable : laundryAvailable // ignore: cast_nullable_to_non_nullable
as bool,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeTripWriteRequest].
extension WardrobeTripWriteRequestPatterns on WardrobeTripWriteRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeTripWriteRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeTripWriteRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeTripWriteRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeTripWriteRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeTripWriteRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeTripWriteRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String destination, @JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson)  DateTime startDate, @JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson)  DateTime endDate,  String? weatherSnapshot,  String? activitiesJson,  String luggageCapacity,  bool laundryAvailable,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeTripWriteRequest() when $default != null:
return $default(_that.destination,_that.startDate,_that.endDate,_that.weatherSnapshot,_that.activitiesJson,_that.luggageCapacity,_that.laundryAvailable,_that.notes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String destination, @JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson)  DateTime startDate, @JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson)  DateTime endDate,  String? weatherSnapshot,  String? activitiesJson,  String luggageCapacity,  bool laundryAvailable,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _WardrobeTripWriteRequest():
return $default(_that.destination,_that.startDate,_that.endDate,_that.weatherSnapshot,_that.activitiesJson,_that.luggageCapacity,_that.laundryAvailable,_that.notes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String destination, @JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson)  DateTime startDate, @JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson)  DateTime endDate,  String? weatherSnapshot,  String? activitiesJson,  String luggageCapacity,  bool laundryAvailable,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeTripWriteRequest() when $default != null:
return $default(_that.destination,_that.startDate,_that.endDate,_that.weatherSnapshot,_that.activitiesJson,_that.luggageCapacity,_that.laundryAvailable,_that.notes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeTripWriteRequest implements WardrobeTripWriteRequest {
  const _WardrobeTripWriteRequest({required this.destination, @JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson) required this.startDate, @JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson) required this.endDate, this.weatherSnapshot, this.activitiesJson, this.luggageCapacity = WardrobeLuggageCapacity.carryOn, this.laundryAvailable = false, this.notes});
  factory _WardrobeTripWriteRequest.fromJson(Map<String, dynamic> json) => _$WardrobeTripWriteRequestFromJson(json);

@override final  String destination;
@override@JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson) final  DateTime startDate;
@override@JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson) final  DateTime endDate;
@override final  String? weatherSnapshot;
@override final  String? activitiesJson;
@override@JsonKey() final  String luggageCapacity;
@override@JsonKey() final  bool laundryAvailable;
@override final  String? notes;

/// Create a copy of WardrobeTripWriteRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeTripWriteRequestCopyWith<_WardrobeTripWriteRequest> get copyWith => __$WardrobeTripWriteRequestCopyWithImpl<_WardrobeTripWriteRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeTripWriteRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeTripWriteRequest&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.weatherSnapshot, weatherSnapshot) || other.weatherSnapshot == weatherSnapshot)&&(identical(other.activitiesJson, activitiesJson) || other.activitiesJson == activitiesJson)&&(identical(other.luggageCapacity, luggageCapacity) || other.luggageCapacity == luggageCapacity)&&(identical(other.laundryAvailable, laundryAvailable) || other.laundryAvailable == laundryAvailable)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,destination,startDate,endDate,weatherSnapshot,activitiesJson,luggageCapacity,laundryAvailable,notes);
}

@override
String toString() {
    return 'WardrobeTripWriteRequest(destination: $destination, startDate: $startDate, endDate: $endDate, weatherSnapshot: $weatherSnapshot, activitiesJson: $activitiesJson, luggageCapacity: $luggageCapacity, laundryAvailable: $laundryAvailable, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$WardrobeTripWriteRequestCopyWith<$Res> implements $WardrobeTripWriteRequestCopyWith<$Res> {
  factory _$WardrobeTripWriteRequestCopyWith(_WardrobeTripWriteRequest value, $Res Function(_WardrobeTripWriteRequest) _then) = __$WardrobeTripWriteRequestCopyWithImpl;
@override @useResult
$Res call({
 String destination,@JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson) DateTime startDate,@JsonKey(fromJson: _tripDayFromJson, toJson: _tripDayToJson) DateTime endDate, String? weatherSnapshot, String? activitiesJson, String luggageCapacity, bool laundryAvailable, String? notes
});




}
/// @nodoc
class __$WardrobeTripWriteRequestCopyWithImpl<$Res>
    implements _$WardrobeTripWriteRequestCopyWith<$Res> {
  __$WardrobeTripWriteRequestCopyWithImpl(this._self, this._then);

  final _WardrobeTripWriteRequest _self;
  final $Res Function(_WardrobeTripWriteRequest) _then;

/// Create a copy of WardrobeTripWriteRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? destination = null,Object? startDate = null,Object? endDate = null,Object? weatherSnapshot = freezed,Object? activitiesJson = freezed,Object? luggageCapacity = null,Object? laundryAvailable = null,Object? notes = freezed,}) {
  return _then(_WardrobeTripWriteRequest(
destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,weatherSnapshot: freezed == weatherSnapshot ? _self.weatherSnapshot : weatherSnapshot // ignore: cast_nullable_to_non_nullable
as String?,activitiesJson: freezed == activitiesJson ? _self.activitiesJson : activitiesJson // ignore: cast_nullable_to_non_nullable
as String?,luggageCapacity: null == luggageCapacity ? _self.luggageCapacity : luggageCapacity // ignore: cast_nullable_to_non_nullable
as String,laundryAvailable: null == laundryAvailable ? _self.laundryAvailable : laundryAvailable // ignore: cast_nullable_to_non_nullable
as bool,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobePackListItem {

 String get id; String get tripId; String? get itemId; String get source; String? get lookId; String get state;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get packedAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get returnedAt; String? get note; int get position;
/// Create a copy of WardrobePackListItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePackListItemCopyWith<WardrobePackListItem> get copyWith => _$WardrobePackListItemCopyWithImpl<WardrobePackListItem>(this as WardrobePackListItem, _$identity);

  /// Serializes this WardrobePackListItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePackListItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePackListItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tripId, _this.tripId) || other.tripId == _this.tripId)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.lookId, _this.lookId) || other.lookId == _this.lookId)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.packedAt, _this.packedAt) || other.packedAt == _this.packedAt)&&(identical(other.returnedAt, _this.returnedAt) || other.returnedAt == _this.returnedAt)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.position, _this.position) || other.position == _this.position));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePackListItem;
  return Object.hash(runtimeType,_this.id,_this.tripId,_this.itemId,_this.source,_this.lookId,_this.state,_this.packedAt,_this.returnedAt,_this.note,_this.position);
}

@override
String toString() {
  final _this = this as WardrobePackListItem;
  return 'WardrobePackListItem(id: ${_this.id}, tripId: ${_this.tripId}, itemId: ${_this.itemId}, source: ${_this.source}, lookId: ${_this.lookId}, state: ${_this.state}, packedAt: ${_this.packedAt}, returnedAt: ${_this.returnedAt}, note: ${_this.note}, position: ${_this.position})';
}


}

/// @nodoc
abstract mixin class $WardrobePackListItemCopyWith<$Res>  {
  factory $WardrobePackListItemCopyWith(WardrobePackListItem value, $Res Function(WardrobePackListItem) _then) = _$WardrobePackListItemCopyWithImpl;
@useResult
$Res call({
 String id, String tripId, String? itemId, String source, String? lookId, String state,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? packedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? returnedAt, String? note, int position
});




}
/// @nodoc
class _$WardrobePackListItemCopyWithImpl<$Res>
    implements $WardrobePackListItemCopyWith<$Res> {
  _$WardrobePackListItemCopyWithImpl(this._self, this._then);

  final WardrobePackListItem _self;
  final $Res Function(WardrobePackListItem) _then;

/// Create a copy of WardrobePackListItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? itemId = freezed,Object? source = null,Object? lookId = freezed,Object? state = null,Object? packedAt = freezed,Object? returnedAt = freezed,Object? note = freezed,Object? position = null,}) {
  return _then(WardrobePackListItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,lookId: freezed == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,packedAt: freezed == packedAt ? _self.packedAt : packedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,returnedAt: freezed == returnedAt ? _self.returnedAt : returnedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePackListItem].
extension WardrobePackListItemPatterns on WardrobePackListItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePackListItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePackListItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePackListItem value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePackListItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePackListItem value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePackListItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tripId,  String? itemId,  String source,  String? lookId,  String state, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? packedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? returnedAt,  String? note,  int position)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePackListItem() when $default != null:
return $default(_that.id,_that.tripId,_that.itemId,_that.source,_that.lookId,_that.state,_that.packedAt,_that.returnedAt,_that.note,_that.position);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tripId,  String? itemId,  String source,  String? lookId,  String state, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? packedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? returnedAt,  String? note,  int position)  $default,) {final _that = this;
switch (_that) {
case _WardrobePackListItem():
return $default(_that.id,_that.tripId,_that.itemId,_that.source,_that.lookId,_that.state,_that.packedAt,_that.returnedAt,_that.note,_that.position);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tripId,  String? itemId,  String source,  String? lookId,  String state, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? packedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? returnedAt,  String? note,  int position)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePackListItem() when $default != null:
return $default(_that.id,_that.tripId,_that.itemId,_that.source,_that.lookId,_that.state,_that.packedAt,_that.returnedAt,_that.note,_that.position);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePackListItem implements WardrobePackListItem {
  const _WardrobePackListItem({required this.id, required this.tripId, this.itemId, this.source = WardrobePackSource.manual, this.lookId, this.state = WardrobePackState.planned, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.packedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.returnedAt, this.note, this.position = 0});
  factory _WardrobePackListItem.fromJson(Map<String, dynamic> json) => _$WardrobePackListItemFromJson(json);

@override final  String id;
@override final  String tripId;
@override final  String? itemId;
@override@JsonKey() final  String source;
@override final  String? lookId;
@override@JsonKey() final  String state;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? packedAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? returnedAt;
@override final  String? note;
@override@JsonKey() final  int position;

/// Create a copy of WardrobePackListItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePackListItemCopyWith<_WardrobePackListItem> get copyWith => __$WardrobePackListItemCopyWithImpl<_WardrobePackListItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePackListItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePackListItem&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.source, source) || other.source == source)&&(identical(other.lookId, lookId) || other.lookId == lookId)&&(identical(other.state, state) || other.state == state)&&(identical(other.packedAt, packedAt) || other.packedAt == packedAt)&&(identical(other.returnedAt, returnedAt) || other.returnedAt == returnedAt)&&(identical(other.note, note) || other.note == note)&&(identical(other.position, position) || other.position == position));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,tripId,itemId,source,lookId,state,packedAt,returnedAt,note,position);
}

@override
String toString() {
    return 'WardrobePackListItem(id: $id, tripId: $tripId, itemId: $itemId, source: $source, lookId: $lookId, state: $state, packedAt: $packedAt, returnedAt: $returnedAt, note: $note, position: $position)';
}


}

/// @nodoc
abstract mixin class _$WardrobePackListItemCopyWith<$Res> implements $WardrobePackListItemCopyWith<$Res> {
  factory _$WardrobePackListItemCopyWith(_WardrobePackListItem value, $Res Function(_WardrobePackListItem) _then) = __$WardrobePackListItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String tripId, String? itemId, String source, String? lookId, String state,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? packedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? returnedAt, String? note, int position
});




}
/// @nodoc
class __$WardrobePackListItemCopyWithImpl<$Res>
    implements _$WardrobePackListItemCopyWith<$Res> {
  __$WardrobePackListItemCopyWithImpl(this._self, this._then);

  final _WardrobePackListItem _self;
  final $Res Function(_WardrobePackListItem) _then;

/// Create a copy of WardrobePackListItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? itemId = freezed,Object? source = null,Object? lookId = freezed,Object? state = null,Object? packedAt = freezed,Object? returnedAt = freezed,Object? note = freezed,Object? position = null,}) {
  return _then(_WardrobePackListItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,lookId: freezed == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,packedAt: freezed == packedAt ? _self.packedAt : packedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,returnedAt: freezed == returnedAt ? _self.returnedAt : returnedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$WardrobeAddPackItemRequest {

 String? get itemId; String get source; String? get lookId; String? get note; int get position;
/// Create a copy of WardrobeAddPackItemRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeAddPackItemRequestCopyWith<WardrobeAddPackItemRequest> get copyWith => _$WardrobeAddPackItemRequestCopyWithImpl<WardrobeAddPackItemRequest>(this as WardrobeAddPackItemRequest, _$identity);

  /// Serializes this WardrobeAddPackItemRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeAddPackItemRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeAddPackItemRequest&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.lookId, _this.lookId) || other.lookId == _this.lookId)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.position, _this.position) || other.position == _this.position));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeAddPackItemRequest;
  return Object.hash(runtimeType,_this.itemId,_this.source,_this.lookId,_this.note,_this.position);
}

@override
String toString() {
  final _this = this as WardrobeAddPackItemRequest;
  return 'WardrobeAddPackItemRequest(itemId: ${_this.itemId}, source: ${_this.source}, lookId: ${_this.lookId}, note: ${_this.note}, position: ${_this.position})';
}


}

/// @nodoc
abstract mixin class $WardrobeAddPackItemRequestCopyWith<$Res>  {
  factory $WardrobeAddPackItemRequestCopyWith(WardrobeAddPackItemRequest value, $Res Function(WardrobeAddPackItemRequest) _then) = _$WardrobeAddPackItemRequestCopyWithImpl;
@useResult
$Res call({
 String? itemId, String source, String? lookId, String? note, int position
});




}
/// @nodoc
class _$WardrobeAddPackItemRequestCopyWithImpl<$Res>
    implements $WardrobeAddPackItemRequestCopyWith<$Res> {
  _$WardrobeAddPackItemRequestCopyWithImpl(this._self, this._then);

  final WardrobeAddPackItemRequest _self;
  final $Res Function(WardrobeAddPackItemRequest) _then;

/// Create a copy of WardrobeAddPackItemRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = freezed,Object? source = null,Object? lookId = freezed,Object? note = freezed,Object? position = null,}) {
  return _then(WardrobeAddPackItemRequest(
itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,lookId: freezed == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeAddPackItemRequest].
extension WardrobeAddPackItemRequestPatterns on WardrobeAddPackItemRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeAddPackItemRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeAddPackItemRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeAddPackItemRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeAddPackItemRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeAddPackItemRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeAddPackItemRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? itemId,  String source,  String? lookId,  String? note,  int position)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeAddPackItemRequest() when $default != null:
return $default(_that.itemId,_that.source,_that.lookId,_that.note,_that.position);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? itemId,  String source,  String? lookId,  String? note,  int position)  $default,) {final _that = this;
switch (_that) {
case _WardrobeAddPackItemRequest():
return $default(_that.itemId,_that.source,_that.lookId,_that.note,_that.position);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? itemId,  String source,  String? lookId,  String? note,  int position)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeAddPackItemRequest() when $default != null:
return $default(_that.itemId,_that.source,_that.lookId,_that.note,_that.position);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeAddPackItemRequest implements WardrobeAddPackItemRequest {
  const _WardrobeAddPackItemRequest({this.itemId, this.source = WardrobePackSource.manual, this.lookId, this.note, this.position = 0});
  factory _WardrobeAddPackItemRequest.fromJson(Map<String, dynamic> json) => _$WardrobeAddPackItemRequestFromJson(json);

@override final  String? itemId;
@override@JsonKey() final  String source;
@override final  String? lookId;
@override final  String? note;
@override@JsonKey() final  int position;

/// Create a copy of WardrobeAddPackItemRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeAddPackItemRequestCopyWith<_WardrobeAddPackItemRequest> get copyWith => __$WardrobeAddPackItemRequestCopyWithImpl<_WardrobeAddPackItemRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeAddPackItemRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeAddPackItemRequest&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.source, source) || other.source == source)&&(identical(other.lookId, lookId) || other.lookId == lookId)&&(identical(other.note, note) || other.note == note)&&(identical(other.position, position) || other.position == position));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,source,lookId,note,position);
}

@override
String toString() {
    return 'WardrobeAddPackItemRequest(itemId: $itemId, source: $source, lookId: $lookId, note: $note, position: $position)';
}


}

/// @nodoc
abstract mixin class _$WardrobeAddPackItemRequestCopyWith<$Res> implements $WardrobeAddPackItemRequestCopyWith<$Res> {
  factory _$WardrobeAddPackItemRequestCopyWith(_WardrobeAddPackItemRequest value, $Res Function(_WardrobeAddPackItemRequest) _then) = __$WardrobeAddPackItemRequestCopyWithImpl;
@override @useResult
$Res call({
 String? itemId, String source, String? lookId, String? note, int position
});




}
/// @nodoc
class __$WardrobeAddPackItemRequestCopyWithImpl<$Res>
    implements _$WardrobeAddPackItemRequestCopyWith<$Res> {
  __$WardrobeAddPackItemRequestCopyWithImpl(this._self, this._then);

  final _WardrobeAddPackItemRequest _self;
  final $Res Function(_WardrobeAddPackItemRequest) _then;

/// Create a copy of WardrobeAddPackItemRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = freezed,Object? source = null,Object? lookId = freezed,Object? note = freezed,Object? position = null,}) {
  return _then(_WardrobeAddPackItemRequest(
itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,lookId: freezed == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$WardrobeUpdatePackItemStateRequest {

 String get state;
/// Create a copy of WardrobeUpdatePackItemStateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeUpdatePackItemStateRequestCopyWith<WardrobeUpdatePackItemStateRequest> get copyWith => _$WardrobeUpdatePackItemStateRequestCopyWithImpl<WardrobeUpdatePackItemStateRequest>(this as WardrobeUpdatePackItemStateRequest, _$identity);

  /// Serializes this WardrobeUpdatePackItemStateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeUpdatePackItemStateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeUpdatePackItemStateRequest&&(identical(other.state, _this.state) || other.state == _this.state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeUpdatePackItemStateRequest;
  return Object.hash(runtimeType,_this.state);
}

@override
String toString() {
  final _this = this as WardrobeUpdatePackItemStateRequest;
  return 'WardrobeUpdatePackItemStateRequest(state: ${_this.state})';
}


}

/// @nodoc
abstract mixin class $WardrobeUpdatePackItemStateRequestCopyWith<$Res>  {
  factory $WardrobeUpdatePackItemStateRequestCopyWith(WardrobeUpdatePackItemStateRequest value, $Res Function(WardrobeUpdatePackItemStateRequest) _then) = _$WardrobeUpdatePackItemStateRequestCopyWithImpl;
@useResult
$Res call({
 String state
});




}
/// @nodoc
class _$WardrobeUpdatePackItemStateRequestCopyWithImpl<$Res>
    implements $WardrobeUpdatePackItemStateRequestCopyWith<$Res> {
  _$WardrobeUpdatePackItemStateRequestCopyWithImpl(this._self, this._then);

  final WardrobeUpdatePackItemStateRequest _self;
  final $Res Function(WardrobeUpdatePackItemStateRequest) _then;

/// Create a copy of WardrobeUpdatePackItemStateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = null,}) {
  return _then(WardrobeUpdatePackItemStateRequest(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeUpdatePackItemStateRequest].
extension WardrobeUpdatePackItemStateRequestPatterns on WardrobeUpdatePackItemStateRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeUpdatePackItemStateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeUpdatePackItemStateRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeUpdatePackItemStateRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeUpdatePackItemStateRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeUpdatePackItemStateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeUpdatePackItemStateRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeUpdatePackItemStateRequest() when $default != null:
return $default(_that.state);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String state)  $default,) {final _that = this;
switch (_that) {
case _WardrobeUpdatePackItemStateRequest():
return $default(_that.state);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String state)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeUpdatePackItemStateRequest() when $default != null:
return $default(_that.state);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeUpdatePackItemStateRequest implements WardrobeUpdatePackItemStateRequest {
  const _WardrobeUpdatePackItemStateRequest({required this.state});
  factory _WardrobeUpdatePackItemStateRequest.fromJson(Map<String, dynamic> json) => _$WardrobeUpdatePackItemStateRequestFromJson(json);

@override final  String state;

/// Create a copy of WardrobeUpdatePackItemStateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeUpdatePackItemStateRequestCopyWith<_WardrobeUpdatePackItemStateRequest> get copyWith => __$WardrobeUpdatePackItemStateRequestCopyWithImpl<_WardrobeUpdatePackItemStateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeUpdatePackItemStateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeUpdatePackItemStateRequest&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,state);
}

@override
String toString() {
    return 'WardrobeUpdatePackItemStateRequest(state: $state)';
}


}

/// @nodoc
abstract mixin class _$WardrobeUpdatePackItemStateRequestCopyWith<$Res> implements $WardrobeUpdatePackItemStateRequestCopyWith<$Res> {
  factory _$WardrobeUpdatePackItemStateRequestCopyWith(_WardrobeUpdatePackItemStateRequest value, $Res Function(_WardrobeUpdatePackItemStateRequest) _then) = __$WardrobeUpdatePackItemStateRequestCopyWithImpl;
@override @useResult
$Res call({
 String state
});




}
/// @nodoc
class __$WardrobeUpdatePackItemStateRequestCopyWithImpl<$Res>
    implements _$WardrobeUpdatePackItemStateRequestCopyWith<$Res> {
  __$WardrobeUpdatePackItemStateRequestCopyWithImpl(this._self, this._then);

  final _WardrobeUpdatePackItemStateRequest _self;
  final $Res Function(_WardrobeUpdatePackItemStateRequest) _then;

/// Create a copy of WardrobeUpdatePackItemStateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = null,}) {
  return _then(_WardrobeUpdatePackItemStateRequest(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeAddFromLookRequest {

 String get lookId;
/// Create a copy of WardrobeAddFromLookRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeAddFromLookRequestCopyWith<WardrobeAddFromLookRequest> get copyWith => _$WardrobeAddFromLookRequestCopyWithImpl<WardrobeAddFromLookRequest>(this as WardrobeAddFromLookRequest, _$identity);

  /// Serializes this WardrobeAddFromLookRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeAddFromLookRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeAddFromLookRequest&&(identical(other.lookId, _this.lookId) || other.lookId == _this.lookId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeAddFromLookRequest;
  return Object.hash(runtimeType,_this.lookId);
}

@override
String toString() {
  final _this = this as WardrobeAddFromLookRequest;
  return 'WardrobeAddFromLookRequest(lookId: ${_this.lookId})';
}


}

/// @nodoc
abstract mixin class $WardrobeAddFromLookRequestCopyWith<$Res>  {
  factory $WardrobeAddFromLookRequestCopyWith(WardrobeAddFromLookRequest value, $Res Function(WardrobeAddFromLookRequest) _then) = _$WardrobeAddFromLookRequestCopyWithImpl;
@useResult
$Res call({
 String lookId
});




}
/// @nodoc
class _$WardrobeAddFromLookRequestCopyWithImpl<$Res>
    implements $WardrobeAddFromLookRequestCopyWith<$Res> {
  _$WardrobeAddFromLookRequestCopyWithImpl(this._self, this._then);

  final WardrobeAddFromLookRequest _self;
  final $Res Function(WardrobeAddFromLookRequest) _then;

/// Create a copy of WardrobeAddFromLookRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lookId = null,}) {
  return _then(WardrobeAddFromLookRequest(
lookId: null == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeAddFromLookRequest].
extension WardrobeAddFromLookRequestPatterns on WardrobeAddFromLookRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeAddFromLookRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeAddFromLookRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeAddFromLookRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeAddFromLookRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeAddFromLookRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeAddFromLookRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lookId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeAddFromLookRequest() when $default != null:
return $default(_that.lookId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lookId)  $default,) {final _that = this;
switch (_that) {
case _WardrobeAddFromLookRequest():
return $default(_that.lookId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lookId)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeAddFromLookRequest() when $default != null:
return $default(_that.lookId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeAddFromLookRequest implements WardrobeAddFromLookRequest {
  const _WardrobeAddFromLookRequest({required this.lookId});
  factory _WardrobeAddFromLookRequest.fromJson(Map<String, dynamic> json) => _$WardrobeAddFromLookRequestFromJson(json);

@override final  String lookId;

/// Create a copy of WardrobeAddFromLookRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeAddFromLookRequestCopyWith<_WardrobeAddFromLookRequest> get copyWith => __$WardrobeAddFromLookRequestCopyWithImpl<_WardrobeAddFromLookRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeAddFromLookRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeAddFromLookRequest&&(identical(other.lookId, lookId) || other.lookId == lookId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lookId);
}

@override
String toString() {
    return 'WardrobeAddFromLookRequest(lookId: $lookId)';
}


}

/// @nodoc
abstract mixin class _$WardrobeAddFromLookRequestCopyWith<$Res> implements $WardrobeAddFromLookRequestCopyWith<$Res> {
  factory _$WardrobeAddFromLookRequestCopyWith(_WardrobeAddFromLookRequest value, $Res Function(_WardrobeAddFromLookRequest) _then) = __$WardrobeAddFromLookRequestCopyWithImpl;
@override @useResult
$Res call({
 String lookId
});




}
/// @nodoc
class __$WardrobeAddFromLookRequestCopyWithImpl<$Res>
    implements _$WardrobeAddFromLookRequestCopyWith<$Res> {
  __$WardrobeAddFromLookRequestCopyWithImpl(this._self, this._then);

  final _WardrobeAddFromLookRequest _self;
  final $Res Function(_WardrobeAddFromLookRequest) _then;

/// Create a copy of WardrobeAddFromLookRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lookId = null,}) {
  return _then(_WardrobeAddFromLookRequest(
lookId: null == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobePackingFinding {

 String get id; String get tripId; String? get itemId; String get source; String get severity; String get subjectSummary; String get explanation; bool get dismissed;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get dismissedAt;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get evaluatedAt; String? get key; String? get code; Map<String, dynamic> get params; bool get current;
/// Create a copy of WardrobePackingFinding
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePackingFindingCopyWith<WardrobePackingFinding> get copyWith => _$WardrobePackingFindingCopyWithImpl<WardrobePackingFinding>(this as WardrobePackingFinding, _$identity);

  /// Serializes this WardrobePackingFinding to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePackingFinding;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePackingFinding&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tripId, _this.tripId) || other.tripId == _this.tripId)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.subjectSummary, _this.subjectSummary) || other.subjectSummary == _this.subjectSummary)&&(identical(other.explanation, _this.explanation) || other.explanation == _this.explanation)&&(identical(other.dismissed, _this.dismissed) || other.dismissed == _this.dismissed)&&(identical(other.dismissedAt, _this.dismissedAt) || other.dismissedAt == _this.dismissedAt)&&(identical(other.evaluatedAt, _this.evaluatedAt) || other.evaluatedAt == _this.evaluatedAt)&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.code, _this.code) || other.code == _this.code)&&const DeepCollectionEquality().equals(other.params, _this.params)&&(identical(other.current, _this.current) || other.current == _this.current));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePackingFinding;
  return Object.hash(runtimeType,_this.id,_this.tripId,_this.itemId,_this.source,_this.severity,_this.subjectSummary,_this.explanation,_this.dismissed,_this.dismissedAt,_this.evaluatedAt,_this.key,_this.code,const DeepCollectionEquality().hash(_this.params),_this.current);
}

@override
String toString() {
  final _this = this as WardrobePackingFinding;
  return 'WardrobePackingFinding(id: ${_this.id}, tripId: ${_this.tripId}, itemId: ${_this.itemId}, source: ${_this.source}, severity: ${_this.severity}, subjectSummary: ${_this.subjectSummary}, explanation: ${_this.explanation}, dismissed: ${_this.dismissed}, dismissedAt: ${_this.dismissedAt}, evaluatedAt: ${_this.evaluatedAt}, key: ${_this.key}, code: ${_this.code}, params: ${_this.params}, current: ${_this.current})';
}


}

/// @nodoc
abstract mixin class $WardrobePackingFindingCopyWith<$Res>  {
  factory $WardrobePackingFindingCopyWith(WardrobePackingFinding value, $Res Function(WardrobePackingFinding) _then) = _$WardrobePackingFindingCopyWithImpl;
@useResult
$Res call({
 String id, String tripId, String? itemId, String source, String severity, String subjectSummary, String explanation, bool dismissed,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? dismissedAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime evaluatedAt, String? key, String? code, Map<String, dynamic> params, bool current
});




}
/// @nodoc
class _$WardrobePackingFindingCopyWithImpl<$Res>
    implements $WardrobePackingFindingCopyWith<$Res> {
  _$WardrobePackingFindingCopyWithImpl(this._self, this._then);

  final WardrobePackingFinding _self;
  final $Res Function(WardrobePackingFinding) _then;

/// Create a copy of WardrobePackingFinding
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? itemId = freezed,Object? source = null,Object? severity = null,Object? subjectSummary = null,Object? explanation = null,Object? dismissed = null,Object? dismissedAt = freezed,Object? evaluatedAt = null,Object? key = freezed,Object? code = freezed,Object? params = null,Object? current = null,}) {
  return _then(WardrobePackingFinding(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,subjectSummary: null == subjectSummary ? _self.subjectSummary : subjectSummary // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,dismissed: null == dismissed ? _self.dismissed : dismissed // ignore: cast_nullable_to_non_nullable
as bool,dismissedAt: freezed == dismissedAt ? _self.dismissedAt : dismissedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,evaluatedAt: null == evaluatedAt ? _self.evaluatedAt : evaluatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePackingFinding].
extension WardrobePackingFindingPatterns on WardrobePackingFinding {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePackingFinding value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePackingFinding() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePackingFinding value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePackingFinding():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePackingFinding value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePackingFinding() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tripId,  String? itemId,  String source,  String severity,  String subjectSummary,  String explanation,  bool dismissed, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? dismissedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime evaluatedAt,  String? key,  String? code,  Map<String, dynamic> params,  bool current)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePackingFinding() when $default != null:
return $default(_that.id,_that.tripId,_that.itemId,_that.source,_that.severity,_that.subjectSummary,_that.explanation,_that.dismissed,_that.dismissedAt,_that.evaluatedAt,_that.key,_that.code,_that.params,_that.current);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tripId,  String? itemId,  String source,  String severity,  String subjectSummary,  String explanation,  bool dismissed, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? dismissedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime evaluatedAt,  String? key,  String? code,  Map<String, dynamic> params,  bool current)  $default,) {final _that = this;
switch (_that) {
case _WardrobePackingFinding():
return $default(_that.id,_that.tripId,_that.itemId,_that.source,_that.severity,_that.subjectSummary,_that.explanation,_that.dismissed,_that.dismissedAt,_that.evaluatedAt,_that.key,_that.code,_that.params,_that.current);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tripId,  String? itemId,  String source,  String severity,  String subjectSummary,  String explanation,  bool dismissed, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? dismissedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime evaluatedAt,  String? key,  String? code,  Map<String, dynamic> params,  bool current)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePackingFinding() when $default != null:
return $default(_that.id,_that.tripId,_that.itemId,_that.source,_that.severity,_that.subjectSummary,_that.explanation,_that.dismissed,_that.dismissedAt,_that.evaluatedAt,_that.key,_that.code,_that.params,_that.current);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePackingFinding implements WardrobePackingFinding {
  const _WardrobePackingFinding({required this.id, required this.tripId, this.itemId, required this.source, required this.severity, required this.subjectSummary, required this.explanation, this.dismissed = false, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.dismissedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.evaluatedAt, this.key, this.code,  Map<String, dynamic> params = const <String, dynamic>{}, this.current = false}): _params = params;
  factory _WardrobePackingFinding.fromJson(Map<String, dynamic> json) => _$WardrobePackingFindingFromJson(json);

@override final  String id;
@override final  String tripId;
@override final  String? itemId;
@override final  String source;
@override final  String severity;
@override final  String subjectSummary;
@override final  String explanation;
@override@JsonKey() final  bool dismissed;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? dismissedAt;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime evaluatedAt;
@override final  String? key;
@override final  String? code;
 final  Map<String, dynamic> _params;
@override@JsonKey() Map<String, dynamic> get params {
  if (_params is EqualUnmodifiableMapView) return _params;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_params);
}

@override@JsonKey() final  bool current;

/// Create a copy of WardrobePackingFinding
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePackingFindingCopyWith<_WardrobePackingFinding> get copyWith => __$WardrobePackingFindingCopyWithImpl<_WardrobePackingFinding>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePackingFindingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePackingFinding&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.source, source) || other.source == source)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.subjectSummary, subjectSummary) || other.subjectSummary == subjectSummary)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.dismissed, dismissed) || other.dismissed == dismissed)&&(identical(other.dismissedAt, dismissedAt) || other.dismissedAt == dismissedAt)&&(identical(other.evaluatedAt, evaluatedAt) || other.evaluatedAt == evaluatedAt)&&(identical(other.key, key) || other.key == key)&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.params, _params)&&(identical(other.current, current) || other.current == current));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,tripId,itemId,source,severity,subjectSummary,explanation,dismissed,dismissedAt,evaluatedAt,key,code,const DeepCollectionEquality().hash(_params),current);
}

@override
String toString() {
    return 'WardrobePackingFinding(id: $id, tripId: $tripId, itemId: $itemId, source: $source, severity: $severity, subjectSummary: $subjectSummary, explanation: $explanation, dismissed: $dismissed, dismissedAt: $dismissedAt, evaluatedAt: $evaluatedAt, key: $key, code: $code, params: $params, current: $current)';
}


}

/// @nodoc
abstract mixin class _$WardrobePackingFindingCopyWith<$Res> implements $WardrobePackingFindingCopyWith<$Res> {
  factory _$WardrobePackingFindingCopyWith(_WardrobePackingFinding value, $Res Function(_WardrobePackingFinding) _then) = __$WardrobePackingFindingCopyWithImpl;
@override @useResult
$Res call({
 String id, String tripId, String? itemId, String source, String severity, String subjectSummary, String explanation, bool dismissed,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? dismissedAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime evaluatedAt, String? key, String? code, Map<String, dynamic> params, bool current
});




}
/// @nodoc
class __$WardrobePackingFindingCopyWithImpl<$Res>
    implements _$WardrobePackingFindingCopyWith<$Res> {
  __$WardrobePackingFindingCopyWithImpl(this._self, this._then);

  final _WardrobePackingFinding _self;
  final $Res Function(_WardrobePackingFinding) _then;

/// Create a copy of WardrobePackingFinding
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? itemId = freezed,Object? source = null,Object? severity = null,Object? subjectSummary = null,Object? explanation = null,Object? dismissed = null,Object? dismissedAt = freezed,Object? evaluatedAt = null,Object? key = freezed,Object? code = freezed,Object? params = null,Object? current = null,}) {
  return _then(_WardrobePackingFinding(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,subjectSummary: null == subjectSummary ? _self.subjectSummary : subjectSummary // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,dismissed: null == dismissed ? _self.dismissed : dismissed // ignore: cast_nullable_to_non_nullable
as bool,dismissedAt: freezed == dismissedAt ? _self.dismissedAt : dismissedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,evaluatedAt: null == evaluatedAt ? _self.evaluatedAt : evaluatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,params: null == params ? _self._params : params // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobeTripDetailResponse {

 WardrobeTrip get trip; List<WardrobePackListItem> get items; List<WardrobePackingFinding> get findings; List<WardrobePackingFinding> get currentFindings;
/// Create a copy of WardrobeTripDetailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeTripDetailResponseCopyWith<WardrobeTripDetailResponse> get copyWith => _$WardrobeTripDetailResponseCopyWithImpl<WardrobeTripDetailResponse>(this as WardrobeTripDetailResponse, _$identity);

  /// Serializes this WardrobeTripDetailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeTripDetailResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeTripDetailResponse&&(identical(other.trip, _this.trip) || other.trip == _this.trip)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.findings, _this.findings)&&const DeepCollectionEquality().equals(other.currentFindings, _this.currentFindings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeTripDetailResponse;
  return Object.hash(runtimeType,_this.trip,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.findings),const DeepCollectionEquality().hash(_this.currentFindings));
}

@override
String toString() {
  final _this = this as WardrobeTripDetailResponse;
  return 'WardrobeTripDetailResponse(trip: ${_this.trip}, items: ${_this.items}, findings: ${_this.findings}, currentFindings: ${_this.currentFindings})';
}


}

/// @nodoc
abstract mixin class $WardrobeTripDetailResponseCopyWith<$Res>  {
  factory $WardrobeTripDetailResponseCopyWith(WardrobeTripDetailResponse value, $Res Function(WardrobeTripDetailResponse) _then) = _$WardrobeTripDetailResponseCopyWithImpl;
@useResult
$Res call({
 WardrobeTrip trip, List<WardrobePackListItem> items, List<WardrobePackingFinding> findings, List<WardrobePackingFinding> currentFindings
});


$WardrobeTripCopyWith<$Res> get trip;

}
/// @nodoc
class _$WardrobeTripDetailResponseCopyWithImpl<$Res>
    implements $WardrobeTripDetailResponseCopyWith<$Res> {
  _$WardrobeTripDetailResponseCopyWithImpl(this._self, this._then);

  final WardrobeTripDetailResponse _self;
  final $Res Function(WardrobeTripDetailResponse) _then;

/// Create a copy of WardrobeTripDetailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? trip = null,Object? items = null,Object? findings = null,Object? currentFindings = null,}) {
  return _then(WardrobeTripDetailResponse(
trip: null == trip ? _self.trip : trip // ignore: cast_nullable_to_non_nullable
as WardrobeTrip,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobePackListItem>,findings: null == findings ? _self.findings : findings // ignore: cast_nullable_to_non_nullable
as List<WardrobePackingFinding>,currentFindings: null == currentFindings ? _self.currentFindings : currentFindings // ignore: cast_nullable_to_non_nullable
as List<WardrobePackingFinding>,
  ));
}
/// Create a copy of WardrobeTripDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeTripCopyWith<$Res> get trip {
  
  return $WardrobeTripCopyWith<$Res>(_self.trip, (value) {
    return _then(_self.copyWith(trip: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeTripDetailResponse].
extension WardrobeTripDetailResponsePatterns on WardrobeTripDetailResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeTripDetailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeTripDetailResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeTripDetailResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeTripDetailResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeTripDetailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeTripDetailResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WardrobeTrip trip,  List<WardrobePackListItem> items,  List<WardrobePackingFinding> findings,  List<WardrobePackingFinding> currentFindings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeTripDetailResponse() when $default != null:
return $default(_that.trip,_that.items,_that.findings,_that.currentFindings);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WardrobeTrip trip,  List<WardrobePackListItem> items,  List<WardrobePackingFinding> findings,  List<WardrobePackingFinding> currentFindings)  $default,) {final _that = this;
switch (_that) {
case _WardrobeTripDetailResponse():
return $default(_that.trip,_that.items,_that.findings,_that.currentFindings);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WardrobeTrip trip,  List<WardrobePackListItem> items,  List<WardrobePackingFinding> findings,  List<WardrobePackingFinding> currentFindings)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeTripDetailResponse() when $default != null:
return $default(_that.trip,_that.items,_that.findings,_that.currentFindings);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeTripDetailResponse implements WardrobeTripDetailResponse {
  const _WardrobeTripDetailResponse({required this.trip,  List<WardrobePackListItem> items = const <WardrobePackListItem>[],  List<WardrobePackingFinding> findings = const <WardrobePackingFinding>[],  List<WardrobePackingFinding> currentFindings = const <WardrobePackingFinding>[]}): _items = items,_findings = findings,_currentFindings = currentFindings;
  factory _WardrobeTripDetailResponse.fromJson(Map<String, dynamic> json) => _$WardrobeTripDetailResponseFromJson(json);

@override final  WardrobeTrip trip;
 final  List<WardrobePackListItem> _items;
@override@JsonKey() List<WardrobePackListItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<WardrobePackingFinding> _findings;
@override@JsonKey() List<WardrobePackingFinding> get findings {
  if (_findings is EqualUnmodifiableListView) return _findings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_findings);
}

 final  List<WardrobePackingFinding> _currentFindings;
@override@JsonKey() List<WardrobePackingFinding> get currentFindings {
  if (_currentFindings is EqualUnmodifiableListView) return _currentFindings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_currentFindings);
}


/// Create a copy of WardrobeTripDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeTripDetailResponseCopyWith<_WardrobeTripDetailResponse> get copyWith => __$WardrobeTripDetailResponseCopyWithImpl<_WardrobeTripDetailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeTripDetailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeTripDetailResponse&&(identical(other.trip, trip) || other.trip == trip)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.findings, _findings)&&const DeepCollectionEquality().equals(other.currentFindings, _currentFindings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,trip,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_findings),const DeepCollectionEquality().hash(_currentFindings));
}

@override
String toString() {
    return 'WardrobeTripDetailResponse(trip: $trip, items: $items, findings: $findings, currentFindings: $currentFindings)';
}


}

/// @nodoc
abstract mixin class _$WardrobeTripDetailResponseCopyWith<$Res> implements $WardrobeTripDetailResponseCopyWith<$Res> {
  factory _$WardrobeTripDetailResponseCopyWith(_WardrobeTripDetailResponse value, $Res Function(_WardrobeTripDetailResponse) _then) = __$WardrobeTripDetailResponseCopyWithImpl;
@override @useResult
$Res call({
 WardrobeTrip trip, List<WardrobePackListItem> items, List<WardrobePackingFinding> findings, List<WardrobePackingFinding> currentFindings
});


@override $WardrobeTripCopyWith<$Res> get trip;

}
/// @nodoc
class __$WardrobeTripDetailResponseCopyWithImpl<$Res>
    implements _$WardrobeTripDetailResponseCopyWith<$Res> {
  __$WardrobeTripDetailResponseCopyWithImpl(this._self, this._then);

  final _WardrobeTripDetailResponse _self;
  final $Res Function(_WardrobeTripDetailResponse) _then;

/// Create a copy of WardrobeTripDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? trip = null,Object? items = null,Object? findings = null,Object? currentFindings = null,}) {
  return _then(_WardrobeTripDetailResponse(
trip: null == trip ? _self.trip : trip // ignore: cast_nullable_to_non_nullable
as WardrobeTrip,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobePackListItem>,findings: null == findings ? _self._findings : findings // ignore: cast_nullable_to_non_nullable
as List<WardrobePackingFinding>,currentFindings: null == currentFindings ? _self._currentFindings : currentFindings // ignore: cast_nullable_to_non_nullable
as List<WardrobePackingFinding>,
  ));
}

/// Create a copy of WardrobeTripDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeTripCopyWith<$Res> get trip {
  
  return $WardrobeTripCopyWith<$Res>(_self.trip, (value) {
    return _then(_self.copyWith(trip: value));
  });
}
}


/// @nodoc
mixin _$WardrobeTripsListResponse {

 List<WardrobeTrip> get trips; bool get hasMore;
/// Create a copy of WardrobeTripsListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeTripsListResponseCopyWith<WardrobeTripsListResponse> get copyWith => _$WardrobeTripsListResponseCopyWithImpl<WardrobeTripsListResponse>(this as WardrobeTripsListResponse, _$identity);

  /// Serializes this WardrobeTripsListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeTripsListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeTripsListResponse&&const DeepCollectionEquality().equals(other.trips, _this.trips)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeTripsListResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.trips),_this.hasMore);
}

@override
String toString() {
  final _this = this as WardrobeTripsListResponse;
  return 'WardrobeTripsListResponse(trips: ${_this.trips}, hasMore: ${_this.hasMore})';
}


}

/// @nodoc
abstract mixin class $WardrobeTripsListResponseCopyWith<$Res>  {
  factory $WardrobeTripsListResponseCopyWith(WardrobeTripsListResponse value, $Res Function(WardrobeTripsListResponse) _then) = _$WardrobeTripsListResponseCopyWithImpl;
@useResult
$Res call({
 List<WardrobeTrip> trips, bool hasMore
});




}
/// @nodoc
class _$WardrobeTripsListResponseCopyWithImpl<$Res>
    implements $WardrobeTripsListResponseCopyWith<$Res> {
  _$WardrobeTripsListResponseCopyWithImpl(this._self, this._then);

  final WardrobeTripsListResponse _self;
  final $Res Function(WardrobeTripsListResponse) _then;

/// Create a copy of WardrobeTripsListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? trips = null,Object? hasMore = null,}) {
  return _then(WardrobeTripsListResponse(
trips: null == trips ? _self.trips : trips // ignore: cast_nullable_to_non_nullable
as List<WardrobeTrip>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeTripsListResponse].
extension WardrobeTripsListResponsePatterns on WardrobeTripsListResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeTripsListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeTripsListResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeTripsListResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeTripsListResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeTripsListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeTripsListResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobeTrip> trips,  bool hasMore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeTripsListResponse() when $default != null:
return $default(_that.trips,_that.hasMore);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobeTrip> trips,  bool hasMore)  $default,) {final _that = this;
switch (_that) {
case _WardrobeTripsListResponse():
return $default(_that.trips,_that.hasMore);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobeTrip> trips,  bool hasMore)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeTripsListResponse() when $default != null:
return $default(_that.trips,_that.hasMore);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeTripsListResponse implements WardrobeTripsListResponse {
  const _WardrobeTripsListResponse({ List<WardrobeTrip> trips = const <WardrobeTrip>[], this.hasMore = false}): _trips = trips;
  factory _WardrobeTripsListResponse.fromJson(Map<String, dynamic> json) => _$WardrobeTripsListResponseFromJson(json);

 final  List<WardrobeTrip> _trips;
@override@JsonKey() List<WardrobeTrip> get trips {
  if (_trips is EqualUnmodifiableListView) return _trips;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trips);
}

@override@JsonKey() final  bool hasMore;

/// Create a copy of WardrobeTripsListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeTripsListResponseCopyWith<_WardrobeTripsListResponse> get copyWith => __$WardrobeTripsListResponseCopyWithImpl<_WardrobeTripsListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeTripsListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeTripsListResponse&&const DeepCollectionEquality().equals(other.trips, _trips)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_trips),hasMore);
}

@override
String toString() {
    return 'WardrobeTripsListResponse(trips: $trips, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class _$WardrobeTripsListResponseCopyWith<$Res> implements $WardrobeTripsListResponseCopyWith<$Res> {
  factory _$WardrobeTripsListResponseCopyWith(_WardrobeTripsListResponse value, $Res Function(_WardrobeTripsListResponse) _then) = __$WardrobeTripsListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobeTrip> trips, bool hasMore
});




}
/// @nodoc
class __$WardrobeTripsListResponseCopyWithImpl<$Res>
    implements _$WardrobeTripsListResponseCopyWith<$Res> {
  __$WardrobeTripsListResponseCopyWithImpl(this._self, this._then);

  final _WardrobeTripsListResponse _self;
  final $Res Function(_WardrobeTripsListResponse) _then;

/// Create a copy of WardrobeTripsListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? trips = null,Object? hasMore = null,}) {
  return _then(_WardrobeTripsListResponse(
trips: null == trips ? _self._trips : trips // ignore: cast_nullable_to_non_nullable
as List<WardrobeTrip>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobeTripDeleteResponse {

 bool get deleted; String get id;
/// Create a copy of WardrobeTripDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeTripDeleteResponseCopyWith<WardrobeTripDeleteResponse> get copyWith => _$WardrobeTripDeleteResponseCopyWithImpl<WardrobeTripDeleteResponse>(this as WardrobeTripDeleteResponse, _$identity);

  /// Serializes this WardrobeTripDeleteResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeTripDeleteResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeTripDeleteResponse&&(identical(other.deleted, _this.deleted) || other.deleted == _this.deleted)&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeTripDeleteResponse;
  return Object.hash(runtimeType,_this.deleted,_this.id);
}

@override
String toString() {
  final _this = this as WardrobeTripDeleteResponse;
  return 'WardrobeTripDeleteResponse(deleted: ${_this.deleted}, id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $WardrobeTripDeleteResponseCopyWith<$Res>  {
  factory $WardrobeTripDeleteResponseCopyWith(WardrobeTripDeleteResponse value, $Res Function(WardrobeTripDeleteResponse) _then) = _$WardrobeTripDeleteResponseCopyWithImpl;
@useResult
$Res call({
 bool deleted, String id
});




}
/// @nodoc
class _$WardrobeTripDeleteResponseCopyWithImpl<$Res>
    implements $WardrobeTripDeleteResponseCopyWith<$Res> {
  _$WardrobeTripDeleteResponseCopyWithImpl(this._self, this._then);

  final WardrobeTripDeleteResponse _self;
  final $Res Function(WardrobeTripDeleteResponse) _then;

/// Create a copy of WardrobeTripDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deleted = null,Object? id = null,}) {
  return _then(WardrobeTripDeleteResponse(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeTripDeleteResponse].
extension WardrobeTripDeleteResponsePatterns on WardrobeTripDeleteResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeTripDeleteResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeTripDeleteResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeTripDeleteResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeTripDeleteResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeTripDeleteResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeTripDeleteResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool deleted,  String id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeTripDeleteResponse() when $default != null:
return $default(_that.deleted,_that.id);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool deleted,  String id)  $default,) {final _that = this;
switch (_that) {
case _WardrobeTripDeleteResponse():
return $default(_that.deleted,_that.id);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool deleted,  String id)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeTripDeleteResponse() when $default != null:
return $default(_that.deleted,_that.id);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeTripDeleteResponse implements WardrobeTripDeleteResponse {
  const _WardrobeTripDeleteResponse({required this.deleted, required this.id});
  factory _WardrobeTripDeleteResponse.fromJson(Map<String, dynamic> json) => _$WardrobeTripDeleteResponseFromJson(json);

@override final  bool deleted;
@override final  String id;

/// Create a copy of WardrobeTripDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeTripDeleteResponseCopyWith<_WardrobeTripDeleteResponse> get copyWith => __$WardrobeTripDeleteResponseCopyWithImpl<_WardrobeTripDeleteResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeTripDeleteResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeTripDeleteResponse&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deleted,id);
}

@override
String toString() {
    return 'WardrobeTripDeleteResponse(deleted: $deleted, id: $id)';
}


}

/// @nodoc
abstract mixin class _$WardrobeTripDeleteResponseCopyWith<$Res> implements $WardrobeTripDeleteResponseCopyWith<$Res> {
  factory _$WardrobeTripDeleteResponseCopyWith(_WardrobeTripDeleteResponse value, $Res Function(_WardrobeTripDeleteResponse) _then) = __$WardrobeTripDeleteResponseCopyWithImpl;
@override @useResult
$Res call({
 bool deleted, String id
});




}
/// @nodoc
class __$WardrobeTripDeleteResponseCopyWithImpl<$Res>
    implements _$WardrobeTripDeleteResponseCopyWith<$Res> {
  __$WardrobeTripDeleteResponseCopyWithImpl(this._self, this._then);

  final _WardrobeTripDeleteResponse _self;
  final $Res Function(_WardrobeTripDeleteResponse) _then;

/// Create a copy of WardrobeTripDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deleted = null,Object? id = null,}) {
  return _then(_WardrobeTripDeleteResponse(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobePackItemDeleteResponse {

 bool get deleted; String get id;
/// Create a copy of WardrobePackItemDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePackItemDeleteResponseCopyWith<WardrobePackItemDeleteResponse> get copyWith => _$WardrobePackItemDeleteResponseCopyWithImpl<WardrobePackItemDeleteResponse>(this as WardrobePackItemDeleteResponse, _$identity);

  /// Serializes this WardrobePackItemDeleteResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePackItemDeleteResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePackItemDeleteResponse&&(identical(other.deleted, _this.deleted) || other.deleted == _this.deleted)&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePackItemDeleteResponse;
  return Object.hash(runtimeType,_this.deleted,_this.id);
}

@override
String toString() {
  final _this = this as WardrobePackItemDeleteResponse;
  return 'WardrobePackItemDeleteResponse(deleted: ${_this.deleted}, id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $WardrobePackItemDeleteResponseCopyWith<$Res>  {
  factory $WardrobePackItemDeleteResponseCopyWith(WardrobePackItemDeleteResponse value, $Res Function(WardrobePackItemDeleteResponse) _then) = _$WardrobePackItemDeleteResponseCopyWithImpl;
@useResult
$Res call({
 bool deleted, String id
});




}
/// @nodoc
class _$WardrobePackItemDeleteResponseCopyWithImpl<$Res>
    implements $WardrobePackItemDeleteResponseCopyWith<$Res> {
  _$WardrobePackItemDeleteResponseCopyWithImpl(this._self, this._then);

  final WardrobePackItemDeleteResponse _self;
  final $Res Function(WardrobePackItemDeleteResponse) _then;

/// Create a copy of WardrobePackItemDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deleted = null,Object? id = null,}) {
  return _then(WardrobePackItemDeleteResponse(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePackItemDeleteResponse].
extension WardrobePackItemDeleteResponsePatterns on WardrobePackItemDeleteResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePackItemDeleteResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePackItemDeleteResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePackItemDeleteResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePackItemDeleteResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePackItemDeleteResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePackItemDeleteResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool deleted,  String id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePackItemDeleteResponse() when $default != null:
return $default(_that.deleted,_that.id);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool deleted,  String id)  $default,) {final _that = this;
switch (_that) {
case _WardrobePackItemDeleteResponse():
return $default(_that.deleted,_that.id);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool deleted,  String id)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePackItemDeleteResponse() when $default != null:
return $default(_that.deleted,_that.id);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePackItemDeleteResponse implements WardrobePackItemDeleteResponse {
  const _WardrobePackItemDeleteResponse({required this.deleted, required this.id});
  factory _WardrobePackItemDeleteResponse.fromJson(Map<String, dynamic> json) => _$WardrobePackItemDeleteResponseFromJson(json);

@override final  bool deleted;
@override final  String id;

/// Create a copy of WardrobePackItemDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePackItemDeleteResponseCopyWith<_WardrobePackItemDeleteResponse> get copyWith => __$WardrobePackItemDeleteResponseCopyWithImpl<_WardrobePackItemDeleteResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePackItemDeleteResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePackItemDeleteResponse&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deleted,id);
}

@override
String toString() {
    return 'WardrobePackItemDeleteResponse(deleted: $deleted, id: $id)';
}


}

/// @nodoc
abstract mixin class _$WardrobePackItemDeleteResponseCopyWith<$Res> implements $WardrobePackItemDeleteResponseCopyWith<$Res> {
  factory _$WardrobePackItemDeleteResponseCopyWith(_WardrobePackItemDeleteResponse value, $Res Function(_WardrobePackItemDeleteResponse) _then) = __$WardrobePackItemDeleteResponseCopyWithImpl;
@override @useResult
$Res call({
 bool deleted, String id
});




}
/// @nodoc
class __$WardrobePackItemDeleteResponseCopyWithImpl<$Res>
    implements _$WardrobePackItemDeleteResponseCopyWith<$Res> {
  __$WardrobePackItemDeleteResponseCopyWithImpl(this._self, this._then);

  final _WardrobePackItemDeleteResponse _self;
  final $Res Function(_WardrobePackItemDeleteResponse) _then;

/// Create a copy of WardrobePackItemDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deleted = null,Object? id = null,}) {
  return _then(_WardrobePackItemDeleteResponse(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeDismissFindingRequest {

 String get findingId;
/// Create a copy of WardrobeDismissFindingRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeDismissFindingRequestCopyWith<WardrobeDismissFindingRequest> get copyWith => _$WardrobeDismissFindingRequestCopyWithImpl<WardrobeDismissFindingRequest>(this as WardrobeDismissFindingRequest, _$identity);

  /// Serializes this WardrobeDismissFindingRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeDismissFindingRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeDismissFindingRequest&&(identical(other.findingId, _this.findingId) || other.findingId == _this.findingId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeDismissFindingRequest;
  return Object.hash(runtimeType,_this.findingId);
}

@override
String toString() {
  final _this = this as WardrobeDismissFindingRequest;
  return 'WardrobeDismissFindingRequest(findingId: ${_this.findingId})';
}


}

/// @nodoc
abstract mixin class $WardrobeDismissFindingRequestCopyWith<$Res>  {
  factory $WardrobeDismissFindingRequestCopyWith(WardrobeDismissFindingRequest value, $Res Function(WardrobeDismissFindingRequest) _then) = _$WardrobeDismissFindingRequestCopyWithImpl;
@useResult
$Res call({
 String findingId
});




}
/// @nodoc
class _$WardrobeDismissFindingRequestCopyWithImpl<$Res>
    implements $WardrobeDismissFindingRequestCopyWith<$Res> {
  _$WardrobeDismissFindingRequestCopyWithImpl(this._self, this._then);

  final WardrobeDismissFindingRequest _self;
  final $Res Function(WardrobeDismissFindingRequest) _then;

/// Create a copy of WardrobeDismissFindingRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? findingId = null,}) {
  return _then(WardrobeDismissFindingRequest(
findingId: null == findingId ? _self.findingId : findingId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeDismissFindingRequest].
extension WardrobeDismissFindingRequestPatterns on WardrobeDismissFindingRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeDismissFindingRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeDismissFindingRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeDismissFindingRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeDismissFindingRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeDismissFindingRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeDismissFindingRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String findingId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeDismissFindingRequest() when $default != null:
return $default(_that.findingId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String findingId)  $default,) {final _that = this;
switch (_that) {
case _WardrobeDismissFindingRequest():
return $default(_that.findingId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String findingId)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeDismissFindingRequest() when $default != null:
return $default(_that.findingId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeDismissFindingRequest implements WardrobeDismissFindingRequest {
  const _WardrobeDismissFindingRequest({required this.findingId});
  factory _WardrobeDismissFindingRequest.fromJson(Map<String, dynamic> json) => _$WardrobeDismissFindingRequestFromJson(json);

@override final  String findingId;

/// Create a copy of WardrobeDismissFindingRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeDismissFindingRequestCopyWith<_WardrobeDismissFindingRequest> get copyWith => __$WardrobeDismissFindingRequestCopyWithImpl<_WardrobeDismissFindingRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeDismissFindingRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeDismissFindingRequest&&(identical(other.findingId, findingId) || other.findingId == findingId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,findingId);
}

@override
String toString() {
    return 'WardrobeDismissFindingRequest(findingId: $findingId)';
}


}

/// @nodoc
abstract mixin class _$WardrobeDismissFindingRequestCopyWith<$Res> implements $WardrobeDismissFindingRequestCopyWith<$Res> {
  factory _$WardrobeDismissFindingRequestCopyWith(_WardrobeDismissFindingRequest value, $Res Function(_WardrobeDismissFindingRequest) _then) = __$WardrobeDismissFindingRequestCopyWithImpl;
@override @useResult
$Res call({
 String findingId
});




}
/// @nodoc
class __$WardrobeDismissFindingRequestCopyWithImpl<$Res>
    implements _$WardrobeDismissFindingRequestCopyWith<$Res> {
  __$WardrobeDismissFindingRequestCopyWithImpl(this._self, this._then);

  final _WardrobeDismissFindingRequest _self;
  final $Res Function(_WardrobeDismissFindingRequest) _then;

/// Create a copy of WardrobeDismissFindingRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? findingId = null,}) {
  return _then(_WardrobeDismissFindingRequest(
findingId: null == findingId ? _self.findingId : findingId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeDismissFindingResponse {

 bool get dismissed;
/// Create a copy of WardrobeDismissFindingResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeDismissFindingResponseCopyWith<WardrobeDismissFindingResponse> get copyWith => _$WardrobeDismissFindingResponseCopyWithImpl<WardrobeDismissFindingResponse>(this as WardrobeDismissFindingResponse, _$identity);

  /// Serializes this WardrobeDismissFindingResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeDismissFindingResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeDismissFindingResponse&&(identical(other.dismissed, _this.dismissed) || other.dismissed == _this.dismissed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeDismissFindingResponse;
  return Object.hash(runtimeType,_this.dismissed);
}

@override
String toString() {
  final _this = this as WardrobeDismissFindingResponse;
  return 'WardrobeDismissFindingResponse(dismissed: ${_this.dismissed})';
}


}

/// @nodoc
abstract mixin class $WardrobeDismissFindingResponseCopyWith<$Res>  {
  factory $WardrobeDismissFindingResponseCopyWith(WardrobeDismissFindingResponse value, $Res Function(WardrobeDismissFindingResponse) _then) = _$WardrobeDismissFindingResponseCopyWithImpl;
@useResult
$Res call({
 bool dismissed
});




}
/// @nodoc
class _$WardrobeDismissFindingResponseCopyWithImpl<$Res>
    implements $WardrobeDismissFindingResponseCopyWith<$Res> {
  _$WardrobeDismissFindingResponseCopyWithImpl(this._self, this._then);

  final WardrobeDismissFindingResponse _self;
  final $Res Function(WardrobeDismissFindingResponse) _then;

/// Create a copy of WardrobeDismissFindingResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dismissed = null,}) {
  return _then(WardrobeDismissFindingResponse(
dismissed: null == dismissed ? _self.dismissed : dismissed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeDismissFindingResponse].
extension WardrobeDismissFindingResponsePatterns on WardrobeDismissFindingResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeDismissFindingResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeDismissFindingResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeDismissFindingResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeDismissFindingResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeDismissFindingResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeDismissFindingResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool dismissed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeDismissFindingResponse() when $default != null:
return $default(_that.dismissed);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool dismissed)  $default,) {final _that = this;
switch (_that) {
case _WardrobeDismissFindingResponse():
return $default(_that.dismissed);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool dismissed)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeDismissFindingResponse() when $default != null:
return $default(_that.dismissed);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeDismissFindingResponse implements WardrobeDismissFindingResponse {
  const _WardrobeDismissFindingResponse({this.dismissed = true});
  factory _WardrobeDismissFindingResponse.fromJson(Map<String, dynamic> json) => _$WardrobeDismissFindingResponseFromJson(json);

@override@JsonKey() final  bool dismissed;

/// Create a copy of WardrobeDismissFindingResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeDismissFindingResponseCopyWith<_WardrobeDismissFindingResponse> get copyWith => __$WardrobeDismissFindingResponseCopyWithImpl<_WardrobeDismissFindingResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeDismissFindingResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeDismissFindingResponse&&(identical(other.dismissed, dismissed) || other.dismissed == dismissed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dismissed);
}

@override
String toString() {
    return 'WardrobeDismissFindingResponse(dismissed: $dismissed)';
}


}

/// @nodoc
abstract mixin class _$WardrobeDismissFindingResponseCopyWith<$Res> implements $WardrobeDismissFindingResponseCopyWith<$Res> {
  factory _$WardrobeDismissFindingResponseCopyWith(_WardrobeDismissFindingResponse value, $Res Function(_WardrobeDismissFindingResponse) _then) = __$WardrobeDismissFindingResponseCopyWithImpl;
@override @useResult
$Res call({
 bool dismissed
});




}
/// @nodoc
class __$WardrobeDismissFindingResponseCopyWithImpl<$Res>
    implements _$WardrobeDismissFindingResponseCopyWith<$Res> {
  __$WardrobeDismissFindingResponseCopyWithImpl(this._self, this._then);

  final _WardrobeDismissFindingResponse _self;
  final $Res Function(_WardrobeDismissFindingResponse) _then;

/// Create a copy of WardrobeDismissFindingResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dismissed = null,}) {
  return _then(_WardrobeDismissFindingResponse(
dismissed: null == dismissed ? _self.dismissed : dismissed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobeEvaluateTripResponse {

@JsonKey(name: 'findings') List<WardrobeRuleFinding> get findings;
/// Create a copy of WardrobeEvaluateTripResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeEvaluateTripResponseCopyWith<WardrobeEvaluateTripResponse> get copyWith => _$WardrobeEvaluateTripResponseCopyWithImpl<WardrobeEvaluateTripResponse>(this as WardrobeEvaluateTripResponse, _$identity);

  /// Serializes this WardrobeEvaluateTripResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeEvaluateTripResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeEvaluateTripResponse&&const DeepCollectionEquality().equals(other.findings, _this.findings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeEvaluateTripResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.findings));
}

@override
String toString() {
  final _this = this as WardrobeEvaluateTripResponse;
  return 'WardrobeEvaluateTripResponse(findings: ${_this.findings})';
}


}

/// @nodoc
abstract mixin class $WardrobeEvaluateTripResponseCopyWith<$Res>  {
  factory $WardrobeEvaluateTripResponseCopyWith(WardrobeEvaluateTripResponse value, $Res Function(WardrobeEvaluateTripResponse) _then) = _$WardrobeEvaluateTripResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'findings') List<WardrobeRuleFinding> findings
});




}
/// @nodoc
class _$WardrobeEvaluateTripResponseCopyWithImpl<$Res>
    implements $WardrobeEvaluateTripResponseCopyWith<$Res> {
  _$WardrobeEvaluateTripResponseCopyWithImpl(this._self, this._then);

  final WardrobeEvaluateTripResponse _self;
  final $Res Function(WardrobeEvaluateTripResponse) _then;

/// Create a copy of WardrobeEvaluateTripResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? findings = null,}) {
  return _then(WardrobeEvaluateTripResponse(
findings: null == findings ? _self.findings : findings // ignore: cast_nullable_to_non_nullable
as List<WardrobeRuleFinding>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeEvaluateTripResponse].
extension WardrobeEvaluateTripResponsePatterns on WardrobeEvaluateTripResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeEvaluateTripResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeEvaluateTripResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeEvaluateTripResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeEvaluateTripResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeEvaluateTripResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeEvaluateTripResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'findings')  List<WardrobeRuleFinding> findings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeEvaluateTripResponse() when $default != null:
return $default(_that.findings);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'findings')  List<WardrobeRuleFinding> findings)  $default,) {final _that = this;
switch (_that) {
case _WardrobeEvaluateTripResponse():
return $default(_that.findings);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'findings')  List<WardrobeRuleFinding> findings)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeEvaluateTripResponse() when $default != null:
return $default(_that.findings);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _WardrobeEvaluateTripResponse implements WardrobeEvaluateTripResponse {
  const _WardrobeEvaluateTripResponse({@JsonKey(name: 'findings')  List<WardrobeRuleFinding> findings = const <WardrobeRuleFinding>[]}): _findings = findings;
  factory _WardrobeEvaluateTripResponse.fromJson(Map<String, dynamic> json) => _$WardrobeEvaluateTripResponseFromJson(json);

 final  List<WardrobeRuleFinding> _findings;
@override@JsonKey(name: 'findings') List<WardrobeRuleFinding> get findings {
  if (_findings is EqualUnmodifiableListView) return _findings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_findings);
}


/// Create a copy of WardrobeEvaluateTripResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeEvaluateTripResponseCopyWith<_WardrobeEvaluateTripResponse> get copyWith => __$WardrobeEvaluateTripResponseCopyWithImpl<_WardrobeEvaluateTripResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeEvaluateTripResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeEvaluateTripResponse&&const DeepCollectionEquality().equals(other.findings, _findings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_findings));
}

@override
String toString() {
    return 'WardrobeEvaluateTripResponse(findings: $findings)';
}


}

/// @nodoc
abstract mixin class _$WardrobeEvaluateTripResponseCopyWith<$Res> implements $WardrobeEvaluateTripResponseCopyWith<$Res> {
  factory _$WardrobeEvaluateTripResponseCopyWith(_WardrobeEvaluateTripResponse value, $Res Function(_WardrobeEvaluateTripResponse) _then) = __$WardrobeEvaluateTripResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'findings') List<WardrobeRuleFinding> findings
});




}
/// @nodoc
class __$WardrobeEvaluateTripResponseCopyWithImpl<$Res>
    implements _$WardrobeEvaluateTripResponseCopyWith<$Res> {
  __$WardrobeEvaluateTripResponseCopyWithImpl(this._self, this._then);

  final _WardrobeEvaluateTripResponse _self;
  final $Res Function(_WardrobeEvaluateTripResponse) _then;

/// Create a copy of WardrobeEvaluateTripResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? findings = null,}) {
  return _then(_WardrobeEvaluateTripResponse(
findings: null == findings ? _self._findings : findings // ignore: cast_nullable_to_non_nullable
as List<WardrobeRuleFinding>,
  ));
}


}


/// @nodoc
mixin _$WardrobeWishlistItem {

 String get id; String get groupId; String get product; String? get url; String? get desiredSize; String? get desiredColour; String? get fabricNote; int get targetPriceMinor; String get currency; String get priority; String? get reason; int get expectedOutfitCount; String get availability;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get purchaseDeadline;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get fulfilledAt; String? get sourceFulfillmentItemId;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get createdAt;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get updatedAt;
/// Create a copy of WardrobeWishlistItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeWishlistItemCopyWith<WardrobeWishlistItem> get copyWith => _$WardrobeWishlistItemCopyWithImpl<WardrobeWishlistItem>(this as WardrobeWishlistItem, _$identity);

  /// Serializes this WardrobeWishlistItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeWishlistItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeWishlistItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.product, _this.product) || other.product == _this.product)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.desiredSize, _this.desiredSize) || other.desiredSize == _this.desiredSize)&&(identical(other.desiredColour, _this.desiredColour) || other.desiredColour == _this.desiredColour)&&(identical(other.fabricNote, _this.fabricNote) || other.fabricNote == _this.fabricNote)&&(identical(other.targetPriceMinor, _this.targetPriceMinor) || other.targetPriceMinor == _this.targetPriceMinor)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.expectedOutfitCount, _this.expectedOutfitCount) || other.expectedOutfitCount == _this.expectedOutfitCount)&&(identical(other.availability, _this.availability) || other.availability == _this.availability)&&(identical(other.purchaseDeadline, _this.purchaseDeadline) || other.purchaseDeadline == _this.purchaseDeadline)&&(identical(other.fulfilledAt, _this.fulfilledAt) || other.fulfilledAt == _this.fulfilledAt)&&(identical(other.sourceFulfillmentItemId, _this.sourceFulfillmentItemId) || other.sourceFulfillmentItemId == _this.sourceFulfillmentItemId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeWishlistItem;
  return Object.hash(runtimeType,_this.id,_this.groupId,_this.product,_this.url,_this.desiredSize,_this.desiredColour,_this.fabricNote,_this.targetPriceMinor,_this.currency,_this.priority,_this.reason,_this.expectedOutfitCount,_this.availability,_this.purchaseDeadline,_this.fulfilledAt,_this.sourceFulfillmentItemId,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as WardrobeWishlistItem;
  return 'WardrobeWishlistItem(id: ${_this.id}, groupId: ${_this.groupId}, product: ${_this.product}, url: ${_this.url}, desiredSize: ${_this.desiredSize}, desiredColour: ${_this.desiredColour}, fabricNote: ${_this.fabricNote}, targetPriceMinor: ${_this.targetPriceMinor}, currency: ${_this.currency}, priority: ${_this.priority}, reason: ${_this.reason}, expectedOutfitCount: ${_this.expectedOutfitCount}, availability: ${_this.availability}, purchaseDeadline: ${_this.purchaseDeadline}, fulfilledAt: ${_this.fulfilledAt}, sourceFulfillmentItemId: ${_this.sourceFulfillmentItemId}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeWishlistItemCopyWith<$Res>  {
  factory $WardrobeWishlistItemCopyWith(WardrobeWishlistItem value, $Res Function(WardrobeWishlistItem) _then) = _$WardrobeWishlistItemCopyWithImpl;
@useResult
$Res call({
 String id, String groupId, String product, String? url, String? desiredSize, String? desiredColour, String? fabricNote, int targetPriceMinor, String currency, String priority, String? reason, int expectedOutfitCount, String availability,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? purchaseDeadline,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? fulfilledAt, String? sourceFulfillmentItemId,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt
});




}
/// @nodoc
class _$WardrobeWishlistItemCopyWithImpl<$Res>
    implements $WardrobeWishlistItemCopyWith<$Res> {
  _$WardrobeWishlistItemCopyWithImpl(this._self, this._then);

  final WardrobeWishlistItem _self;
  final $Res Function(WardrobeWishlistItem) _then;

/// Create a copy of WardrobeWishlistItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? groupId = null,Object? product = null,Object? url = freezed,Object? desiredSize = freezed,Object? desiredColour = freezed,Object? fabricNote = freezed,Object? targetPriceMinor = null,Object? currency = null,Object? priority = null,Object? reason = freezed,Object? expectedOutfitCount = null,Object? availability = null,Object? purchaseDeadline = freezed,Object? fulfilledAt = freezed,Object? sourceFulfillmentItemId = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(WardrobeWishlistItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,desiredSize: freezed == desiredSize ? _self.desiredSize : desiredSize // ignore: cast_nullable_to_non_nullable
as String?,desiredColour: freezed == desiredColour ? _self.desiredColour : desiredColour // ignore: cast_nullable_to_non_nullable
as String?,fabricNote: freezed == fabricNote ? _self.fabricNote : fabricNote // ignore: cast_nullable_to_non_nullable
as String?,targetPriceMinor: null == targetPriceMinor ? _self.targetPriceMinor : targetPriceMinor // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,expectedOutfitCount: null == expectedOutfitCount ? _self.expectedOutfitCount : expectedOutfitCount // ignore: cast_nullable_to_non_nullable
as int,availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as String,purchaseDeadline: freezed == purchaseDeadline ? _self.purchaseDeadline : purchaseDeadline // ignore: cast_nullable_to_non_nullable
as DateTime?,fulfilledAt: freezed == fulfilledAt ? _self.fulfilledAt : fulfilledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sourceFulfillmentItemId: freezed == sourceFulfillmentItemId ? _self.sourceFulfillmentItemId : sourceFulfillmentItemId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeWishlistItem].
extension WardrobeWishlistItemPatterns on WardrobeWishlistItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeWishlistItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeWishlistItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeWishlistItem value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeWishlistItem value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String groupId,  String product,  String? url,  String? desiredSize,  String? desiredColour,  String? fabricNote,  int targetPriceMinor,  String currency,  String priority,  String? reason,  int expectedOutfitCount,  String availability, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? purchaseDeadline, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? fulfilledAt,  String? sourceFulfillmentItemId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeWishlistItem() when $default != null:
return $default(_that.id,_that.groupId,_that.product,_that.url,_that.desiredSize,_that.desiredColour,_that.fabricNote,_that.targetPriceMinor,_that.currency,_that.priority,_that.reason,_that.expectedOutfitCount,_that.availability,_that.purchaseDeadline,_that.fulfilledAt,_that.sourceFulfillmentItemId,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String groupId,  String product,  String? url,  String? desiredSize,  String? desiredColour,  String? fabricNote,  int targetPriceMinor,  String currency,  String priority,  String? reason,  int expectedOutfitCount,  String availability, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? purchaseDeadline, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? fulfilledAt,  String? sourceFulfillmentItemId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistItem():
return $default(_that.id,_that.groupId,_that.product,_that.url,_that.desiredSize,_that.desiredColour,_that.fabricNote,_that.targetPriceMinor,_that.currency,_that.priority,_that.reason,_that.expectedOutfitCount,_that.availability,_that.purchaseDeadline,_that.fulfilledAt,_that.sourceFulfillmentItemId,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String groupId,  String product,  String? url,  String? desiredSize,  String? desiredColour,  String? fabricNote,  int targetPriceMinor,  String currency,  String priority,  String? reason,  int expectedOutfitCount,  String availability, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? purchaseDeadline, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? fulfilledAt,  String? sourceFulfillmentItemId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistItem() when $default != null:
return $default(_that.id,_that.groupId,_that.product,_that.url,_that.desiredSize,_that.desiredColour,_that.fabricNote,_that.targetPriceMinor,_that.currency,_that.priority,_that.reason,_that.expectedOutfitCount,_that.availability,_that.purchaseDeadline,_that.fulfilledAt,_that.sourceFulfillmentItemId,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeWishlistItem implements WardrobeWishlistItem {
  const _WardrobeWishlistItem({required this.id, required this.groupId, required this.product, this.url, this.desiredSize, this.desiredColour, this.fabricNote, this.targetPriceMinor = 0, this.currency = 'EUR', this.priority = WardrobeWishlistPriority.medium, this.reason, this.expectedOutfitCount = 0, this.availability = WardrobeWishlistAvailability.inStock, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.purchaseDeadline, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.fulfilledAt, this.sourceFulfillmentItemId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.updatedAt});
  factory _WardrobeWishlistItem.fromJson(Map<String, dynamic> json) => _$WardrobeWishlistItemFromJson(json);

@override final  String id;
@override final  String groupId;
@override final  String product;
@override final  String? url;
@override final  String? desiredSize;
@override final  String? desiredColour;
@override final  String? fabricNote;
@override@JsonKey() final  int targetPriceMinor;
@override@JsonKey() final  String currency;
@override@JsonKey() final  String priority;
@override final  String? reason;
@override@JsonKey() final  int expectedOutfitCount;
@override@JsonKey() final  String availability;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? purchaseDeadline;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? fulfilledAt;
@override final  String? sourceFulfillmentItemId;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime createdAt;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime updatedAt;

/// Create a copy of WardrobeWishlistItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeWishlistItemCopyWith<_WardrobeWishlistItem> get copyWith => __$WardrobeWishlistItemCopyWithImpl<_WardrobeWishlistItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeWishlistItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeWishlistItem&&(identical(other.id, id) || other.id == id)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.product, product) || other.product == product)&&(identical(other.url, url) || other.url == url)&&(identical(other.desiredSize, desiredSize) || other.desiredSize == desiredSize)&&(identical(other.desiredColour, desiredColour) || other.desiredColour == desiredColour)&&(identical(other.fabricNote, fabricNote) || other.fabricNote == fabricNote)&&(identical(other.targetPriceMinor, targetPriceMinor) || other.targetPriceMinor == targetPriceMinor)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.expectedOutfitCount, expectedOutfitCount) || other.expectedOutfitCount == expectedOutfitCount)&&(identical(other.availability, availability) || other.availability == availability)&&(identical(other.purchaseDeadline, purchaseDeadline) || other.purchaseDeadline == purchaseDeadline)&&(identical(other.fulfilledAt, fulfilledAt) || other.fulfilledAt == fulfilledAt)&&(identical(other.sourceFulfillmentItemId, sourceFulfillmentItemId) || other.sourceFulfillmentItemId == sourceFulfillmentItemId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,groupId,product,url,desiredSize,desiredColour,fabricNote,targetPriceMinor,currency,priority,reason,expectedOutfitCount,availability,purchaseDeadline,fulfilledAt,sourceFulfillmentItemId,createdAt,updatedAt);
}

@override
String toString() {
    return 'WardrobeWishlistItem(id: $id, groupId: $groupId, product: $product, url: $url, desiredSize: $desiredSize, desiredColour: $desiredColour, fabricNote: $fabricNote, targetPriceMinor: $targetPriceMinor, currency: $currency, priority: $priority, reason: $reason, expectedOutfitCount: $expectedOutfitCount, availability: $availability, purchaseDeadline: $purchaseDeadline, fulfilledAt: $fulfilledAt, sourceFulfillmentItemId: $sourceFulfillmentItemId, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeWishlistItemCopyWith<$Res> implements $WardrobeWishlistItemCopyWith<$Res> {
  factory _$WardrobeWishlistItemCopyWith(_WardrobeWishlistItem value, $Res Function(_WardrobeWishlistItem) _then) = __$WardrobeWishlistItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String groupId, String product, String? url, String? desiredSize, String? desiredColour, String? fabricNote, int targetPriceMinor, String currency, String priority, String? reason, int expectedOutfitCount, String availability,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? purchaseDeadline,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? fulfilledAt, String? sourceFulfillmentItemId,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt
});




}
/// @nodoc
class __$WardrobeWishlistItemCopyWithImpl<$Res>
    implements _$WardrobeWishlistItemCopyWith<$Res> {
  __$WardrobeWishlistItemCopyWithImpl(this._self, this._then);

  final _WardrobeWishlistItem _self;
  final $Res Function(_WardrobeWishlistItem) _then;

/// Create a copy of WardrobeWishlistItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? groupId = null,Object? product = null,Object? url = freezed,Object? desiredSize = freezed,Object? desiredColour = freezed,Object? fabricNote = freezed,Object? targetPriceMinor = null,Object? currency = null,Object? priority = null,Object? reason = freezed,Object? expectedOutfitCount = null,Object? availability = null,Object? purchaseDeadline = freezed,Object? fulfilledAt = freezed,Object? sourceFulfillmentItemId = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_WardrobeWishlistItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,desiredSize: freezed == desiredSize ? _self.desiredSize : desiredSize // ignore: cast_nullable_to_non_nullable
as String?,desiredColour: freezed == desiredColour ? _self.desiredColour : desiredColour // ignore: cast_nullable_to_non_nullable
as String?,fabricNote: freezed == fabricNote ? _self.fabricNote : fabricNote // ignore: cast_nullable_to_non_nullable
as String?,targetPriceMinor: null == targetPriceMinor ? _self.targetPriceMinor : targetPriceMinor // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,expectedOutfitCount: null == expectedOutfitCount ? _self.expectedOutfitCount : expectedOutfitCount // ignore: cast_nullable_to_non_nullable
as int,availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as String,purchaseDeadline: freezed == purchaseDeadline ? _self.purchaseDeadline : purchaseDeadline // ignore: cast_nullable_to_non_nullable
as DateTime?,fulfilledAt: freezed == fulfilledAt ? _self.fulfilledAt : fulfilledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sourceFulfillmentItemId: freezed == sourceFulfillmentItemId ? _self.sourceFulfillmentItemId : sourceFulfillmentItemId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$WardrobeWishlistWriteRequest {

 String get product; String? get url; String? get desiredSize; String? get desiredColour; String? get fabricNote; int get targetPriceMinor; String get currency; String get priority; String? get reason; int get expectedOutfitCount; String get availability;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get purchaseDeadline;
/// Create a copy of WardrobeWishlistWriteRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeWishlistWriteRequestCopyWith<WardrobeWishlistWriteRequest> get copyWith => _$WardrobeWishlistWriteRequestCopyWithImpl<WardrobeWishlistWriteRequest>(this as WardrobeWishlistWriteRequest, _$identity);

  /// Serializes this WardrobeWishlistWriteRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeWishlistWriteRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeWishlistWriteRequest&&(identical(other.product, _this.product) || other.product == _this.product)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.desiredSize, _this.desiredSize) || other.desiredSize == _this.desiredSize)&&(identical(other.desiredColour, _this.desiredColour) || other.desiredColour == _this.desiredColour)&&(identical(other.fabricNote, _this.fabricNote) || other.fabricNote == _this.fabricNote)&&(identical(other.targetPriceMinor, _this.targetPriceMinor) || other.targetPriceMinor == _this.targetPriceMinor)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.expectedOutfitCount, _this.expectedOutfitCount) || other.expectedOutfitCount == _this.expectedOutfitCount)&&(identical(other.availability, _this.availability) || other.availability == _this.availability)&&(identical(other.purchaseDeadline, _this.purchaseDeadline) || other.purchaseDeadline == _this.purchaseDeadline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeWishlistWriteRequest;
  return Object.hash(runtimeType,_this.product,_this.url,_this.desiredSize,_this.desiredColour,_this.fabricNote,_this.targetPriceMinor,_this.currency,_this.priority,_this.reason,_this.expectedOutfitCount,_this.availability,_this.purchaseDeadline);
}

@override
String toString() {
  final _this = this as WardrobeWishlistWriteRequest;
  return 'WardrobeWishlistWriteRequest(product: ${_this.product}, url: ${_this.url}, desiredSize: ${_this.desiredSize}, desiredColour: ${_this.desiredColour}, fabricNote: ${_this.fabricNote}, targetPriceMinor: ${_this.targetPriceMinor}, currency: ${_this.currency}, priority: ${_this.priority}, reason: ${_this.reason}, expectedOutfitCount: ${_this.expectedOutfitCount}, availability: ${_this.availability}, purchaseDeadline: ${_this.purchaseDeadline})';
}


}

/// @nodoc
abstract mixin class $WardrobeWishlistWriteRequestCopyWith<$Res>  {
  factory $WardrobeWishlistWriteRequestCopyWith(WardrobeWishlistWriteRequest value, $Res Function(WardrobeWishlistWriteRequest) _then) = _$WardrobeWishlistWriteRequestCopyWithImpl;
@useResult
$Res call({
 String product, String? url, String? desiredSize, String? desiredColour, String? fabricNote, int targetPriceMinor, String currency, String priority, String? reason, int expectedOutfitCount, String availability,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? purchaseDeadline
});




}
/// @nodoc
class _$WardrobeWishlistWriteRequestCopyWithImpl<$Res>
    implements $WardrobeWishlistWriteRequestCopyWith<$Res> {
  _$WardrobeWishlistWriteRequestCopyWithImpl(this._self, this._then);

  final WardrobeWishlistWriteRequest _self;
  final $Res Function(WardrobeWishlistWriteRequest) _then;

/// Create a copy of WardrobeWishlistWriteRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? product = null,Object? url = freezed,Object? desiredSize = freezed,Object? desiredColour = freezed,Object? fabricNote = freezed,Object? targetPriceMinor = null,Object? currency = null,Object? priority = null,Object? reason = freezed,Object? expectedOutfitCount = null,Object? availability = null,Object? purchaseDeadline = freezed,}) {
  return _then(WardrobeWishlistWriteRequest(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,desiredSize: freezed == desiredSize ? _self.desiredSize : desiredSize // ignore: cast_nullable_to_non_nullable
as String?,desiredColour: freezed == desiredColour ? _self.desiredColour : desiredColour // ignore: cast_nullable_to_non_nullable
as String?,fabricNote: freezed == fabricNote ? _self.fabricNote : fabricNote // ignore: cast_nullable_to_non_nullable
as String?,targetPriceMinor: null == targetPriceMinor ? _self.targetPriceMinor : targetPriceMinor // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,expectedOutfitCount: null == expectedOutfitCount ? _self.expectedOutfitCount : expectedOutfitCount // ignore: cast_nullable_to_non_nullable
as int,availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as String,purchaseDeadline: freezed == purchaseDeadline ? _self.purchaseDeadline : purchaseDeadline // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeWishlistWriteRequest].
extension WardrobeWishlistWriteRequestPatterns on WardrobeWishlistWriteRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeWishlistWriteRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeWishlistWriteRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeWishlistWriteRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistWriteRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeWishlistWriteRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistWriteRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String product,  String? url,  String? desiredSize,  String? desiredColour,  String? fabricNote,  int targetPriceMinor,  String currency,  String priority,  String? reason,  int expectedOutfitCount,  String availability, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? purchaseDeadline)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeWishlistWriteRequest() when $default != null:
return $default(_that.product,_that.url,_that.desiredSize,_that.desiredColour,_that.fabricNote,_that.targetPriceMinor,_that.currency,_that.priority,_that.reason,_that.expectedOutfitCount,_that.availability,_that.purchaseDeadline);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String product,  String? url,  String? desiredSize,  String? desiredColour,  String? fabricNote,  int targetPriceMinor,  String currency,  String priority,  String? reason,  int expectedOutfitCount,  String availability, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? purchaseDeadline)  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistWriteRequest():
return $default(_that.product,_that.url,_that.desiredSize,_that.desiredColour,_that.fabricNote,_that.targetPriceMinor,_that.currency,_that.priority,_that.reason,_that.expectedOutfitCount,_that.availability,_that.purchaseDeadline);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String product,  String? url,  String? desiredSize,  String? desiredColour,  String? fabricNote,  int targetPriceMinor,  String currency,  String priority,  String? reason,  int expectedOutfitCount,  String availability, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? purchaseDeadline)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistWriteRequest() when $default != null:
return $default(_that.product,_that.url,_that.desiredSize,_that.desiredColour,_that.fabricNote,_that.targetPriceMinor,_that.currency,_that.priority,_that.reason,_that.expectedOutfitCount,_that.availability,_that.purchaseDeadline);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeWishlistWriteRequest implements WardrobeWishlistWriteRequest {
  const _WardrobeWishlistWriteRequest({required this.product, this.url, this.desiredSize, this.desiredColour, this.fabricNote, this.targetPriceMinor = 0, this.currency = 'EUR', this.priority = WardrobeWishlistPriority.medium, this.reason, this.expectedOutfitCount = 0, this.availability = WardrobeWishlistAvailability.inStock, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.purchaseDeadline});
  factory _WardrobeWishlistWriteRequest.fromJson(Map<String, dynamic> json) => _$WardrobeWishlistWriteRequestFromJson(json);

@override final  String product;
@override final  String? url;
@override final  String? desiredSize;
@override final  String? desiredColour;
@override final  String? fabricNote;
@override@JsonKey() final  int targetPriceMinor;
@override@JsonKey() final  String currency;
@override@JsonKey() final  String priority;
@override final  String? reason;
@override@JsonKey() final  int expectedOutfitCount;
@override@JsonKey() final  String availability;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? purchaseDeadline;

/// Create a copy of WardrobeWishlistWriteRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeWishlistWriteRequestCopyWith<_WardrobeWishlistWriteRequest> get copyWith => __$WardrobeWishlistWriteRequestCopyWithImpl<_WardrobeWishlistWriteRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeWishlistWriteRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeWishlistWriteRequest&&(identical(other.product, product) || other.product == product)&&(identical(other.url, url) || other.url == url)&&(identical(other.desiredSize, desiredSize) || other.desiredSize == desiredSize)&&(identical(other.desiredColour, desiredColour) || other.desiredColour == desiredColour)&&(identical(other.fabricNote, fabricNote) || other.fabricNote == fabricNote)&&(identical(other.targetPriceMinor, targetPriceMinor) || other.targetPriceMinor == targetPriceMinor)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.expectedOutfitCount, expectedOutfitCount) || other.expectedOutfitCount == expectedOutfitCount)&&(identical(other.availability, availability) || other.availability == availability)&&(identical(other.purchaseDeadline, purchaseDeadline) || other.purchaseDeadline == purchaseDeadline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,product,url,desiredSize,desiredColour,fabricNote,targetPriceMinor,currency,priority,reason,expectedOutfitCount,availability,purchaseDeadline);
}

@override
String toString() {
    return 'WardrobeWishlistWriteRequest(product: $product, url: $url, desiredSize: $desiredSize, desiredColour: $desiredColour, fabricNote: $fabricNote, targetPriceMinor: $targetPriceMinor, currency: $currency, priority: $priority, reason: $reason, expectedOutfitCount: $expectedOutfitCount, availability: $availability, purchaseDeadline: $purchaseDeadline)';
}


}

/// @nodoc
abstract mixin class _$WardrobeWishlistWriteRequestCopyWith<$Res> implements $WardrobeWishlistWriteRequestCopyWith<$Res> {
  factory _$WardrobeWishlistWriteRequestCopyWith(_WardrobeWishlistWriteRequest value, $Res Function(_WardrobeWishlistWriteRequest) _then) = __$WardrobeWishlistWriteRequestCopyWithImpl;
@override @useResult
$Res call({
 String product, String? url, String? desiredSize, String? desiredColour, String? fabricNote, int targetPriceMinor, String currency, String priority, String? reason, int expectedOutfitCount, String availability,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? purchaseDeadline
});




}
/// @nodoc
class __$WardrobeWishlistWriteRequestCopyWithImpl<$Res>
    implements _$WardrobeWishlistWriteRequestCopyWith<$Res> {
  __$WardrobeWishlistWriteRequestCopyWithImpl(this._self, this._then);

  final _WardrobeWishlistWriteRequest _self;
  final $Res Function(_WardrobeWishlistWriteRequest) _then;

/// Create a copy of WardrobeWishlistWriteRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? product = null,Object? url = freezed,Object? desiredSize = freezed,Object? desiredColour = freezed,Object? fabricNote = freezed,Object? targetPriceMinor = null,Object? currency = null,Object? priority = null,Object? reason = freezed,Object? expectedOutfitCount = null,Object? availability = null,Object? purchaseDeadline = freezed,}) {
  return _then(_WardrobeWishlistWriteRequest(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,desiredSize: freezed == desiredSize ? _self.desiredSize : desiredSize // ignore: cast_nullable_to_non_nullable
as String?,desiredColour: freezed == desiredColour ? _self.desiredColour : desiredColour // ignore: cast_nullable_to_non_nullable
as String?,fabricNote: freezed == fabricNote ? _self.fabricNote : fabricNote // ignore: cast_nullable_to_non_nullable
as String?,targetPriceMinor: null == targetPriceMinor ? _self.targetPriceMinor : targetPriceMinor // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,expectedOutfitCount: null == expectedOutfitCount ? _self.expectedOutfitCount : expectedOutfitCount // ignore: cast_nullable_to_non_nullable
as int,availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as String,purchaseDeadline: freezed == purchaseDeadline ? _self.purchaseDeadline : purchaseDeadline // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$WardrobePriceEvent {

 String get id; String get wishlistItemId; int get priceMinor; String get currency; String get source;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get observedAt;
/// Create a copy of WardrobePriceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePriceEventCopyWith<WardrobePriceEvent> get copyWith => _$WardrobePriceEventCopyWithImpl<WardrobePriceEvent>(this as WardrobePriceEvent, _$identity);

  /// Serializes this WardrobePriceEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePriceEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePriceEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.wishlistItemId, _this.wishlistItemId) || other.wishlistItemId == _this.wishlistItemId)&&(identical(other.priceMinor, _this.priceMinor) || other.priceMinor == _this.priceMinor)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.observedAt, _this.observedAt) || other.observedAt == _this.observedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePriceEvent;
  return Object.hash(runtimeType,_this.id,_this.wishlistItemId,_this.priceMinor,_this.currency,_this.source,_this.observedAt);
}

@override
String toString() {
  final _this = this as WardrobePriceEvent;
  return 'WardrobePriceEvent(id: ${_this.id}, wishlistItemId: ${_this.wishlistItemId}, priceMinor: ${_this.priceMinor}, currency: ${_this.currency}, source: ${_this.source}, observedAt: ${_this.observedAt})';
}


}

/// @nodoc
abstract mixin class $WardrobePriceEventCopyWith<$Res>  {
  factory $WardrobePriceEventCopyWith(WardrobePriceEvent value, $Res Function(WardrobePriceEvent) _then) = _$WardrobePriceEventCopyWithImpl;
@useResult
$Res call({
 String id, String wishlistItemId, int priceMinor, String currency, String source,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime observedAt
});




}
/// @nodoc
class _$WardrobePriceEventCopyWithImpl<$Res>
    implements $WardrobePriceEventCopyWith<$Res> {
  _$WardrobePriceEventCopyWithImpl(this._self, this._then);

  final WardrobePriceEvent _self;
  final $Res Function(WardrobePriceEvent) _then;

/// Create a copy of WardrobePriceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? wishlistItemId = null,Object? priceMinor = null,Object? currency = null,Object? source = null,Object? observedAt = null,}) {
  return _then(WardrobePriceEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,wishlistItemId: null == wishlistItemId ? _self.wishlistItemId : wishlistItemId // ignore: cast_nullable_to_non_nullable
as String,priceMinor: null == priceMinor ? _self.priceMinor : priceMinor // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,observedAt: null == observedAt ? _self.observedAt : observedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePriceEvent].
extension WardrobePriceEventPatterns on WardrobePriceEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePriceEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePriceEvent() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePriceEvent value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePriceEvent():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePriceEvent value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePriceEvent() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String wishlistItemId,  int priceMinor,  String currency,  String source, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime observedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePriceEvent() when $default != null:
return $default(_that.id,_that.wishlistItemId,_that.priceMinor,_that.currency,_that.source,_that.observedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String wishlistItemId,  int priceMinor,  String currency,  String source, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime observedAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobePriceEvent():
return $default(_that.id,_that.wishlistItemId,_that.priceMinor,_that.currency,_that.source,_that.observedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String wishlistItemId,  int priceMinor,  String currency,  String source, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime observedAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePriceEvent() when $default != null:
return $default(_that.id,_that.wishlistItemId,_that.priceMinor,_that.currency,_that.source,_that.observedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePriceEvent implements WardrobePriceEvent {
  const _WardrobePriceEvent({required this.id, required this.wishlistItemId, required this.priceMinor, required this.currency, required this.source, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.observedAt});
  factory _WardrobePriceEvent.fromJson(Map<String, dynamic> json) => _$WardrobePriceEventFromJson(json);

@override final  String id;
@override final  String wishlistItemId;
@override final  int priceMinor;
@override final  String currency;
@override final  String source;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime observedAt;

/// Create a copy of WardrobePriceEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePriceEventCopyWith<_WardrobePriceEvent> get copyWith => __$WardrobePriceEventCopyWithImpl<_WardrobePriceEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePriceEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePriceEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.wishlistItemId, wishlistItemId) || other.wishlistItemId == wishlistItemId)&&(identical(other.priceMinor, priceMinor) || other.priceMinor == priceMinor)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.source, source) || other.source == source)&&(identical(other.observedAt, observedAt) || other.observedAt == observedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,wishlistItemId,priceMinor,currency,source,observedAt);
}

@override
String toString() {
    return 'WardrobePriceEvent(id: $id, wishlistItemId: $wishlistItemId, priceMinor: $priceMinor, currency: $currency, source: $source, observedAt: $observedAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobePriceEventCopyWith<$Res> implements $WardrobePriceEventCopyWith<$Res> {
  factory _$WardrobePriceEventCopyWith(_WardrobePriceEvent value, $Res Function(_WardrobePriceEvent) _then) = __$WardrobePriceEventCopyWithImpl;
@override @useResult
$Res call({
 String id, String wishlistItemId, int priceMinor, String currency, String source,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime observedAt
});




}
/// @nodoc
class __$WardrobePriceEventCopyWithImpl<$Res>
    implements _$WardrobePriceEventCopyWith<$Res> {
  __$WardrobePriceEventCopyWithImpl(this._self, this._then);

  final _WardrobePriceEvent _self;
  final $Res Function(_WardrobePriceEvent) _then;

/// Create a copy of WardrobePriceEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? wishlistItemId = null,Object? priceMinor = null,Object? currency = null,Object? source = null,Object? observedAt = null,}) {
  return _then(_WardrobePriceEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,wishlistItemId: null == wishlistItemId ? _self.wishlistItemId : wishlistItemId // ignore: cast_nullable_to_non_nullable
as String,priceMinor: null == priceMinor ? _self.priceMinor : priceMinor // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,observedAt: null == observedAt ? _self.observedAt : observedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$WardrobeAddPriceEventRequest {

 int get priceMinor; String get currency; String get source;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get observedAt;
/// Create a copy of WardrobeAddPriceEventRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeAddPriceEventRequestCopyWith<WardrobeAddPriceEventRequest> get copyWith => _$WardrobeAddPriceEventRequestCopyWithImpl<WardrobeAddPriceEventRequest>(this as WardrobeAddPriceEventRequest, _$identity);

  /// Serializes this WardrobeAddPriceEventRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeAddPriceEventRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeAddPriceEventRequest&&(identical(other.priceMinor, _this.priceMinor) || other.priceMinor == _this.priceMinor)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.observedAt, _this.observedAt) || other.observedAt == _this.observedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeAddPriceEventRequest;
  return Object.hash(runtimeType,_this.priceMinor,_this.currency,_this.source,_this.observedAt);
}

@override
String toString() {
  final _this = this as WardrobeAddPriceEventRequest;
  return 'WardrobeAddPriceEventRequest(priceMinor: ${_this.priceMinor}, currency: ${_this.currency}, source: ${_this.source}, observedAt: ${_this.observedAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeAddPriceEventRequestCopyWith<$Res>  {
  factory $WardrobeAddPriceEventRequestCopyWith(WardrobeAddPriceEventRequest value, $Res Function(WardrobeAddPriceEventRequest) _then) = _$WardrobeAddPriceEventRequestCopyWithImpl;
@useResult
$Res call({
 int priceMinor, String currency, String source,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? observedAt
});




}
/// @nodoc
class _$WardrobeAddPriceEventRequestCopyWithImpl<$Res>
    implements $WardrobeAddPriceEventRequestCopyWith<$Res> {
  _$WardrobeAddPriceEventRequestCopyWithImpl(this._self, this._then);

  final WardrobeAddPriceEventRequest _self;
  final $Res Function(WardrobeAddPriceEventRequest) _then;

/// Create a copy of WardrobeAddPriceEventRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? priceMinor = null,Object? currency = null,Object? source = null,Object? observedAt = freezed,}) {
  return _then(WardrobeAddPriceEventRequest(
priceMinor: null == priceMinor ? _self.priceMinor : priceMinor // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,observedAt: freezed == observedAt ? _self.observedAt : observedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeAddPriceEventRequest].
extension WardrobeAddPriceEventRequestPatterns on WardrobeAddPriceEventRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeAddPriceEventRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeAddPriceEventRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeAddPriceEventRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeAddPriceEventRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeAddPriceEventRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeAddPriceEventRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int priceMinor,  String currency,  String source, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? observedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeAddPriceEventRequest() when $default != null:
return $default(_that.priceMinor,_that.currency,_that.source,_that.observedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int priceMinor,  String currency,  String source, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? observedAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeAddPriceEventRequest():
return $default(_that.priceMinor,_that.currency,_that.source,_that.observedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int priceMinor,  String currency,  String source, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? observedAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeAddPriceEventRequest() when $default != null:
return $default(_that.priceMinor,_that.currency,_that.source,_that.observedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeAddPriceEventRequest implements WardrobeAddPriceEventRequest {
  const _WardrobeAddPriceEventRequest({required this.priceMinor, required this.currency, required this.source, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.observedAt});
  factory _WardrobeAddPriceEventRequest.fromJson(Map<String, dynamic> json) => _$WardrobeAddPriceEventRequestFromJson(json);

@override final  int priceMinor;
@override final  String currency;
@override final  String source;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? observedAt;

/// Create a copy of WardrobeAddPriceEventRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeAddPriceEventRequestCopyWith<_WardrobeAddPriceEventRequest> get copyWith => __$WardrobeAddPriceEventRequestCopyWithImpl<_WardrobeAddPriceEventRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeAddPriceEventRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeAddPriceEventRequest&&(identical(other.priceMinor, priceMinor) || other.priceMinor == priceMinor)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.source, source) || other.source == source)&&(identical(other.observedAt, observedAt) || other.observedAt == observedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,priceMinor,currency,source,observedAt);
}

@override
String toString() {
    return 'WardrobeAddPriceEventRequest(priceMinor: $priceMinor, currency: $currency, source: $source, observedAt: $observedAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeAddPriceEventRequestCopyWith<$Res> implements $WardrobeAddPriceEventRequestCopyWith<$Res> {
  factory _$WardrobeAddPriceEventRequestCopyWith(_WardrobeAddPriceEventRequest value, $Res Function(_WardrobeAddPriceEventRequest) _then) = __$WardrobeAddPriceEventRequestCopyWithImpl;
@override @useResult
$Res call({
 int priceMinor, String currency, String source,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? observedAt
});




}
/// @nodoc
class __$WardrobeAddPriceEventRequestCopyWithImpl<$Res>
    implements _$WardrobeAddPriceEventRequestCopyWith<$Res> {
  __$WardrobeAddPriceEventRequestCopyWithImpl(this._self, this._then);

  final _WardrobeAddPriceEventRequest _self;
  final $Res Function(_WardrobeAddPriceEventRequest) _then;

/// Create a copy of WardrobeAddPriceEventRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? priceMinor = null,Object? currency = null,Object? source = null,Object? observedAt = freezed,}) {
  return _then(_WardrobeAddPriceEventRequest(
priceMinor: null == priceMinor ? _self.priceMinor : priceMinor // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,observedAt: freezed == observedAt ? _self.observedAt : observedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$WardrobeWishlistDetailResponse {

 WardrobeWishlistItem get item; List<WardrobePriceEvent> get priceLog; List<WardrobeRuleFinding> get advice;
/// Create a copy of WardrobeWishlistDetailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeWishlistDetailResponseCopyWith<WardrobeWishlistDetailResponse> get copyWith => _$WardrobeWishlistDetailResponseCopyWithImpl<WardrobeWishlistDetailResponse>(this as WardrobeWishlistDetailResponse, _$identity);

  /// Serializes this WardrobeWishlistDetailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeWishlistDetailResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeWishlistDetailResponse&&(identical(other.item, _this.item) || other.item == _this.item)&&const DeepCollectionEquality().equals(other.priceLog, _this.priceLog)&&const DeepCollectionEquality().equals(other.advice, _this.advice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeWishlistDetailResponse;
  return Object.hash(runtimeType,_this.item,const DeepCollectionEquality().hash(_this.priceLog),const DeepCollectionEquality().hash(_this.advice));
}

@override
String toString() {
  final _this = this as WardrobeWishlistDetailResponse;
  return 'WardrobeWishlistDetailResponse(item: ${_this.item}, priceLog: ${_this.priceLog}, advice: ${_this.advice})';
}


}

/// @nodoc
abstract mixin class $WardrobeWishlistDetailResponseCopyWith<$Res>  {
  factory $WardrobeWishlistDetailResponseCopyWith(WardrobeWishlistDetailResponse value, $Res Function(WardrobeWishlistDetailResponse) _then) = _$WardrobeWishlistDetailResponseCopyWithImpl;
@useResult
$Res call({
 WardrobeWishlistItem item, List<WardrobePriceEvent> priceLog, List<WardrobeRuleFinding> advice
});


$WardrobeWishlistItemCopyWith<$Res> get item;

}
/// @nodoc
class _$WardrobeWishlistDetailResponseCopyWithImpl<$Res>
    implements $WardrobeWishlistDetailResponseCopyWith<$Res> {
  _$WardrobeWishlistDetailResponseCopyWithImpl(this._self, this._then);

  final WardrobeWishlistDetailResponse _self;
  final $Res Function(WardrobeWishlistDetailResponse) _then;

/// Create a copy of WardrobeWishlistDetailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? priceLog = null,Object? advice = null,}) {
  return _then(WardrobeWishlistDetailResponse(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as WardrobeWishlistItem,priceLog: null == priceLog ? _self.priceLog : priceLog // ignore: cast_nullable_to_non_nullable
as List<WardrobePriceEvent>,advice: null == advice ? _self.advice : advice // ignore: cast_nullable_to_non_nullable
as List<WardrobeRuleFinding>,
  ));
}
/// Create a copy of WardrobeWishlistDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeWishlistItemCopyWith<$Res> get item {
  
  return $WardrobeWishlistItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeWishlistDetailResponse].
extension WardrobeWishlistDetailResponsePatterns on WardrobeWishlistDetailResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeWishlistDetailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeWishlistDetailResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeWishlistDetailResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistDetailResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeWishlistDetailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistDetailResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WardrobeWishlistItem item,  List<WardrobePriceEvent> priceLog,  List<WardrobeRuleFinding> advice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeWishlistDetailResponse() when $default != null:
return $default(_that.item,_that.priceLog,_that.advice);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WardrobeWishlistItem item,  List<WardrobePriceEvent> priceLog,  List<WardrobeRuleFinding> advice)  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistDetailResponse():
return $default(_that.item,_that.priceLog,_that.advice);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WardrobeWishlistItem item,  List<WardrobePriceEvent> priceLog,  List<WardrobeRuleFinding> advice)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistDetailResponse() when $default != null:
return $default(_that.item,_that.priceLog,_that.advice);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeWishlistDetailResponse implements WardrobeWishlistDetailResponse {
  const _WardrobeWishlistDetailResponse({required this.item,  List<WardrobePriceEvent> priceLog = const <WardrobePriceEvent>[],  List<WardrobeRuleFinding> advice = const <WardrobeRuleFinding>[]}): _priceLog = priceLog,_advice = advice;
  factory _WardrobeWishlistDetailResponse.fromJson(Map<String, dynamic> json) => _$WardrobeWishlistDetailResponseFromJson(json);

@override final  WardrobeWishlistItem item;
 final  List<WardrobePriceEvent> _priceLog;
@override@JsonKey() List<WardrobePriceEvent> get priceLog {
  if (_priceLog is EqualUnmodifiableListView) return _priceLog;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_priceLog);
}

 final  List<WardrobeRuleFinding> _advice;
@override@JsonKey() List<WardrobeRuleFinding> get advice {
  if (_advice is EqualUnmodifiableListView) return _advice;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_advice);
}


/// Create a copy of WardrobeWishlistDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeWishlistDetailResponseCopyWith<_WardrobeWishlistDetailResponse> get copyWith => __$WardrobeWishlistDetailResponseCopyWithImpl<_WardrobeWishlistDetailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeWishlistDetailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeWishlistDetailResponse&&(identical(other.item, item) || other.item == item)&&const DeepCollectionEquality().equals(other.priceLog, _priceLog)&&const DeepCollectionEquality().equals(other.advice, _advice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,item,const DeepCollectionEquality().hash(_priceLog),const DeepCollectionEquality().hash(_advice));
}

@override
String toString() {
    return 'WardrobeWishlistDetailResponse(item: $item, priceLog: $priceLog, advice: $advice)';
}


}

/// @nodoc
abstract mixin class _$WardrobeWishlistDetailResponseCopyWith<$Res> implements $WardrobeWishlistDetailResponseCopyWith<$Res> {
  factory _$WardrobeWishlistDetailResponseCopyWith(_WardrobeWishlistDetailResponse value, $Res Function(_WardrobeWishlistDetailResponse) _then) = __$WardrobeWishlistDetailResponseCopyWithImpl;
@override @useResult
$Res call({
 WardrobeWishlistItem item, List<WardrobePriceEvent> priceLog, List<WardrobeRuleFinding> advice
});


@override $WardrobeWishlistItemCopyWith<$Res> get item;

}
/// @nodoc
class __$WardrobeWishlistDetailResponseCopyWithImpl<$Res>
    implements _$WardrobeWishlistDetailResponseCopyWith<$Res> {
  __$WardrobeWishlistDetailResponseCopyWithImpl(this._self, this._then);

  final _WardrobeWishlistDetailResponse _self;
  final $Res Function(_WardrobeWishlistDetailResponse) _then;

/// Create a copy of WardrobeWishlistDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? priceLog = null,Object? advice = null,}) {
  return _then(_WardrobeWishlistDetailResponse(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as WardrobeWishlistItem,priceLog: null == priceLog ? _self._priceLog : priceLog // ignore: cast_nullable_to_non_nullable
as List<WardrobePriceEvent>,advice: null == advice ? _self._advice : advice // ignore: cast_nullable_to_non_nullable
as List<WardrobeRuleFinding>,
  ));
}

/// Create a copy of WardrobeWishlistDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeWishlistItemCopyWith<$Res> get item {
  
  return $WardrobeWishlistItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// @nodoc
mixin _$WardrobeWishlistListResponse {

 List<WardrobeWishlistItem> get items; bool get hasMore;
/// Create a copy of WardrobeWishlistListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeWishlistListResponseCopyWith<WardrobeWishlistListResponse> get copyWith => _$WardrobeWishlistListResponseCopyWithImpl<WardrobeWishlistListResponse>(this as WardrobeWishlistListResponse, _$identity);

  /// Serializes this WardrobeWishlistListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeWishlistListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeWishlistListResponse&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeWishlistListResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.hasMore);
}

@override
String toString() {
  final _this = this as WardrobeWishlistListResponse;
  return 'WardrobeWishlistListResponse(items: ${_this.items}, hasMore: ${_this.hasMore})';
}


}

/// @nodoc
abstract mixin class $WardrobeWishlistListResponseCopyWith<$Res>  {
  factory $WardrobeWishlistListResponseCopyWith(WardrobeWishlistListResponse value, $Res Function(WardrobeWishlistListResponse) _then) = _$WardrobeWishlistListResponseCopyWithImpl;
@useResult
$Res call({
 List<WardrobeWishlistItem> items, bool hasMore
});




}
/// @nodoc
class _$WardrobeWishlistListResponseCopyWithImpl<$Res>
    implements $WardrobeWishlistListResponseCopyWith<$Res> {
  _$WardrobeWishlistListResponseCopyWithImpl(this._self, this._then);

  final WardrobeWishlistListResponse _self;
  final $Res Function(WardrobeWishlistListResponse) _then;

/// Create a copy of WardrobeWishlistListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? hasMore = null,}) {
  return _then(WardrobeWishlistListResponse(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeWishlistItem>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeWishlistListResponse].
extension WardrobeWishlistListResponsePatterns on WardrobeWishlistListResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeWishlistListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeWishlistListResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeWishlistListResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistListResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeWishlistListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistListResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobeWishlistItem> items,  bool hasMore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeWishlistListResponse() when $default != null:
return $default(_that.items,_that.hasMore);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobeWishlistItem> items,  bool hasMore)  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistListResponse():
return $default(_that.items,_that.hasMore);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobeWishlistItem> items,  bool hasMore)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistListResponse() when $default != null:
return $default(_that.items,_that.hasMore);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeWishlistListResponse implements WardrobeWishlistListResponse {
  const _WardrobeWishlistListResponse({ List<WardrobeWishlistItem> items = const <WardrobeWishlistItem>[], this.hasMore = false}): _items = items;
  factory _WardrobeWishlistListResponse.fromJson(Map<String, dynamic> json) => _$WardrobeWishlistListResponseFromJson(json);

 final  List<WardrobeWishlistItem> _items;
@override@JsonKey() List<WardrobeWishlistItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  bool hasMore;

/// Create a copy of WardrobeWishlistListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeWishlistListResponseCopyWith<_WardrobeWishlistListResponse> get copyWith => __$WardrobeWishlistListResponseCopyWithImpl<_WardrobeWishlistListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeWishlistListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeWishlistListResponse&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),hasMore);
}

@override
String toString() {
    return 'WardrobeWishlistListResponse(items: $items, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class _$WardrobeWishlistListResponseCopyWith<$Res> implements $WardrobeWishlistListResponseCopyWith<$Res> {
  factory _$WardrobeWishlistListResponseCopyWith(_WardrobeWishlistListResponse value, $Res Function(_WardrobeWishlistListResponse) _then) = __$WardrobeWishlistListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobeWishlistItem> items, bool hasMore
});




}
/// @nodoc
class __$WardrobeWishlistListResponseCopyWithImpl<$Res>
    implements _$WardrobeWishlistListResponseCopyWith<$Res> {
  __$WardrobeWishlistListResponseCopyWithImpl(this._self, this._then);

  final _WardrobeWishlistListResponse _self;
  final $Res Function(_WardrobeWishlistListResponse) _then;

/// Create a copy of WardrobeWishlistListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? hasMore = null,}) {
  return _then(_WardrobeWishlistListResponse(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeWishlistItem>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobeWishlistDeleteResponse {

 bool get deleted; String get id;
/// Create a copy of WardrobeWishlistDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeWishlistDeleteResponseCopyWith<WardrobeWishlistDeleteResponse> get copyWith => _$WardrobeWishlistDeleteResponseCopyWithImpl<WardrobeWishlistDeleteResponse>(this as WardrobeWishlistDeleteResponse, _$identity);

  /// Serializes this WardrobeWishlistDeleteResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeWishlistDeleteResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeWishlistDeleteResponse&&(identical(other.deleted, _this.deleted) || other.deleted == _this.deleted)&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeWishlistDeleteResponse;
  return Object.hash(runtimeType,_this.deleted,_this.id);
}

@override
String toString() {
  final _this = this as WardrobeWishlistDeleteResponse;
  return 'WardrobeWishlistDeleteResponse(deleted: ${_this.deleted}, id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $WardrobeWishlistDeleteResponseCopyWith<$Res>  {
  factory $WardrobeWishlistDeleteResponseCopyWith(WardrobeWishlistDeleteResponse value, $Res Function(WardrobeWishlistDeleteResponse) _then) = _$WardrobeWishlistDeleteResponseCopyWithImpl;
@useResult
$Res call({
 bool deleted, String id
});




}
/// @nodoc
class _$WardrobeWishlistDeleteResponseCopyWithImpl<$Res>
    implements $WardrobeWishlistDeleteResponseCopyWith<$Res> {
  _$WardrobeWishlistDeleteResponseCopyWithImpl(this._self, this._then);

  final WardrobeWishlistDeleteResponse _self;
  final $Res Function(WardrobeWishlistDeleteResponse) _then;

/// Create a copy of WardrobeWishlistDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deleted = null,Object? id = null,}) {
  return _then(WardrobeWishlistDeleteResponse(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeWishlistDeleteResponse].
extension WardrobeWishlistDeleteResponsePatterns on WardrobeWishlistDeleteResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeWishlistDeleteResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeWishlistDeleteResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeWishlistDeleteResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistDeleteResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeWishlistDeleteResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistDeleteResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool deleted,  String id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeWishlistDeleteResponse() when $default != null:
return $default(_that.deleted,_that.id);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool deleted,  String id)  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistDeleteResponse():
return $default(_that.deleted,_that.id);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool deleted,  String id)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistDeleteResponse() when $default != null:
return $default(_that.deleted,_that.id);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeWishlistDeleteResponse implements WardrobeWishlistDeleteResponse {
  const _WardrobeWishlistDeleteResponse({required this.deleted, required this.id});
  factory _WardrobeWishlistDeleteResponse.fromJson(Map<String, dynamic> json) => _$WardrobeWishlistDeleteResponseFromJson(json);

@override final  bool deleted;
@override final  String id;

/// Create a copy of WardrobeWishlistDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeWishlistDeleteResponseCopyWith<_WardrobeWishlistDeleteResponse> get copyWith => __$WardrobeWishlistDeleteResponseCopyWithImpl<_WardrobeWishlistDeleteResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeWishlistDeleteResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeWishlistDeleteResponse&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deleted,id);
}

@override
String toString() {
    return 'WardrobeWishlistDeleteResponse(deleted: $deleted, id: $id)';
}


}

/// @nodoc
abstract mixin class _$WardrobeWishlistDeleteResponseCopyWith<$Res> implements $WardrobeWishlistDeleteResponseCopyWith<$Res> {
  factory _$WardrobeWishlistDeleteResponseCopyWith(_WardrobeWishlistDeleteResponse value, $Res Function(_WardrobeWishlistDeleteResponse) _then) = __$WardrobeWishlistDeleteResponseCopyWithImpl;
@override @useResult
$Res call({
 bool deleted, String id
});




}
/// @nodoc
class __$WardrobeWishlistDeleteResponseCopyWithImpl<$Res>
    implements _$WardrobeWishlistDeleteResponseCopyWith<$Res> {
  __$WardrobeWishlistDeleteResponseCopyWithImpl(this._self, this._then);

  final _WardrobeWishlistDeleteResponse _self;
  final $Res Function(_WardrobeWishlistDeleteResponse) _then;

/// Create a copy of WardrobeWishlistDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deleted = null,Object? id = null,}) {
  return _then(_WardrobeWishlistDeleteResponse(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeWishlistPriceEventsResponse {

 List<WardrobePriceEvent> get priceEvents;
/// Create a copy of WardrobeWishlistPriceEventsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeWishlistPriceEventsResponseCopyWith<WardrobeWishlistPriceEventsResponse> get copyWith => _$WardrobeWishlistPriceEventsResponseCopyWithImpl<WardrobeWishlistPriceEventsResponse>(this as WardrobeWishlistPriceEventsResponse, _$identity);

  /// Serializes this WardrobeWishlistPriceEventsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeWishlistPriceEventsResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeWishlistPriceEventsResponse&&const DeepCollectionEquality().equals(other.priceEvents, _this.priceEvents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeWishlistPriceEventsResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.priceEvents));
}

@override
String toString() {
  final _this = this as WardrobeWishlistPriceEventsResponse;
  return 'WardrobeWishlistPriceEventsResponse(priceEvents: ${_this.priceEvents})';
}


}

/// @nodoc
abstract mixin class $WardrobeWishlistPriceEventsResponseCopyWith<$Res>  {
  factory $WardrobeWishlistPriceEventsResponseCopyWith(WardrobeWishlistPriceEventsResponse value, $Res Function(WardrobeWishlistPriceEventsResponse) _then) = _$WardrobeWishlistPriceEventsResponseCopyWithImpl;
@useResult
$Res call({
 List<WardrobePriceEvent> priceEvents
});




}
/// @nodoc
class _$WardrobeWishlistPriceEventsResponseCopyWithImpl<$Res>
    implements $WardrobeWishlistPriceEventsResponseCopyWith<$Res> {
  _$WardrobeWishlistPriceEventsResponseCopyWithImpl(this._self, this._then);

  final WardrobeWishlistPriceEventsResponse _self;
  final $Res Function(WardrobeWishlistPriceEventsResponse) _then;

/// Create a copy of WardrobeWishlistPriceEventsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? priceEvents = null,}) {
  return _then(WardrobeWishlistPriceEventsResponse(
priceEvents: null == priceEvents ? _self.priceEvents : priceEvents // ignore: cast_nullable_to_non_nullable
as List<WardrobePriceEvent>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeWishlistPriceEventsResponse].
extension WardrobeWishlistPriceEventsResponsePatterns on WardrobeWishlistPriceEventsResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeWishlistPriceEventsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeWishlistPriceEventsResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeWishlistPriceEventsResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistPriceEventsResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeWishlistPriceEventsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistPriceEventsResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobePriceEvent> priceEvents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeWishlistPriceEventsResponse() when $default != null:
return $default(_that.priceEvents);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobePriceEvent> priceEvents)  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistPriceEventsResponse():
return $default(_that.priceEvents);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobePriceEvent> priceEvents)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistPriceEventsResponse() when $default != null:
return $default(_that.priceEvents);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeWishlistPriceEventsResponse implements WardrobeWishlistPriceEventsResponse {
  const _WardrobeWishlistPriceEventsResponse({ List<WardrobePriceEvent> priceEvents = const <WardrobePriceEvent>[]}): _priceEvents = priceEvents;
  factory _WardrobeWishlistPriceEventsResponse.fromJson(Map<String, dynamic> json) => _$WardrobeWishlistPriceEventsResponseFromJson(json);

 final  List<WardrobePriceEvent> _priceEvents;
@override@JsonKey() List<WardrobePriceEvent> get priceEvents {
  if (_priceEvents is EqualUnmodifiableListView) return _priceEvents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_priceEvents);
}


/// Create a copy of WardrobeWishlistPriceEventsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeWishlistPriceEventsResponseCopyWith<_WardrobeWishlistPriceEventsResponse> get copyWith => __$WardrobeWishlistPriceEventsResponseCopyWithImpl<_WardrobeWishlistPriceEventsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeWishlistPriceEventsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeWishlistPriceEventsResponse&&const DeepCollectionEquality().equals(other.priceEvents, _priceEvents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_priceEvents));
}

@override
String toString() {
    return 'WardrobeWishlistPriceEventsResponse(priceEvents: $priceEvents)';
}


}

/// @nodoc
abstract mixin class _$WardrobeWishlistPriceEventsResponseCopyWith<$Res> implements $WardrobeWishlistPriceEventsResponseCopyWith<$Res> {
  factory _$WardrobeWishlistPriceEventsResponseCopyWith(_WardrobeWishlistPriceEventsResponse value, $Res Function(_WardrobeWishlistPriceEventsResponse) _then) = __$WardrobeWishlistPriceEventsResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobePriceEvent> priceEvents
});




}
/// @nodoc
class __$WardrobeWishlistPriceEventsResponseCopyWithImpl<$Res>
    implements _$WardrobeWishlistPriceEventsResponseCopyWith<$Res> {
  __$WardrobeWishlistPriceEventsResponseCopyWithImpl(this._self, this._then);

  final _WardrobeWishlistPriceEventsResponse _self;
  final $Res Function(_WardrobeWishlistPriceEventsResponse) _then;

/// Create a copy of WardrobeWishlistPriceEventsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? priceEvents = null,}) {
  return _then(_WardrobeWishlistPriceEventsResponse(
priceEvents: null == priceEvents ? _self._priceEvents : priceEvents // ignore: cast_nullable_to_non_nullable
as List<WardrobePriceEvent>,
  ));
}


}


/// @nodoc
mixin _$WardrobeWishlistAdviceResponse {

 List<WardrobeRuleFinding> get advice;
/// Create a copy of WardrobeWishlistAdviceResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeWishlistAdviceResponseCopyWith<WardrobeWishlistAdviceResponse> get copyWith => _$WardrobeWishlistAdviceResponseCopyWithImpl<WardrobeWishlistAdviceResponse>(this as WardrobeWishlistAdviceResponse, _$identity);

  /// Serializes this WardrobeWishlistAdviceResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeWishlistAdviceResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeWishlistAdviceResponse&&const DeepCollectionEquality().equals(other.advice, _this.advice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeWishlistAdviceResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.advice));
}

@override
String toString() {
  final _this = this as WardrobeWishlistAdviceResponse;
  return 'WardrobeWishlistAdviceResponse(advice: ${_this.advice})';
}


}

/// @nodoc
abstract mixin class $WardrobeWishlistAdviceResponseCopyWith<$Res>  {
  factory $WardrobeWishlistAdviceResponseCopyWith(WardrobeWishlistAdviceResponse value, $Res Function(WardrobeWishlistAdviceResponse) _then) = _$WardrobeWishlistAdviceResponseCopyWithImpl;
@useResult
$Res call({
 List<WardrobeRuleFinding> advice
});




}
/// @nodoc
class _$WardrobeWishlistAdviceResponseCopyWithImpl<$Res>
    implements $WardrobeWishlistAdviceResponseCopyWith<$Res> {
  _$WardrobeWishlistAdviceResponseCopyWithImpl(this._self, this._then);

  final WardrobeWishlistAdviceResponse _self;
  final $Res Function(WardrobeWishlistAdviceResponse) _then;

/// Create a copy of WardrobeWishlistAdviceResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? advice = null,}) {
  return _then(WardrobeWishlistAdviceResponse(
advice: null == advice ? _self.advice : advice // ignore: cast_nullable_to_non_nullable
as List<WardrobeRuleFinding>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeWishlistAdviceResponse].
extension WardrobeWishlistAdviceResponsePatterns on WardrobeWishlistAdviceResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeWishlistAdviceResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeWishlistAdviceResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeWishlistAdviceResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistAdviceResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeWishlistAdviceResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistAdviceResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobeRuleFinding> advice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeWishlistAdviceResponse() when $default != null:
return $default(_that.advice);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobeRuleFinding> advice)  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistAdviceResponse():
return $default(_that.advice);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobeRuleFinding> advice)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistAdviceResponse() when $default != null:
return $default(_that.advice);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeWishlistAdviceResponse implements WardrobeWishlistAdviceResponse {
  const _WardrobeWishlistAdviceResponse({ List<WardrobeRuleFinding> advice = const <WardrobeRuleFinding>[]}): _advice = advice;
  factory _WardrobeWishlistAdviceResponse.fromJson(Map<String, dynamic> json) => _$WardrobeWishlistAdviceResponseFromJson(json);

 final  List<WardrobeRuleFinding> _advice;
@override@JsonKey() List<WardrobeRuleFinding> get advice {
  if (_advice is EqualUnmodifiableListView) return _advice;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_advice);
}


/// Create a copy of WardrobeWishlistAdviceResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeWishlistAdviceResponseCopyWith<_WardrobeWishlistAdviceResponse> get copyWith => __$WardrobeWishlistAdviceResponseCopyWithImpl<_WardrobeWishlistAdviceResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeWishlistAdviceResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeWishlistAdviceResponse&&const DeepCollectionEquality().equals(other.advice, _advice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_advice));
}

@override
String toString() {
    return 'WardrobeWishlistAdviceResponse(advice: $advice)';
}


}

/// @nodoc
abstract mixin class _$WardrobeWishlistAdviceResponseCopyWith<$Res> implements $WardrobeWishlistAdviceResponseCopyWith<$Res> {
  factory _$WardrobeWishlistAdviceResponseCopyWith(_WardrobeWishlistAdviceResponse value, $Res Function(_WardrobeWishlistAdviceResponse) _then) = __$WardrobeWishlistAdviceResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobeRuleFinding> advice
});




}
/// @nodoc
class __$WardrobeWishlistAdviceResponseCopyWithImpl<$Res>
    implements _$WardrobeWishlistAdviceResponseCopyWith<$Res> {
  __$WardrobeWishlistAdviceResponseCopyWithImpl(this._self, this._then);

  final _WardrobeWishlistAdviceResponse _self;
  final $Res Function(_WardrobeWishlistAdviceResponse) _then;

/// Create a copy of WardrobeWishlistAdviceResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? advice = null,}) {
  return _then(_WardrobeWishlistAdviceResponse(
advice: null == advice ? _self._advice : advice // ignore: cast_nullable_to_non_nullable
as List<WardrobeRuleFinding>,
  ));
}


}


/// @nodoc
mixin _$WardrobeWishlistFulfillRequest {

 String get sourceItemId;
/// Create a copy of WardrobeWishlistFulfillRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeWishlistFulfillRequestCopyWith<WardrobeWishlistFulfillRequest> get copyWith => _$WardrobeWishlistFulfillRequestCopyWithImpl<WardrobeWishlistFulfillRequest>(this as WardrobeWishlistFulfillRequest, _$identity);

  /// Serializes this WardrobeWishlistFulfillRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeWishlistFulfillRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeWishlistFulfillRequest&&(identical(other.sourceItemId, _this.sourceItemId) || other.sourceItemId == _this.sourceItemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeWishlistFulfillRequest;
  return Object.hash(runtimeType,_this.sourceItemId);
}

@override
String toString() {
  final _this = this as WardrobeWishlistFulfillRequest;
  return 'WardrobeWishlistFulfillRequest(sourceItemId: ${_this.sourceItemId})';
}


}

/// @nodoc
abstract mixin class $WardrobeWishlistFulfillRequestCopyWith<$Res>  {
  factory $WardrobeWishlistFulfillRequestCopyWith(WardrobeWishlistFulfillRequest value, $Res Function(WardrobeWishlistFulfillRequest) _then) = _$WardrobeWishlistFulfillRequestCopyWithImpl;
@useResult
$Res call({
 String sourceItemId
});




}
/// @nodoc
class _$WardrobeWishlistFulfillRequestCopyWithImpl<$Res>
    implements $WardrobeWishlistFulfillRequestCopyWith<$Res> {
  _$WardrobeWishlistFulfillRequestCopyWithImpl(this._self, this._then);

  final WardrobeWishlistFulfillRequest _self;
  final $Res Function(WardrobeWishlistFulfillRequest) _then;

/// Create a copy of WardrobeWishlistFulfillRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceItemId = null,}) {
  return _then(WardrobeWishlistFulfillRequest(
sourceItemId: null == sourceItemId ? _self.sourceItemId : sourceItemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeWishlistFulfillRequest].
extension WardrobeWishlistFulfillRequestPatterns on WardrobeWishlistFulfillRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeWishlistFulfillRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeWishlistFulfillRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeWishlistFulfillRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistFulfillRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeWishlistFulfillRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeWishlistFulfillRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sourceItemId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeWishlistFulfillRequest() when $default != null:
return $default(_that.sourceItemId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sourceItemId)  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistFulfillRequest():
return $default(_that.sourceItemId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sourceItemId)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeWishlistFulfillRequest() when $default != null:
return $default(_that.sourceItemId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeWishlistFulfillRequest implements WardrobeWishlistFulfillRequest {
  const _WardrobeWishlistFulfillRequest({required this.sourceItemId});
  factory _WardrobeWishlistFulfillRequest.fromJson(Map<String, dynamic> json) => _$WardrobeWishlistFulfillRequestFromJson(json);

@override final  String sourceItemId;

/// Create a copy of WardrobeWishlistFulfillRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeWishlistFulfillRequestCopyWith<_WardrobeWishlistFulfillRequest> get copyWith => __$WardrobeWishlistFulfillRequestCopyWithImpl<_WardrobeWishlistFulfillRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeWishlistFulfillRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeWishlistFulfillRequest&&(identical(other.sourceItemId, sourceItemId) || other.sourceItemId == sourceItemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sourceItemId);
}

@override
String toString() {
    return 'WardrobeWishlistFulfillRequest(sourceItemId: $sourceItemId)';
}


}

/// @nodoc
abstract mixin class _$WardrobeWishlistFulfillRequestCopyWith<$Res> implements $WardrobeWishlistFulfillRequestCopyWith<$Res> {
  factory _$WardrobeWishlistFulfillRequestCopyWith(_WardrobeWishlistFulfillRequest value, $Res Function(_WardrobeWishlistFulfillRequest) _then) = __$WardrobeWishlistFulfillRequestCopyWithImpl;
@override @useResult
$Res call({
 String sourceItemId
});




}
/// @nodoc
class __$WardrobeWishlistFulfillRequestCopyWithImpl<$Res>
    implements _$WardrobeWishlistFulfillRequestCopyWith<$Res> {
  __$WardrobeWishlistFulfillRequestCopyWithImpl(this._self, this._then);

  final _WardrobeWishlistFulfillRequest _self;
  final $Res Function(_WardrobeWishlistFulfillRequest) _then;

/// Create a copy of WardrobeWishlistFulfillRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceItemId = null,}) {
  return _then(_WardrobeWishlistFulfillRequest(
sourceItemId: null == sourceItemId ? _self.sourceItemId : sourceItemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeResaleListing {

 String get id; String get itemId; String get groupId; String get status; String? get title; String? get description; String? get customDescription; String? get platform; String? get listingUrl;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get listingDate; int get initialAskingPriceMinor; int get currentAskingPriceMinor; int? get minPriceMinor; String get currency; int? get salePriceMinor; int? get feesMinor; int? get shippingMinor; int? get netProceedsMinor; int? get profitLossMinor; bool get hasPurchase; int? get originalPurchasePriceMinor; String? get buyer; String? get tracking; String? get paymentStatus;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get soldAt; bool get forced;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get delistedAt; String? get condition; String? get suggestedCondition; int? get suggestedPriceMinor; String? get suggestedCurrency;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get createdAt;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get updatedAt;
/// Create a copy of WardrobeResaleListing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeResaleListingCopyWith<WardrobeResaleListing> get copyWith => _$WardrobeResaleListingCopyWithImpl<WardrobeResaleListing>(this as WardrobeResaleListing, _$identity);

  /// Serializes this WardrobeResaleListing to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeResaleListing;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeResaleListing&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.customDescription, _this.customDescription) || other.customDescription == _this.customDescription)&&(identical(other.platform, _this.platform) || other.platform == _this.platform)&&(identical(other.listingUrl, _this.listingUrl) || other.listingUrl == _this.listingUrl)&&(identical(other.listingDate, _this.listingDate) || other.listingDate == _this.listingDate)&&(identical(other.initialAskingPriceMinor, _this.initialAskingPriceMinor) || other.initialAskingPriceMinor == _this.initialAskingPriceMinor)&&(identical(other.currentAskingPriceMinor, _this.currentAskingPriceMinor) || other.currentAskingPriceMinor == _this.currentAskingPriceMinor)&&(identical(other.minPriceMinor, _this.minPriceMinor) || other.minPriceMinor == _this.minPriceMinor)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.salePriceMinor, _this.salePriceMinor) || other.salePriceMinor == _this.salePriceMinor)&&(identical(other.feesMinor, _this.feesMinor) || other.feesMinor == _this.feesMinor)&&(identical(other.shippingMinor, _this.shippingMinor) || other.shippingMinor == _this.shippingMinor)&&(identical(other.netProceedsMinor, _this.netProceedsMinor) || other.netProceedsMinor == _this.netProceedsMinor)&&(identical(other.profitLossMinor, _this.profitLossMinor) || other.profitLossMinor == _this.profitLossMinor)&&(identical(other.hasPurchase, _this.hasPurchase) || other.hasPurchase == _this.hasPurchase)&&(identical(other.originalPurchasePriceMinor, _this.originalPurchasePriceMinor) || other.originalPurchasePriceMinor == _this.originalPurchasePriceMinor)&&(identical(other.buyer, _this.buyer) || other.buyer == _this.buyer)&&(identical(other.tracking, _this.tracking) || other.tracking == _this.tracking)&&(identical(other.paymentStatus, _this.paymentStatus) || other.paymentStatus == _this.paymentStatus)&&(identical(other.soldAt, _this.soldAt) || other.soldAt == _this.soldAt)&&(identical(other.forced, _this.forced) || other.forced == _this.forced)&&(identical(other.delistedAt, _this.delistedAt) || other.delistedAt == _this.delistedAt)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.suggestedCondition, _this.suggestedCondition) || other.suggestedCondition == _this.suggestedCondition)&&(identical(other.suggestedPriceMinor, _this.suggestedPriceMinor) || other.suggestedPriceMinor == _this.suggestedPriceMinor)&&(identical(other.suggestedCurrency, _this.suggestedCurrency) || other.suggestedCurrency == _this.suggestedCurrency)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeResaleListing;
  return Object.hashAll([runtimeType,_this.id,_this.itemId,_this.groupId,_this.status,_this.title,_this.description,_this.customDescription,_this.platform,_this.listingUrl,_this.listingDate,_this.initialAskingPriceMinor,_this.currentAskingPriceMinor,_this.minPriceMinor,_this.currency,_this.salePriceMinor,_this.feesMinor,_this.shippingMinor,_this.netProceedsMinor,_this.profitLossMinor,_this.hasPurchase,_this.originalPurchasePriceMinor,_this.buyer,_this.tracking,_this.paymentStatus,_this.soldAt,_this.forced,_this.delistedAt,_this.condition,_this.suggestedCondition,_this.suggestedPriceMinor,_this.suggestedCurrency,_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as WardrobeResaleListing;
  return 'WardrobeResaleListing(id: ${_this.id}, itemId: ${_this.itemId}, groupId: ${_this.groupId}, status: ${_this.status}, title: ${_this.title}, description: ${_this.description}, customDescription: ${_this.customDescription}, platform: ${_this.platform}, listingUrl: ${_this.listingUrl}, listingDate: ${_this.listingDate}, initialAskingPriceMinor: ${_this.initialAskingPriceMinor}, currentAskingPriceMinor: ${_this.currentAskingPriceMinor}, minPriceMinor: ${_this.minPriceMinor}, currency: ${_this.currency}, salePriceMinor: ${_this.salePriceMinor}, feesMinor: ${_this.feesMinor}, shippingMinor: ${_this.shippingMinor}, netProceedsMinor: ${_this.netProceedsMinor}, profitLossMinor: ${_this.profitLossMinor}, hasPurchase: ${_this.hasPurchase}, originalPurchasePriceMinor: ${_this.originalPurchasePriceMinor}, buyer: ${_this.buyer}, tracking: ${_this.tracking}, paymentStatus: ${_this.paymentStatus}, soldAt: ${_this.soldAt}, forced: ${_this.forced}, delistedAt: ${_this.delistedAt}, condition: ${_this.condition}, suggestedCondition: ${_this.suggestedCondition}, suggestedPriceMinor: ${_this.suggestedPriceMinor}, suggestedCurrency: ${_this.suggestedCurrency}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeResaleListingCopyWith<$Res>  {
  factory $WardrobeResaleListingCopyWith(WardrobeResaleListing value, $Res Function(WardrobeResaleListing) _then) = _$WardrobeResaleListingCopyWithImpl;
@useResult
$Res call({
 String id, String itemId, String groupId, String status, String? title, String? description, String? customDescription, String? platform, String? listingUrl,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? listingDate, int initialAskingPriceMinor, int currentAskingPriceMinor, int? minPriceMinor, String currency, int? salePriceMinor, int? feesMinor, int? shippingMinor, int? netProceedsMinor, int? profitLossMinor, bool hasPurchase, int? originalPurchasePriceMinor, String? buyer, String? tracking, String? paymentStatus,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? soldAt, bool forced,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? delistedAt, String? condition, String? suggestedCondition, int? suggestedPriceMinor, String? suggestedCurrency,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt
});




}
/// @nodoc
class _$WardrobeResaleListingCopyWithImpl<$Res>
    implements $WardrobeResaleListingCopyWith<$Res> {
  _$WardrobeResaleListingCopyWithImpl(this._self, this._then);

  final WardrobeResaleListing _self;
  final $Res Function(WardrobeResaleListing) _then;

/// Create a copy of WardrobeResaleListing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? groupId = null,Object? status = null,Object? title = freezed,Object? description = freezed,Object? customDescription = freezed,Object? platform = freezed,Object? listingUrl = freezed,Object? listingDate = freezed,Object? initialAskingPriceMinor = null,Object? currentAskingPriceMinor = null,Object? minPriceMinor = freezed,Object? currency = null,Object? salePriceMinor = freezed,Object? feesMinor = freezed,Object? shippingMinor = freezed,Object? netProceedsMinor = freezed,Object? profitLossMinor = freezed,Object? hasPurchase = null,Object? originalPurchasePriceMinor = freezed,Object? buyer = freezed,Object? tracking = freezed,Object? paymentStatus = freezed,Object? soldAt = freezed,Object? forced = null,Object? delistedAt = freezed,Object? condition = freezed,Object? suggestedCondition = freezed,Object? suggestedPriceMinor = freezed,Object? suggestedCurrency = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(WardrobeResaleListing(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,customDescription: freezed == customDescription ? _self.customDescription : customDescription // ignore: cast_nullable_to_non_nullable
as String?,platform: freezed == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String?,listingUrl: freezed == listingUrl ? _self.listingUrl : listingUrl // ignore: cast_nullable_to_non_nullable
as String?,listingDate: freezed == listingDate ? _self.listingDate : listingDate // ignore: cast_nullable_to_non_nullable
as DateTime?,initialAskingPriceMinor: null == initialAskingPriceMinor ? _self.initialAskingPriceMinor : initialAskingPriceMinor // ignore: cast_nullable_to_non_nullable
as int,currentAskingPriceMinor: null == currentAskingPriceMinor ? _self.currentAskingPriceMinor : currentAskingPriceMinor // ignore: cast_nullable_to_non_nullable
as int,minPriceMinor: freezed == minPriceMinor ? _self.minPriceMinor : minPriceMinor // ignore: cast_nullable_to_non_nullable
as int?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,salePriceMinor: freezed == salePriceMinor ? _self.salePriceMinor : salePriceMinor // ignore: cast_nullable_to_non_nullable
as int?,feesMinor: freezed == feesMinor ? _self.feesMinor : feesMinor // ignore: cast_nullable_to_non_nullable
as int?,shippingMinor: freezed == shippingMinor ? _self.shippingMinor : shippingMinor // ignore: cast_nullable_to_non_nullable
as int?,netProceedsMinor: freezed == netProceedsMinor ? _self.netProceedsMinor : netProceedsMinor // ignore: cast_nullable_to_non_nullable
as int?,profitLossMinor: freezed == profitLossMinor ? _self.profitLossMinor : profitLossMinor // ignore: cast_nullable_to_non_nullable
as int?,hasPurchase: null == hasPurchase ? _self.hasPurchase : hasPurchase // ignore: cast_nullable_to_non_nullable
as bool,originalPurchasePriceMinor: freezed == originalPurchasePriceMinor ? _self.originalPurchasePriceMinor : originalPurchasePriceMinor // ignore: cast_nullable_to_non_nullable
as int?,buyer: freezed == buyer ? _self.buyer : buyer // ignore: cast_nullable_to_non_nullable
as String?,tracking: freezed == tracking ? _self.tracking : tracking // ignore: cast_nullable_to_non_nullable
as String?,paymentStatus: freezed == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String?,soldAt: freezed == soldAt ? _self.soldAt : soldAt // ignore: cast_nullable_to_non_nullable
as DateTime?,forced: null == forced ? _self.forced : forced // ignore: cast_nullable_to_non_nullable
as bool,delistedAt: freezed == delistedAt ? _self.delistedAt : delistedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String?,suggestedCondition: freezed == suggestedCondition ? _self.suggestedCondition : suggestedCondition // ignore: cast_nullable_to_non_nullable
as String?,suggestedPriceMinor: freezed == suggestedPriceMinor ? _self.suggestedPriceMinor : suggestedPriceMinor // ignore: cast_nullable_to_non_nullable
as int?,suggestedCurrency: freezed == suggestedCurrency ? _self.suggestedCurrency : suggestedCurrency // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeResaleListing].
extension WardrobeResaleListingPatterns on WardrobeResaleListing {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeResaleListing value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeResaleListing() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeResaleListing value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleListing():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeResaleListing value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleListing() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String itemId,  String groupId,  String status,  String? title,  String? description,  String? customDescription,  String? platform,  String? listingUrl, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? listingDate,  int initialAskingPriceMinor,  int currentAskingPriceMinor,  int? minPriceMinor,  String currency,  int? salePriceMinor,  int? feesMinor,  int? shippingMinor,  int? netProceedsMinor,  int? profitLossMinor,  bool hasPurchase,  int? originalPurchasePriceMinor,  String? buyer,  String? tracking,  String? paymentStatus, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? soldAt,  bool forced, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? delistedAt,  String? condition,  String? suggestedCondition,  int? suggestedPriceMinor,  String? suggestedCurrency, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeResaleListing() when $default != null:
return $default(_that.id,_that.itemId,_that.groupId,_that.status,_that.title,_that.description,_that.customDescription,_that.platform,_that.listingUrl,_that.listingDate,_that.initialAskingPriceMinor,_that.currentAskingPriceMinor,_that.minPriceMinor,_that.currency,_that.salePriceMinor,_that.feesMinor,_that.shippingMinor,_that.netProceedsMinor,_that.profitLossMinor,_that.hasPurchase,_that.originalPurchasePriceMinor,_that.buyer,_that.tracking,_that.paymentStatus,_that.soldAt,_that.forced,_that.delistedAt,_that.condition,_that.suggestedCondition,_that.suggestedPriceMinor,_that.suggestedCurrency,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String itemId,  String groupId,  String status,  String? title,  String? description,  String? customDescription,  String? platform,  String? listingUrl, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? listingDate,  int initialAskingPriceMinor,  int currentAskingPriceMinor,  int? minPriceMinor,  String currency,  int? salePriceMinor,  int? feesMinor,  int? shippingMinor,  int? netProceedsMinor,  int? profitLossMinor,  bool hasPurchase,  int? originalPurchasePriceMinor,  String? buyer,  String? tracking,  String? paymentStatus, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? soldAt,  bool forced, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? delistedAt,  String? condition,  String? suggestedCondition,  int? suggestedPriceMinor,  String? suggestedCurrency, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleListing():
return $default(_that.id,_that.itemId,_that.groupId,_that.status,_that.title,_that.description,_that.customDescription,_that.platform,_that.listingUrl,_that.listingDate,_that.initialAskingPriceMinor,_that.currentAskingPriceMinor,_that.minPriceMinor,_that.currency,_that.salePriceMinor,_that.feesMinor,_that.shippingMinor,_that.netProceedsMinor,_that.profitLossMinor,_that.hasPurchase,_that.originalPurchasePriceMinor,_that.buyer,_that.tracking,_that.paymentStatus,_that.soldAt,_that.forced,_that.delistedAt,_that.condition,_that.suggestedCondition,_that.suggestedPriceMinor,_that.suggestedCurrency,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String itemId,  String groupId,  String status,  String? title,  String? description,  String? customDescription,  String? platform,  String? listingUrl, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? listingDate,  int initialAskingPriceMinor,  int currentAskingPriceMinor,  int? minPriceMinor,  String currency,  int? salePriceMinor,  int? feesMinor,  int? shippingMinor,  int? netProceedsMinor,  int? profitLossMinor,  bool hasPurchase,  int? originalPurchasePriceMinor,  String? buyer,  String? tracking,  String? paymentStatus, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? soldAt,  bool forced, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? delistedAt,  String? condition,  String? suggestedCondition,  int? suggestedPriceMinor,  String? suggestedCurrency, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleListing() when $default != null:
return $default(_that.id,_that.itemId,_that.groupId,_that.status,_that.title,_that.description,_that.customDescription,_that.platform,_that.listingUrl,_that.listingDate,_that.initialAskingPriceMinor,_that.currentAskingPriceMinor,_that.minPriceMinor,_that.currency,_that.salePriceMinor,_that.feesMinor,_that.shippingMinor,_that.netProceedsMinor,_that.profitLossMinor,_that.hasPurchase,_that.originalPurchasePriceMinor,_that.buyer,_that.tracking,_that.paymentStatus,_that.soldAt,_that.forced,_that.delistedAt,_that.condition,_that.suggestedCondition,_that.suggestedPriceMinor,_that.suggestedCurrency,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeResaleListing implements WardrobeResaleListing {
  const _WardrobeResaleListing({required this.id, required this.itemId, required this.groupId, this.status = WardrobeResaleStatus.draft, this.title, this.description, this.customDescription, this.platform, this.listingUrl, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.listingDate, this.initialAskingPriceMinor = 0, this.currentAskingPriceMinor = 0, this.minPriceMinor, this.currency = 'EUR', this.salePriceMinor, this.feesMinor, this.shippingMinor, this.netProceedsMinor, this.profitLossMinor, this.hasPurchase = false, this.originalPurchasePriceMinor, this.buyer, this.tracking, this.paymentStatus, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.soldAt, this.forced = false, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.delistedAt, this.condition, this.suggestedCondition, this.suggestedPriceMinor, this.suggestedCurrency, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.updatedAt});
  factory _WardrobeResaleListing.fromJson(Map<String, dynamic> json) => _$WardrobeResaleListingFromJson(json);

@override final  String id;
@override final  String itemId;
@override final  String groupId;
@override@JsonKey() final  String status;
@override final  String? title;
@override final  String? description;
@override final  String? customDescription;
@override final  String? platform;
@override final  String? listingUrl;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? listingDate;
@override@JsonKey() final  int initialAskingPriceMinor;
@override@JsonKey() final  int currentAskingPriceMinor;
@override final  int? minPriceMinor;
@override@JsonKey() final  String currency;
@override final  int? salePriceMinor;
@override final  int? feesMinor;
@override final  int? shippingMinor;
@override final  int? netProceedsMinor;
@override final  int? profitLossMinor;
@override@JsonKey() final  bool hasPurchase;
@override final  int? originalPurchasePriceMinor;
@override final  String? buyer;
@override final  String? tracking;
@override final  String? paymentStatus;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? soldAt;
@override@JsonKey() final  bool forced;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? delistedAt;
@override final  String? condition;
@override final  String? suggestedCondition;
@override final  int? suggestedPriceMinor;
@override final  String? suggestedCurrency;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime createdAt;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime updatedAt;

/// Create a copy of WardrobeResaleListing
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeResaleListingCopyWith<_WardrobeResaleListing> get copyWith => __$WardrobeResaleListingCopyWithImpl<_WardrobeResaleListing>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeResaleListingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeResaleListing&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.status, status) || other.status == status)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.customDescription, customDescription) || other.customDescription == customDescription)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.listingUrl, listingUrl) || other.listingUrl == listingUrl)&&(identical(other.listingDate, listingDate) || other.listingDate == listingDate)&&(identical(other.initialAskingPriceMinor, initialAskingPriceMinor) || other.initialAskingPriceMinor == initialAskingPriceMinor)&&(identical(other.currentAskingPriceMinor, currentAskingPriceMinor) || other.currentAskingPriceMinor == currentAskingPriceMinor)&&(identical(other.minPriceMinor, minPriceMinor) || other.minPriceMinor == minPriceMinor)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.salePriceMinor, salePriceMinor) || other.salePriceMinor == salePriceMinor)&&(identical(other.feesMinor, feesMinor) || other.feesMinor == feesMinor)&&(identical(other.shippingMinor, shippingMinor) || other.shippingMinor == shippingMinor)&&(identical(other.netProceedsMinor, netProceedsMinor) || other.netProceedsMinor == netProceedsMinor)&&(identical(other.profitLossMinor, profitLossMinor) || other.profitLossMinor == profitLossMinor)&&(identical(other.hasPurchase, hasPurchase) || other.hasPurchase == hasPurchase)&&(identical(other.originalPurchasePriceMinor, originalPurchasePriceMinor) || other.originalPurchasePriceMinor == originalPurchasePriceMinor)&&(identical(other.buyer, buyer) || other.buyer == buyer)&&(identical(other.tracking, tracking) || other.tracking == tracking)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.soldAt, soldAt) || other.soldAt == soldAt)&&(identical(other.forced, forced) || other.forced == forced)&&(identical(other.delistedAt, delistedAt) || other.delistedAt == delistedAt)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.suggestedCondition, suggestedCondition) || other.suggestedCondition == suggestedCondition)&&(identical(other.suggestedPriceMinor, suggestedPriceMinor) || other.suggestedPriceMinor == suggestedPriceMinor)&&(identical(other.suggestedCurrency, suggestedCurrency) || other.suggestedCurrency == suggestedCurrency)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,itemId,groupId,status,title,description,customDescription,platform,listingUrl,listingDate,initialAskingPriceMinor,currentAskingPriceMinor,minPriceMinor,currency,salePriceMinor,feesMinor,shippingMinor,netProceedsMinor,profitLossMinor,hasPurchase,originalPurchasePriceMinor,buyer,tracking,paymentStatus,soldAt,forced,delistedAt,condition,suggestedCondition,suggestedPriceMinor,suggestedCurrency,createdAt,updatedAt]);
}

@override
String toString() {
    return 'WardrobeResaleListing(id: $id, itemId: $itemId, groupId: $groupId, status: $status, title: $title, description: $description, customDescription: $customDescription, platform: $platform, listingUrl: $listingUrl, listingDate: $listingDate, initialAskingPriceMinor: $initialAskingPriceMinor, currentAskingPriceMinor: $currentAskingPriceMinor, minPriceMinor: $minPriceMinor, currency: $currency, salePriceMinor: $salePriceMinor, feesMinor: $feesMinor, shippingMinor: $shippingMinor, netProceedsMinor: $netProceedsMinor, profitLossMinor: $profitLossMinor, hasPurchase: $hasPurchase, originalPurchasePriceMinor: $originalPurchasePriceMinor, buyer: $buyer, tracking: $tracking, paymentStatus: $paymentStatus, soldAt: $soldAt, forced: $forced, delistedAt: $delistedAt, condition: $condition, suggestedCondition: $suggestedCondition, suggestedPriceMinor: $suggestedPriceMinor, suggestedCurrency: $suggestedCurrency, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeResaleListingCopyWith<$Res> implements $WardrobeResaleListingCopyWith<$Res> {
  factory _$WardrobeResaleListingCopyWith(_WardrobeResaleListing value, $Res Function(_WardrobeResaleListing) _then) = __$WardrobeResaleListingCopyWithImpl;
@override @useResult
$Res call({
 String id, String itemId, String groupId, String status, String? title, String? description, String? customDescription, String? platform, String? listingUrl,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? listingDate, int initialAskingPriceMinor, int currentAskingPriceMinor, int? minPriceMinor, String currency, int? salePriceMinor, int? feesMinor, int? shippingMinor, int? netProceedsMinor, int? profitLossMinor, bool hasPurchase, int? originalPurchasePriceMinor, String? buyer, String? tracking, String? paymentStatus,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? soldAt, bool forced,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? delistedAt, String? condition, String? suggestedCondition, int? suggestedPriceMinor, String? suggestedCurrency,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt
});




}
/// @nodoc
class __$WardrobeResaleListingCopyWithImpl<$Res>
    implements _$WardrobeResaleListingCopyWith<$Res> {
  __$WardrobeResaleListingCopyWithImpl(this._self, this._then);

  final _WardrobeResaleListing _self;
  final $Res Function(_WardrobeResaleListing) _then;

/// Create a copy of WardrobeResaleListing
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? groupId = null,Object? status = null,Object? title = freezed,Object? description = freezed,Object? customDescription = freezed,Object? platform = freezed,Object? listingUrl = freezed,Object? listingDate = freezed,Object? initialAskingPriceMinor = null,Object? currentAskingPriceMinor = null,Object? minPriceMinor = freezed,Object? currency = null,Object? salePriceMinor = freezed,Object? feesMinor = freezed,Object? shippingMinor = freezed,Object? netProceedsMinor = freezed,Object? profitLossMinor = freezed,Object? hasPurchase = null,Object? originalPurchasePriceMinor = freezed,Object? buyer = freezed,Object? tracking = freezed,Object? paymentStatus = freezed,Object? soldAt = freezed,Object? forced = null,Object? delistedAt = freezed,Object? condition = freezed,Object? suggestedCondition = freezed,Object? suggestedPriceMinor = freezed,Object? suggestedCurrency = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_WardrobeResaleListing(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,customDescription: freezed == customDescription ? _self.customDescription : customDescription // ignore: cast_nullable_to_non_nullable
as String?,platform: freezed == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String?,listingUrl: freezed == listingUrl ? _self.listingUrl : listingUrl // ignore: cast_nullable_to_non_nullable
as String?,listingDate: freezed == listingDate ? _self.listingDate : listingDate // ignore: cast_nullable_to_non_nullable
as DateTime?,initialAskingPriceMinor: null == initialAskingPriceMinor ? _self.initialAskingPriceMinor : initialAskingPriceMinor // ignore: cast_nullable_to_non_nullable
as int,currentAskingPriceMinor: null == currentAskingPriceMinor ? _self.currentAskingPriceMinor : currentAskingPriceMinor // ignore: cast_nullable_to_non_nullable
as int,minPriceMinor: freezed == minPriceMinor ? _self.minPriceMinor : minPriceMinor // ignore: cast_nullable_to_non_nullable
as int?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,salePriceMinor: freezed == salePriceMinor ? _self.salePriceMinor : salePriceMinor // ignore: cast_nullable_to_non_nullable
as int?,feesMinor: freezed == feesMinor ? _self.feesMinor : feesMinor // ignore: cast_nullable_to_non_nullable
as int?,shippingMinor: freezed == shippingMinor ? _self.shippingMinor : shippingMinor // ignore: cast_nullable_to_non_nullable
as int?,netProceedsMinor: freezed == netProceedsMinor ? _self.netProceedsMinor : netProceedsMinor // ignore: cast_nullable_to_non_nullable
as int?,profitLossMinor: freezed == profitLossMinor ? _self.profitLossMinor : profitLossMinor // ignore: cast_nullable_to_non_nullable
as int?,hasPurchase: null == hasPurchase ? _self.hasPurchase : hasPurchase // ignore: cast_nullable_to_non_nullable
as bool,originalPurchasePriceMinor: freezed == originalPurchasePriceMinor ? _self.originalPurchasePriceMinor : originalPurchasePriceMinor // ignore: cast_nullable_to_non_nullable
as int?,buyer: freezed == buyer ? _self.buyer : buyer // ignore: cast_nullable_to_non_nullable
as String?,tracking: freezed == tracking ? _self.tracking : tracking // ignore: cast_nullable_to_non_nullable
as String?,paymentStatus: freezed == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String?,soldAt: freezed == soldAt ? _self.soldAt : soldAt // ignore: cast_nullable_to_non_nullable
as DateTime?,forced: null == forced ? _self.forced : forced // ignore: cast_nullable_to_non_nullable
as bool,delistedAt: freezed == delistedAt ? _self.delistedAt : delistedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String?,suggestedCondition: freezed == suggestedCondition ? _self.suggestedCondition : suggestedCondition // ignore: cast_nullable_to_non_nullable
as String?,suggestedPriceMinor: freezed == suggestedPriceMinor ? _self.suggestedPriceMinor : suggestedPriceMinor // ignore: cast_nullable_to_non_nullable
as int?,suggestedCurrency: freezed == suggestedCurrency ? _self.suggestedCurrency : suggestedCurrency // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$WardrobeResalePriceEvent {

 String get id; String get listingId; int get askingPriceMinor; String? get reason;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get changedAt;
/// Create a copy of WardrobeResalePriceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeResalePriceEventCopyWith<WardrobeResalePriceEvent> get copyWith => _$WardrobeResalePriceEventCopyWithImpl<WardrobeResalePriceEvent>(this as WardrobeResalePriceEvent, _$identity);

  /// Serializes this WardrobeResalePriceEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeResalePriceEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeResalePriceEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.listingId, _this.listingId) || other.listingId == _this.listingId)&&(identical(other.askingPriceMinor, _this.askingPriceMinor) || other.askingPriceMinor == _this.askingPriceMinor)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.changedAt, _this.changedAt) || other.changedAt == _this.changedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeResalePriceEvent;
  return Object.hash(runtimeType,_this.id,_this.listingId,_this.askingPriceMinor,_this.reason,_this.changedAt);
}

@override
String toString() {
  final _this = this as WardrobeResalePriceEvent;
  return 'WardrobeResalePriceEvent(id: ${_this.id}, listingId: ${_this.listingId}, askingPriceMinor: ${_this.askingPriceMinor}, reason: ${_this.reason}, changedAt: ${_this.changedAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeResalePriceEventCopyWith<$Res>  {
  factory $WardrobeResalePriceEventCopyWith(WardrobeResalePriceEvent value, $Res Function(WardrobeResalePriceEvent) _then) = _$WardrobeResalePriceEventCopyWithImpl;
@useResult
$Res call({
 String id, String listingId, int askingPriceMinor, String? reason,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime changedAt
});




}
/// @nodoc
class _$WardrobeResalePriceEventCopyWithImpl<$Res>
    implements $WardrobeResalePriceEventCopyWith<$Res> {
  _$WardrobeResalePriceEventCopyWithImpl(this._self, this._then);

  final WardrobeResalePriceEvent _self;
  final $Res Function(WardrobeResalePriceEvent) _then;

/// Create a copy of WardrobeResalePriceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? listingId = null,Object? askingPriceMinor = null,Object? reason = freezed,Object? changedAt = null,}) {
  return _then(WardrobeResalePriceEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as String,askingPriceMinor: null == askingPriceMinor ? _self.askingPriceMinor : askingPriceMinor // ignore: cast_nullable_to_non_nullable
as int,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,changedAt: null == changedAt ? _self.changedAt : changedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeResalePriceEvent].
extension WardrobeResalePriceEventPatterns on WardrobeResalePriceEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeResalePriceEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeResalePriceEvent() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeResalePriceEvent value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeResalePriceEvent():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeResalePriceEvent value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeResalePriceEvent() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String listingId,  int askingPriceMinor,  String? reason, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime changedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeResalePriceEvent() when $default != null:
return $default(_that.id,_that.listingId,_that.askingPriceMinor,_that.reason,_that.changedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String listingId,  int askingPriceMinor,  String? reason, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime changedAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeResalePriceEvent():
return $default(_that.id,_that.listingId,_that.askingPriceMinor,_that.reason,_that.changedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String listingId,  int askingPriceMinor,  String? reason, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime changedAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeResalePriceEvent() when $default != null:
return $default(_that.id,_that.listingId,_that.askingPriceMinor,_that.reason,_that.changedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeResalePriceEvent implements WardrobeResalePriceEvent {
  const _WardrobeResalePriceEvent({required this.id, required this.listingId, required this.askingPriceMinor, this.reason, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.changedAt});
  factory _WardrobeResalePriceEvent.fromJson(Map<String, dynamic> json) => _$WardrobeResalePriceEventFromJson(json);

@override final  String id;
@override final  String listingId;
@override final  int askingPriceMinor;
@override final  String? reason;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime changedAt;

/// Create a copy of WardrobeResalePriceEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeResalePriceEventCopyWith<_WardrobeResalePriceEvent> get copyWith => __$WardrobeResalePriceEventCopyWithImpl<_WardrobeResalePriceEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeResalePriceEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeResalePriceEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.askingPriceMinor, askingPriceMinor) || other.askingPriceMinor == askingPriceMinor)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.changedAt, changedAt) || other.changedAt == changedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,listingId,askingPriceMinor,reason,changedAt);
}

@override
String toString() {
    return 'WardrobeResalePriceEvent(id: $id, listingId: $listingId, askingPriceMinor: $askingPriceMinor, reason: $reason, changedAt: $changedAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeResalePriceEventCopyWith<$Res> implements $WardrobeResalePriceEventCopyWith<$Res> {
  factory _$WardrobeResalePriceEventCopyWith(_WardrobeResalePriceEvent value, $Res Function(_WardrobeResalePriceEvent) _then) = __$WardrobeResalePriceEventCopyWithImpl;
@override @useResult
$Res call({
 String id, String listingId, int askingPriceMinor, String? reason,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime changedAt
});




}
/// @nodoc
class __$WardrobeResalePriceEventCopyWithImpl<$Res>
    implements _$WardrobeResalePriceEventCopyWith<$Res> {
  __$WardrobeResalePriceEventCopyWithImpl(this._self, this._then);

  final _WardrobeResalePriceEvent _self;
  final $Res Function(_WardrobeResalePriceEvent) _then;

/// Create a copy of WardrobeResalePriceEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listingId = null,Object? askingPriceMinor = null,Object? reason = freezed,Object? changedAt = null,}) {
  return _then(_WardrobeResalePriceEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as String,askingPriceMinor: null == askingPriceMinor ? _self.askingPriceMinor : askingPriceMinor // ignore: cast_nullable_to_non_nullable
as int,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,changedAt: null == changedAt ? _self.changedAt : changedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$WardrobeResaleGetListingResponse {

 WardrobeResaleListing? get listing; List<WardrobeResalePriceEvent> get priceHistory;
/// Create a copy of WardrobeResaleGetListingResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeResaleGetListingResponseCopyWith<WardrobeResaleGetListingResponse> get copyWith => _$WardrobeResaleGetListingResponseCopyWithImpl<WardrobeResaleGetListingResponse>(this as WardrobeResaleGetListingResponse, _$identity);

  /// Serializes this WardrobeResaleGetListingResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeResaleGetListingResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeResaleGetListingResponse&&(identical(other.listing, _this.listing) || other.listing == _this.listing)&&const DeepCollectionEquality().equals(other.priceHistory, _this.priceHistory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeResaleGetListingResponse;
  return Object.hash(runtimeType,_this.listing,const DeepCollectionEquality().hash(_this.priceHistory));
}

@override
String toString() {
  final _this = this as WardrobeResaleGetListingResponse;
  return 'WardrobeResaleGetListingResponse(listing: ${_this.listing}, priceHistory: ${_this.priceHistory})';
}


}

/// @nodoc
abstract mixin class $WardrobeResaleGetListingResponseCopyWith<$Res>  {
  factory $WardrobeResaleGetListingResponseCopyWith(WardrobeResaleGetListingResponse value, $Res Function(WardrobeResaleGetListingResponse) _then) = _$WardrobeResaleGetListingResponseCopyWithImpl;
@useResult
$Res call({
 WardrobeResaleListing? listing, List<WardrobeResalePriceEvent> priceHistory
});


$WardrobeResaleListingCopyWith<$Res>? get listing;

}
/// @nodoc
class _$WardrobeResaleGetListingResponseCopyWithImpl<$Res>
    implements $WardrobeResaleGetListingResponseCopyWith<$Res> {
  _$WardrobeResaleGetListingResponseCopyWithImpl(this._self, this._then);

  final WardrobeResaleGetListingResponse _self;
  final $Res Function(WardrobeResaleGetListingResponse) _then;

/// Create a copy of WardrobeResaleGetListingResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? listing = freezed,Object? priceHistory = null,}) {
  return _then(WardrobeResaleGetListingResponse(
listing: freezed == listing ? _self.listing : listing // ignore: cast_nullable_to_non_nullable
as WardrobeResaleListing?,priceHistory: null == priceHistory ? _self.priceHistory : priceHistory // ignore: cast_nullable_to_non_nullable
as List<WardrobeResalePriceEvent>,
  ));
}
/// Create a copy of WardrobeResaleGetListingResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeResaleListingCopyWith<$Res>? get listing {
    if (_self.listing == null) {
    return null;
  }

  return $WardrobeResaleListingCopyWith<$Res>(_self.listing!, (value) {
    return _then(_self.copyWith(listing: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeResaleGetListingResponse].
extension WardrobeResaleGetListingResponsePatterns on WardrobeResaleGetListingResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeResaleGetListingResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeResaleGetListingResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeResaleGetListingResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleGetListingResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeResaleGetListingResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleGetListingResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WardrobeResaleListing? listing,  List<WardrobeResalePriceEvent> priceHistory)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeResaleGetListingResponse() when $default != null:
return $default(_that.listing,_that.priceHistory);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WardrobeResaleListing? listing,  List<WardrobeResalePriceEvent> priceHistory)  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleGetListingResponse():
return $default(_that.listing,_that.priceHistory);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WardrobeResaleListing? listing,  List<WardrobeResalePriceEvent> priceHistory)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleGetListingResponse() when $default != null:
return $default(_that.listing,_that.priceHistory);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeResaleGetListingResponse implements WardrobeResaleGetListingResponse {
  const _WardrobeResaleGetListingResponse({this.listing,  List<WardrobeResalePriceEvent> priceHistory = const <WardrobeResalePriceEvent>[]}): _priceHistory = priceHistory;
  factory _WardrobeResaleGetListingResponse.fromJson(Map<String, dynamic> json) => _$WardrobeResaleGetListingResponseFromJson(json);

@override final  WardrobeResaleListing? listing;
 final  List<WardrobeResalePriceEvent> _priceHistory;
@override@JsonKey() List<WardrobeResalePriceEvent> get priceHistory {
  if (_priceHistory is EqualUnmodifiableListView) return _priceHistory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_priceHistory);
}


/// Create a copy of WardrobeResaleGetListingResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeResaleGetListingResponseCopyWith<_WardrobeResaleGetListingResponse> get copyWith => __$WardrobeResaleGetListingResponseCopyWithImpl<_WardrobeResaleGetListingResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeResaleGetListingResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeResaleGetListingResponse&&(identical(other.listing, listing) || other.listing == listing)&&const DeepCollectionEquality().equals(other.priceHistory, _priceHistory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,listing,const DeepCollectionEquality().hash(_priceHistory));
}

@override
String toString() {
    return 'WardrobeResaleGetListingResponse(listing: $listing, priceHistory: $priceHistory)';
}


}

/// @nodoc
abstract mixin class _$WardrobeResaleGetListingResponseCopyWith<$Res> implements $WardrobeResaleGetListingResponseCopyWith<$Res> {
  factory _$WardrobeResaleGetListingResponseCopyWith(_WardrobeResaleGetListingResponse value, $Res Function(_WardrobeResaleGetListingResponse) _then) = __$WardrobeResaleGetListingResponseCopyWithImpl;
@override @useResult
$Res call({
 WardrobeResaleListing? listing, List<WardrobeResalePriceEvent> priceHistory
});


@override $WardrobeResaleListingCopyWith<$Res>? get listing;

}
/// @nodoc
class __$WardrobeResaleGetListingResponseCopyWithImpl<$Res>
    implements _$WardrobeResaleGetListingResponseCopyWith<$Res> {
  __$WardrobeResaleGetListingResponseCopyWithImpl(this._self, this._then);

  final _WardrobeResaleGetListingResponse _self;
  final $Res Function(_WardrobeResaleGetListingResponse) _then;

/// Create a copy of WardrobeResaleGetListingResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? listing = freezed,Object? priceHistory = null,}) {
  return _then(_WardrobeResaleGetListingResponse(
listing: freezed == listing ? _self.listing : listing // ignore: cast_nullable_to_non_nullable
as WardrobeResaleListing?,priceHistory: null == priceHistory ? _self._priceHistory : priceHistory // ignore: cast_nullable_to_non_nullable
as List<WardrobeResalePriceEvent>,
  ));
}

/// Create a copy of WardrobeResaleGetListingResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeResaleListingCopyWith<$Res>? get listing {
    if (_self.listing == null) {
    return null;
  }

  return $WardrobeResaleListingCopyWith<$Res>(_self.listing!, (value) {
    return _then(_self.copyWith(listing: value));
  });
}
}


/// @nodoc
mixin _$WardrobeResaleCreateListingRequest {

 String? get itemId; String get title; String get description; String get customDescription; String get platform; String get listingUrl; int get initialAskingPriceMinor; int? get minPriceMinor; String? get condition;
/// Create a copy of WardrobeResaleCreateListingRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeResaleCreateListingRequestCopyWith<WardrobeResaleCreateListingRequest> get copyWith => _$WardrobeResaleCreateListingRequestCopyWithImpl<WardrobeResaleCreateListingRequest>(this as WardrobeResaleCreateListingRequest, _$identity);

  /// Serializes this WardrobeResaleCreateListingRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeResaleCreateListingRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeResaleCreateListingRequest&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.customDescription, _this.customDescription) || other.customDescription == _this.customDescription)&&(identical(other.platform, _this.platform) || other.platform == _this.platform)&&(identical(other.listingUrl, _this.listingUrl) || other.listingUrl == _this.listingUrl)&&(identical(other.initialAskingPriceMinor, _this.initialAskingPriceMinor) || other.initialAskingPriceMinor == _this.initialAskingPriceMinor)&&(identical(other.minPriceMinor, _this.minPriceMinor) || other.minPriceMinor == _this.minPriceMinor)&&(identical(other.condition, _this.condition) || other.condition == _this.condition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeResaleCreateListingRequest;
  return Object.hash(runtimeType,_this.itemId,_this.title,_this.description,_this.customDescription,_this.platform,_this.listingUrl,_this.initialAskingPriceMinor,_this.minPriceMinor,_this.condition);
}

@override
String toString() {
  final _this = this as WardrobeResaleCreateListingRequest;
  return 'WardrobeResaleCreateListingRequest(itemId: ${_this.itemId}, title: ${_this.title}, description: ${_this.description}, customDescription: ${_this.customDescription}, platform: ${_this.platform}, listingUrl: ${_this.listingUrl}, initialAskingPriceMinor: ${_this.initialAskingPriceMinor}, minPriceMinor: ${_this.minPriceMinor}, condition: ${_this.condition})';
}


}

/// @nodoc
abstract mixin class $WardrobeResaleCreateListingRequestCopyWith<$Res>  {
  factory $WardrobeResaleCreateListingRequestCopyWith(WardrobeResaleCreateListingRequest value, $Res Function(WardrobeResaleCreateListingRequest) _then) = _$WardrobeResaleCreateListingRequestCopyWithImpl;
@useResult
$Res call({
 String? itemId, String title, String description, String customDescription, String platform, String listingUrl, int initialAskingPriceMinor, int? minPriceMinor, String? condition
});




}
/// @nodoc
class _$WardrobeResaleCreateListingRequestCopyWithImpl<$Res>
    implements $WardrobeResaleCreateListingRequestCopyWith<$Res> {
  _$WardrobeResaleCreateListingRequestCopyWithImpl(this._self, this._then);

  final WardrobeResaleCreateListingRequest _self;
  final $Res Function(WardrobeResaleCreateListingRequest) _then;

/// Create a copy of WardrobeResaleCreateListingRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = freezed,Object? title = null,Object? description = null,Object? customDescription = null,Object? platform = null,Object? listingUrl = null,Object? initialAskingPriceMinor = null,Object? minPriceMinor = freezed,Object? condition = freezed,}) {
  return _then(WardrobeResaleCreateListingRequest(
itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,customDescription: null == customDescription ? _self.customDescription : customDescription // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,listingUrl: null == listingUrl ? _self.listingUrl : listingUrl // ignore: cast_nullable_to_non_nullable
as String,initialAskingPriceMinor: null == initialAskingPriceMinor ? _self.initialAskingPriceMinor : initialAskingPriceMinor // ignore: cast_nullable_to_non_nullable
as int,minPriceMinor: freezed == minPriceMinor ? _self.minPriceMinor : minPriceMinor // ignore: cast_nullable_to_non_nullable
as int?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeResaleCreateListingRequest].
extension WardrobeResaleCreateListingRequestPatterns on WardrobeResaleCreateListingRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeResaleCreateListingRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeResaleCreateListingRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeResaleCreateListingRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleCreateListingRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeResaleCreateListingRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleCreateListingRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? itemId,  String title,  String description,  String customDescription,  String platform,  String listingUrl,  int initialAskingPriceMinor,  int? minPriceMinor,  String? condition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeResaleCreateListingRequest() when $default != null:
return $default(_that.itemId,_that.title,_that.description,_that.customDescription,_that.platform,_that.listingUrl,_that.initialAskingPriceMinor,_that.minPriceMinor,_that.condition);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? itemId,  String title,  String description,  String customDescription,  String platform,  String listingUrl,  int initialAskingPriceMinor,  int? minPriceMinor,  String? condition)  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleCreateListingRequest():
return $default(_that.itemId,_that.title,_that.description,_that.customDescription,_that.platform,_that.listingUrl,_that.initialAskingPriceMinor,_that.minPriceMinor,_that.condition);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? itemId,  String title,  String description,  String customDescription,  String platform,  String listingUrl,  int initialAskingPriceMinor,  int? minPriceMinor,  String? condition)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleCreateListingRequest() when $default != null:
return $default(_that.itemId,_that.title,_that.description,_that.customDescription,_that.platform,_that.listingUrl,_that.initialAskingPriceMinor,_that.minPriceMinor,_that.condition);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeResaleCreateListingRequest implements WardrobeResaleCreateListingRequest {
  const _WardrobeResaleCreateListingRequest({this.itemId, required this.title, this.description = '', this.customDescription = '', this.platform = '', this.listingUrl = '', required this.initialAskingPriceMinor, this.minPriceMinor, this.condition});
  factory _WardrobeResaleCreateListingRequest.fromJson(Map<String, dynamic> json) => _$WardrobeResaleCreateListingRequestFromJson(json);

@override final  String? itemId;
@override final  String title;
@override@JsonKey() final  String description;
@override@JsonKey() final  String customDescription;
@override@JsonKey() final  String platform;
@override@JsonKey() final  String listingUrl;
@override final  int initialAskingPriceMinor;
@override final  int? minPriceMinor;
@override final  String? condition;

/// Create a copy of WardrobeResaleCreateListingRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeResaleCreateListingRequestCopyWith<_WardrobeResaleCreateListingRequest> get copyWith => __$WardrobeResaleCreateListingRequestCopyWithImpl<_WardrobeResaleCreateListingRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeResaleCreateListingRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeResaleCreateListingRequest&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.customDescription, customDescription) || other.customDescription == customDescription)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.listingUrl, listingUrl) || other.listingUrl == listingUrl)&&(identical(other.initialAskingPriceMinor, initialAskingPriceMinor) || other.initialAskingPriceMinor == initialAskingPriceMinor)&&(identical(other.minPriceMinor, minPriceMinor) || other.minPriceMinor == minPriceMinor)&&(identical(other.condition, condition) || other.condition == condition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,title,description,customDescription,platform,listingUrl,initialAskingPriceMinor,minPriceMinor,condition);
}

@override
String toString() {
    return 'WardrobeResaleCreateListingRequest(itemId: $itemId, title: $title, description: $description, customDescription: $customDescription, platform: $platform, listingUrl: $listingUrl, initialAskingPriceMinor: $initialAskingPriceMinor, minPriceMinor: $minPriceMinor, condition: $condition)';
}


}

/// @nodoc
abstract mixin class _$WardrobeResaleCreateListingRequestCopyWith<$Res> implements $WardrobeResaleCreateListingRequestCopyWith<$Res> {
  factory _$WardrobeResaleCreateListingRequestCopyWith(_WardrobeResaleCreateListingRequest value, $Res Function(_WardrobeResaleCreateListingRequest) _then) = __$WardrobeResaleCreateListingRequestCopyWithImpl;
@override @useResult
$Res call({
 String? itemId, String title, String description, String customDescription, String platform, String listingUrl, int initialAskingPriceMinor, int? minPriceMinor, String? condition
});




}
/// @nodoc
class __$WardrobeResaleCreateListingRequestCopyWithImpl<$Res>
    implements _$WardrobeResaleCreateListingRequestCopyWith<$Res> {
  __$WardrobeResaleCreateListingRequestCopyWithImpl(this._self, this._then);

  final _WardrobeResaleCreateListingRequest _self;
  final $Res Function(_WardrobeResaleCreateListingRequest) _then;

/// Create a copy of WardrobeResaleCreateListingRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = freezed,Object? title = null,Object? description = null,Object? customDescription = null,Object? platform = null,Object? listingUrl = null,Object? initialAskingPriceMinor = null,Object? minPriceMinor = freezed,Object? condition = freezed,}) {
  return _then(_WardrobeResaleCreateListingRequest(
itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,customDescription: null == customDescription ? _self.customDescription : customDescription // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,listingUrl: null == listingUrl ? _self.listingUrl : listingUrl // ignore: cast_nullable_to_non_nullable
as String,initialAskingPriceMinor: null == initialAskingPriceMinor ? _self.initialAskingPriceMinor : initialAskingPriceMinor // ignore: cast_nullable_to_non_nullable
as int,minPriceMinor: freezed == minPriceMinor ? _self.minPriceMinor : minPriceMinor // ignore: cast_nullable_to_non_nullable
as int?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeResaleUpdateListingRequest {

 String? get title; String? get description; String? get customDescription; String? get platform; String? get listingUrl;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get listingDate; int? get minPriceMinor; String? get condition;/// Only `listed` is accepted: moves a draft or delisted listing to listed
/// (WR19). A draft also becomes listed when [platform] is set.
@JsonKey(includeIfNull: false) String? get status;
/// Create a copy of WardrobeResaleUpdateListingRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeResaleUpdateListingRequestCopyWith<WardrobeResaleUpdateListingRequest> get copyWith => _$WardrobeResaleUpdateListingRequestCopyWithImpl<WardrobeResaleUpdateListingRequest>(this as WardrobeResaleUpdateListingRequest, _$identity);

  /// Serializes this WardrobeResaleUpdateListingRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeResaleUpdateListingRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeResaleUpdateListingRequest&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.customDescription, _this.customDescription) || other.customDescription == _this.customDescription)&&(identical(other.platform, _this.platform) || other.platform == _this.platform)&&(identical(other.listingUrl, _this.listingUrl) || other.listingUrl == _this.listingUrl)&&(identical(other.listingDate, _this.listingDate) || other.listingDate == _this.listingDate)&&(identical(other.minPriceMinor, _this.minPriceMinor) || other.minPriceMinor == _this.minPriceMinor)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeResaleUpdateListingRequest;
  return Object.hash(runtimeType,_this.title,_this.description,_this.customDescription,_this.platform,_this.listingUrl,_this.listingDate,_this.minPriceMinor,_this.condition,_this.status);
}

@override
String toString() {
  final _this = this as WardrobeResaleUpdateListingRequest;
  return 'WardrobeResaleUpdateListingRequest(title: ${_this.title}, description: ${_this.description}, customDescription: ${_this.customDescription}, platform: ${_this.platform}, listingUrl: ${_this.listingUrl}, listingDate: ${_this.listingDate}, minPriceMinor: ${_this.minPriceMinor}, condition: ${_this.condition}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $WardrobeResaleUpdateListingRequestCopyWith<$Res>  {
  factory $WardrobeResaleUpdateListingRequestCopyWith(WardrobeResaleUpdateListingRequest value, $Res Function(WardrobeResaleUpdateListingRequest) _then) = _$WardrobeResaleUpdateListingRequestCopyWithImpl;
@useResult
$Res call({
 String? title, String? description, String? customDescription, String? platform, String? listingUrl,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? listingDate, int? minPriceMinor, String? condition,@JsonKey(includeIfNull: false) String? status
});




}
/// @nodoc
class _$WardrobeResaleUpdateListingRequestCopyWithImpl<$Res>
    implements $WardrobeResaleUpdateListingRequestCopyWith<$Res> {
  _$WardrobeResaleUpdateListingRequestCopyWithImpl(this._self, this._then);

  final WardrobeResaleUpdateListingRequest _self;
  final $Res Function(WardrobeResaleUpdateListingRequest) _then;

/// Create a copy of WardrobeResaleUpdateListingRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? description = freezed,Object? customDescription = freezed,Object? platform = freezed,Object? listingUrl = freezed,Object? listingDate = freezed,Object? minPriceMinor = freezed,Object? condition = freezed,Object? status = freezed,}) {
  return _then(WardrobeResaleUpdateListingRequest(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,customDescription: freezed == customDescription ? _self.customDescription : customDescription // ignore: cast_nullable_to_non_nullable
as String?,platform: freezed == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String?,listingUrl: freezed == listingUrl ? _self.listingUrl : listingUrl // ignore: cast_nullable_to_non_nullable
as String?,listingDate: freezed == listingDate ? _self.listingDate : listingDate // ignore: cast_nullable_to_non_nullable
as DateTime?,minPriceMinor: freezed == minPriceMinor ? _self.minPriceMinor : minPriceMinor // ignore: cast_nullable_to_non_nullable
as int?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeResaleUpdateListingRequest].
extension WardrobeResaleUpdateListingRequestPatterns on WardrobeResaleUpdateListingRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeResaleUpdateListingRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeResaleUpdateListingRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeResaleUpdateListingRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleUpdateListingRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeResaleUpdateListingRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleUpdateListingRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String? description,  String? customDescription,  String? platform,  String? listingUrl, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? listingDate,  int? minPriceMinor,  String? condition, @JsonKey(includeIfNull: false)  String? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeResaleUpdateListingRequest() when $default != null:
return $default(_that.title,_that.description,_that.customDescription,_that.platform,_that.listingUrl,_that.listingDate,_that.minPriceMinor,_that.condition,_that.status);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String? description,  String? customDescription,  String? platform,  String? listingUrl, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? listingDate,  int? minPriceMinor,  String? condition, @JsonKey(includeIfNull: false)  String? status)  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleUpdateListingRequest():
return $default(_that.title,_that.description,_that.customDescription,_that.platform,_that.listingUrl,_that.listingDate,_that.minPriceMinor,_that.condition,_that.status);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String? description,  String? customDescription,  String? platform,  String? listingUrl, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? listingDate,  int? minPriceMinor,  String? condition, @JsonKey(includeIfNull: false)  String? status)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleUpdateListingRequest() when $default != null:
return $default(_that.title,_that.description,_that.customDescription,_that.platform,_that.listingUrl,_that.listingDate,_that.minPriceMinor,_that.condition,_that.status);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeResaleUpdateListingRequest implements WardrobeResaleUpdateListingRequest {
  const _WardrobeResaleUpdateListingRequest({this.title, this.description, this.customDescription, this.platform, this.listingUrl, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.listingDate, this.minPriceMinor, this.condition, @JsonKey(includeIfNull: false) this.status});
  factory _WardrobeResaleUpdateListingRequest.fromJson(Map<String, dynamic> json) => _$WardrobeResaleUpdateListingRequestFromJson(json);

@override final  String? title;
@override final  String? description;
@override final  String? customDescription;
@override final  String? platform;
@override final  String? listingUrl;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? listingDate;
@override final  int? minPriceMinor;
@override final  String? condition;
/// Only `listed` is accepted: moves a draft or delisted listing to listed
/// (WR19). A draft also becomes listed when [platform] is set.
@override@JsonKey(includeIfNull: false) final  String? status;

/// Create a copy of WardrobeResaleUpdateListingRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeResaleUpdateListingRequestCopyWith<_WardrobeResaleUpdateListingRequest> get copyWith => __$WardrobeResaleUpdateListingRequestCopyWithImpl<_WardrobeResaleUpdateListingRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeResaleUpdateListingRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeResaleUpdateListingRequest&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.customDescription, customDescription) || other.customDescription == customDescription)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.listingUrl, listingUrl) || other.listingUrl == listingUrl)&&(identical(other.listingDate, listingDate) || other.listingDate == listingDate)&&(identical(other.minPriceMinor, minPriceMinor) || other.minPriceMinor == minPriceMinor)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,description,customDescription,platform,listingUrl,listingDate,minPriceMinor,condition,status);
}

@override
String toString() {
    return 'WardrobeResaleUpdateListingRequest(title: $title, description: $description, customDescription: $customDescription, platform: $platform, listingUrl: $listingUrl, listingDate: $listingDate, minPriceMinor: $minPriceMinor, condition: $condition, status: $status)';
}


}

/// @nodoc
abstract mixin class _$WardrobeResaleUpdateListingRequestCopyWith<$Res> implements $WardrobeResaleUpdateListingRequestCopyWith<$Res> {
  factory _$WardrobeResaleUpdateListingRequestCopyWith(_WardrobeResaleUpdateListingRequest value, $Res Function(_WardrobeResaleUpdateListingRequest) _then) = __$WardrobeResaleUpdateListingRequestCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? description, String? customDescription, String? platform, String? listingUrl,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? listingDate, int? minPriceMinor, String? condition,@JsonKey(includeIfNull: false) String? status
});




}
/// @nodoc
class __$WardrobeResaleUpdateListingRequestCopyWithImpl<$Res>
    implements _$WardrobeResaleUpdateListingRequestCopyWith<$Res> {
  __$WardrobeResaleUpdateListingRequestCopyWithImpl(this._self, this._then);

  final _WardrobeResaleUpdateListingRequest _self;
  final $Res Function(_WardrobeResaleUpdateListingRequest) _then;

/// Create a copy of WardrobeResaleUpdateListingRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? description = freezed,Object? customDescription = freezed,Object? platform = freezed,Object? listingUrl = freezed,Object? listingDate = freezed,Object? minPriceMinor = freezed,Object? condition = freezed,Object? status = freezed,}) {
  return _then(_WardrobeResaleUpdateListingRequest(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,customDescription: freezed == customDescription ? _self.customDescription : customDescription // ignore: cast_nullable_to_non_nullable
as String?,platform: freezed == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String?,listingUrl: freezed == listingUrl ? _self.listingUrl : listingUrl // ignore: cast_nullable_to_non_nullable
as String?,listingDate: freezed == listingDate ? _self.listingDate : listingDate // ignore: cast_nullable_to_non_nullable
as DateTime?,minPriceMinor: freezed == minPriceMinor ? _self.minPriceMinor : minPriceMinor // ignore: cast_nullable_to_non_nullable
as int?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeResaleReducePriceRequest {

 int get newAskingPriceMinor; String get reason;
/// Create a copy of WardrobeResaleReducePriceRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeResaleReducePriceRequestCopyWith<WardrobeResaleReducePriceRequest> get copyWith => _$WardrobeResaleReducePriceRequestCopyWithImpl<WardrobeResaleReducePriceRequest>(this as WardrobeResaleReducePriceRequest, _$identity);

  /// Serializes this WardrobeResaleReducePriceRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeResaleReducePriceRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeResaleReducePriceRequest&&(identical(other.newAskingPriceMinor, _this.newAskingPriceMinor) || other.newAskingPriceMinor == _this.newAskingPriceMinor)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeResaleReducePriceRequest;
  return Object.hash(runtimeType,_this.newAskingPriceMinor,_this.reason);
}

@override
String toString() {
  final _this = this as WardrobeResaleReducePriceRequest;
  return 'WardrobeResaleReducePriceRequest(newAskingPriceMinor: ${_this.newAskingPriceMinor}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $WardrobeResaleReducePriceRequestCopyWith<$Res>  {
  factory $WardrobeResaleReducePriceRequestCopyWith(WardrobeResaleReducePriceRequest value, $Res Function(WardrobeResaleReducePriceRequest) _then) = _$WardrobeResaleReducePriceRequestCopyWithImpl;
@useResult
$Res call({
 int newAskingPriceMinor, String reason
});




}
/// @nodoc
class _$WardrobeResaleReducePriceRequestCopyWithImpl<$Res>
    implements $WardrobeResaleReducePriceRequestCopyWith<$Res> {
  _$WardrobeResaleReducePriceRequestCopyWithImpl(this._self, this._then);

  final WardrobeResaleReducePriceRequest _self;
  final $Res Function(WardrobeResaleReducePriceRequest) _then;

/// Create a copy of WardrobeResaleReducePriceRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? newAskingPriceMinor = null,Object? reason = null,}) {
  return _then(WardrobeResaleReducePriceRequest(
newAskingPriceMinor: null == newAskingPriceMinor ? _self.newAskingPriceMinor : newAskingPriceMinor // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeResaleReducePriceRequest].
extension WardrobeResaleReducePriceRequestPatterns on WardrobeResaleReducePriceRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeResaleReducePriceRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeResaleReducePriceRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeResaleReducePriceRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleReducePriceRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeResaleReducePriceRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleReducePriceRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int newAskingPriceMinor,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeResaleReducePriceRequest() when $default != null:
return $default(_that.newAskingPriceMinor,_that.reason);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int newAskingPriceMinor,  String reason)  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleReducePriceRequest():
return $default(_that.newAskingPriceMinor,_that.reason);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int newAskingPriceMinor,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleReducePriceRequest() when $default != null:
return $default(_that.newAskingPriceMinor,_that.reason);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeResaleReducePriceRequest implements WardrobeResaleReducePriceRequest {
  const _WardrobeResaleReducePriceRequest({required this.newAskingPriceMinor, required this.reason});
  factory _WardrobeResaleReducePriceRequest.fromJson(Map<String, dynamic> json) => _$WardrobeResaleReducePriceRequestFromJson(json);

@override final  int newAskingPriceMinor;
@override final  String reason;

/// Create a copy of WardrobeResaleReducePriceRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeResaleReducePriceRequestCopyWith<_WardrobeResaleReducePriceRequest> get copyWith => __$WardrobeResaleReducePriceRequestCopyWithImpl<_WardrobeResaleReducePriceRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeResaleReducePriceRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeResaleReducePriceRequest&&(identical(other.newAskingPriceMinor, newAskingPriceMinor) || other.newAskingPriceMinor == newAskingPriceMinor)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,newAskingPriceMinor,reason);
}

@override
String toString() {
    return 'WardrobeResaleReducePriceRequest(newAskingPriceMinor: $newAskingPriceMinor, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$WardrobeResaleReducePriceRequestCopyWith<$Res> implements $WardrobeResaleReducePriceRequestCopyWith<$Res> {
  factory _$WardrobeResaleReducePriceRequestCopyWith(_WardrobeResaleReducePriceRequest value, $Res Function(_WardrobeResaleReducePriceRequest) _then) = __$WardrobeResaleReducePriceRequestCopyWithImpl;
@override @useResult
$Res call({
 int newAskingPriceMinor, String reason
});




}
/// @nodoc
class __$WardrobeResaleReducePriceRequestCopyWithImpl<$Res>
    implements _$WardrobeResaleReducePriceRequestCopyWith<$Res> {
  __$WardrobeResaleReducePriceRequestCopyWithImpl(this._self, this._then);

  final _WardrobeResaleReducePriceRequest _self;
  final $Res Function(_WardrobeResaleReducePriceRequest) _then;

/// Create a copy of WardrobeResaleReducePriceRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? newAskingPriceMinor = null,Object? reason = null,}) {
  return _then(_WardrobeResaleReducePriceRequest(
newAskingPriceMinor: null == newAskingPriceMinor ? _self.newAskingPriceMinor : newAskingPriceMinor // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeResaleMarkSoldRequest {

 int get salePriceMinor; int get feesMinor; int get shippingMinor; String get buyer; String get tracking; String get paymentStatus; bool get forceSell; String? get actorId;
/// Create a copy of WardrobeResaleMarkSoldRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeResaleMarkSoldRequestCopyWith<WardrobeResaleMarkSoldRequest> get copyWith => _$WardrobeResaleMarkSoldRequestCopyWithImpl<WardrobeResaleMarkSoldRequest>(this as WardrobeResaleMarkSoldRequest, _$identity);

  /// Serializes this WardrobeResaleMarkSoldRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeResaleMarkSoldRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeResaleMarkSoldRequest&&(identical(other.salePriceMinor, _this.salePriceMinor) || other.salePriceMinor == _this.salePriceMinor)&&(identical(other.feesMinor, _this.feesMinor) || other.feesMinor == _this.feesMinor)&&(identical(other.shippingMinor, _this.shippingMinor) || other.shippingMinor == _this.shippingMinor)&&(identical(other.buyer, _this.buyer) || other.buyer == _this.buyer)&&(identical(other.tracking, _this.tracking) || other.tracking == _this.tracking)&&(identical(other.paymentStatus, _this.paymentStatus) || other.paymentStatus == _this.paymentStatus)&&(identical(other.forceSell, _this.forceSell) || other.forceSell == _this.forceSell)&&(identical(other.actorId, _this.actorId) || other.actorId == _this.actorId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeResaleMarkSoldRequest;
  return Object.hash(runtimeType,_this.salePriceMinor,_this.feesMinor,_this.shippingMinor,_this.buyer,_this.tracking,_this.paymentStatus,_this.forceSell,_this.actorId);
}

@override
String toString() {
  final _this = this as WardrobeResaleMarkSoldRequest;
  return 'WardrobeResaleMarkSoldRequest(salePriceMinor: ${_this.salePriceMinor}, feesMinor: ${_this.feesMinor}, shippingMinor: ${_this.shippingMinor}, buyer: ${_this.buyer}, tracking: ${_this.tracking}, paymentStatus: ${_this.paymentStatus}, forceSell: ${_this.forceSell}, actorId: ${_this.actorId})';
}


}

/// @nodoc
abstract mixin class $WardrobeResaleMarkSoldRequestCopyWith<$Res>  {
  factory $WardrobeResaleMarkSoldRequestCopyWith(WardrobeResaleMarkSoldRequest value, $Res Function(WardrobeResaleMarkSoldRequest) _then) = _$WardrobeResaleMarkSoldRequestCopyWithImpl;
@useResult
$Res call({
 int salePriceMinor, int feesMinor, int shippingMinor, String buyer, String tracking, String paymentStatus, bool forceSell, String? actorId
});




}
/// @nodoc
class _$WardrobeResaleMarkSoldRequestCopyWithImpl<$Res>
    implements $WardrobeResaleMarkSoldRequestCopyWith<$Res> {
  _$WardrobeResaleMarkSoldRequestCopyWithImpl(this._self, this._then);

  final WardrobeResaleMarkSoldRequest _self;
  final $Res Function(WardrobeResaleMarkSoldRequest) _then;

/// Create a copy of WardrobeResaleMarkSoldRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? salePriceMinor = null,Object? feesMinor = null,Object? shippingMinor = null,Object? buyer = null,Object? tracking = null,Object? paymentStatus = null,Object? forceSell = null,Object? actorId = freezed,}) {
  return _then(WardrobeResaleMarkSoldRequest(
salePriceMinor: null == salePriceMinor ? _self.salePriceMinor : salePriceMinor // ignore: cast_nullable_to_non_nullable
as int,feesMinor: null == feesMinor ? _self.feesMinor : feesMinor // ignore: cast_nullable_to_non_nullable
as int,shippingMinor: null == shippingMinor ? _self.shippingMinor : shippingMinor // ignore: cast_nullable_to_non_nullable
as int,buyer: null == buyer ? _self.buyer : buyer // ignore: cast_nullable_to_non_nullable
as String,tracking: null == tracking ? _self.tracking : tracking // ignore: cast_nullable_to_non_nullable
as String,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String,forceSell: null == forceSell ? _self.forceSell : forceSell // ignore: cast_nullable_to_non_nullable
as bool,actorId: freezed == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeResaleMarkSoldRequest].
extension WardrobeResaleMarkSoldRequestPatterns on WardrobeResaleMarkSoldRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeResaleMarkSoldRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeResaleMarkSoldRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeResaleMarkSoldRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleMarkSoldRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeResaleMarkSoldRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleMarkSoldRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int salePriceMinor,  int feesMinor,  int shippingMinor,  String buyer,  String tracking,  String paymentStatus,  bool forceSell,  String? actorId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeResaleMarkSoldRequest() when $default != null:
return $default(_that.salePriceMinor,_that.feesMinor,_that.shippingMinor,_that.buyer,_that.tracking,_that.paymentStatus,_that.forceSell,_that.actorId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int salePriceMinor,  int feesMinor,  int shippingMinor,  String buyer,  String tracking,  String paymentStatus,  bool forceSell,  String? actorId)  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleMarkSoldRequest():
return $default(_that.salePriceMinor,_that.feesMinor,_that.shippingMinor,_that.buyer,_that.tracking,_that.paymentStatus,_that.forceSell,_that.actorId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int salePriceMinor,  int feesMinor,  int shippingMinor,  String buyer,  String tracking,  String paymentStatus,  bool forceSell,  String? actorId)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleMarkSoldRequest() when $default != null:
return $default(_that.salePriceMinor,_that.feesMinor,_that.shippingMinor,_that.buyer,_that.tracking,_that.paymentStatus,_that.forceSell,_that.actorId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeResaleMarkSoldRequest implements WardrobeResaleMarkSoldRequest {
  const _WardrobeResaleMarkSoldRequest({required this.salePriceMinor, this.feesMinor = 0, this.shippingMinor = 0, this.buyer = '', this.tracking = '', this.paymentStatus = '', this.forceSell = false, this.actorId});
  factory _WardrobeResaleMarkSoldRequest.fromJson(Map<String, dynamic> json) => _$WardrobeResaleMarkSoldRequestFromJson(json);

@override final  int salePriceMinor;
@override@JsonKey() final  int feesMinor;
@override@JsonKey() final  int shippingMinor;
@override@JsonKey() final  String buyer;
@override@JsonKey() final  String tracking;
@override@JsonKey() final  String paymentStatus;
@override@JsonKey() final  bool forceSell;
@override final  String? actorId;

/// Create a copy of WardrobeResaleMarkSoldRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeResaleMarkSoldRequestCopyWith<_WardrobeResaleMarkSoldRequest> get copyWith => __$WardrobeResaleMarkSoldRequestCopyWithImpl<_WardrobeResaleMarkSoldRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeResaleMarkSoldRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeResaleMarkSoldRequest&&(identical(other.salePriceMinor, salePriceMinor) || other.salePriceMinor == salePriceMinor)&&(identical(other.feesMinor, feesMinor) || other.feesMinor == feesMinor)&&(identical(other.shippingMinor, shippingMinor) || other.shippingMinor == shippingMinor)&&(identical(other.buyer, buyer) || other.buyer == buyer)&&(identical(other.tracking, tracking) || other.tracking == tracking)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.forceSell, forceSell) || other.forceSell == forceSell)&&(identical(other.actorId, actorId) || other.actorId == actorId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,salePriceMinor,feesMinor,shippingMinor,buyer,tracking,paymentStatus,forceSell,actorId);
}

@override
String toString() {
    return 'WardrobeResaleMarkSoldRequest(salePriceMinor: $salePriceMinor, feesMinor: $feesMinor, shippingMinor: $shippingMinor, buyer: $buyer, tracking: $tracking, paymentStatus: $paymentStatus, forceSell: $forceSell, actorId: $actorId)';
}


}

/// @nodoc
abstract mixin class _$WardrobeResaleMarkSoldRequestCopyWith<$Res> implements $WardrobeResaleMarkSoldRequestCopyWith<$Res> {
  factory _$WardrobeResaleMarkSoldRequestCopyWith(_WardrobeResaleMarkSoldRequest value, $Res Function(_WardrobeResaleMarkSoldRequest) _then) = __$WardrobeResaleMarkSoldRequestCopyWithImpl;
@override @useResult
$Res call({
 int salePriceMinor, int feesMinor, int shippingMinor, String buyer, String tracking, String paymentStatus, bool forceSell, String? actorId
});




}
/// @nodoc
class __$WardrobeResaleMarkSoldRequestCopyWithImpl<$Res>
    implements _$WardrobeResaleMarkSoldRequestCopyWith<$Res> {
  __$WardrobeResaleMarkSoldRequestCopyWithImpl(this._self, this._then);

  final _WardrobeResaleMarkSoldRequest _self;
  final $Res Function(_WardrobeResaleMarkSoldRequest) _then;

/// Create a copy of WardrobeResaleMarkSoldRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? salePriceMinor = null,Object? feesMinor = null,Object? shippingMinor = null,Object? buyer = null,Object? tracking = null,Object? paymentStatus = null,Object? forceSell = null,Object? actorId = freezed,}) {
  return _then(_WardrobeResaleMarkSoldRequest(
salePriceMinor: null == salePriceMinor ? _self.salePriceMinor : salePriceMinor // ignore: cast_nullable_to_non_nullable
as int,feesMinor: null == feesMinor ? _self.feesMinor : feesMinor // ignore: cast_nullable_to_non_nullable
as int,shippingMinor: null == shippingMinor ? _self.shippingMinor : shippingMinor // ignore: cast_nullable_to_non_nullable
as int,buyer: null == buyer ? _self.buyer : buyer // ignore: cast_nullable_to_non_nullable
as String,tracking: null == tracking ? _self.tracking : tracking // ignore: cast_nullable_to_non_nullable
as String,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String,forceSell: null == forceSell ? _self.forceSell : forceSell // ignore: cast_nullable_to_non_nullable
as bool,actorId: freezed == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeResaleWarning {

 String get code; String get message; int? get netMinor; int? get minMinor;
/// Create a copy of WardrobeResaleWarning
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeResaleWarningCopyWith<WardrobeResaleWarning> get copyWith => _$WardrobeResaleWarningCopyWithImpl<WardrobeResaleWarning>(this as WardrobeResaleWarning, _$identity);

  /// Serializes this WardrobeResaleWarning to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeResaleWarning;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeResaleWarning&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.netMinor, _this.netMinor) || other.netMinor == _this.netMinor)&&(identical(other.minMinor, _this.minMinor) || other.minMinor == _this.minMinor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeResaleWarning;
  return Object.hash(runtimeType,_this.code,_this.message,_this.netMinor,_this.minMinor);
}

@override
String toString() {
  final _this = this as WardrobeResaleWarning;
  return 'WardrobeResaleWarning(code: ${_this.code}, message: ${_this.message}, netMinor: ${_this.netMinor}, minMinor: ${_this.minMinor})';
}


}

/// @nodoc
abstract mixin class $WardrobeResaleWarningCopyWith<$Res>  {
  factory $WardrobeResaleWarningCopyWith(WardrobeResaleWarning value, $Res Function(WardrobeResaleWarning) _then) = _$WardrobeResaleWarningCopyWithImpl;
@useResult
$Res call({
 String code, String message, int? netMinor, int? minMinor
});




}
/// @nodoc
class _$WardrobeResaleWarningCopyWithImpl<$Res>
    implements $WardrobeResaleWarningCopyWith<$Res> {
  _$WardrobeResaleWarningCopyWithImpl(this._self, this._then);

  final WardrobeResaleWarning _self;
  final $Res Function(WardrobeResaleWarning) _then;

/// Create a copy of WardrobeResaleWarning
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? message = null,Object? netMinor = freezed,Object? minMinor = freezed,}) {
  return _then(WardrobeResaleWarning(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,netMinor: freezed == netMinor ? _self.netMinor : netMinor // ignore: cast_nullable_to_non_nullable
as int?,minMinor: freezed == minMinor ? _self.minMinor : minMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeResaleWarning].
extension WardrobeResaleWarningPatterns on WardrobeResaleWarning {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeResaleWarning value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeResaleWarning() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeResaleWarning value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleWarning():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeResaleWarning value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleWarning() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String message,  int? netMinor,  int? minMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeResaleWarning() when $default != null:
return $default(_that.code,_that.message,_that.netMinor,_that.minMinor);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String message,  int? netMinor,  int? minMinor)  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleWarning():
return $default(_that.code,_that.message,_that.netMinor,_that.minMinor);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String message,  int? netMinor,  int? minMinor)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleWarning() when $default != null:
return $default(_that.code,_that.message,_that.netMinor,_that.minMinor);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeResaleWarning implements WardrobeResaleWarning {
  const _WardrobeResaleWarning({required this.code, required this.message, this.netMinor, this.minMinor});
  factory _WardrobeResaleWarning.fromJson(Map<String, dynamic> json) => _$WardrobeResaleWarningFromJson(json);

@override final  String code;
@override final  String message;
@override final  int? netMinor;
@override final  int? minMinor;

/// Create a copy of WardrobeResaleWarning
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeResaleWarningCopyWith<_WardrobeResaleWarning> get copyWith => __$WardrobeResaleWarningCopyWithImpl<_WardrobeResaleWarning>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeResaleWarningToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeResaleWarning&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message)&&(identical(other.netMinor, netMinor) || other.netMinor == netMinor)&&(identical(other.minMinor, minMinor) || other.minMinor == minMinor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,message,netMinor,minMinor);
}

@override
String toString() {
    return 'WardrobeResaleWarning(code: $code, message: $message, netMinor: $netMinor, minMinor: $minMinor)';
}


}

/// @nodoc
abstract mixin class _$WardrobeResaleWarningCopyWith<$Res> implements $WardrobeResaleWarningCopyWith<$Res> {
  factory _$WardrobeResaleWarningCopyWith(_WardrobeResaleWarning value, $Res Function(_WardrobeResaleWarning) _then) = __$WardrobeResaleWarningCopyWithImpl;
@override @useResult
$Res call({
 String code, String message, int? netMinor, int? minMinor
});




}
/// @nodoc
class __$WardrobeResaleWarningCopyWithImpl<$Res>
    implements _$WardrobeResaleWarningCopyWith<$Res> {
  __$WardrobeResaleWarningCopyWithImpl(this._self, this._then);

  final _WardrobeResaleWarning _self;
  final $Res Function(_WardrobeResaleWarning) _then;

/// Create a copy of WardrobeResaleWarning
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? message = null,Object? netMinor = freezed,Object? minMinor = freezed,}) {
  return _then(_WardrobeResaleWarning(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,netMinor: freezed == netMinor ? _self.netMinor : netMinor // ignore: cast_nullable_to_non_nullable
as int?,minMinor: freezed == minMinor ? _self.minMinor : minMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$WardrobeResaleMarkSoldResponse {

 WardrobeResaleListing? get listing; List<WardrobeResaleWarning> get warnings;
/// Create a copy of WardrobeResaleMarkSoldResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeResaleMarkSoldResponseCopyWith<WardrobeResaleMarkSoldResponse> get copyWith => _$WardrobeResaleMarkSoldResponseCopyWithImpl<WardrobeResaleMarkSoldResponse>(this as WardrobeResaleMarkSoldResponse, _$identity);

  /// Serializes this WardrobeResaleMarkSoldResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeResaleMarkSoldResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeResaleMarkSoldResponse&&(identical(other.listing, _this.listing) || other.listing == _this.listing)&&const DeepCollectionEquality().equals(other.warnings, _this.warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeResaleMarkSoldResponse;
  return Object.hash(runtimeType,_this.listing,const DeepCollectionEquality().hash(_this.warnings));
}

@override
String toString() {
  final _this = this as WardrobeResaleMarkSoldResponse;
  return 'WardrobeResaleMarkSoldResponse(listing: ${_this.listing}, warnings: ${_this.warnings})';
}


}

/// @nodoc
abstract mixin class $WardrobeResaleMarkSoldResponseCopyWith<$Res>  {
  factory $WardrobeResaleMarkSoldResponseCopyWith(WardrobeResaleMarkSoldResponse value, $Res Function(WardrobeResaleMarkSoldResponse) _then) = _$WardrobeResaleMarkSoldResponseCopyWithImpl;
@useResult
$Res call({
 WardrobeResaleListing? listing, List<WardrobeResaleWarning> warnings
});


$WardrobeResaleListingCopyWith<$Res>? get listing;

}
/// @nodoc
class _$WardrobeResaleMarkSoldResponseCopyWithImpl<$Res>
    implements $WardrobeResaleMarkSoldResponseCopyWith<$Res> {
  _$WardrobeResaleMarkSoldResponseCopyWithImpl(this._self, this._then);

  final WardrobeResaleMarkSoldResponse _self;
  final $Res Function(WardrobeResaleMarkSoldResponse) _then;

/// Create a copy of WardrobeResaleMarkSoldResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? listing = freezed,Object? warnings = null,}) {
  return _then(WardrobeResaleMarkSoldResponse(
listing: freezed == listing ? _self.listing : listing // ignore: cast_nullable_to_non_nullable
as WardrobeResaleListing?,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<WardrobeResaleWarning>,
  ));
}
/// Create a copy of WardrobeResaleMarkSoldResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeResaleListingCopyWith<$Res>? get listing {
    if (_self.listing == null) {
    return null;
  }

  return $WardrobeResaleListingCopyWith<$Res>(_self.listing!, (value) {
    return _then(_self.copyWith(listing: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeResaleMarkSoldResponse].
extension WardrobeResaleMarkSoldResponsePatterns on WardrobeResaleMarkSoldResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeResaleMarkSoldResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeResaleMarkSoldResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeResaleMarkSoldResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleMarkSoldResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeResaleMarkSoldResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleMarkSoldResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WardrobeResaleListing? listing,  List<WardrobeResaleWarning> warnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeResaleMarkSoldResponse() when $default != null:
return $default(_that.listing,_that.warnings);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WardrobeResaleListing? listing,  List<WardrobeResaleWarning> warnings)  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleMarkSoldResponse():
return $default(_that.listing,_that.warnings);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WardrobeResaleListing? listing,  List<WardrobeResaleWarning> warnings)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleMarkSoldResponse() when $default != null:
return $default(_that.listing,_that.warnings);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeResaleMarkSoldResponse implements WardrobeResaleMarkSoldResponse {
  const _WardrobeResaleMarkSoldResponse({this.listing,  List<WardrobeResaleWarning> warnings = const <WardrobeResaleWarning>[]}): _warnings = warnings;
  factory _WardrobeResaleMarkSoldResponse.fromJson(Map<String, dynamic> json) => _$WardrobeResaleMarkSoldResponseFromJson(json);

@override final  WardrobeResaleListing? listing;
 final  List<WardrobeResaleWarning> _warnings;
@override@JsonKey() List<WardrobeResaleWarning> get warnings {
  if (_warnings is EqualUnmodifiableListView) return _warnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_warnings);
}


/// Create a copy of WardrobeResaleMarkSoldResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeResaleMarkSoldResponseCopyWith<_WardrobeResaleMarkSoldResponse> get copyWith => __$WardrobeResaleMarkSoldResponseCopyWithImpl<_WardrobeResaleMarkSoldResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeResaleMarkSoldResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeResaleMarkSoldResponse&&(identical(other.listing, listing) || other.listing == listing)&&const DeepCollectionEquality().equals(other.warnings, _warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,listing,const DeepCollectionEquality().hash(_warnings));
}

@override
String toString() {
    return 'WardrobeResaleMarkSoldResponse(listing: $listing, warnings: $warnings)';
}


}

/// @nodoc
abstract mixin class _$WardrobeResaleMarkSoldResponseCopyWith<$Res> implements $WardrobeResaleMarkSoldResponseCopyWith<$Res> {
  factory _$WardrobeResaleMarkSoldResponseCopyWith(_WardrobeResaleMarkSoldResponse value, $Res Function(_WardrobeResaleMarkSoldResponse) _then) = __$WardrobeResaleMarkSoldResponseCopyWithImpl;
@override @useResult
$Res call({
 WardrobeResaleListing? listing, List<WardrobeResaleWarning> warnings
});


@override $WardrobeResaleListingCopyWith<$Res>? get listing;

}
/// @nodoc
class __$WardrobeResaleMarkSoldResponseCopyWithImpl<$Res>
    implements _$WardrobeResaleMarkSoldResponseCopyWith<$Res> {
  __$WardrobeResaleMarkSoldResponseCopyWithImpl(this._self, this._then);

  final _WardrobeResaleMarkSoldResponse _self;
  final $Res Function(_WardrobeResaleMarkSoldResponse) _then;

/// Create a copy of WardrobeResaleMarkSoldResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? listing = freezed,Object? warnings = null,}) {
  return _then(_WardrobeResaleMarkSoldResponse(
listing: freezed == listing ? _self.listing : listing // ignore: cast_nullable_to_non_nullable
as WardrobeResaleListing?,warnings: null == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<WardrobeResaleWarning>,
  ));
}

/// Create a copy of WardrobeResaleMarkSoldResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeResaleListingCopyWith<$Res>? get listing {
    if (_self.listing == null) {
    return null;
  }

  return $WardrobeResaleListingCopyWith<$Res>(_self.listing!, (value) {
    return _then(_self.copyWith(listing: value));
  });
}
}


/// @nodoc
mixin _$WardrobeResaleAddPhotoRequest {

 String get photoMetaId;
/// Create a copy of WardrobeResaleAddPhotoRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeResaleAddPhotoRequestCopyWith<WardrobeResaleAddPhotoRequest> get copyWith => _$WardrobeResaleAddPhotoRequestCopyWithImpl<WardrobeResaleAddPhotoRequest>(this as WardrobeResaleAddPhotoRequest, _$identity);

  /// Serializes this WardrobeResaleAddPhotoRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeResaleAddPhotoRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeResaleAddPhotoRequest&&(identical(other.photoMetaId, _this.photoMetaId) || other.photoMetaId == _this.photoMetaId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeResaleAddPhotoRequest;
  return Object.hash(runtimeType,_this.photoMetaId);
}

@override
String toString() {
  final _this = this as WardrobeResaleAddPhotoRequest;
  return 'WardrobeResaleAddPhotoRequest(photoMetaId: ${_this.photoMetaId})';
}


}

/// @nodoc
abstract mixin class $WardrobeResaleAddPhotoRequestCopyWith<$Res>  {
  factory $WardrobeResaleAddPhotoRequestCopyWith(WardrobeResaleAddPhotoRequest value, $Res Function(WardrobeResaleAddPhotoRequest) _then) = _$WardrobeResaleAddPhotoRequestCopyWithImpl;
@useResult
$Res call({
 String photoMetaId
});




}
/// @nodoc
class _$WardrobeResaleAddPhotoRequestCopyWithImpl<$Res>
    implements $WardrobeResaleAddPhotoRequestCopyWith<$Res> {
  _$WardrobeResaleAddPhotoRequestCopyWithImpl(this._self, this._then);

  final WardrobeResaleAddPhotoRequest _self;
  final $Res Function(WardrobeResaleAddPhotoRequest) _then;

/// Create a copy of WardrobeResaleAddPhotoRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? photoMetaId = null,}) {
  return _then(WardrobeResaleAddPhotoRequest(
photoMetaId: null == photoMetaId ? _self.photoMetaId : photoMetaId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeResaleAddPhotoRequest].
extension WardrobeResaleAddPhotoRequestPatterns on WardrobeResaleAddPhotoRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeResaleAddPhotoRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeResaleAddPhotoRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeResaleAddPhotoRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleAddPhotoRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeResaleAddPhotoRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeResaleAddPhotoRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String photoMetaId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeResaleAddPhotoRequest() when $default != null:
return $default(_that.photoMetaId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String photoMetaId)  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleAddPhotoRequest():
return $default(_that.photoMetaId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String photoMetaId)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeResaleAddPhotoRequest() when $default != null:
return $default(_that.photoMetaId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeResaleAddPhotoRequest implements WardrobeResaleAddPhotoRequest {
  const _WardrobeResaleAddPhotoRequest({required this.photoMetaId});
  factory _WardrobeResaleAddPhotoRequest.fromJson(Map<String, dynamic> json) => _$WardrobeResaleAddPhotoRequestFromJson(json);

@override final  String photoMetaId;

/// Create a copy of WardrobeResaleAddPhotoRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeResaleAddPhotoRequestCopyWith<_WardrobeResaleAddPhotoRequest> get copyWith => __$WardrobeResaleAddPhotoRequestCopyWithImpl<_WardrobeResaleAddPhotoRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeResaleAddPhotoRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeResaleAddPhotoRequest&&(identical(other.photoMetaId, photoMetaId) || other.photoMetaId == photoMetaId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,photoMetaId);
}

@override
String toString() {
    return 'WardrobeResaleAddPhotoRequest(photoMetaId: $photoMetaId)';
}


}

/// @nodoc
abstract mixin class _$WardrobeResaleAddPhotoRequestCopyWith<$Res> implements $WardrobeResaleAddPhotoRequestCopyWith<$Res> {
  factory _$WardrobeResaleAddPhotoRequestCopyWith(_WardrobeResaleAddPhotoRequest value, $Res Function(_WardrobeResaleAddPhotoRequest) _then) = __$WardrobeResaleAddPhotoRequestCopyWithImpl;
@override @useResult
$Res call({
 String photoMetaId
});




}
/// @nodoc
class __$WardrobeResaleAddPhotoRequestCopyWithImpl<$Res>
    implements _$WardrobeResaleAddPhotoRequestCopyWith<$Res> {
  __$WardrobeResaleAddPhotoRequestCopyWithImpl(this._self, this._then);

  final _WardrobeResaleAddPhotoRequest _self;
  final $Res Function(_WardrobeResaleAddPhotoRequest) _then;

/// Create a copy of WardrobeResaleAddPhotoRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? photoMetaId = null,}) {
  return _then(_WardrobeResaleAddPhotoRequest(
photoMetaId: null == photoMetaId ? _self.photoMetaId : photoMetaId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeDedupCompareRequest {

 String get itemId; String get url; String get productCode; String get barcode;
/// Create a copy of WardrobeDedupCompareRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeDedupCompareRequestCopyWith<WardrobeDedupCompareRequest> get copyWith => _$WardrobeDedupCompareRequestCopyWithImpl<WardrobeDedupCompareRequest>(this as WardrobeDedupCompareRequest, _$identity);

  /// Serializes this WardrobeDedupCompareRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeDedupCompareRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeDedupCompareRequest&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.productCode, _this.productCode) || other.productCode == _this.productCode)&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeDedupCompareRequest;
  return Object.hash(runtimeType,_this.itemId,_this.url,_this.productCode,_this.barcode);
}

@override
String toString() {
  final _this = this as WardrobeDedupCompareRequest;
  return 'WardrobeDedupCompareRequest(itemId: ${_this.itemId}, url: ${_this.url}, productCode: ${_this.productCode}, barcode: ${_this.barcode})';
}


}

/// @nodoc
abstract mixin class $WardrobeDedupCompareRequestCopyWith<$Res>  {
  factory $WardrobeDedupCompareRequestCopyWith(WardrobeDedupCompareRequest value, $Res Function(WardrobeDedupCompareRequest) _then) = _$WardrobeDedupCompareRequestCopyWithImpl;
@useResult
$Res call({
 String itemId, String url, String productCode, String barcode
});




}
/// @nodoc
class _$WardrobeDedupCompareRequestCopyWithImpl<$Res>
    implements $WardrobeDedupCompareRequestCopyWith<$Res> {
  _$WardrobeDedupCompareRequestCopyWithImpl(this._self, this._then);

  final WardrobeDedupCompareRequest _self;
  final $Res Function(WardrobeDedupCompareRequest) _then;

/// Create a copy of WardrobeDedupCompareRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? url = null,Object? productCode = null,Object? barcode = null,}) {
  return _then(WardrobeDedupCompareRequest(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,productCode: null == productCode ? _self.productCode : productCode // ignore: cast_nullable_to_non_nullable
as String,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeDedupCompareRequest].
extension WardrobeDedupCompareRequestPatterns on WardrobeDedupCompareRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeDedupCompareRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeDedupCompareRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeDedupCompareRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeDedupCompareRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeDedupCompareRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeDedupCompareRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String url,  String productCode,  String barcode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeDedupCompareRequest() when $default != null:
return $default(_that.itemId,_that.url,_that.productCode,_that.barcode);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String url,  String productCode,  String barcode)  $default,) {final _that = this;
switch (_that) {
case _WardrobeDedupCompareRequest():
return $default(_that.itemId,_that.url,_that.productCode,_that.barcode);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String url,  String productCode,  String barcode)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeDedupCompareRequest() when $default != null:
return $default(_that.itemId,_that.url,_that.productCode,_that.barcode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeDedupCompareRequest implements WardrobeDedupCompareRequest {
  const _WardrobeDedupCompareRequest({required this.itemId, this.url = '', this.productCode = '', this.barcode = ''});
  factory _WardrobeDedupCompareRequest.fromJson(Map<String, dynamic> json) => _$WardrobeDedupCompareRequestFromJson(json);

@override final  String itemId;
@override@JsonKey() final  String url;
@override@JsonKey() final  String productCode;
@override@JsonKey() final  String barcode;

/// Create a copy of WardrobeDedupCompareRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeDedupCompareRequestCopyWith<_WardrobeDedupCompareRequest> get copyWith => __$WardrobeDedupCompareRequestCopyWithImpl<_WardrobeDedupCompareRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeDedupCompareRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeDedupCompareRequest&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.url, url) || other.url == url)&&(identical(other.productCode, productCode) || other.productCode == productCode)&&(identical(other.barcode, barcode) || other.barcode == barcode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,url,productCode,barcode);
}

@override
String toString() {
    return 'WardrobeDedupCompareRequest(itemId: $itemId, url: $url, productCode: $productCode, barcode: $barcode)';
}


}

/// @nodoc
abstract mixin class _$WardrobeDedupCompareRequestCopyWith<$Res> implements $WardrobeDedupCompareRequestCopyWith<$Res> {
  factory _$WardrobeDedupCompareRequestCopyWith(_WardrobeDedupCompareRequest value, $Res Function(_WardrobeDedupCompareRequest) _then) = __$WardrobeDedupCompareRequestCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String url, String productCode, String barcode
});




}
/// @nodoc
class __$WardrobeDedupCompareRequestCopyWithImpl<$Res>
    implements _$WardrobeDedupCompareRequestCopyWith<$Res> {
  __$WardrobeDedupCompareRequestCopyWithImpl(this._self, this._then);

  final _WardrobeDedupCompareRequest _self;
  final $Res Function(_WardrobeDedupCompareRequest) _then;

/// Create a copy of WardrobeDedupCompareRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? url = null,Object? productCode = null,Object? barcode = null,}) {
  return _then(_WardrobeDedupCompareRequest(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,productCode: null == productCode ? _self.productCode : productCode // ignore: cast_nullable_to_non_nullable
as String,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeDedupEvidence {

 String get key; String get canonical; String get onSource; String get onMatch;
/// Create a copy of WardrobeDedupEvidence
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeDedupEvidenceCopyWith<WardrobeDedupEvidence> get copyWith => _$WardrobeDedupEvidenceCopyWithImpl<WardrobeDedupEvidence>(this as WardrobeDedupEvidence, _$identity);

  /// Serializes this WardrobeDedupEvidence to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeDedupEvidence;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeDedupEvidence&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.canonical, _this.canonical) || other.canonical == _this.canonical)&&(identical(other.onSource, _this.onSource) || other.onSource == _this.onSource)&&(identical(other.onMatch, _this.onMatch) || other.onMatch == _this.onMatch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeDedupEvidence;
  return Object.hash(runtimeType,_this.key,_this.canonical,_this.onSource,_this.onMatch);
}

@override
String toString() {
  final _this = this as WardrobeDedupEvidence;
  return 'WardrobeDedupEvidence(key: ${_this.key}, canonical: ${_this.canonical}, onSource: ${_this.onSource}, onMatch: ${_this.onMatch})';
}


}

/// @nodoc
abstract mixin class $WardrobeDedupEvidenceCopyWith<$Res>  {
  factory $WardrobeDedupEvidenceCopyWith(WardrobeDedupEvidence value, $Res Function(WardrobeDedupEvidence) _then) = _$WardrobeDedupEvidenceCopyWithImpl;
@useResult
$Res call({
 String key, String canonical, String onSource, String onMatch
});




}
/// @nodoc
class _$WardrobeDedupEvidenceCopyWithImpl<$Res>
    implements $WardrobeDedupEvidenceCopyWith<$Res> {
  _$WardrobeDedupEvidenceCopyWithImpl(this._self, this._then);

  final WardrobeDedupEvidence _self;
  final $Res Function(WardrobeDedupEvidence) _then;

/// Create a copy of WardrobeDedupEvidence
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? canonical = null,Object? onSource = null,Object? onMatch = null,}) {
  return _then(WardrobeDedupEvidence(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,canonical: null == canonical ? _self.canonical : canonical // ignore: cast_nullable_to_non_nullable
as String,onSource: null == onSource ? _self.onSource : onSource // ignore: cast_nullable_to_non_nullable
as String,onMatch: null == onMatch ? _self.onMatch : onMatch // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeDedupEvidence].
extension WardrobeDedupEvidencePatterns on WardrobeDedupEvidence {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeDedupEvidence value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeDedupEvidence() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeDedupEvidence value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeDedupEvidence():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeDedupEvidence value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeDedupEvidence() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String canonical,  String onSource,  String onMatch)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeDedupEvidence() when $default != null:
return $default(_that.key,_that.canonical,_that.onSource,_that.onMatch);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String canonical,  String onSource,  String onMatch)  $default,) {final _that = this;
switch (_that) {
case _WardrobeDedupEvidence():
return $default(_that.key,_that.canonical,_that.onSource,_that.onMatch);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String canonical,  String onSource,  String onMatch)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeDedupEvidence() when $default != null:
return $default(_that.key,_that.canonical,_that.onSource,_that.onMatch);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeDedupEvidence implements WardrobeDedupEvidence {
  const _WardrobeDedupEvidence({required this.key, required this.canonical, required this.onSource, required this.onMatch});
  factory _WardrobeDedupEvidence.fromJson(Map<String, dynamic> json) => _$WardrobeDedupEvidenceFromJson(json);

@override final  String key;
@override final  String canonical;
@override final  String onSource;
@override final  String onMatch;

/// Create a copy of WardrobeDedupEvidence
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeDedupEvidenceCopyWith<_WardrobeDedupEvidence> get copyWith => __$WardrobeDedupEvidenceCopyWithImpl<_WardrobeDedupEvidence>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeDedupEvidenceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeDedupEvidence&&(identical(other.key, key) || other.key == key)&&(identical(other.canonical, canonical) || other.canonical == canonical)&&(identical(other.onSource, onSource) || other.onSource == onSource)&&(identical(other.onMatch, onMatch) || other.onMatch == onMatch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,canonical,onSource,onMatch);
}

@override
String toString() {
    return 'WardrobeDedupEvidence(key: $key, canonical: $canonical, onSource: $onSource, onMatch: $onMatch)';
}


}

/// @nodoc
abstract mixin class _$WardrobeDedupEvidenceCopyWith<$Res> implements $WardrobeDedupEvidenceCopyWith<$Res> {
  factory _$WardrobeDedupEvidenceCopyWith(_WardrobeDedupEvidence value, $Res Function(_WardrobeDedupEvidence) _then) = __$WardrobeDedupEvidenceCopyWithImpl;
@override @useResult
$Res call({
 String key, String canonical, String onSource, String onMatch
});




}
/// @nodoc
class __$WardrobeDedupEvidenceCopyWithImpl<$Res>
    implements _$WardrobeDedupEvidenceCopyWith<$Res> {
  __$WardrobeDedupEvidenceCopyWithImpl(this._self, this._then);

  final _WardrobeDedupEvidence _self;
  final $Res Function(_WardrobeDedupEvidence) _then;

/// Create a copy of WardrobeDedupEvidence
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? canonical = null,Object? onSource = null,Object? onMatch = null,}) {
  return _then(_WardrobeDedupEvidence(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,canonical: null == canonical ? _self.canonical : canonical // ignore: cast_nullable_to_non_nullable
as String,onSource: null == onSource ? _self.onSource : onSource // ignore: cast_nullable_to_non_nullable
as String,onMatch: null == onMatch ? _self.onMatch : onMatch // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeDedupMatch {

 String get signalKind; String get candidateId; String get candidateName; List<WardrobeDedupEvidence> get evidence; bool get isDismissed;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get dismissedAt;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get detectedAt;
/// Create a copy of WardrobeDedupMatch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeDedupMatchCopyWith<WardrobeDedupMatch> get copyWith => _$WardrobeDedupMatchCopyWithImpl<WardrobeDedupMatch>(this as WardrobeDedupMatch, _$identity);

  /// Serializes this WardrobeDedupMatch to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeDedupMatch;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeDedupMatch&&(identical(other.signalKind, _this.signalKind) || other.signalKind == _this.signalKind)&&(identical(other.candidateId, _this.candidateId) || other.candidateId == _this.candidateId)&&(identical(other.candidateName, _this.candidateName) || other.candidateName == _this.candidateName)&&const DeepCollectionEquality().equals(other.evidence, _this.evidence)&&(identical(other.isDismissed, _this.isDismissed) || other.isDismissed == _this.isDismissed)&&(identical(other.dismissedAt, _this.dismissedAt) || other.dismissedAt == _this.dismissedAt)&&(identical(other.detectedAt, _this.detectedAt) || other.detectedAt == _this.detectedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeDedupMatch;
  return Object.hash(runtimeType,_this.signalKind,_this.candidateId,_this.candidateName,const DeepCollectionEquality().hash(_this.evidence),_this.isDismissed,_this.dismissedAt,_this.detectedAt);
}

@override
String toString() {
  final _this = this as WardrobeDedupMatch;
  return 'WardrobeDedupMatch(signalKind: ${_this.signalKind}, candidateId: ${_this.candidateId}, candidateName: ${_this.candidateName}, evidence: ${_this.evidence}, isDismissed: ${_this.isDismissed}, dismissedAt: ${_this.dismissedAt}, detectedAt: ${_this.detectedAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeDedupMatchCopyWith<$Res>  {
  factory $WardrobeDedupMatchCopyWith(WardrobeDedupMatch value, $Res Function(WardrobeDedupMatch) _then) = _$WardrobeDedupMatchCopyWithImpl;
@useResult
$Res call({
 String signalKind, String candidateId, String candidateName, List<WardrobeDedupEvidence> evidence, bool isDismissed,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? dismissedAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime detectedAt
});




}
/// @nodoc
class _$WardrobeDedupMatchCopyWithImpl<$Res>
    implements $WardrobeDedupMatchCopyWith<$Res> {
  _$WardrobeDedupMatchCopyWithImpl(this._self, this._then);

  final WardrobeDedupMatch _self;
  final $Res Function(WardrobeDedupMatch) _then;

/// Create a copy of WardrobeDedupMatch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? signalKind = null,Object? candidateId = null,Object? candidateName = null,Object? evidence = null,Object? isDismissed = null,Object? dismissedAt = freezed,Object? detectedAt = null,}) {
  return _then(WardrobeDedupMatch(
signalKind: null == signalKind ? _self.signalKind : signalKind // ignore: cast_nullable_to_non_nullable
as String,candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as String,candidateName: null == candidateName ? _self.candidateName : candidateName // ignore: cast_nullable_to_non_nullable
as String,evidence: null == evidence ? _self.evidence : evidence // ignore: cast_nullable_to_non_nullable
as List<WardrobeDedupEvidence>,isDismissed: null == isDismissed ? _self.isDismissed : isDismissed // ignore: cast_nullable_to_non_nullable
as bool,dismissedAt: freezed == dismissedAt ? _self.dismissedAt : dismissedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,detectedAt: null == detectedAt ? _self.detectedAt : detectedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeDedupMatch].
extension WardrobeDedupMatchPatterns on WardrobeDedupMatch {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeDedupMatch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeDedupMatch() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeDedupMatch value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeDedupMatch():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeDedupMatch value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeDedupMatch() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String signalKind,  String candidateId,  String candidateName,  List<WardrobeDedupEvidence> evidence,  bool isDismissed, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? dismissedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime detectedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeDedupMatch() when $default != null:
return $default(_that.signalKind,_that.candidateId,_that.candidateName,_that.evidence,_that.isDismissed,_that.dismissedAt,_that.detectedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String signalKind,  String candidateId,  String candidateName,  List<WardrobeDedupEvidence> evidence,  bool isDismissed, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? dismissedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime detectedAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeDedupMatch():
return $default(_that.signalKind,_that.candidateId,_that.candidateName,_that.evidence,_that.isDismissed,_that.dismissedAt,_that.detectedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String signalKind,  String candidateId,  String candidateName,  List<WardrobeDedupEvidence> evidence,  bool isDismissed, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? dismissedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime detectedAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeDedupMatch() when $default != null:
return $default(_that.signalKind,_that.candidateId,_that.candidateName,_that.evidence,_that.isDismissed,_that.dismissedAt,_that.detectedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeDedupMatch implements WardrobeDedupMatch {
  const _WardrobeDedupMatch({this.signalKind = WardrobeDedupSignalKind.exact, required this.candidateId, required this.candidateName,  List<WardrobeDedupEvidence> evidence = const <WardrobeDedupEvidence>[], this.isDismissed = false, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.dismissedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.detectedAt}): _evidence = evidence;
  factory _WardrobeDedupMatch.fromJson(Map<String, dynamic> json) => _$WardrobeDedupMatchFromJson(json);

@override@JsonKey() final  String signalKind;
@override final  String candidateId;
@override final  String candidateName;
 final  List<WardrobeDedupEvidence> _evidence;
@override@JsonKey() List<WardrobeDedupEvidence> get evidence {
  if (_evidence is EqualUnmodifiableListView) return _evidence;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_evidence);
}

@override@JsonKey() final  bool isDismissed;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? dismissedAt;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime detectedAt;

/// Create a copy of WardrobeDedupMatch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeDedupMatchCopyWith<_WardrobeDedupMatch> get copyWith => __$WardrobeDedupMatchCopyWithImpl<_WardrobeDedupMatch>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeDedupMatchToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeDedupMatch&&(identical(other.signalKind, signalKind) || other.signalKind == signalKind)&&(identical(other.candidateId, candidateId) || other.candidateId == candidateId)&&(identical(other.candidateName, candidateName) || other.candidateName == candidateName)&&const DeepCollectionEquality().equals(other.evidence, _evidence)&&(identical(other.isDismissed, isDismissed) || other.isDismissed == isDismissed)&&(identical(other.dismissedAt, dismissedAt) || other.dismissedAt == dismissedAt)&&(identical(other.detectedAt, detectedAt) || other.detectedAt == detectedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,signalKind,candidateId,candidateName,const DeepCollectionEquality().hash(_evidence),isDismissed,dismissedAt,detectedAt);
}

@override
String toString() {
    return 'WardrobeDedupMatch(signalKind: $signalKind, candidateId: $candidateId, candidateName: $candidateName, evidence: $evidence, isDismissed: $isDismissed, dismissedAt: $dismissedAt, detectedAt: $detectedAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeDedupMatchCopyWith<$Res> implements $WardrobeDedupMatchCopyWith<$Res> {
  factory _$WardrobeDedupMatchCopyWith(_WardrobeDedupMatch value, $Res Function(_WardrobeDedupMatch) _then) = __$WardrobeDedupMatchCopyWithImpl;
@override @useResult
$Res call({
 String signalKind, String candidateId, String candidateName, List<WardrobeDedupEvidence> evidence, bool isDismissed,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? dismissedAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime detectedAt
});




}
/// @nodoc
class __$WardrobeDedupMatchCopyWithImpl<$Res>
    implements _$WardrobeDedupMatchCopyWith<$Res> {
  __$WardrobeDedupMatchCopyWithImpl(this._self, this._then);

  final _WardrobeDedupMatch _self;
  final $Res Function(_WardrobeDedupMatch) _then;

/// Create a copy of WardrobeDedupMatch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? signalKind = null,Object? candidateId = null,Object? candidateName = null,Object? evidence = null,Object? isDismissed = null,Object? dismissedAt = freezed,Object? detectedAt = null,}) {
  return _then(_WardrobeDedupMatch(
signalKind: null == signalKind ? _self.signalKind : signalKind // ignore: cast_nullable_to_non_nullable
as String,candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as String,candidateName: null == candidateName ? _self.candidateName : candidateName // ignore: cast_nullable_to_non_nullable
as String,evidence: null == evidence ? _self._evidence : evidence // ignore: cast_nullable_to_non_nullable
as List<WardrobeDedupEvidence>,isDismissed: null == isDismissed ? _self.isDismissed : isDismissed // ignore: cast_nullable_to_non_nullable
as bool,dismissedAt: freezed == dismissedAt ? _self.dismissedAt : dismissedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,detectedAt: null == detectedAt ? _self.detectedAt : detectedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$WardrobeDedupDismissRequest {

 String get sourceItemId; String get candidateItemId; String get signalKind;
/// Create a copy of WardrobeDedupDismissRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeDedupDismissRequestCopyWith<WardrobeDedupDismissRequest> get copyWith => _$WardrobeDedupDismissRequestCopyWithImpl<WardrobeDedupDismissRequest>(this as WardrobeDedupDismissRequest, _$identity);

  /// Serializes this WardrobeDedupDismissRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeDedupDismissRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeDedupDismissRequest&&(identical(other.sourceItemId, _this.sourceItemId) || other.sourceItemId == _this.sourceItemId)&&(identical(other.candidateItemId, _this.candidateItemId) || other.candidateItemId == _this.candidateItemId)&&(identical(other.signalKind, _this.signalKind) || other.signalKind == _this.signalKind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeDedupDismissRequest;
  return Object.hash(runtimeType,_this.sourceItemId,_this.candidateItemId,_this.signalKind);
}

@override
String toString() {
  final _this = this as WardrobeDedupDismissRequest;
  return 'WardrobeDedupDismissRequest(sourceItemId: ${_this.sourceItemId}, candidateItemId: ${_this.candidateItemId}, signalKind: ${_this.signalKind})';
}


}

/// @nodoc
abstract mixin class $WardrobeDedupDismissRequestCopyWith<$Res>  {
  factory $WardrobeDedupDismissRequestCopyWith(WardrobeDedupDismissRequest value, $Res Function(WardrobeDedupDismissRequest) _then) = _$WardrobeDedupDismissRequestCopyWithImpl;
@useResult
$Res call({
 String sourceItemId, String candidateItemId, String signalKind
});




}
/// @nodoc
class _$WardrobeDedupDismissRequestCopyWithImpl<$Res>
    implements $WardrobeDedupDismissRequestCopyWith<$Res> {
  _$WardrobeDedupDismissRequestCopyWithImpl(this._self, this._then);

  final WardrobeDedupDismissRequest _self;
  final $Res Function(WardrobeDedupDismissRequest) _then;

/// Create a copy of WardrobeDedupDismissRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceItemId = null,Object? candidateItemId = null,Object? signalKind = null,}) {
  return _then(WardrobeDedupDismissRequest(
sourceItemId: null == sourceItemId ? _self.sourceItemId : sourceItemId // ignore: cast_nullable_to_non_nullable
as String,candidateItemId: null == candidateItemId ? _self.candidateItemId : candidateItemId // ignore: cast_nullable_to_non_nullable
as String,signalKind: null == signalKind ? _self.signalKind : signalKind // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeDedupDismissRequest].
extension WardrobeDedupDismissRequestPatterns on WardrobeDedupDismissRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeDedupDismissRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeDedupDismissRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeDedupDismissRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeDedupDismissRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeDedupDismissRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeDedupDismissRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sourceItemId,  String candidateItemId,  String signalKind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeDedupDismissRequest() when $default != null:
return $default(_that.sourceItemId,_that.candidateItemId,_that.signalKind);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sourceItemId,  String candidateItemId,  String signalKind)  $default,) {final _that = this;
switch (_that) {
case _WardrobeDedupDismissRequest():
return $default(_that.sourceItemId,_that.candidateItemId,_that.signalKind);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sourceItemId,  String candidateItemId,  String signalKind)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeDedupDismissRequest() when $default != null:
return $default(_that.sourceItemId,_that.candidateItemId,_that.signalKind);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeDedupDismissRequest implements WardrobeDedupDismissRequest {
  const _WardrobeDedupDismissRequest({required this.sourceItemId, required this.candidateItemId, this.signalKind = WardrobeDedupSignalKind.exact});
  factory _WardrobeDedupDismissRequest.fromJson(Map<String, dynamic> json) => _$WardrobeDedupDismissRequestFromJson(json);

@override final  String sourceItemId;
@override final  String candidateItemId;
@override@JsonKey() final  String signalKind;

/// Create a copy of WardrobeDedupDismissRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeDedupDismissRequestCopyWith<_WardrobeDedupDismissRequest> get copyWith => __$WardrobeDedupDismissRequestCopyWithImpl<_WardrobeDedupDismissRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeDedupDismissRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeDedupDismissRequest&&(identical(other.sourceItemId, sourceItemId) || other.sourceItemId == sourceItemId)&&(identical(other.candidateItemId, candidateItemId) || other.candidateItemId == candidateItemId)&&(identical(other.signalKind, signalKind) || other.signalKind == signalKind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sourceItemId,candidateItemId,signalKind);
}

@override
String toString() {
    return 'WardrobeDedupDismissRequest(sourceItemId: $sourceItemId, candidateItemId: $candidateItemId, signalKind: $signalKind)';
}


}

/// @nodoc
abstract mixin class _$WardrobeDedupDismissRequestCopyWith<$Res> implements $WardrobeDedupDismissRequestCopyWith<$Res> {
  factory _$WardrobeDedupDismissRequestCopyWith(_WardrobeDedupDismissRequest value, $Res Function(_WardrobeDedupDismissRequest) _then) = __$WardrobeDedupDismissRequestCopyWithImpl;
@override @useResult
$Res call({
 String sourceItemId, String candidateItemId, String signalKind
});




}
/// @nodoc
class __$WardrobeDedupDismissRequestCopyWithImpl<$Res>
    implements _$WardrobeDedupDismissRequestCopyWith<$Res> {
  __$WardrobeDedupDismissRequestCopyWithImpl(this._self, this._then);

  final _WardrobeDedupDismissRequest _self;
  final $Res Function(_WardrobeDedupDismissRequest) _then;

/// Create a copy of WardrobeDedupDismissRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceItemId = null,Object? candidateItemId = null,Object? signalKind = null,}) {
  return _then(_WardrobeDedupDismissRequest(
sourceItemId: null == sourceItemId ? _self.sourceItemId : sourceItemId // ignore: cast_nullable_to_non_nullable
as String,candidateItemId: null == candidateItemId ? _self.candidateItemId : candidateItemId // ignore: cast_nullable_to_non_nullable
as String,signalKind: null == signalKind ? _self.signalKind : signalKind // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeDedupFlagStatus {

 bool get enabled;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get lastMeasuredAt; double? get lastPrecision; double? get lastRecall; int? get lastCorpusSize; int? get lastThreshold; bool get qualifiesToEnable;
/// Create a copy of WardrobeDedupFlagStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeDedupFlagStatusCopyWith<WardrobeDedupFlagStatus> get copyWith => _$WardrobeDedupFlagStatusCopyWithImpl<WardrobeDedupFlagStatus>(this as WardrobeDedupFlagStatus, _$identity);

  /// Serializes this WardrobeDedupFlagStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeDedupFlagStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeDedupFlagStatus&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.lastMeasuredAt, _this.lastMeasuredAt) || other.lastMeasuredAt == _this.lastMeasuredAt)&&(identical(other.lastPrecision, _this.lastPrecision) || other.lastPrecision == _this.lastPrecision)&&(identical(other.lastRecall, _this.lastRecall) || other.lastRecall == _this.lastRecall)&&(identical(other.lastCorpusSize, _this.lastCorpusSize) || other.lastCorpusSize == _this.lastCorpusSize)&&(identical(other.lastThreshold, _this.lastThreshold) || other.lastThreshold == _this.lastThreshold)&&(identical(other.qualifiesToEnable, _this.qualifiesToEnable) || other.qualifiesToEnable == _this.qualifiesToEnable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeDedupFlagStatus;
  return Object.hash(runtimeType,_this.enabled,_this.lastMeasuredAt,_this.lastPrecision,_this.lastRecall,_this.lastCorpusSize,_this.lastThreshold,_this.qualifiesToEnable);
}

@override
String toString() {
  final _this = this as WardrobeDedupFlagStatus;
  return 'WardrobeDedupFlagStatus(enabled: ${_this.enabled}, lastMeasuredAt: ${_this.lastMeasuredAt}, lastPrecision: ${_this.lastPrecision}, lastRecall: ${_this.lastRecall}, lastCorpusSize: ${_this.lastCorpusSize}, lastThreshold: ${_this.lastThreshold}, qualifiesToEnable: ${_this.qualifiesToEnable})';
}


}

/// @nodoc
abstract mixin class $WardrobeDedupFlagStatusCopyWith<$Res>  {
  factory $WardrobeDedupFlagStatusCopyWith(WardrobeDedupFlagStatus value, $Res Function(WardrobeDedupFlagStatus) _then) = _$WardrobeDedupFlagStatusCopyWithImpl;
@useResult
$Res call({
 bool enabled,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? lastMeasuredAt, double? lastPrecision, double? lastRecall, int? lastCorpusSize, int? lastThreshold, bool qualifiesToEnable
});




}
/// @nodoc
class _$WardrobeDedupFlagStatusCopyWithImpl<$Res>
    implements $WardrobeDedupFlagStatusCopyWith<$Res> {
  _$WardrobeDedupFlagStatusCopyWithImpl(this._self, this._then);

  final WardrobeDedupFlagStatus _self;
  final $Res Function(WardrobeDedupFlagStatus) _then;

/// Create a copy of WardrobeDedupFlagStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? lastMeasuredAt = freezed,Object? lastPrecision = freezed,Object? lastRecall = freezed,Object? lastCorpusSize = freezed,Object? lastThreshold = freezed,Object? qualifiesToEnable = null,}) {
  return _then(WardrobeDedupFlagStatus(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,lastMeasuredAt: freezed == lastMeasuredAt ? _self.lastMeasuredAt : lastMeasuredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastPrecision: freezed == lastPrecision ? _self.lastPrecision : lastPrecision // ignore: cast_nullable_to_non_nullable
as double?,lastRecall: freezed == lastRecall ? _self.lastRecall : lastRecall // ignore: cast_nullable_to_non_nullable
as double?,lastCorpusSize: freezed == lastCorpusSize ? _self.lastCorpusSize : lastCorpusSize // ignore: cast_nullable_to_non_nullable
as int?,lastThreshold: freezed == lastThreshold ? _self.lastThreshold : lastThreshold // ignore: cast_nullable_to_non_nullable
as int?,qualifiesToEnable: null == qualifiesToEnable ? _self.qualifiesToEnable : qualifiesToEnable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeDedupFlagStatus].
extension WardrobeDedupFlagStatusPatterns on WardrobeDedupFlagStatus {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeDedupFlagStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeDedupFlagStatus() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeDedupFlagStatus value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeDedupFlagStatus():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeDedupFlagStatus value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeDedupFlagStatus() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastMeasuredAt,  double? lastPrecision,  double? lastRecall,  int? lastCorpusSize,  int? lastThreshold,  bool qualifiesToEnable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeDedupFlagStatus() when $default != null:
return $default(_that.enabled,_that.lastMeasuredAt,_that.lastPrecision,_that.lastRecall,_that.lastCorpusSize,_that.lastThreshold,_that.qualifiesToEnable);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastMeasuredAt,  double? lastPrecision,  double? lastRecall,  int? lastCorpusSize,  int? lastThreshold,  bool qualifiesToEnable)  $default,) {final _that = this;
switch (_that) {
case _WardrobeDedupFlagStatus():
return $default(_that.enabled,_that.lastMeasuredAt,_that.lastPrecision,_that.lastRecall,_that.lastCorpusSize,_that.lastThreshold,_that.qualifiesToEnable);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastMeasuredAt,  double? lastPrecision,  double? lastRecall,  int? lastCorpusSize,  int? lastThreshold,  bool qualifiesToEnable)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeDedupFlagStatus() when $default != null:
return $default(_that.enabled,_that.lastMeasuredAt,_that.lastPrecision,_that.lastRecall,_that.lastCorpusSize,_that.lastThreshold,_that.qualifiesToEnable);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeDedupFlagStatus implements WardrobeDedupFlagStatus {
  const _WardrobeDedupFlagStatus({this.enabled = false, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.lastMeasuredAt, this.lastPrecision, this.lastRecall, this.lastCorpusSize, this.lastThreshold, this.qualifiesToEnable = false});
  factory _WardrobeDedupFlagStatus.fromJson(Map<String, dynamic> json) => _$WardrobeDedupFlagStatusFromJson(json);

@override@JsonKey() final  bool enabled;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? lastMeasuredAt;
@override final  double? lastPrecision;
@override final  double? lastRecall;
@override final  int? lastCorpusSize;
@override final  int? lastThreshold;
@override@JsonKey() final  bool qualifiesToEnable;

/// Create a copy of WardrobeDedupFlagStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeDedupFlagStatusCopyWith<_WardrobeDedupFlagStatus> get copyWith => __$WardrobeDedupFlagStatusCopyWithImpl<_WardrobeDedupFlagStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeDedupFlagStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeDedupFlagStatus&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.lastMeasuredAt, lastMeasuredAt) || other.lastMeasuredAt == lastMeasuredAt)&&(identical(other.lastPrecision, lastPrecision) || other.lastPrecision == lastPrecision)&&(identical(other.lastRecall, lastRecall) || other.lastRecall == lastRecall)&&(identical(other.lastCorpusSize, lastCorpusSize) || other.lastCorpusSize == lastCorpusSize)&&(identical(other.lastThreshold, lastThreshold) || other.lastThreshold == lastThreshold)&&(identical(other.qualifiesToEnable, qualifiesToEnable) || other.qualifiesToEnable == qualifiesToEnable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled,lastMeasuredAt,lastPrecision,lastRecall,lastCorpusSize,lastThreshold,qualifiesToEnable);
}

@override
String toString() {
    return 'WardrobeDedupFlagStatus(enabled: $enabled, lastMeasuredAt: $lastMeasuredAt, lastPrecision: $lastPrecision, lastRecall: $lastRecall, lastCorpusSize: $lastCorpusSize, lastThreshold: $lastThreshold, qualifiesToEnable: $qualifiesToEnable)';
}


}

/// @nodoc
abstract mixin class _$WardrobeDedupFlagStatusCopyWith<$Res> implements $WardrobeDedupFlagStatusCopyWith<$Res> {
  factory _$WardrobeDedupFlagStatusCopyWith(_WardrobeDedupFlagStatus value, $Res Function(_WardrobeDedupFlagStatus) _then) = __$WardrobeDedupFlagStatusCopyWithImpl;
@override @useResult
$Res call({
 bool enabled,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? lastMeasuredAt, double? lastPrecision, double? lastRecall, int? lastCorpusSize, int? lastThreshold, bool qualifiesToEnable
});




}
/// @nodoc
class __$WardrobeDedupFlagStatusCopyWithImpl<$Res>
    implements _$WardrobeDedupFlagStatusCopyWith<$Res> {
  __$WardrobeDedupFlagStatusCopyWithImpl(this._self, this._then);

  final _WardrobeDedupFlagStatus _self;
  final $Res Function(_WardrobeDedupFlagStatus) _then;

/// Create a copy of WardrobeDedupFlagStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? lastMeasuredAt = freezed,Object? lastPrecision = freezed,Object? lastRecall = freezed,Object? lastCorpusSize = freezed,Object? lastThreshold = freezed,Object? qualifiesToEnable = null,}) {
  return _then(_WardrobeDedupFlagStatus(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,lastMeasuredAt: freezed == lastMeasuredAt ? _self.lastMeasuredAt : lastMeasuredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastPrecision: freezed == lastPrecision ? _self.lastPrecision : lastPrecision // ignore: cast_nullable_to_non_nullable
as double?,lastRecall: freezed == lastRecall ? _self.lastRecall : lastRecall // ignore: cast_nullable_to_non_nullable
as double?,lastCorpusSize: freezed == lastCorpusSize ? _self.lastCorpusSize : lastCorpusSize // ignore: cast_nullable_to_non_nullable
as int?,lastThreshold: freezed == lastThreshold ? _self.lastThreshold : lastThreshold // ignore: cast_nullable_to_non_nullable
as int?,qualifiesToEnable: null == qualifiesToEnable ? _self.qualifiesToEnable : qualifiesToEnable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobeDedupFlagRequest {

 bool get enabled;
/// Create a copy of WardrobeDedupFlagRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeDedupFlagRequestCopyWith<WardrobeDedupFlagRequest> get copyWith => _$WardrobeDedupFlagRequestCopyWithImpl<WardrobeDedupFlagRequest>(this as WardrobeDedupFlagRequest, _$identity);

  /// Serializes this WardrobeDedupFlagRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeDedupFlagRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeDedupFlagRequest&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeDedupFlagRequest;
  return Object.hash(runtimeType,_this.enabled);
}

@override
String toString() {
  final _this = this as WardrobeDedupFlagRequest;
  return 'WardrobeDedupFlagRequest(enabled: ${_this.enabled})';
}


}

/// @nodoc
abstract mixin class $WardrobeDedupFlagRequestCopyWith<$Res>  {
  factory $WardrobeDedupFlagRequestCopyWith(WardrobeDedupFlagRequest value, $Res Function(WardrobeDedupFlagRequest) _then) = _$WardrobeDedupFlagRequestCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$WardrobeDedupFlagRequestCopyWithImpl<$Res>
    implements $WardrobeDedupFlagRequestCopyWith<$Res> {
  _$WardrobeDedupFlagRequestCopyWithImpl(this._self, this._then);

  final WardrobeDedupFlagRequest _self;
  final $Res Function(WardrobeDedupFlagRequest) _then;

/// Create a copy of WardrobeDedupFlagRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,}) {
  return _then(WardrobeDedupFlagRequest(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeDedupFlagRequest].
extension WardrobeDedupFlagRequestPatterns on WardrobeDedupFlagRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeDedupFlagRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeDedupFlagRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeDedupFlagRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeDedupFlagRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeDedupFlagRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeDedupFlagRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeDedupFlagRequest() when $default != null:
return $default(_that.enabled);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled)  $default,) {final _that = this;
switch (_that) {
case _WardrobeDedupFlagRequest():
return $default(_that.enabled);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeDedupFlagRequest() when $default != null:
return $default(_that.enabled);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeDedupFlagRequest implements WardrobeDedupFlagRequest {
  const _WardrobeDedupFlagRequest({required this.enabled});
  factory _WardrobeDedupFlagRequest.fromJson(Map<String, dynamic> json) => _$WardrobeDedupFlagRequestFromJson(json);

@override final  bool enabled;

/// Create a copy of WardrobeDedupFlagRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeDedupFlagRequestCopyWith<_WardrobeDedupFlagRequest> get copyWith => __$WardrobeDedupFlagRequestCopyWithImpl<_WardrobeDedupFlagRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeDedupFlagRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeDedupFlagRequest&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled);
}

@override
String toString() {
    return 'WardrobeDedupFlagRequest(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$WardrobeDedupFlagRequestCopyWith<$Res> implements $WardrobeDedupFlagRequestCopyWith<$Res> {
  factory _$WardrobeDedupFlagRequestCopyWith(_WardrobeDedupFlagRequest value, $Res Function(_WardrobeDedupFlagRequest) _then) = __$WardrobeDedupFlagRequestCopyWithImpl;
@override @useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class __$WardrobeDedupFlagRequestCopyWithImpl<$Res>
    implements _$WardrobeDedupFlagRequestCopyWith<$Res> {
  __$WardrobeDedupFlagRequestCopyWithImpl(this._self, this._then);

  final _WardrobeDedupFlagRequest _self;
  final $Res Function(_WardrobeDedupFlagRequest) _then;

/// Create a copy of WardrobeDedupFlagRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(_WardrobeDedupFlagRequest(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobeDedupLogPrecisionRequest {

 int get corpusSize; int get thresholdDhash; double get precision; double get recall; int get truePositive; int get falsePositive; int get trueNegative; int get falseNegative; String get corpusSource;
/// Create a copy of WardrobeDedupLogPrecisionRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeDedupLogPrecisionRequestCopyWith<WardrobeDedupLogPrecisionRequest> get copyWith => _$WardrobeDedupLogPrecisionRequestCopyWithImpl<WardrobeDedupLogPrecisionRequest>(this as WardrobeDedupLogPrecisionRequest, _$identity);

  /// Serializes this WardrobeDedupLogPrecisionRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeDedupLogPrecisionRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeDedupLogPrecisionRequest&&(identical(other.corpusSize, _this.corpusSize) || other.corpusSize == _this.corpusSize)&&(identical(other.thresholdDhash, _this.thresholdDhash) || other.thresholdDhash == _this.thresholdDhash)&&(identical(other.precision, _this.precision) || other.precision == _this.precision)&&(identical(other.recall, _this.recall) || other.recall == _this.recall)&&(identical(other.truePositive, _this.truePositive) || other.truePositive == _this.truePositive)&&(identical(other.falsePositive, _this.falsePositive) || other.falsePositive == _this.falsePositive)&&(identical(other.trueNegative, _this.trueNegative) || other.trueNegative == _this.trueNegative)&&(identical(other.falseNegative, _this.falseNegative) || other.falseNegative == _this.falseNegative)&&(identical(other.corpusSource, _this.corpusSource) || other.corpusSource == _this.corpusSource));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeDedupLogPrecisionRequest;
  return Object.hash(runtimeType,_this.corpusSize,_this.thresholdDhash,_this.precision,_this.recall,_this.truePositive,_this.falsePositive,_this.trueNegative,_this.falseNegative,_this.corpusSource);
}

@override
String toString() {
  final _this = this as WardrobeDedupLogPrecisionRequest;
  return 'WardrobeDedupLogPrecisionRequest(corpusSize: ${_this.corpusSize}, thresholdDhash: ${_this.thresholdDhash}, precision: ${_this.precision}, recall: ${_this.recall}, truePositive: ${_this.truePositive}, falsePositive: ${_this.falsePositive}, trueNegative: ${_this.trueNegative}, falseNegative: ${_this.falseNegative}, corpusSource: ${_this.corpusSource})';
}


}

/// @nodoc
abstract mixin class $WardrobeDedupLogPrecisionRequestCopyWith<$Res>  {
  factory $WardrobeDedupLogPrecisionRequestCopyWith(WardrobeDedupLogPrecisionRequest value, $Res Function(WardrobeDedupLogPrecisionRequest) _then) = _$WardrobeDedupLogPrecisionRequestCopyWithImpl;
@useResult
$Res call({
 int corpusSize, int thresholdDhash, double precision, double recall, int truePositive, int falsePositive, int trueNegative, int falseNegative, String corpusSource
});




}
/// @nodoc
class _$WardrobeDedupLogPrecisionRequestCopyWithImpl<$Res>
    implements $WardrobeDedupLogPrecisionRequestCopyWith<$Res> {
  _$WardrobeDedupLogPrecisionRequestCopyWithImpl(this._self, this._then);

  final WardrobeDedupLogPrecisionRequest _self;
  final $Res Function(WardrobeDedupLogPrecisionRequest) _then;

/// Create a copy of WardrobeDedupLogPrecisionRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? corpusSize = null,Object? thresholdDhash = null,Object? precision = null,Object? recall = null,Object? truePositive = null,Object? falsePositive = null,Object? trueNegative = null,Object? falseNegative = null,Object? corpusSource = null,}) {
  return _then(WardrobeDedupLogPrecisionRequest(
corpusSize: null == corpusSize ? _self.corpusSize : corpusSize // ignore: cast_nullable_to_non_nullable
as int,thresholdDhash: null == thresholdDhash ? _self.thresholdDhash : thresholdDhash // ignore: cast_nullable_to_non_nullable
as int,precision: null == precision ? _self.precision : precision // ignore: cast_nullable_to_non_nullable
as double,recall: null == recall ? _self.recall : recall // ignore: cast_nullable_to_non_nullable
as double,truePositive: null == truePositive ? _self.truePositive : truePositive // ignore: cast_nullable_to_non_nullable
as int,falsePositive: null == falsePositive ? _self.falsePositive : falsePositive // ignore: cast_nullable_to_non_nullable
as int,trueNegative: null == trueNegative ? _self.trueNegative : trueNegative // ignore: cast_nullable_to_non_nullable
as int,falseNegative: null == falseNegative ? _self.falseNegative : falseNegative // ignore: cast_nullable_to_non_nullable
as int,corpusSource: null == corpusSource ? _self.corpusSource : corpusSource // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeDedupLogPrecisionRequest].
extension WardrobeDedupLogPrecisionRequestPatterns on WardrobeDedupLogPrecisionRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeDedupLogPrecisionRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeDedupLogPrecisionRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeDedupLogPrecisionRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeDedupLogPrecisionRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeDedupLogPrecisionRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeDedupLogPrecisionRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int corpusSize,  int thresholdDhash,  double precision,  double recall,  int truePositive,  int falsePositive,  int trueNegative,  int falseNegative,  String corpusSource)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeDedupLogPrecisionRequest() when $default != null:
return $default(_that.corpusSize,_that.thresholdDhash,_that.precision,_that.recall,_that.truePositive,_that.falsePositive,_that.trueNegative,_that.falseNegative,_that.corpusSource);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int corpusSize,  int thresholdDhash,  double precision,  double recall,  int truePositive,  int falsePositive,  int trueNegative,  int falseNegative,  String corpusSource)  $default,) {final _that = this;
switch (_that) {
case _WardrobeDedupLogPrecisionRequest():
return $default(_that.corpusSize,_that.thresholdDhash,_that.precision,_that.recall,_that.truePositive,_that.falsePositive,_that.trueNegative,_that.falseNegative,_that.corpusSource);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int corpusSize,  int thresholdDhash,  double precision,  double recall,  int truePositive,  int falsePositive,  int trueNegative,  int falseNegative,  String corpusSource)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeDedupLogPrecisionRequest() when $default != null:
return $default(_that.corpusSize,_that.thresholdDhash,_that.precision,_that.recall,_that.truePositive,_that.falsePositive,_that.trueNegative,_that.falseNegative,_that.corpusSource);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeDedupLogPrecisionRequest implements WardrobeDedupLogPrecisionRequest {
  const _WardrobeDedupLogPrecisionRequest({required this.corpusSize, required this.thresholdDhash, required this.precision, required this.recall, required this.truePositive, required this.falsePositive, required this.trueNegative, required this.falseNegative, required this.corpusSource});
  factory _WardrobeDedupLogPrecisionRequest.fromJson(Map<String, dynamic> json) => _$WardrobeDedupLogPrecisionRequestFromJson(json);

@override final  int corpusSize;
@override final  int thresholdDhash;
@override final  double precision;
@override final  double recall;
@override final  int truePositive;
@override final  int falsePositive;
@override final  int trueNegative;
@override final  int falseNegative;
@override final  String corpusSource;

/// Create a copy of WardrobeDedupLogPrecisionRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeDedupLogPrecisionRequestCopyWith<_WardrobeDedupLogPrecisionRequest> get copyWith => __$WardrobeDedupLogPrecisionRequestCopyWithImpl<_WardrobeDedupLogPrecisionRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeDedupLogPrecisionRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeDedupLogPrecisionRequest&&(identical(other.corpusSize, corpusSize) || other.corpusSize == corpusSize)&&(identical(other.thresholdDhash, thresholdDhash) || other.thresholdDhash == thresholdDhash)&&(identical(other.precision, precision) || other.precision == precision)&&(identical(other.recall, recall) || other.recall == recall)&&(identical(other.truePositive, truePositive) || other.truePositive == truePositive)&&(identical(other.falsePositive, falsePositive) || other.falsePositive == falsePositive)&&(identical(other.trueNegative, trueNegative) || other.trueNegative == trueNegative)&&(identical(other.falseNegative, falseNegative) || other.falseNegative == falseNegative)&&(identical(other.corpusSource, corpusSource) || other.corpusSource == corpusSource));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,corpusSize,thresholdDhash,precision,recall,truePositive,falsePositive,trueNegative,falseNegative,corpusSource);
}

@override
String toString() {
    return 'WardrobeDedupLogPrecisionRequest(corpusSize: $corpusSize, thresholdDhash: $thresholdDhash, precision: $precision, recall: $recall, truePositive: $truePositive, falsePositive: $falsePositive, trueNegative: $trueNegative, falseNegative: $falseNegative, corpusSource: $corpusSource)';
}


}

/// @nodoc
abstract mixin class _$WardrobeDedupLogPrecisionRequestCopyWith<$Res> implements $WardrobeDedupLogPrecisionRequestCopyWith<$Res> {
  factory _$WardrobeDedupLogPrecisionRequestCopyWith(_WardrobeDedupLogPrecisionRequest value, $Res Function(_WardrobeDedupLogPrecisionRequest) _then) = __$WardrobeDedupLogPrecisionRequestCopyWithImpl;
@override @useResult
$Res call({
 int corpusSize, int thresholdDhash, double precision, double recall, int truePositive, int falsePositive, int trueNegative, int falseNegative, String corpusSource
});




}
/// @nodoc
class __$WardrobeDedupLogPrecisionRequestCopyWithImpl<$Res>
    implements _$WardrobeDedupLogPrecisionRequestCopyWith<$Res> {
  __$WardrobeDedupLogPrecisionRequestCopyWithImpl(this._self, this._then);

  final _WardrobeDedupLogPrecisionRequest _self;
  final $Res Function(_WardrobeDedupLogPrecisionRequest) _then;

/// Create a copy of WardrobeDedupLogPrecisionRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? corpusSize = null,Object? thresholdDhash = null,Object? precision = null,Object? recall = null,Object? truePositive = null,Object? falsePositive = null,Object? trueNegative = null,Object? falseNegative = null,Object? corpusSource = null,}) {
  return _then(_WardrobeDedupLogPrecisionRequest(
corpusSize: null == corpusSize ? _self.corpusSize : corpusSize // ignore: cast_nullable_to_non_nullable
as int,thresholdDhash: null == thresholdDhash ? _self.thresholdDhash : thresholdDhash // ignore: cast_nullable_to_non_nullable
as int,precision: null == precision ? _self.precision : precision // ignore: cast_nullable_to_non_nullable
as double,recall: null == recall ? _self.recall : recall // ignore: cast_nullable_to_non_nullable
as double,truePositive: null == truePositive ? _self.truePositive : truePositive // ignore: cast_nullable_to_non_nullable
as int,falsePositive: null == falsePositive ? _self.falsePositive : falsePositive // ignore: cast_nullable_to_non_nullable
as int,trueNegative: null == trueNegative ? _self.trueNegative : trueNegative // ignore: cast_nullable_to_non_nullable
as int,falseNegative: null == falseNegative ? _self.falseNegative : falseNegative // ignore: cast_nullable_to_non_nullable
as int,corpusSource: null == corpusSource ? _self.corpusSource : corpusSource // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
