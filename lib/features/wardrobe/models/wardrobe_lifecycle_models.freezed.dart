// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wardrobe_lifecycle_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WardrobeCare {

 String get id;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get createdAt;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get updatedAt; String get groupId; String get itemId; String? get washTemp; String? get washProcess; String? get bleach; String? get dry; String? get iron; String? get professionalCare; String? get symbolStandard; int? get intervalDays;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get lastWashedAt; int get timesWashed;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get nextReminderAt;
/// Create a copy of WardrobeCare
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeCareCopyWith<WardrobeCare> get copyWith => _$WardrobeCareCopyWithImpl<WardrobeCare>(this as WardrobeCare, _$identity);

  /// Serializes this WardrobeCare to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeCare;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeCare&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.washTemp, _this.washTemp) || other.washTemp == _this.washTemp)&&(identical(other.washProcess, _this.washProcess) || other.washProcess == _this.washProcess)&&(identical(other.bleach, _this.bleach) || other.bleach == _this.bleach)&&(identical(other.dry, _this.dry) || other.dry == _this.dry)&&(identical(other.iron, _this.iron) || other.iron == _this.iron)&&(identical(other.professionalCare, _this.professionalCare) || other.professionalCare == _this.professionalCare)&&(identical(other.symbolStandard, _this.symbolStandard) || other.symbolStandard == _this.symbolStandard)&&(identical(other.intervalDays, _this.intervalDays) || other.intervalDays == _this.intervalDays)&&(identical(other.lastWashedAt, _this.lastWashedAt) || other.lastWashedAt == _this.lastWashedAt)&&(identical(other.timesWashed, _this.timesWashed) || other.timesWashed == _this.timesWashed)&&(identical(other.nextReminderAt, _this.nextReminderAt) || other.nextReminderAt == _this.nextReminderAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeCare;
  return Object.hash(runtimeType,_this.id,_this.createdAt,_this.updatedAt,_this.groupId,_this.itemId,_this.washTemp,_this.washProcess,_this.bleach,_this.dry,_this.iron,_this.professionalCare,_this.symbolStandard,_this.intervalDays,_this.lastWashedAt,_this.timesWashed,_this.nextReminderAt);
}

@override
String toString() {
  final _this = this as WardrobeCare;
  return 'WardrobeCare(id: ${_this.id}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, groupId: ${_this.groupId}, itemId: ${_this.itemId}, washTemp: ${_this.washTemp}, washProcess: ${_this.washProcess}, bleach: ${_this.bleach}, dry: ${_this.dry}, iron: ${_this.iron}, professionalCare: ${_this.professionalCare}, symbolStandard: ${_this.symbolStandard}, intervalDays: ${_this.intervalDays}, lastWashedAt: ${_this.lastWashedAt}, timesWashed: ${_this.timesWashed}, nextReminderAt: ${_this.nextReminderAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeCareCopyWith<$Res>  {
  factory $WardrobeCareCopyWith(WardrobeCare value, $Res Function(WardrobeCare) _then) = _$WardrobeCareCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt, String groupId, String itemId, String? washTemp, String? washProcess, String? bleach, String? dry, String? iron, String? professionalCare, String? symbolStandard, int? intervalDays,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? lastWashedAt, int timesWashed,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? nextReminderAt
});




}
/// @nodoc
class _$WardrobeCareCopyWithImpl<$Res>
    implements $WardrobeCareCopyWith<$Res> {
  _$WardrobeCareCopyWithImpl(this._self, this._then);

  final WardrobeCare _self;
  final $Res Function(WardrobeCare) _then;

/// Create a copy of WardrobeCare
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? groupId = null,Object? itemId = null,Object? washTemp = freezed,Object? washProcess = freezed,Object? bleach = freezed,Object? dry = freezed,Object? iron = freezed,Object? professionalCare = freezed,Object? symbolStandard = freezed,Object? intervalDays = freezed,Object? lastWashedAt = freezed,Object? timesWashed = null,Object? nextReminderAt = freezed,}) {
  return _then(WardrobeCare(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,washTemp: freezed == washTemp ? _self.washTemp : washTemp // ignore: cast_nullable_to_non_nullable
as String?,washProcess: freezed == washProcess ? _self.washProcess : washProcess // ignore: cast_nullable_to_non_nullable
as String?,bleach: freezed == bleach ? _self.bleach : bleach // ignore: cast_nullable_to_non_nullable
as String?,dry: freezed == dry ? _self.dry : dry // ignore: cast_nullable_to_non_nullable
as String?,iron: freezed == iron ? _self.iron : iron // ignore: cast_nullable_to_non_nullable
as String?,professionalCare: freezed == professionalCare ? _self.professionalCare : professionalCare // ignore: cast_nullable_to_non_nullable
as String?,symbolStandard: freezed == symbolStandard ? _self.symbolStandard : symbolStandard // ignore: cast_nullable_to_non_nullable
as String?,intervalDays: freezed == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int?,lastWashedAt: freezed == lastWashedAt ? _self.lastWashedAt : lastWashedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,timesWashed: null == timesWashed ? _self.timesWashed : timesWashed // ignore: cast_nullable_to_non_nullable
as int,nextReminderAt: freezed == nextReminderAt ? _self.nextReminderAt : nextReminderAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeCare].
extension WardrobeCarePatterns on WardrobeCare {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeCare value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeCare() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeCare value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeCare():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeCare value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeCare() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt,  String groupId,  String itemId,  String? washTemp,  String? washProcess,  String? bleach,  String? dry,  String? iron,  String? professionalCare,  String? symbolStandard,  int? intervalDays, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastWashedAt,  int timesWashed, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? nextReminderAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeCare() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.groupId,_that.itemId,_that.washTemp,_that.washProcess,_that.bleach,_that.dry,_that.iron,_that.professionalCare,_that.symbolStandard,_that.intervalDays,_that.lastWashedAt,_that.timesWashed,_that.nextReminderAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt,  String groupId,  String itemId,  String? washTemp,  String? washProcess,  String? bleach,  String? dry,  String? iron,  String? professionalCare,  String? symbolStandard,  int? intervalDays, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastWashedAt,  int timesWashed, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? nextReminderAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeCare():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.groupId,_that.itemId,_that.washTemp,_that.washProcess,_that.bleach,_that.dry,_that.iron,_that.professionalCare,_that.symbolStandard,_that.intervalDays,_that.lastWashedAt,_that.timesWashed,_that.nextReminderAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt,  String groupId,  String itemId,  String? washTemp,  String? washProcess,  String? bleach,  String? dry,  String? iron,  String? professionalCare,  String? symbolStandard,  int? intervalDays, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastWashedAt,  int timesWashed, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? nextReminderAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeCare() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.groupId,_that.itemId,_that.washTemp,_that.washProcess,_that.bleach,_that.dry,_that.iron,_that.professionalCare,_that.symbolStandard,_that.intervalDays,_that.lastWashedAt,_that.timesWashed,_that.nextReminderAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeCare implements WardrobeCare {
  const _WardrobeCare({required this.id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.updatedAt, required this.groupId, required this.itemId, this.washTemp, this.washProcess, this.bleach, this.dry, this.iron, this.professionalCare, this.symbolStandard, this.intervalDays, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.lastWashedAt, this.timesWashed = 0, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.nextReminderAt});
  factory _WardrobeCare.fromJson(Map<String, dynamic> json) => _$WardrobeCareFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime createdAt;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime updatedAt;
@override final  String groupId;
@override final  String itemId;
@override final  String? washTemp;
@override final  String? washProcess;
@override final  String? bleach;
@override final  String? dry;
@override final  String? iron;
@override final  String? professionalCare;
@override final  String? symbolStandard;
@override final  int? intervalDays;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? lastWashedAt;
@override@JsonKey() final  int timesWashed;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? nextReminderAt;

/// Create a copy of WardrobeCare
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeCareCopyWith<_WardrobeCare> get copyWith => __$WardrobeCareCopyWithImpl<_WardrobeCare>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeCareToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeCare&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.washTemp, washTemp) || other.washTemp == washTemp)&&(identical(other.washProcess, washProcess) || other.washProcess == washProcess)&&(identical(other.bleach, bleach) || other.bleach == bleach)&&(identical(other.dry, dry) || other.dry == dry)&&(identical(other.iron, iron) || other.iron == iron)&&(identical(other.professionalCare, professionalCare) || other.professionalCare == professionalCare)&&(identical(other.symbolStandard, symbolStandard) || other.symbolStandard == symbolStandard)&&(identical(other.intervalDays, intervalDays) || other.intervalDays == intervalDays)&&(identical(other.lastWashedAt, lastWashedAt) || other.lastWashedAt == lastWashedAt)&&(identical(other.timesWashed, timesWashed) || other.timesWashed == timesWashed)&&(identical(other.nextReminderAt, nextReminderAt) || other.nextReminderAt == nextReminderAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,createdAt,updatedAt,groupId,itemId,washTemp,washProcess,bleach,dry,iron,professionalCare,symbolStandard,intervalDays,lastWashedAt,timesWashed,nextReminderAt);
}

@override
String toString() {
    return 'WardrobeCare(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, groupId: $groupId, itemId: $itemId, washTemp: $washTemp, washProcess: $washProcess, bleach: $bleach, dry: $dry, iron: $iron, professionalCare: $professionalCare, symbolStandard: $symbolStandard, intervalDays: $intervalDays, lastWashedAt: $lastWashedAt, timesWashed: $timesWashed, nextReminderAt: $nextReminderAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeCareCopyWith<$Res> implements $WardrobeCareCopyWith<$Res> {
  factory _$WardrobeCareCopyWith(_WardrobeCare value, $Res Function(_WardrobeCare) _then) = __$WardrobeCareCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt, String groupId, String itemId, String? washTemp, String? washProcess, String? bleach, String? dry, String? iron, String? professionalCare, String? symbolStandard, int? intervalDays,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? lastWashedAt, int timesWashed,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? nextReminderAt
});




}
/// @nodoc
class __$WardrobeCareCopyWithImpl<$Res>
    implements _$WardrobeCareCopyWith<$Res> {
  __$WardrobeCareCopyWithImpl(this._self, this._then);

  final _WardrobeCare _self;
  final $Res Function(_WardrobeCare) _then;

/// Create a copy of WardrobeCare
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? groupId = null,Object? itemId = null,Object? washTemp = freezed,Object? washProcess = freezed,Object? bleach = freezed,Object? dry = freezed,Object? iron = freezed,Object? professionalCare = freezed,Object? symbolStandard = freezed,Object? intervalDays = freezed,Object? lastWashedAt = freezed,Object? timesWashed = null,Object? nextReminderAt = freezed,}) {
  return _then(_WardrobeCare(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,washTemp: freezed == washTemp ? _self.washTemp : washTemp // ignore: cast_nullable_to_non_nullable
as String?,washProcess: freezed == washProcess ? _self.washProcess : washProcess // ignore: cast_nullable_to_non_nullable
as String?,bleach: freezed == bleach ? _self.bleach : bleach // ignore: cast_nullable_to_non_nullable
as String?,dry: freezed == dry ? _self.dry : dry // ignore: cast_nullable_to_non_nullable
as String?,iron: freezed == iron ? _self.iron : iron // ignore: cast_nullable_to_non_nullable
as String?,professionalCare: freezed == professionalCare ? _self.professionalCare : professionalCare // ignore: cast_nullable_to_non_nullable
as String?,symbolStandard: freezed == symbolStandard ? _self.symbolStandard : symbolStandard // ignore: cast_nullable_to_non_nullable
as String?,intervalDays: freezed == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int?,lastWashedAt: freezed == lastWashedAt ? _self.lastWashedAt : lastWashedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,timesWashed: null == timesWashed ? _self.timesWashed : timesWashed // ignore: cast_nullable_to_non_nullable
as int,nextReminderAt: freezed == nextReminderAt ? _self.nextReminderAt : nextReminderAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$WardrobeCareUpdateRequest {

 String? get washTemp; String? get washProcess; String? get bleach; String? get dry; String? get iron; String? get professionalCare; String? get symbolStandard; int? get intervalDays;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get nextReminderAt;
/// Create a copy of WardrobeCareUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeCareUpdateRequestCopyWith<WardrobeCareUpdateRequest> get copyWith => _$WardrobeCareUpdateRequestCopyWithImpl<WardrobeCareUpdateRequest>(this as WardrobeCareUpdateRequest, _$identity);

  /// Serializes this WardrobeCareUpdateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeCareUpdateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeCareUpdateRequest&&(identical(other.washTemp, _this.washTemp) || other.washTemp == _this.washTemp)&&(identical(other.washProcess, _this.washProcess) || other.washProcess == _this.washProcess)&&(identical(other.bleach, _this.bleach) || other.bleach == _this.bleach)&&(identical(other.dry, _this.dry) || other.dry == _this.dry)&&(identical(other.iron, _this.iron) || other.iron == _this.iron)&&(identical(other.professionalCare, _this.professionalCare) || other.professionalCare == _this.professionalCare)&&(identical(other.symbolStandard, _this.symbolStandard) || other.symbolStandard == _this.symbolStandard)&&(identical(other.intervalDays, _this.intervalDays) || other.intervalDays == _this.intervalDays)&&(identical(other.nextReminderAt, _this.nextReminderAt) || other.nextReminderAt == _this.nextReminderAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeCareUpdateRequest;
  return Object.hash(runtimeType,_this.washTemp,_this.washProcess,_this.bleach,_this.dry,_this.iron,_this.professionalCare,_this.symbolStandard,_this.intervalDays,_this.nextReminderAt);
}

@override
String toString() {
  final _this = this as WardrobeCareUpdateRequest;
  return 'WardrobeCareUpdateRequest(washTemp: ${_this.washTemp}, washProcess: ${_this.washProcess}, bleach: ${_this.bleach}, dry: ${_this.dry}, iron: ${_this.iron}, professionalCare: ${_this.professionalCare}, symbolStandard: ${_this.symbolStandard}, intervalDays: ${_this.intervalDays}, nextReminderAt: ${_this.nextReminderAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeCareUpdateRequestCopyWith<$Res>  {
  factory $WardrobeCareUpdateRequestCopyWith(WardrobeCareUpdateRequest value, $Res Function(WardrobeCareUpdateRequest) _then) = _$WardrobeCareUpdateRequestCopyWithImpl;
@useResult
$Res call({
 String? washTemp, String? washProcess, String? bleach, String? dry, String? iron, String? professionalCare, String? symbolStandard, int? intervalDays,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? nextReminderAt
});




}
/// @nodoc
class _$WardrobeCareUpdateRequestCopyWithImpl<$Res>
    implements $WardrobeCareUpdateRequestCopyWith<$Res> {
  _$WardrobeCareUpdateRequestCopyWithImpl(this._self, this._then);

  final WardrobeCareUpdateRequest _self;
  final $Res Function(WardrobeCareUpdateRequest) _then;

/// Create a copy of WardrobeCareUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? washTemp = freezed,Object? washProcess = freezed,Object? bleach = freezed,Object? dry = freezed,Object? iron = freezed,Object? professionalCare = freezed,Object? symbolStandard = freezed,Object? intervalDays = freezed,Object? nextReminderAt = freezed,}) {
  return _then(WardrobeCareUpdateRequest(
washTemp: freezed == washTemp ? _self.washTemp : washTemp // ignore: cast_nullable_to_non_nullable
as String?,washProcess: freezed == washProcess ? _self.washProcess : washProcess // ignore: cast_nullable_to_non_nullable
as String?,bleach: freezed == bleach ? _self.bleach : bleach // ignore: cast_nullable_to_non_nullable
as String?,dry: freezed == dry ? _self.dry : dry // ignore: cast_nullable_to_non_nullable
as String?,iron: freezed == iron ? _self.iron : iron // ignore: cast_nullable_to_non_nullable
as String?,professionalCare: freezed == professionalCare ? _self.professionalCare : professionalCare // ignore: cast_nullable_to_non_nullable
as String?,symbolStandard: freezed == symbolStandard ? _self.symbolStandard : symbolStandard // ignore: cast_nullable_to_non_nullable
as String?,intervalDays: freezed == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int?,nextReminderAt: freezed == nextReminderAt ? _self.nextReminderAt : nextReminderAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeCareUpdateRequest].
extension WardrobeCareUpdateRequestPatterns on WardrobeCareUpdateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeCareUpdateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeCareUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeCareUpdateRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeCareUpdateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeCareUpdateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeCareUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? washTemp,  String? washProcess,  String? bleach,  String? dry,  String? iron,  String? professionalCare,  String? symbolStandard,  int? intervalDays, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? nextReminderAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeCareUpdateRequest() when $default != null:
return $default(_that.washTemp,_that.washProcess,_that.bleach,_that.dry,_that.iron,_that.professionalCare,_that.symbolStandard,_that.intervalDays,_that.nextReminderAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? washTemp,  String? washProcess,  String? bleach,  String? dry,  String? iron,  String? professionalCare,  String? symbolStandard,  int? intervalDays, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? nextReminderAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeCareUpdateRequest():
return $default(_that.washTemp,_that.washProcess,_that.bleach,_that.dry,_that.iron,_that.professionalCare,_that.symbolStandard,_that.intervalDays,_that.nextReminderAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? washTemp,  String? washProcess,  String? bleach,  String? dry,  String? iron,  String? professionalCare,  String? symbolStandard,  int? intervalDays, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? nextReminderAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeCareUpdateRequest() when $default != null:
return $default(_that.washTemp,_that.washProcess,_that.bleach,_that.dry,_that.iron,_that.professionalCare,_that.symbolStandard,_that.intervalDays,_that.nextReminderAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeCareUpdateRequest implements WardrobeCareUpdateRequest {
  const _WardrobeCareUpdateRequest({this.washTemp, this.washProcess, this.bleach, this.dry, this.iron, this.professionalCare, this.symbolStandard, this.intervalDays, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.nextReminderAt});
  factory _WardrobeCareUpdateRequest.fromJson(Map<String, dynamic> json) => _$WardrobeCareUpdateRequestFromJson(json);

@override final  String? washTemp;
@override final  String? washProcess;
@override final  String? bleach;
@override final  String? dry;
@override final  String? iron;
@override final  String? professionalCare;
@override final  String? symbolStandard;
@override final  int? intervalDays;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? nextReminderAt;

/// Create a copy of WardrobeCareUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeCareUpdateRequestCopyWith<_WardrobeCareUpdateRequest> get copyWith => __$WardrobeCareUpdateRequestCopyWithImpl<_WardrobeCareUpdateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeCareUpdateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeCareUpdateRequest&&(identical(other.washTemp, washTemp) || other.washTemp == washTemp)&&(identical(other.washProcess, washProcess) || other.washProcess == washProcess)&&(identical(other.bleach, bleach) || other.bleach == bleach)&&(identical(other.dry, dry) || other.dry == dry)&&(identical(other.iron, iron) || other.iron == iron)&&(identical(other.professionalCare, professionalCare) || other.professionalCare == professionalCare)&&(identical(other.symbolStandard, symbolStandard) || other.symbolStandard == symbolStandard)&&(identical(other.intervalDays, intervalDays) || other.intervalDays == intervalDays)&&(identical(other.nextReminderAt, nextReminderAt) || other.nextReminderAt == nextReminderAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,washTemp,washProcess,bleach,dry,iron,professionalCare,symbolStandard,intervalDays,nextReminderAt);
}

@override
String toString() {
    return 'WardrobeCareUpdateRequest(washTemp: $washTemp, washProcess: $washProcess, bleach: $bleach, dry: $dry, iron: $iron, professionalCare: $professionalCare, symbolStandard: $symbolStandard, intervalDays: $intervalDays, nextReminderAt: $nextReminderAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeCareUpdateRequestCopyWith<$Res> implements $WardrobeCareUpdateRequestCopyWith<$Res> {
  factory _$WardrobeCareUpdateRequestCopyWith(_WardrobeCareUpdateRequest value, $Res Function(_WardrobeCareUpdateRequest) _then) = __$WardrobeCareUpdateRequestCopyWithImpl;
@override @useResult
$Res call({
 String? washTemp, String? washProcess, String? bleach, String? dry, String? iron, String? professionalCare, String? symbolStandard, int? intervalDays,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? nextReminderAt
});




}
/// @nodoc
class __$WardrobeCareUpdateRequestCopyWithImpl<$Res>
    implements _$WardrobeCareUpdateRequestCopyWith<$Res> {
  __$WardrobeCareUpdateRequestCopyWithImpl(this._self, this._then);

  final _WardrobeCareUpdateRequest _self;
  final $Res Function(_WardrobeCareUpdateRequest) _then;

/// Create a copy of WardrobeCareUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? washTemp = freezed,Object? washProcess = freezed,Object? bleach = freezed,Object? dry = freezed,Object? iron = freezed,Object? professionalCare = freezed,Object? symbolStandard = freezed,Object? intervalDays = freezed,Object? nextReminderAt = freezed,}) {
  return _then(_WardrobeCareUpdateRequest(
washTemp: freezed == washTemp ? _self.washTemp : washTemp // ignore: cast_nullable_to_non_nullable
as String?,washProcess: freezed == washProcess ? _self.washProcess : washProcess // ignore: cast_nullable_to_non_nullable
as String?,bleach: freezed == bleach ? _self.bleach : bleach // ignore: cast_nullable_to_non_nullable
as String?,dry: freezed == dry ? _self.dry : dry // ignore: cast_nullable_to_non_nullable
as String?,iron: freezed == iron ? _self.iron : iron // ignore: cast_nullable_to_non_nullable
as String?,professionalCare: freezed == professionalCare ? _self.professionalCare : professionalCare // ignore: cast_nullable_to_non_nullable
as String?,symbolStandard: freezed == symbolStandard ? _self.symbolStandard : symbolStandard // ignore: cast_nullable_to_non_nullable
as String?,intervalDays: freezed == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int?,nextReminderAt: freezed == nextReminderAt ? _self.nextReminderAt : nextReminderAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$WardrobeWashEvent {

 String get id;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get createdAt;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get updatedAt; String get groupId; String get itemId; String get wardrobeCareId;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get washedAt; String? get notes;
/// Create a copy of WardrobeWashEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeWashEventCopyWith<WardrobeWashEvent> get copyWith => _$WardrobeWashEventCopyWithImpl<WardrobeWashEvent>(this as WardrobeWashEvent, _$identity);

  /// Serializes this WardrobeWashEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeWashEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeWashEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.wardrobeCareId, _this.wardrobeCareId) || other.wardrobeCareId == _this.wardrobeCareId)&&(identical(other.washedAt, _this.washedAt) || other.washedAt == _this.washedAt)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeWashEvent;
  return Object.hash(runtimeType,_this.id,_this.createdAt,_this.updatedAt,_this.groupId,_this.itemId,_this.wardrobeCareId,_this.washedAt,_this.notes);
}

@override
String toString() {
  final _this = this as WardrobeWashEvent;
  return 'WardrobeWashEvent(id: ${_this.id}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, groupId: ${_this.groupId}, itemId: ${_this.itemId}, wardrobeCareId: ${_this.wardrobeCareId}, washedAt: ${_this.washedAt}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $WardrobeWashEventCopyWith<$Res>  {
  factory $WardrobeWashEventCopyWith(WardrobeWashEvent value, $Res Function(WardrobeWashEvent) _then) = _$WardrobeWashEventCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt, String groupId, String itemId, String wardrobeCareId,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime washedAt, String? notes
});




}
/// @nodoc
class _$WardrobeWashEventCopyWithImpl<$Res>
    implements $WardrobeWashEventCopyWith<$Res> {
  _$WardrobeWashEventCopyWithImpl(this._self, this._then);

  final WardrobeWashEvent _self;
  final $Res Function(WardrobeWashEvent) _then;

/// Create a copy of WardrobeWashEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? groupId = null,Object? itemId = null,Object? wardrobeCareId = null,Object? washedAt = null,Object? notes = freezed,}) {
  return _then(WardrobeWashEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,wardrobeCareId: null == wardrobeCareId ? _self.wardrobeCareId : wardrobeCareId // ignore: cast_nullable_to_non_nullable
as String,washedAt: null == washedAt ? _self.washedAt : washedAt // ignore: cast_nullable_to_non_nullable
as DateTime,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeWashEvent].
extension WardrobeWashEventPatterns on WardrobeWashEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeWashEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeWashEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeWashEvent value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeWashEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeWashEvent value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeWashEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt,  String groupId,  String itemId,  String wardrobeCareId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime washedAt,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeWashEvent() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.groupId,_that.itemId,_that.wardrobeCareId,_that.washedAt,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt,  String groupId,  String itemId,  String wardrobeCareId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime washedAt,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _WardrobeWashEvent():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.groupId,_that.itemId,_that.wardrobeCareId,_that.washedAt,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt,  String groupId,  String itemId,  String wardrobeCareId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime washedAt,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeWashEvent() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.groupId,_that.itemId,_that.wardrobeCareId,_that.washedAt,_that.notes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeWashEvent implements WardrobeWashEvent {
  const _WardrobeWashEvent({required this.id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.updatedAt, required this.groupId, required this.itemId, required this.wardrobeCareId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.washedAt, this.notes});
  factory _WardrobeWashEvent.fromJson(Map<String, dynamic> json) => _$WardrobeWashEventFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime createdAt;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime updatedAt;
@override final  String groupId;
@override final  String itemId;
@override final  String wardrobeCareId;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime washedAt;
@override final  String? notes;

/// Create a copy of WardrobeWashEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeWashEventCopyWith<_WardrobeWashEvent> get copyWith => __$WardrobeWashEventCopyWithImpl<_WardrobeWashEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeWashEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeWashEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.wardrobeCareId, wardrobeCareId) || other.wardrobeCareId == wardrobeCareId)&&(identical(other.washedAt, washedAt) || other.washedAt == washedAt)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,createdAt,updatedAt,groupId,itemId,wardrobeCareId,washedAt,notes);
}

@override
String toString() {
    return 'WardrobeWashEvent(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, groupId: $groupId, itemId: $itemId, wardrobeCareId: $wardrobeCareId, washedAt: $washedAt, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$WardrobeWashEventCopyWith<$Res> implements $WardrobeWashEventCopyWith<$Res> {
  factory _$WardrobeWashEventCopyWith(_WardrobeWashEvent value, $Res Function(_WardrobeWashEvent) _then) = __$WardrobeWashEventCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt, String groupId, String itemId, String wardrobeCareId,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime washedAt, String? notes
});




}
/// @nodoc
class __$WardrobeWashEventCopyWithImpl<$Res>
    implements _$WardrobeWashEventCopyWith<$Res> {
  __$WardrobeWashEventCopyWithImpl(this._self, this._then);

  final _WardrobeWashEvent _self;
  final $Res Function(_WardrobeWashEvent) _then;

/// Create a copy of WardrobeWashEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? groupId = null,Object? itemId = null,Object? wardrobeCareId = null,Object? washedAt = null,Object? notes = freezed,}) {
  return _then(_WardrobeWashEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,wardrobeCareId: null == wardrobeCareId ? _self.wardrobeCareId : wardrobeCareId // ignore: cast_nullable_to_non_nullable
as String,washedAt: null == washedAt ? _self.washedAt : washedAt // ignore: cast_nullable_to_non_nullable
as DateTime,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeWashEventCreateRequest {

@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get washedAt; String? get notes;
/// Create a copy of WardrobeWashEventCreateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeWashEventCreateRequestCopyWith<WardrobeWashEventCreateRequest> get copyWith => _$WardrobeWashEventCreateRequestCopyWithImpl<WardrobeWashEventCreateRequest>(this as WardrobeWashEventCreateRequest, _$identity);

  /// Serializes this WardrobeWashEventCreateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeWashEventCreateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeWashEventCreateRequest&&(identical(other.washedAt, _this.washedAt) || other.washedAt == _this.washedAt)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeWashEventCreateRequest;
  return Object.hash(runtimeType,_this.washedAt,_this.notes);
}

@override
String toString() {
  final _this = this as WardrobeWashEventCreateRequest;
  return 'WardrobeWashEventCreateRequest(washedAt: ${_this.washedAt}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $WardrobeWashEventCreateRequestCopyWith<$Res>  {
  factory $WardrobeWashEventCreateRequestCopyWith(WardrobeWashEventCreateRequest value, $Res Function(WardrobeWashEventCreateRequest) _then) = _$WardrobeWashEventCreateRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? washedAt, String? notes
});




}
/// @nodoc
class _$WardrobeWashEventCreateRequestCopyWithImpl<$Res>
    implements $WardrobeWashEventCreateRequestCopyWith<$Res> {
  _$WardrobeWashEventCreateRequestCopyWithImpl(this._self, this._then);

  final WardrobeWashEventCreateRequest _self;
  final $Res Function(WardrobeWashEventCreateRequest) _then;

/// Create a copy of WardrobeWashEventCreateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? washedAt = freezed,Object? notes = freezed,}) {
  return _then(WardrobeWashEventCreateRequest(
washedAt: freezed == washedAt ? _self.washedAt : washedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeWashEventCreateRequest].
extension WardrobeWashEventCreateRequestPatterns on WardrobeWashEventCreateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeWashEventCreateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeWashEventCreateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeWashEventCreateRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeWashEventCreateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeWashEventCreateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeWashEventCreateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? washedAt,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeWashEventCreateRequest() when $default != null:
return $default(_that.washedAt,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? washedAt,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _WardrobeWashEventCreateRequest():
return $default(_that.washedAt,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? washedAt,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeWashEventCreateRequest() when $default != null:
return $default(_that.washedAt,_that.notes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeWashEventCreateRequest implements WardrobeWashEventCreateRequest {
  const _WardrobeWashEventCreateRequest({@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.washedAt, this.notes});
  factory _WardrobeWashEventCreateRequest.fromJson(Map<String, dynamic> json) => _$WardrobeWashEventCreateRequestFromJson(json);

@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? washedAt;
@override final  String? notes;

/// Create a copy of WardrobeWashEventCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeWashEventCreateRequestCopyWith<_WardrobeWashEventCreateRequest> get copyWith => __$WardrobeWashEventCreateRequestCopyWithImpl<_WardrobeWashEventCreateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeWashEventCreateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeWashEventCreateRequest&&(identical(other.washedAt, washedAt) || other.washedAt == washedAt)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,washedAt,notes);
}

@override
String toString() {
    return 'WardrobeWashEventCreateRequest(washedAt: $washedAt, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$WardrobeWashEventCreateRequestCopyWith<$Res> implements $WardrobeWashEventCreateRequestCopyWith<$Res> {
  factory _$WardrobeWashEventCreateRequestCopyWith(_WardrobeWashEventCreateRequest value, $Res Function(_WardrobeWashEventCreateRequest) _then) = __$WardrobeWashEventCreateRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? washedAt, String? notes
});




}
/// @nodoc
class __$WardrobeWashEventCreateRequestCopyWithImpl<$Res>
    implements _$WardrobeWashEventCreateRequestCopyWith<$Res> {
  __$WardrobeWashEventCreateRequestCopyWithImpl(this._self, this._then);

  final _WardrobeWashEventCreateRequest _self;
  final $Res Function(_WardrobeWashEventCreateRequest) _then;

/// Create a copy of WardrobeWashEventCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? washedAt = freezed,Object? notes = freezed,}) {
  return _then(_WardrobeWashEventCreateRequest(
washedAt: freezed == washedAt ? _self.washedAt : washedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeWashEventsResponse {

 List<WardrobeWashEvent> get events;
/// Create a copy of WardrobeWashEventsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeWashEventsResponseCopyWith<WardrobeWashEventsResponse> get copyWith => _$WardrobeWashEventsResponseCopyWithImpl<WardrobeWashEventsResponse>(this as WardrobeWashEventsResponse, _$identity);

  /// Serializes this WardrobeWashEventsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeWashEventsResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeWashEventsResponse&&const DeepCollectionEquality().equals(other.events, _this.events));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeWashEventsResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.events));
}

@override
String toString() {
  final _this = this as WardrobeWashEventsResponse;
  return 'WardrobeWashEventsResponse(events: ${_this.events})';
}


}

/// @nodoc
abstract mixin class $WardrobeWashEventsResponseCopyWith<$Res>  {
  factory $WardrobeWashEventsResponseCopyWith(WardrobeWashEventsResponse value, $Res Function(WardrobeWashEventsResponse) _then) = _$WardrobeWashEventsResponseCopyWithImpl;
@useResult
$Res call({
 List<WardrobeWashEvent> events
});




}
/// @nodoc
class _$WardrobeWashEventsResponseCopyWithImpl<$Res>
    implements $WardrobeWashEventsResponseCopyWith<$Res> {
  _$WardrobeWashEventsResponseCopyWithImpl(this._self, this._then);

  final WardrobeWashEventsResponse _self;
  final $Res Function(WardrobeWashEventsResponse) _then;

/// Create a copy of WardrobeWashEventsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? events = null,}) {
  return _then(WardrobeWashEventsResponse(
events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<WardrobeWashEvent>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeWashEventsResponse].
extension WardrobeWashEventsResponsePatterns on WardrobeWashEventsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeWashEventsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeWashEventsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeWashEventsResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeWashEventsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeWashEventsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeWashEventsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobeWashEvent> events)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeWashEventsResponse() when $default != null:
return $default(_that.events);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobeWashEvent> events)  $default,) {final _that = this;
switch (_that) {
case _WardrobeWashEventsResponse():
return $default(_that.events);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobeWashEvent> events)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeWashEventsResponse() when $default != null:
return $default(_that.events);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeWashEventsResponse implements WardrobeWashEventsResponse {
  const _WardrobeWashEventsResponse({ List<WardrobeWashEvent> events = const <WardrobeWashEvent>[]}): _events = events;
  factory _WardrobeWashEventsResponse.fromJson(Map<String, dynamic> json) => _$WardrobeWashEventsResponseFromJson(json);

 final  List<WardrobeWashEvent> _events;
@override@JsonKey() List<WardrobeWashEvent> get events {
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_events);
}


/// Create a copy of WardrobeWashEventsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeWashEventsResponseCopyWith<_WardrobeWashEventsResponse> get copyWith => __$WardrobeWashEventsResponseCopyWithImpl<_WardrobeWashEventsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeWashEventsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeWashEventsResponse&&const DeepCollectionEquality().equals(other.events, _events));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_events));
}

@override
String toString() {
    return 'WardrobeWashEventsResponse(events: $events)';
}


}

/// @nodoc
abstract mixin class _$WardrobeWashEventsResponseCopyWith<$Res> implements $WardrobeWashEventsResponseCopyWith<$Res> {
  factory _$WardrobeWashEventsResponseCopyWith(_WardrobeWashEventsResponse value, $Res Function(_WardrobeWashEventsResponse) _then) = __$WardrobeWashEventsResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobeWashEvent> events
});




}
/// @nodoc
class __$WardrobeWashEventsResponseCopyWithImpl<$Res>
    implements _$WardrobeWashEventsResponseCopyWith<$Res> {
  __$WardrobeWashEventsResponseCopyWithImpl(this._self, this._then);

  final _WardrobeWashEventsResponse _self;
  final $Res Function(_WardrobeWashEventsResponse) _then;

/// Create a copy of WardrobeWashEventsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? events = null,}) {
  return _then(_WardrobeWashEventsResponse(
events: null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<WardrobeWashEvent>,
  ));
}


}


/// @nodoc
mixin _$WardrobeDamageNote {

 String get id;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get createdAt;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get updatedAt; String get groupId; String get itemId; String get note;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get notedAt;
/// Create a copy of WardrobeDamageNote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeDamageNoteCopyWith<WardrobeDamageNote> get copyWith => _$WardrobeDamageNoteCopyWithImpl<WardrobeDamageNote>(this as WardrobeDamageNote, _$identity);

  /// Serializes this WardrobeDamageNote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeDamageNote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeDamageNote&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.notedAt, _this.notedAt) || other.notedAt == _this.notedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeDamageNote;
  return Object.hash(runtimeType,_this.id,_this.createdAt,_this.updatedAt,_this.groupId,_this.itemId,_this.note,_this.notedAt);
}

@override
String toString() {
  final _this = this as WardrobeDamageNote;
  return 'WardrobeDamageNote(id: ${_this.id}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, groupId: ${_this.groupId}, itemId: ${_this.itemId}, note: ${_this.note}, notedAt: ${_this.notedAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeDamageNoteCopyWith<$Res>  {
  factory $WardrobeDamageNoteCopyWith(WardrobeDamageNote value, $Res Function(WardrobeDamageNote) _then) = _$WardrobeDamageNoteCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt, String groupId, String itemId, String note,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime notedAt
});




}
/// @nodoc
class _$WardrobeDamageNoteCopyWithImpl<$Res>
    implements $WardrobeDamageNoteCopyWith<$Res> {
  _$WardrobeDamageNoteCopyWithImpl(this._self, this._then);

  final WardrobeDamageNote _self;
  final $Res Function(WardrobeDamageNote) _then;

/// Create a copy of WardrobeDamageNote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? groupId = null,Object? itemId = null,Object? note = null,Object? notedAt = null,}) {
  return _then(WardrobeDamageNote(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,notedAt: null == notedAt ? _self.notedAt : notedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeDamageNote].
extension WardrobeDamageNotePatterns on WardrobeDamageNote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeDamageNote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeDamageNote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeDamageNote value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeDamageNote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeDamageNote value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeDamageNote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt,  String groupId,  String itemId,  String note, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime notedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeDamageNote() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.groupId,_that.itemId,_that.note,_that.notedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt,  String groupId,  String itemId,  String note, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime notedAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeDamageNote():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.groupId,_that.itemId,_that.note,_that.notedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt,  String groupId,  String itemId,  String note, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime notedAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeDamageNote() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.groupId,_that.itemId,_that.note,_that.notedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeDamageNote implements WardrobeDamageNote {
  const _WardrobeDamageNote({required this.id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.updatedAt, required this.groupId, required this.itemId, required this.note, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.notedAt});
  factory _WardrobeDamageNote.fromJson(Map<String, dynamic> json) => _$WardrobeDamageNoteFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime createdAt;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime updatedAt;
@override final  String groupId;
@override final  String itemId;
@override final  String note;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime notedAt;

/// Create a copy of WardrobeDamageNote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeDamageNoteCopyWith<_WardrobeDamageNote> get copyWith => __$WardrobeDamageNoteCopyWithImpl<_WardrobeDamageNote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeDamageNoteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeDamageNote&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.note, note) || other.note == note)&&(identical(other.notedAt, notedAt) || other.notedAt == notedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,createdAt,updatedAt,groupId,itemId,note,notedAt);
}

@override
String toString() {
    return 'WardrobeDamageNote(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, groupId: $groupId, itemId: $itemId, note: $note, notedAt: $notedAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeDamageNoteCopyWith<$Res> implements $WardrobeDamageNoteCopyWith<$Res> {
  factory _$WardrobeDamageNoteCopyWith(_WardrobeDamageNote value, $Res Function(_WardrobeDamageNote) _then) = __$WardrobeDamageNoteCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt, String groupId, String itemId, String note,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime notedAt
});




}
/// @nodoc
class __$WardrobeDamageNoteCopyWithImpl<$Res>
    implements _$WardrobeDamageNoteCopyWith<$Res> {
  __$WardrobeDamageNoteCopyWithImpl(this._self, this._then);

  final _WardrobeDamageNote _self;
  final $Res Function(_WardrobeDamageNote) _then;

/// Create a copy of WardrobeDamageNote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? groupId = null,Object? itemId = null,Object? note = null,Object? notedAt = null,}) {
  return _then(_WardrobeDamageNote(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,notedAt: null == notedAt ? _self.notedAt : notedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$WardrobeDamageNoteCreateRequest {

 String get note;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get notedAt;
/// Create a copy of WardrobeDamageNoteCreateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeDamageNoteCreateRequestCopyWith<WardrobeDamageNoteCreateRequest> get copyWith => _$WardrobeDamageNoteCreateRequestCopyWithImpl<WardrobeDamageNoteCreateRequest>(this as WardrobeDamageNoteCreateRequest, _$identity);

  /// Serializes this WardrobeDamageNoteCreateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeDamageNoteCreateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeDamageNoteCreateRequest&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.notedAt, _this.notedAt) || other.notedAt == _this.notedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeDamageNoteCreateRequest;
  return Object.hash(runtimeType,_this.note,_this.notedAt);
}

@override
String toString() {
  final _this = this as WardrobeDamageNoteCreateRequest;
  return 'WardrobeDamageNoteCreateRequest(note: ${_this.note}, notedAt: ${_this.notedAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeDamageNoteCreateRequestCopyWith<$Res>  {
  factory $WardrobeDamageNoteCreateRequestCopyWith(WardrobeDamageNoteCreateRequest value, $Res Function(WardrobeDamageNoteCreateRequest) _then) = _$WardrobeDamageNoteCreateRequestCopyWithImpl;
@useResult
$Res call({
 String note,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? notedAt
});




}
/// @nodoc
class _$WardrobeDamageNoteCreateRequestCopyWithImpl<$Res>
    implements $WardrobeDamageNoteCreateRequestCopyWith<$Res> {
  _$WardrobeDamageNoteCreateRequestCopyWithImpl(this._self, this._then);

  final WardrobeDamageNoteCreateRequest _self;
  final $Res Function(WardrobeDamageNoteCreateRequest) _then;

/// Create a copy of WardrobeDamageNoteCreateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? note = null,Object? notedAt = freezed,}) {
  return _then(WardrobeDamageNoteCreateRequest(
note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,notedAt: freezed == notedAt ? _self.notedAt : notedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeDamageNoteCreateRequest].
extension WardrobeDamageNoteCreateRequestPatterns on WardrobeDamageNoteCreateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeDamageNoteCreateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeDamageNoteCreateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeDamageNoteCreateRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeDamageNoteCreateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeDamageNoteCreateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeDamageNoteCreateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? notedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeDamageNoteCreateRequest() when $default != null:
return $default(_that.note,_that.notedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? notedAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeDamageNoteCreateRequest():
return $default(_that.note,_that.notedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? notedAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeDamageNoteCreateRequest() when $default != null:
return $default(_that.note,_that.notedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeDamageNoteCreateRequest implements WardrobeDamageNoteCreateRequest {
  const _WardrobeDamageNoteCreateRequest({required this.note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.notedAt});
  factory _WardrobeDamageNoteCreateRequest.fromJson(Map<String, dynamic> json) => _$WardrobeDamageNoteCreateRequestFromJson(json);

@override final  String note;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? notedAt;

/// Create a copy of WardrobeDamageNoteCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeDamageNoteCreateRequestCopyWith<_WardrobeDamageNoteCreateRequest> get copyWith => __$WardrobeDamageNoteCreateRequestCopyWithImpl<_WardrobeDamageNoteCreateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeDamageNoteCreateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeDamageNoteCreateRequest&&(identical(other.note, note) || other.note == note)&&(identical(other.notedAt, notedAt) || other.notedAt == notedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,note,notedAt);
}

@override
String toString() {
    return 'WardrobeDamageNoteCreateRequest(note: $note, notedAt: $notedAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeDamageNoteCreateRequestCopyWith<$Res> implements $WardrobeDamageNoteCreateRequestCopyWith<$Res> {
  factory _$WardrobeDamageNoteCreateRequestCopyWith(_WardrobeDamageNoteCreateRequest value, $Res Function(_WardrobeDamageNoteCreateRequest) _then) = __$WardrobeDamageNoteCreateRequestCopyWithImpl;
@override @useResult
$Res call({
 String note,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? notedAt
});




}
/// @nodoc
class __$WardrobeDamageNoteCreateRequestCopyWithImpl<$Res>
    implements _$WardrobeDamageNoteCreateRequestCopyWith<$Res> {
  __$WardrobeDamageNoteCreateRequestCopyWithImpl(this._self, this._then);

  final _WardrobeDamageNoteCreateRequest _self;
  final $Res Function(_WardrobeDamageNoteCreateRequest) _then;

/// Create a copy of WardrobeDamageNoteCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? note = null,Object? notedAt = freezed,}) {
  return _then(_WardrobeDamageNoteCreateRequest(
note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,notedAt: freezed == notedAt ? _self.notedAt : notedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$WardrobeDamageNotesResponse {

 List<WardrobeDamageNote> get notes;
/// Create a copy of WardrobeDamageNotesResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeDamageNotesResponseCopyWith<WardrobeDamageNotesResponse> get copyWith => _$WardrobeDamageNotesResponseCopyWithImpl<WardrobeDamageNotesResponse>(this as WardrobeDamageNotesResponse, _$identity);

  /// Serializes this WardrobeDamageNotesResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeDamageNotesResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeDamageNotesResponse&&const DeepCollectionEquality().equals(other.notes, _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeDamageNotesResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notes));
}

@override
String toString() {
  final _this = this as WardrobeDamageNotesResponse;
  return 'WardrobeDamageNotesResponse(notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $WardrobeDamageNotesResponseCopyWith<$Res>  {
  factory $WardrobeDamageNotesResponseCopyWith(WardrobeDamageNotesResponse value, $Res Function(WardrobeDamageNotesResponse) _then) = _$WardrobeDamageNotesResponseCopyWithImpl;
@useResult
$Res call({
 List<WardrobeDamageNote> notes
});




}
/// @nodoc
class _$WardrobeDamageNotesResponseCopyWithImpl<$Res>
    implements $WardrobeDamageNotesResponseCopyWith<$Res> {
  _$WardrobeDamageNotesResponseCopyWithImpl(this._self, this._then);

  final WardrobeDamageNotesResponse _self;
  final $Res Function(WardrobeDamageNotesResponse) _then;

/// Create a copy of WardrobeDamageNotesResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notes = null,}) {
  return _then(WardrobeDamageNotesResponse(
notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as List<WardrobeDamageNote>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeDamageNotesResponse].
extension WardrobeDamageNotesResponsePatterns on WardrobeDamageNotesResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeDamageNotesResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeDamageNotesResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeDamageNotesResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeDamageNotesResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeDamageNotesResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeDamageNotesResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobeDamageNote> notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeDamageNotesResponse() when $default != null:
return $default(_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobeDamageNote> notes)  $default,) {final _that = this;
switch (_that) {
case _WardrobeDamageNotesResponse():
return $default(_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobeDamageNote> notes)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeDamageNotesResponse() when $default != null:
return $default(_that.notes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeDamageNotesResponse implements WardrobeDamageNotesResponse {
  const _WardrobeDamageNotesResponse({ List<WardrobeDamageNote> notes = const <WardrobeDamageNote>[]}): _notes = notes;
  factory _WardrobeDamageNotesResponse.fromJson(Map<String, dynamic> json) => _$WardrobeDamageNotesResponseFromJson(json);

 final  List<WardrobeDamageNote> _notes;
@override@JsonKey() List<WardrobeDamageNote> get notes {
  if (_notes is EqualUnmodifiableListView) return _notes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notes);
}


/// Create a copy of WardrobeDamageNotesResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeDamageNotesResponseCopyWith<_WardrobeDamageNotesResponse> get copyWith => __$WardrobeDamageNotesResponseCopyWithImpl<_WardrobeDamageNotesResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeDamageNotesResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeDamageNotesResponse&&const DeepCollectionEquality().equals(other.notes, _notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notes));
}

@override
String toString() {
    return 'WardrobeDamageNotesResponse(notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$WardrobeDamageNotesResponseCopyWith<$Res> implements $WardrobeDamageNotesResponseCopyWith<$Res> {
  factory _$WardrobeDamageNotesResponseCopyWith(_WardrobeDamageNotesResponse value, $Res Function(_WardrobeDamageNotesResponse) _then) = __$WardrobeDamageNotesResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobeDamageNote> notes
});




}
/// @nodoc
class __$WardrobeDamageNotesResponseCopyWithImpl<$Res>
    implements _$WardrobeDamageNotesResponseCopyWith<$Res> {
  __$WardrobeDamageNotesResponseCopyWithImpl(this._self, this._then);

  final _WardrobeDamageNotesResponse _self;
  final $Res Function(_WardrobeDamageNotesResponse) _then;

/// Create a copy of WardrobeDamageNotesResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notes = null,}) {
  return _then(_WardrobeDamageNotesResponse(
notes: null == notes ? _self._notes : notes // ignore: cast_nullable_to_non_nullable
as List<WardrobeDamageNote>,
  ));
}


}


/// @nodoc
mixin _$WardrobeCareSearchResponse {

 List<String> get itemIds;
/// Create a copy of WardrobeCareSearchResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeCareSearchResponseCopyWith<WardrobeCareSearchResponse> get copyWith => _$WardrobeCareSearchResponseCopyWithImpl<WardrobeCareSearchResponse>(this as WardrobeCareSearchResponse, _$identity);

  /// Serializes this WardrobeCareSearchResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeCareSearchResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeCareSearchResponse&&const DeepCollectionEquality().equals(other.itemIds, _this.itemIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeCareSearchResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.itemIds));
}

@override
String toString() {
  final _this = this as WardrobeCareSearchResponse;
  return 'WardrobeCareSearchResponse(itemIds: ${_this.itemIds})';
}


}

/// @nodoc
abstract mixin class $WardrobeCareSearchResponseCopyWith<$Res>  {
  factory $WardrobeCareSearchResponseCopyWith(WardrobeCareSearchResponse value, $Res Function(WardrobeCareSearchResponse) _then) = _$WardrobeCareSearchResponseCopyWithImpl;
@useResult
$Res call({
 List<String> itemIds
});




}
/// @nodoc
class _$WardrobeCareSearchResponseCopyWithImpl<$Res>
    implements $WardrobeCareSearchResponseCopyWith<$Res> {
  _$WardrobeCareSearchResponseCopyWithImpl(this._self, this._then);

  final WardrobeCareSearchResponse _self;
  final $Res Function(WardrobeCareSearchResponse) _then;

/// Create a copy of WardrobeCareSearchResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemIds = null,}) {
  return _then(WardrobeCareSearchResponse(
itemIds: null == itemIds ? _self.itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeCareSearchResponse].
extension WardrobeCareSearchResponsePatterns on WardrobeCareSearchResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeCareSearchResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeCareSearchResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeCareSearchResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeCareSearchResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeCareSearchResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeCareSearchResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> itemIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeCareSearchResponse() when $default != null:
return $default(_that.itemIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> itemIds)  $default,) {final _that = this;
switch (_that) {
case _WardrobeCareSearchResponse():
return $default(_that.itemIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> itemIds)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeCareSearchResponse() when $default != null:
return $default(_that.itemIds);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeCareSearchResponse implements WardrobeCareSearchResponse {
  const _WardrobeCareSearchResponse({ List<String> itemIds = const <String>[]}): _itemIds = itemIds;
  factory _WardrobeCareSearchResponse.fromJson(Map<String, dynamic> json) => _$WardrobeCareSearchResponseFromJson(json);

 final  List<String> _itemIds;
@override@JsonKey() List<String> get itemIds {
  if (_itemIds is EqualUnmodifiableListView) return _itemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemIds);
}


/// Create a copy of WardrobeCareSearchResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeCareSearchResponseCopyWith<_WardrobeCareSearchResponse> get copyWith => __$WardrobeCareSearchResponseCopyWithImpl<_WardrobeCareSearchResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeCareSearchResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeCareSearchResponse&&const DeepCollectionEquality().equals(other.itemIds, _itemIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_itemIds));
}

@override
String toString() {
    return 'WardrobeCareSearchResponse(itemIds: $itemIds)';
}


}

/// @nodoc
abstract mixin class _$WardrobeCareSearchResponseCopyWith<$Res> implements $WardrobeCareSearchResponseCopyWith<$Res> {
  factory _$WardrobeCareSearchResponseCopyWith(_WardrobeCareSearchResponse value, $Res Function(_WardrobeCareSearchResponse) _then) = __$WardrobeCareSearchResponseCopyWithImpl;
@override @useResult
$Res call({
 List<String> itemIds
});




}
/// @nodoc
class __$WardrobeCareSearchResponseCopyWithImpl<$Res>
    implements _$WardrobeCareSearchResponseCopyWith<$Res> {
  __$WardrobeCareSearchResponseCopyWithImpl(this._self, this._then);

  final _WardrobeCareSearchResponse _self;
  final $Res Function(_WardrobeCareSearchResponse) _then;

/// Create a copy of WardrobeCareSearchResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemIds = null,}) {
  return _then(_WardrobeCareSearchResponse(
itemIds: null == itemIds ? _self._itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$WardrobeLendingDetail {

 String get id;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get createdAt;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get updatedAt; String get groupId; String get itemId; String get hostLendingRecordId; int? get depositMinor; String? get currency; String? get conditionBefore; String? get conditionAfter; String? get conditionNotes; int? get reminderDays;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get nextReminderAt;/// Stored due-back instant (`due_back`). Older rows may lack it; read
/// [dueBack] instead.
@JsonKey(name: 'due_back', fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get storedDueBack;/// Who the item was lent to.
 String? get contact;/// Notes written when the item came back (separate from the lend-time
/// [conditionNotes]).
 String? get returnNotes;
/// Create a copy of WardrobeLendingDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLendingDetailCopyWith<WardrobeLendingDetail> get copyWith => _$WardrobeLendingDetailCopyWithImpl<WardrobeLendingDetail>(this as WardrobeLendingDetail, _$identity);

  /// Serializes this WardrobeLendingDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLendingDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLendingDetail&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.hostLendingRecordId, _this.hostLendingRecordId) || other.hostLendingRecordId == _this.hostLendingRecordId)&&(identical(other.depositMinor, _this.depositMinor) || other.depositMinor == _this.depositMinor)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.conditionBefore, _this.conditionBefore) || other.conditionBefore == _this.conditionBefore)&&(identical(other.conditionAfter, _this.conditionAfter) || other.conditionAfter == _this.conditionAfter)&&(identical(other.conditionNotes, _this.conditionNotes) || other.conditionNotes == _this.conditionNotes)&&(identical(other.reminderDays, _this.reminderDays) || other.reminderDays == _this.reminderDays)&&(identical(other.nextReminderAt, _this.nextReminderAt) || other.nextReminderAt == _this.nextReminderAt)&&(identical(other.storedDueBack, _this.storedDueBack) || other.storedDueBack == _this.storedDueBack)&&(identical(other.contact, _this.contact) || other.contact == _this.contact)&&(identical(other.returnNotes, _this.returnNotes) || other.returnNotes == _this.returnNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLendingDetail;
  return Object.hash(runtimeType,_this.id,_this.createdAt,_this.updatedAt,_this.groupId,_this.itemId,_this.hostLendingRecordId,_this.depositMinor,_this.currency,_this.conditionBefore,_this.conditionAfter,_this.conditionNotes,_this.reminderDays,_this.nextReminderAt,_this.storedDueBack,_this.contact,_this.returnNotes);
}

@override
String toString() {
  final _this = this as WardrobeLendingDetail;
  return 'WardrobeLendingDetail(id: ${_this.id}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, groupId: ${_this.groupId}, itemId: ${_this.itemId}, hostLendingRecordId: ${_this.hostLendingRecordId}, depositMinor: ${_this.depositMinor}, currency: ${_this.currency}, conditionBefore: ${_this.conditionBefore}, conditionAfter: ${_this.conditionAfter}, conditionNotes: ${_this.conditionNotes}, reminderDays: ${_this.reminderDays}, nextReminderAt: ${_this.nextReminderAt}, storedDueBack: ${_this.storedDueBack}, contact: ${_this.contact}, returnNotes: ${_this.returnNotes})';
}


}

/// @nodoc
abstract mixin class $WardrobeLendingDetailCopyWith<$Res>  {
  factory $WardrobeLendingDetailCopyWith(WardrobeLendingDetail value, $Res Function(WardrobeLendingDetail) _then) = _$WardrobeLendingDetailCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt, String groupId, String itemId, String hostLendingRecordId, int? depositMinor, String? currency, String? conditionBefore, String? conditionAfter, String? conditionNotes, int? reminderDays,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? nextReminderAt,@JsonKey(name: 'due_back', fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? storedDueBack, String? contact, String? returnNotes
});




}
/// @nodoc
class _$WardrobeLendingDetailCopyWithImpl<$Res>
    implements $WardrobeLendingDetailCopyWith<$Res> {
  _$WardrobeLendingDetailCopyWithImpl(this._self, this._then);

  final WardrobeLendingDetail _self;
  final $Res Function(WardrobeLendingDetail) _then;

/// Create a copy of WardrobeLendingDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? groupId = null,Object? itemId = null,Object? hostLendingRecordId = null,Object? depositMinor = freezed,Object? currency = freezed,Object? conditionBefore = freezed,Object? conditionAfter = freezed,Object? conditionNotes = freezed,Object? reminderDays = freezed,Object? nextReminderAt = freezed,Object? storedDueBack = freezed,Object? contact = freezed,Object? returnNotes = freezed,}) {
  return _then(WardrobeLendingDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,hostLendingRecordId: null == hostLendingRecordId ? _self.hostLendingRecordId : hostLendingRecordId // ignore: cast_nullable_to_non_nullable
as String,depositMinor: freezed == depositMinor ? _self.depositMinor : depositMinor // ignore: cast_nullable_to_non_nullable
as int?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,conditionBefore: freezed == conditionBefore ? _self.conditionBefore : conditionBefore // ignore: cast_nullable_to_non_nullable
as String?,conditionAfter: freezed == conditionAfter ? _self.conditionAfter : conditionAfter // ignore: cast_nullable_to_non_nullable
as String?,conditionNotes: freezed == conditionNotes ? _self.conditionNotes : conditionNotes // ignore: cast_nullable_to_non_nullable
as String?,reminderDays: freezed == reminderDays ? _self.reminderDays : reminderDays // ignore: cast_nullable_to_non_nullable
as int?,nextReminderAt: freezed == nextReminderAt ? _self.nextReminderAt : nextReminderAt // ignore: cast_nullable_to_non_nullable
as DateTime?,storedDueBack: freezed == storedDueBack ? _self.storedDueBack : storedDueBack // ignore: cast_nullable_to_non_nullable
as DateTime?,contact: freezed == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String?,returnNotes: freezed == returnNotes ? _self.returnNotes : returnNotes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeLendingDetail].
extension WardrobeLendingDetailPatterns on WardrobeLendingDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLendingDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLendingDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLendingDetail value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLendingDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLendingDetail value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLendingDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt,  String groupId,  String itemId,  String hostLendingRecordId,  int? depositMinor,  String? currency,  String? conditionBefore,  String? conditionAfter,  String? conditionNotes,  int? reminderDays, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? nextReminderAt, @JsonKey(name: 'due_back', fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? storedDueBack,  String? contact,  String? returnNotes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeLendingDetail() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.groupId,_that.itemId,_that.hostLendingRecordId,_that.depositMinor,_that.currency,_that.conditionBefore,_that.conditionAfter,_that.conditionNotes,_that.reminderDays,_that.nextReminderAt,_that.storedDueBack,_that.contact,_that.returnNotes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt,  String groupId,  String itemId,  String hostLendingRecordId,  int? depositMinor,  String? currency,  String? conditionBefore,  String? conditionAfter,  String? conditionNotes,  int? reminderDays, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? nextReminderAt, @JsonKey(name: 'due_back', fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? storedDueBack,  String? contact,  String? returnNotes)  $default,) {final _that = this;
switch (_that) {
case _WardrobeLendingDetail():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.groupId,_that.itemId,_that.hostLendingRecordId,_that.depositMinor,_that.currency,_that.conditionBefore,_that.conditionAfter,_that.conditionNotes,_that.reminderDays,_that.nextReminderAt,_that.storedDueBack,_that.contact,_that.returnNotes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt,  String groupId,  String itemId,  String hostLendingRecordId,  int? depositMinor,  String? currency,  String? conditionBefore,  String? conditionAfter,  String? conditionNotes,  int? reminderDays, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? nextReminderAt, @JsonKey(name: 'due_back', fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? storedDueBack,  String? contact,  String? returnNotes)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeLendingDetail() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.groupId,_that.itemId,_that.hostLendingRecordId,_that.depositMinor,_that.currency,_that.conditionBefore,_that.conditionAfter,_that.conditionNotes,_that.reminderDays,_that.nextReminderAt,_that.storedDueBack,_that.contact,_that.returnNotes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeLendingDetail extends WardrobeLendingDetail {
  const _WardrobeLendingDetail({required this.id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.updatedAt, required this.groupId, required this.itemId, required this.hostLendingRecordId, this.depositMinor, this.currency, this.conditionBefore, this.conditionAfter, this.conditionNotes, this.reminderDays, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.nextReminderAt, @JsonKey(name: 'due_back', fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.storedDueBack, this.contact, this.returnNotes}): super._();
  factory _WardrobeLendingDetail.fromJson(Map<String, dynamic> json) => _$WardrobeLendingDetailFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime createdAt;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime updatedAt;
@override final  String groupId;
@override final  String itemId;
@override final  String hostLendingRecordId;
@override final  int? depositMinor;
@override final  String? currency;
@override final  String? conditionBefore;
@override final  String? conditionAfter;
@override final  String? conditionNotes;
@override final  int? reminderDays;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? nextReminderAt;
/// Stored due-back instant (`due_back`). Older rows may lack it; read
/// [dueBack] instead.
@override@JsonKey(name: 'due_back', fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? storedDueBack;
/// Who the item was lent to.
@override final  String? contact;
/// Notes written when the item came back (separate from the lend-time
/// [conditionNotes]).
@override final  String? returnNotes;

/// Create a copy of WardrobeLendingDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLendingDetailCopyWith<_WardrobeLendingDetail> get copyWith => __$WardrobeLendingDetailCopyWithImpl<_WardrobeLendingDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLendingDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLendingDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hostLendingRecordId, hostLendingRecordId) || other.hostLendingRecordId == hostLendingRecordId)&&(identical(other.depositMinor, depositMinor) || other.depositMinor == depositMinor)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.conditionBefore, conditionBefore) || other.conditionBefore == conditionBefore)&&(identical(other.conditionAfter, conditionAfter) || other.conditionAfter == conditionAfter)&&(identical(other.conditionNotes, conditionNotes) || other.conditionNotes == conditionNotes)&&(identical(other.reminderDays, reminderDays) || other.reminderDays == reminderDays)&&(identical(other.nextReminderAt, nextReminderAt) || other.nextReminderAt == nextReminderAt)&&(identical(other.storedDueBack, storedDueBack) || other.storedDueBack == storedDueBack)&&(identical(other.contact, contact) || other.contact == contact)&&(identical(other.returnNotes, returnNotes) || other.returnNotes == returnNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,createdAt,updatedAt,groupId,itemId,hostLendingRecordId,depositMinor,currency,conditionBefore,conditionAfter,conditionNotes,reminderDays,nextReminderAt,storedDueBack,contact,returnNotes);
}

@override
String toString() {
    return 'WardrobeLendingDetail(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, groupId: $groupId, itemId: $itemId, hostLendingRecordId: $hostLendingRecordId, depositMinor: $depositMinor, currency: $currency, conditionBefore: $conditionBefore, conditionAfter: $conditionAfter, conditionNotes: $conditionNotes, reminderDays: $reminderDays, nextReminderAt: $nextReminderAt, storedDueBack: $storedDueBack, contact: $contact, returnNotes: $returnNotes)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLendingDetailCopyWith<$Res> implements $WardrobeLendingDetailCopyWith<$Res> {
  factory _$WardrobeLendingDetailCopyWith(_WardrobeLendingDetail value, $Res Function(_WardrobeLendingDetail) _then) = __$WardrobeLendingDetailCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt, String groupId, String itemId, String hostLendingRecordId, int? depositMinor, String? currency, String? conditionBefore, String? conditionAfter, String? conditionNotes, int? reminderDays,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? nextReminderAt,@JsonKey(name: 'due_back', fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? storedDueBack, String? contact, String? returnNotes
});




}
/// @nodoc
class __$WardrobeLendingDetailCopyWithImpl<$Res>
    implements _$WardrobeLendingDetailCopyWith<$Res> {
  __$WardrobeLendingDetailCopyWithImpl(this._self, this._then);

  final _WardrobeLendingDetail _self;
  final $Res Function(_WardrobeLendingDetail) _then;

/// Create a copy of WardrobeLendingDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? groupId = null,Object? itemId = null,Object? hostLendingRecordId = null,Object? depositMinor = freezed,Object? currency = freezed,Object? conditionBefore = freezed,Object? conditionAfter = freezed,Object? conditionNotes = freezed,Object? reminderDays = freezed,Object? nextReminderAt = freezed,Object? storedDueBack = freezed,Object? contact = freezed,Object? returnNotes = freezed,}) {
  return _then(_WardrobeLendingDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,hostLendingRecordId: null == hostLendingRecordId ? _self.hostLendingRecordId : hostLendingRecordId // ignore: cast_nullable_to_non_nullable
as String,depositMinor: freezed == depositMinor ? _self.depositMinor : depositMinor // ignore: cast_nullable_to_non_nullable
as int?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,conditionBefore: freezed == conditionBefore ? _self.conditionBefore : conditionBefore // ignore: cast_nullable_to_non_nullable
as String?,conditionAfter: freezed == conditionAfter ? _self.conditionAfter : conditionAfter // ignore: cast_nullable_to_non_nullable
as String?,conditionNotes: freezed == conditionNotes ? _self.conditionNotes : conditionNotes // ignore: cast_nullable_to_non_nullable
as String?,reminderDays: freezed == reminderDays ? _self.reminderDays : reminderDays // ignore: cast_nullable_to_non_nullable
as int?,nextReminderAt: freezed == nextReminderAt ? _self.nextReminderAt : nextReminderAt // ignore: cast_nullable_to_non_nullable
as DateTime?,storedDueBack: freezed == storedDueBack ? _self.storedDueBack : storedDueBack // ignore: cast_nullable_to_non_nullable
as DateTime?,contact: freezed == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String?,returnNotes: freezed == returnNotes ? _self.returnNotes : returnNotes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeLendOutRequest {

 String? get contact;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get lentOn;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get dueBack; String? get conditionBefore; int? get depositMinor; String? get currency; String? get notes; int? get reminderDays;
/// Create a copy of WardrobeLendOutRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLendOutRequestCopyWith<WardrobeLendOutRequest> get copyWith => _$WardrobeLendOutRequestCopyWithImpl<WardrobeLendOutRequest>(this as WardrobeLendOutRequest, _$identity);

  /// Serializes this WardrobeLendOutRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLendOutRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLendOutRequest&&(identical(other.contact, _this.contact) || other.contact == _this.contact)&&(identical(other.lentOn, _this.lentOn) || other.lentOn == _this.lentOn)&&(identical(other.dueBack, _this.dueBack) || other.dueBack == _this.dueBack)&&(identical(other.conditionBefore, _this.conditionBefore) || other.conditionBefore == _this.conditionBefore)&&(identical(other.depositMinor, _this.depositMinor) || other.depositMinor == _this.depositMinor)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.reminderDays, _this.reminderDays) || other.reminderDays == _this.reminderDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLendOutRequest;
  return Object.hash(runtimeType,_this.contact,_this.lentOn,_this.dueBack,_this.conditionBefore,_this.depositMinor,_this.currency,_this.notes,_this.reminderDays);
}

@override
String toString() {
  final _this = this as WardrobeLendOutRequest;
  return 'WardrobeLendOutRequest(contact: ${_this.contact}, lentOn: ${_this.lentOn}, dueBack: ${_this.dueBack}, conditionBefore: ${_this.conditionBefore}, depositMinor: ${_this.depositMinor}, currency: ${_this.currency}, notes: ${_this.notes}, reminderDays: ${_this.reminderDays})';
}


}

/// @nodoc
abstract mixin class $WardrobeLendOutRequestCopyWith<$Res>  {
  factory $WardrobeLendOutRequestCopyWith(WardrobeLendOutRequest value, $Res Function(WardrobeLendOutRequest) _then) = _$WardrobeLendOutRequestCopyWithImpl;
@useResult
$Res call({
 String? contact,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? lentOn,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime dueBack, String? conditionBefore, int? depositMinor, String? currency, String? notes, int? reminderDays
});




}
/// @nodoc
class _$WardrobeLendOutRequestCopyWithImpl<$Res>
    implements $WardrobeLendOutRequestCopyWith<$Res> {
  _$WardrobeLendOutRequestCopyWithImpl(this._self, this._then);

  final WardrobeLendOutRequest _self;
  final $Res Function(WardrobeLendOutRequest) _then;

/// Create a copy of WardrobeLendOutRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contact = freezed,Object? lentOn = freezed,Object? dueBack = null,Object? conditionBefore = freezed,Object? depositMinor = freezed,Object? currency = freezed,Object? notes = freezed,Object? reminderDays = freezed,}) {
  return _then(WardrobeLendOutRequest(
contact: freezed == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String?,lentOn: freezed == lentOn ? _self.lentOn : lentOn // ignore: cast_nullable_to_non_nullable
as DateTime?,dueBack: null == dueBack ? _self.dueBack : dueBack // ignore: cast_nullable_to_non_nullable
as DateTime,conditionBefore: freezed == conditionBefore ? _self.conditionBefore : conditionBefore // ignore: cast_nullable_to_non_nullable
as String?,depositMinor: freezed == depositMinor ? _self.depositMinor : depositMinor // ignore: cast_nullable_to_non_nullable
as int?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,reminderDays: freezed == reminderDays ? _self.reminderDays : reminderDays // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeLendOutRequest].
extension WardrobeLendOutRequestPatterns on WardrobeLendOutRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLendOutRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLendOutRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLendOutRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLendOutRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLendOutRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLendOutRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? contact, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lentOn, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime dueBack,  String? conditionBefore,  int? depositMinor,  String? currency,  String? notes,  int? reminderDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeLendOutRequest() when $default != null:
return $default(_that.contact,_that.lentOn,_that.dueBack,_that.conditionBefore,_that.depositMinor,_that.currency,_that.notes,_that.reminderDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? contact, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lentOn, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime dueBack,  String? conditionBefore,  int? depositMinor,  String? currency,  String? notes,  int? reminderDays)  $default,) {final _that = this;
switch (_that) {
case _WardrobeLendOutRequest():
return $default(_that.contact,_that.lentOn,_that.dueBack,_that.conditionBefore,_that.depositMinor,_that.currency,_that.notes,_that.reminderDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? contact, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lentOn, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime dueBack,  String? conditionBefore,  int? depositMinor,  String? currency,  String? notes,  int? reminderDays)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeLendOutRequest() when $default != null:
return $default(_that.contact,_that.lentOn,_that.dueBack,_that.conditionBefore,_that.depositMinor,_that.currency,_that.notes,_that.reminderDays);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeLendOutRequest implements WardrobeLendOutRequest {
  const _WardrobeLendOutRequest({this.contact, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.lentOn, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.dueBack, this.conditionBefore, this.depositMinor, this.currency, this.notes, this.reminderDays});
  factory _WardrobeLendOutRequest.fromJson(Map<String, dynamic> json) => _$WardrobeLendOutRequestFromJson(json);

@override final  String? contact;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? lentOn;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime dueBack;
@override final  String? conditionBefore;
@override final  int? depositMinor;
@override final  String? currency;
@override final  String? notes;
@override final  int? reminderDays;

/// Create a copy of WardrobeLendOutRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLendOutRequestCopyWith<_WardrobeLendOutRequest> get copyWith => __$WardrobeLendOutRequestCopyWithImpl<_WardrobeLendOutRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLendOutRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLendOutRequest&&(identical(other.contact, contact) || other.contact == contact)&&(identical(other.lentOn, lentOn) || other.lentOn == lentOn)&&(identical(other.dueBack, dueBack) || other.dueBack == dueBack)&&(identical(other.conditionBefore, conditionBefore) || other.conditionBefore == conditionBefore)&&(identical(other.depositMinor, depositMinor) || other.depositMinor == depositMinor)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.reminderDays, reminderDays) || other.reminderDays == reminderDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,contact,lentOn,dueBack,conditionBefore,depositMinor,currency,notes,reminderDays);
}

@override
String toString() {
    return 'WardrobeLendOutRequest(contact: $contact, lentOn: $lentOn, dueBack: $dueBack, conditionBefore: $conditionBefore, depositMinor: $depositMinor, currency: $currency, notes: $notes, reminderDays: $reminderDays)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLendOutRequestCopyWith<$Res> implements $WardrobeLendOutRequestCopyWith<$Res> {
  factory _$WardrobeLendOutRequestCopyWith(_WardrobeLendOutRequest value, $Res Function(_WardrobeLendOutRequest) _then) = __$WardrobeLendOutRequestCopyWithImpl;
@override @useResult
$Res call({
 String? contact,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? lentOn,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime dueBack, String? conditionBefore, int? depositMinor, String? currency, String? notes, int? reminderDays
});




}
/// @nodoc
class __$WardrobeLendOutRequestCopyWithImpl<$Res>
    implements _$WardrobeLendOutRequestCopyWith<$Res> {
  __$WardrobeLendOutRequestCopyWithImpl(this._self, this._then);

  final _WardrobeLendOutRequest _self;
  final $Res Function(_WardrobeLendOutRequest) _then;

/// Create a copy of WardrobeLendOutRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contact = freezed,Object? lentOn = freezed,Object? dueBack = null,Object? conditionBefore = freezed,Object? depositMinor = freezed,Object? currency = freezed,Object? notes = freezed,Object? reminderDays = freezed,}) {
  return _then(_WardrobeLendOutRequest(
contact: freezed == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String?,lentOn: freezed == lentOn ? _self.lentOn : lentOn // ignore: cast_nullable_to_non_nullable
as DateTime?,dueBack: null == dueBack ? _self.dueBack : dueBack // ignore: cast_nullable_to_non_nullable
as DateTime,conditionBefore: freezed == conditionBefore ? _self.conditionBefore : conditionBefore // ignore: cast_nullable_to_non_nullable
as String?,depositMinor: freezed == depositMinor ? _self.depositMinor : depositMinor // ignore: cast_nullable_to_non_nullable
as int?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,reminderDays: freezed == reminderDays ? _self.reminderDays : reminderDays // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$WardrobeLendOutResponse {

 WardrobeLendingDetail get detail; String get hostRecordId;
/// Create a copy of WardrobeLendOutResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLendOutResponseCopyWith<WardrobeLendOutResponse> get copyWith => _$WardrobeLendOutResponseCopyWithImpl<WardrobeLendOutResponse>(this as WardrobeLendOutResponse, _$identity);

  /// Serializes this WardrobeLendOutResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLendOutResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLendOutResponse&&(identical(other.detail, _this.detail) || other.detail == _this.detail)&&(identical(other.hostRecordId, _this.hostRecordId) || other.hostRecordId == _this.hostRecordId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLendOutResponse;
  return Object.hash(runtimeType,_this.detail,_this.hostRecordId);
}

@override
String toString() {
  final _this = this as WardrobeLendOutResponse;
  return 'WardrobeLendOutResponse(detail: ${_this.detail}, hostRecordId: ${_this.hostRecordId})';
}


}

/// @nodoc
abstract mixin class $WardrobeLendOutResponseCopyWith<$Res>  {
  factory $WardrobeLendOutResponseCopyWith(WardrobeLendOutResponse value, $Res Function(WardrobeLendOutResponse) _then) = _$WardrobeLendOutResponseCopyWithImpl;
@useResult
$Res call({
 WardrobeLendingDetail detail, String hostRecordId
});


$WardrobeLendingDetailCopyWith<$Res> get detail;

}
/// @nodoc
class _$WardrobeLendOutResponseCopyWithImpl<$Res>
    implements $WardrobeLendOutResponseCopyWith<$Res> {
  _$WardrobeLendOutResponseCopyWithImpl(this._self, this._then);

  final WardrobeLendOutResponse _self;
  final $Res Function(WardrobeLendOutResponse) _then;

/// Create a copy of WardrobeLendOutResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? detail = null,Object? hostRecordId = null,}) {
  return _then(WardrobeLendOutResponse(
detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as WardrobeLendingDetail,hostRecordId: null == hostRecordId ? _self.hostRecordId : hostRecordId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of WardrobeLendOutResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeLendingDetailCopyWith<$Res> get detail {
  
  return $WardrobeLendingDetailCopyWith<$Res>(_self.detail, (value) {
    return _then(_self.copyWith(detail: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeLendOutResponse].
extension WardrobeLendOutResponsePatterns on WardrobeLendOutResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLendOutResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLendOutResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLendOutResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLendOutResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLendOutResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLendOutResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WardrobeLendingDetail detail,  String hostRecordId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeLendOutResponse() when $default != null:
return $default(_that.detail,_that.hostRecordId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WardrobeLendingDetail detail,  String hostRecordId)  $default,) {final _that = this;
switch (_that) {
case _WardrobeLendOutResponse():
return $default(_that.detail,_that.hostRecordId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WardrobeLendingDetail detail,  String hostRecordId)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeLendOutResponse() when $default != null:
return $default(_that.detail,_that.hostRecordId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeLendOutResponse implements WardrobeLendOutResponse {
  const _WardrobeLendOutResponse({required this.detail, required this.hostRecordId});
  factory _WardrobeLendOutResponse.fromJson(Map<String, dynamic> json) => _$WardrobeLendOutResponseFromJson(json);

@override final  WardrobeLendingDetail detail;
@override final  String hostRecordId;

/// Create a copy of WardrobeLendOutResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLendOutResponseCopyWith<_WardrobeLendOutResponse> get copyWith => __$WardrobeLendOutResponseCopyWithImpl<_WardrobeLendOutResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLendOutResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLendOutResponse&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.hostRecordId, hostRecordId) || other.hostRecordId == hostRecordId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,detail,hostRecordId);
}

@override
String toString() {
    return 'WardrobeLendOutResponse(detail: $detail, hostRecordId: $hostRecordId)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLendOutResponseCopyWith<$Res> implements $WardrobeLendOutResponseCopyWith<$Res> {
  factory _$WardrobeLendOutResponseCopyWith(_WardrobeLendOutResponse value, $Res Function(_WardrobeLendOutResponse) _then) = __$WardrobeLendOutResponseCopyWithImpl;
@override @useResult
$Res call({
 WardrobeLendingDetail detail, String hostRecordId
});


@override $WardrobeLendingDetailCopyWith<$Res> get detail;

}
/// @nodoc
class __$WardrobeLendOutResponseCopyWithImpl<$Res>
    implements _$WardrobeLendOutResponseCopyWith<$Res> {
  __$WardrobeLendOutResponseCopyWithImpl(this._self, this._then);

  final _WardrobeLendOutResponse _self;
  final $Res Function(_WardrobeLendOutResponse) _then;

/// Create a copy of WardrobeLendOutResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? detail = null,Object? hostRecordId = null,}) {
  return _then(_WardrobeLendOutResponse(
detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as WardrobeLendingDetail,hostRecordId: null == hostRecordId ? _self.hostRecordId : hostRecordId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of WardrobeLendOutResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeLendingDetailCopyWith<$Res> get detail {
  
  return $WardrobeLendingDetailCopyWith<$Res>(_self.detail, (value) {
    return _then(_self.copyWith(detail: value));
  });
}
}


/// @nodoc
mixin _$WardrobeLendReturnRequest {

 String get lendingDetailId; String get hostRecordId; String? get conditionAfter; String? get notes;
/// Create a copy of WardrobeLendReturnRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLendReturnRequestCopyWith<WardrobeLendReturnRequest> get copyWith => _$WardrobeLendReturnRequestCopyWithImpl<WardrobeLendReturnRequest>(this as WardrobeLendReturnRequest, _$identity);

  /// Serializes this WardrobeLendReturnRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLendReturnRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLendReturnRequest&&(identical(other.lendingDetailId, _this.lendingDetailId) || other.lendingDetailId == _this.lendingDetailId)&&(identical(other.hostRecordId, _this.hostRecordId) || other.hostRecordId == _this.hostRecordId)&&(identical(other.conditionAfter, _this.conditionAfter) || other.conditionAfter == _this.conditionAfter)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLendReturnRequest;
  return Object.hash(runtimeType,_this.lendingDetailId,_this.hostRecordId,_this.conditionAfter,_this.notes);
}

@override
String toString() {
  final _this = this as WardrobeLendReturnRequest;
  return 'WardrobeLendReturnRequest(lendingDetailId: ${_this.lendingDetailId}, hostRecordId: ${_this.hostRecordId}, conditionAfter: ${_this.conditionAfter}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $WardrobeLendReturnRequestCopyWith<$Res>  {
  factory $WardrobeLendReturnRequestCopyWith(WardrobeLendReturnRequest value, $Res Function(WardrobeLendReturnRequest) _then) = _$WardrobeLendReturnRequestCopyWithImpl;
@useResult
$Res call({
 String lendingDetailId, String hostRecordId, String? conditionAfter, String? notes
});




}
/// @nodoc
class _$WardrobeLendReturnRequestCopyWithImpl<$Res>
    implements $WardrobeLendReturnRequestCopyWith<$Res> {
  _$WardrobeLendReturnRequestCopyWithImpl(this._self, this._then);

  final WardrobeLendReturnRequest _self;
  final $Res Function(WardrobeLendReturnRequest) _then;

/// Create a copy of WardrobeLendReturnRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lendingDetailId = null,Object? hostRecordId = null,Object? conditionAfter = freezed,Object? notes = freezed,}) {
  return _then(WardrobeLendReturnRequest(
lendingDetailId: null == lendingDetailId ? _self.lendingDetailId : lendingDetailId // ignore: cast_nullable_to_non_nullable
as String,hostRecordId: null == hostRecordId ? _self.hostRecordId : hostRecordId // ignore: cast_nullable_to_non_nullable
as String,conditionAfter: freezed == conditionAfter ? _self.conditionAfter : conditionAfter // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeLendReturnRequest].
extension WardrobeLendReturnRequestPatterns on WardrobeLendReturnRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLendReturnRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLendReturnRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLendReturnRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLendReturnRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLendReturnRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLendReturnRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lendingDetailId,  String hostRecordId,  String? conditionAfter,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeLendReturnRequest() when $default != null:
return $default(_that.lendingDetailId,_that.hostRecordId,_that.conditionAfter,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lendingDetailId,  String hostRecordId,  String? conditionAfter,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _WardrobeLendReturnRequest():
return $default(_that.lendingDetailId,_that.hostRecordId,_that.conditionAfter,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lendingDetailId,  String hostRecordId,  String? conditionAfter,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeLendReturnRequest() when $default != null:
return $default(_that.lendingDetailId,_that.hostRecordId,_that.conditionAfter,_that.notes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeLendReturnRequest implements WardrobeLendReturnRequest {
  const _WardrobeLendReturnRequest({required this.lendingDetailId, required this.hostRecordId, this.conditionAfter, this.notes});
  factory _WardrobeLendReturnRequest.fromJson(Map<String, dynamic> json) => _$WardrobeLendReturnRequestFromJson(json);

@override final  String lendingDetailId;
@override final  String hostRecordId;
@override final  String? conditionAfter;
@override final  String? notes;

/// Create a copy of WardrobeLendReturnRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLendReturnRequestCopyWith<_WardrobeLendReturnRequest> get copyWith => __$WardrobeLendReturnRequestCopyWithImpl<_WardrobeLendReturnRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLendReturnRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLendReturnRequest&&(identical(other.lendingDetailId, lendingDetailId) || other.lendingDetailId == lendingDetailId)&&(identical(other.hostRecordId, hostRecordId) || other.hostRecordId == hostRecordId)&&(identical(other.conditionAfter, conditionAfter) || other.conditionAfter == conditionAfter)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lendingDetailId,hostRecordId,conditionAfter,notes);
}

@override
String toString() {
    return 'WardrobeLendReturnRequest(lendingDetailId: $lendingDetailId, hostRecordId: $hostRecordId, conditionAfter: $conditionAfter, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLendReturnRequestCopyWith<$Res> implements $WardrobeLendReturnRequestCopyWith<$Res> {
  factory _$WardrobeLendReturnRequestCopyWith(_WardrobeLendReturnRequest value, $Res Function(_WardrobeLendReturnRequest) _then) = __$WardrobeLendReturnRequestCopyWithImpl;
@override @useResult
$Res call({
 String lendingDetailId, String hostRecordId, String? conditionAfter, String? notes
});




}
/// @nodoc
class __$WardrobeLendReturnRequestCopyWithImpl<$Res>
    implements _$WardrobeLendReturnRequestCopyWith<$Res> {
  __$WardrobeLendReturnRequestCopyWithImpl(this._self, this._then);

  final _WardrobeLendReturnRequest _self;
  final $Res Function(_WardrobeLendReturnRequest) _then;

/// Create a copy of WardrobeLendReturnRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lendingDetailId = null,Object? hostRecordId = null,Object? conditionAfter = freezed,Object? notes = freezed,}) {
  return _then(_WardrobeLendReturnRequest(
lendingDetailId: null == lendingDetailId ? _self.lendingDetailId : lendingDetailId // ignore: cast_nullable_to_non_nullable
as String,hostRecordId: null == hostRecordId ? _self.hostRecordId : hostRecordId // ignore: cast_nullable_to_non_nullable
as String,conditionAfter: freezed == conditionAfter ? _self.conditionAfter : conditionAfter // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeActiveLendingsResponse {

 List<WardrobeLendingDetail> get lendings;
/// Create a copy of WardrobeActiveLendingsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeActiveLendingsResponseCopyWith<WardrobeActiveLendingsResponse> get copyWith => _$WardrobeActiveLendingsResponseCopyWithImpl<WardrobeActiveLendingsResponse>(this as WardrobeActiveLendingsResponse, _$identity);

  /// Serializes this WardrobeActiveLendingsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeActiveLendingsResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeActiveLendingsResponse&&const DeepCollectionEquality().equals(other.lendings, _this.lendings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeActiveLendingsResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.lendings));
}

@override
String toString() {
  final _this = this as WardrobeActiveLendingsResponse;
  return 'WardrobeActiveLendingsResponse(lendings: ${_this.lendings})';
}


}

/// @nodoc
abstract mixin class $WardrobeActiveLendingsResponseCopyWith<$Res>  {
  factory $WardrobeActiveLendingsResponseCopyWith(WardrobeActiveLendingsResponse value, $Res Function(WardrobeActiveLendingsResponse) _then) = _$WardrobeActiveLendingsResponseCopyWithImpl;
@useResult
$Res call({
 List<WardrobeLendingDetail> lendings
});




}
/// @nodoc
class _$WardrobeActiveLendingsResponseCopyWithImpl<$Res>
    implements $WardrobeActiveLendingsResponseCopyWith<$Res> {
  _$WardrobeActiveLendingsResponseCopyWithImpl(this._self, this._then);

  final WardrobeActiveLendingsResponse _self;
  final $Res Function(WardrobeActiveLendingsResponse) _then;

/// Create a copy of WardrobeActiveLendingsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lendings = null,}) {
  return _then(WardrobeActiveLendingsResponse(
lendings: null == lendings ? _self.lendings : lendings // ignore: cast_nullable_to_non_nullable
as List<WardrobeLendingDetail>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeActiveLendingsResponse].
extension WardrobeActiveLendingsResponsePatterns on WardrobeActiveLendingsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeActiveLendingsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeActiveLendingsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeActiveLendingsResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeActiveLendingsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeActiveLendingsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeActiveLendingsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobeLendingDetail> lendings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeActiveLendingsResponse() when $default != null:
return $default(_that.lendings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobeLendingDetail> lendings)  $default,) {final _that = this;
switch (_that) {
case _WardrobeActiveLendingsResponse():
return $default(_that.lendings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobeLendingDetail> lendings)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeActiveLendingsResponse() when $default != null:
return $default(_that.lendings);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeActiveLendingsResponse implements WardrobeActiveLendingsResponse {
  const _WardrobeActiveLendingsResponse({ List<WardrobeLendingDetail> lendings = const <WardrobeLendingDetail>[]}): _lendings = lendings;
  factory _WardrobeActiveLendingsResponse.fromJson(Map<String, dynamic> json) => _$WardrobeActiveLendingsResponseFromJson(json);

 final  List<WardrobeLendingDetail> _lendings;
@override@JsonKey() List<WardrobeLendingDetail> get lendings {
  if (_lendings is EqualUnmodifiableListView) return _lendings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lendings);
}


/// Create a copy of WardrobeActiveLendingsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeActiveLendingsResponseCopyWith<_WardrobeActiveLendingsResponse> get copyWith => __$WardrobeActiveLendingsResponseCopyWithImpl<_WardrobeActiveLendingsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeActiveLendingsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeActiveLendingsResponse&&const DeepCollectionEquality().equals(other.lendings, _lendings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_lendings));
}

@override
String toString() {
    return 'WardrobeActiveLendingsResponse(lendings: $lendings)';
}


}

/// @nodoc
abstract mixin class _$WardrobeActiveLendingsResponseCopyWith<$Res> implements $WardrobeActiveLendingsResponseCopyWith<$Res> {
  factory _$WardrobeActiveLendingsResponseCopyWith(_WardrobeActiveLendingsResponse value, $Res Function(_WardrobeActiveLendingsResponse) _then) = __$WardrobeActiveLendingsResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobeLendingDetail> lendings
});




}
/// @nodoc
class __$WardrobeActiveLendingsResponseCopyWithImpl<$Res>
    implements _$WardrobeActiveLendingsResponseCopyWith<$Res> {
  __$WardrobeActiveLendingsResponseCopyWithImpl(this._self, this._then);

  final _WardrobeActiveLendingsResponse _self;
  final $Res Function(_WardrobeActiveLendingsResponse) _then;

/// Create a copy of WardrobeActiveLendingsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lendings = null,}) {
  return _then(_WardrobeActiveLendingsResponse(
lendings: null == lendings ? _self._lendings : lendings // ignore: cast_nullable_to_non_nullable
as List<WardrobeLendingDetail>,
  ));
}


}


/// @nodoc
mixin _$WardrobeBorrowingRecord {

 String get id;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get createdAt;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get updatedAt; String get groupId; String get lenderName; String? get lenderContact;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get borrowedAt;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get dueBackAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get returnedAt; String get description; String? get serialOrPhotoUrl; String? get notes;
/// Create a copy of WardrobeBorrowingRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeBorrowingRecordCopyWith<WardrobeBorrowingRecord> get copyWith => _$WardrobeBorrowingRecordCopyWithImpl<WardrobeBorrowingRecord>(this as WardrobeBorrowingRecord, _$identity);

  /// Serializes this WardrobeBorrowingRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeBorrowingRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeBorrowingRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.lenderName, _this.lenderName) || other.lenderName == _this.lenderName)&&(identical(other.lenderContact, _this.lenderContact) || other.lenderContact == _this.lenderContact)&&(identical(other.borrowedAt, _this.borrowedAt) || other.borrowedAt == _this.borrowedAt)&&(identical(other.dueBackAt, _this.dueBackAt) || other.dueBackAt == _this.dueBackAt)&&(identical(other.returnedAt, _this.returnedAt) || other.returnedAt == _this.returnedAt)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.serialOrPhotoUrl, _this.serialOrPhotoUrl) || other.serialOrPhotoUrl == _this.serialOrPhotoUrl)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeBorrowingRecord;
  return Object.hash(runtimeType,_this.id,_this.createdAt,_this.updatedAt,_this.groupId,_this.lenderName,_this.lenderContact,_this.borrowedAt,_this.dueBackAt,_this.returnedAt,_this.description,_this.serialOrPhotoUrl,_this.notes);
}

@override
String toString() {
  final _this = this as WardrobeBorrowingRecord;
  return 'WardrobeBorrowingRecord(id: ${_this.id}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, groupId: ${_this.groupId}, lenderName: ${_this.lenderName}, lenderContact: ${_this.lenderContact}, borrowedAt: ${_this.borrowedAt}, dueBackAt: ${_this.dueBackAt}, returnedAt: ${_this.returnedAt}, description: ${_this.description}, serialOrPhotoUrl: ${_this.serialOrPhotoUrl}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $WardrobeBorrowingRecordCopyWith<$Res>  {
  factory $WardrobeBorrowingRecordCopyWith(WardrobeBorrowingRecord value, $Res Function(WardrobeBorrowingRecord) _then) = _$WardrobeBorrowingRecordCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt, String groupId, String lenderName, String? lenderContact,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime borrowedAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime dueBackAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? returnedAt, String description, String? serialOrPhotoUrl, String? notes
});




}
/// @nodoc
class _$WardrobeBorrowingRecordCopyWithImpl<$Res>
    implements $WardrobeBorrowingRecordCopyWith<$Res> {
  _$WardrobeBorrowingRecordCopyWithImpl(this._self, this._then);

  final WardrobeBorrowingRecord _self;
  final $Res Function(WardrobeBorrowingRecord) _then;

/// Create a copy of WardrobeBorrowingRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? groupId = null,Object? lenderName = null,Object? lenderContact = freezed,Object? borrowedAt = null,Object? dueBackAt = null,Object? returnedAt = freezed,Object? description = null,Object? serialOrPhotoUrl = freezed,Object? notes = freezed,}) {
  return _then(WardrobeBorrowingRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,lenderName: null == lenderName ? _self.lenderName : lenderName // ignore: cast_nullable_to_non_nullable
as String,lenderContact: freezed == lenderContact ? _self.lenderContact : lenderContact // ignore: cast_nullable_to_non_nullable
as String?,borrowedAt: null == borrowedAt ? _self.borrowedAt : borrowedAt // ignore: cast_nullable_to_non_nullable
as DateTime,dueBackAt: null == dueBackAt ? _self.dueBackAt : dueBackAt // ignore: cast_nullable_to_non_nullable
as DateTime,returnedAt: freezed == returnedAt ? _self.returnedAt : returnedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,serialOrPhotoUrl: freezed == serialOrPhotoUrl ? _self.serialOrPhotoUrl : serialOrPhotoUrl // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeBorrowingRecord].
extension WardrobeBorrowingRecordPatterns on WardrobeBorrowingRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeBorrowingRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeBorrowingRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeBorrowingRecord value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeBorrowingRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeBorrowingRecord value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeBorrowingRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt,  String groupId,  String lenderName,  String? lenderContact, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime borrowedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime dueBackAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? returnedAt,  String description,  String? serialOrPhotoUrl,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeBorrowingRecord() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.groupId,_that.lenderName,_that.lenderContact,_that.borrowedAt,_that.dueBackAt,_that.returnedAt,_that.description,_that.serialOrPhotoUrl,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt,  String groupId,  String lenderName,  String? lenderContact, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime borrowedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime dueBackAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? returnedAt,  String description,  String? serialOrPhotoUrl,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _WardrobeBorrowingRecord():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.groupId,_that.lenderName,_that.lenderContact,_that.borrowedAt,_that.dueBackAt,_that.returnedAt,_that.description,_that.serialOrPhotoUrl,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime updatedAt,  String groupId,  String lenderName,  String? lenderContact, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime borrowedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime dueBackAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? returnedAt,  String description,  String? serialOrPhotoUrl,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeBorrowingRecord() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.groupId,_that.lenderName,_that.lenderContact,_that.borrowedAt,_that.dueBackAt,_that.returnedAt,_that.description,_that.serialOrPhotoUrl,_that.notes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeBorrowingRecord implements WardrobeBorrowingRecord {
  const _WardrobeBorrowingRecord({required this.id, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.createdAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.updatedAt, required this.groupId, required this.lenderName, this.lenderContact, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.borrowedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.dueBackAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.returnedAt, required this.description, this.serialOrPhotoUrl, this.notes});
  factory _WardrobeBorrowingRecord.fromJson(Map<String, dynamic> json) => _$WardrobeBorrowingRecordFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime createdAt;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime updatedAt;
@override final  String groupId;
@override final  String lenderName;
@override final  String? lenderContact;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime borrowedAt;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime dueBackAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? returnedAt;
@override final  String description;
@override final  String? serialOrPhotoUrl;
@override final  String? notes;

/// Create a copy of WardrobeBorrowingRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeBorrowingRecordCopyWith<_WardrobeBorrowingRecord> get copyWith => __$WardrobeBorrowingRecordCopyWithImpl<_WardrobeBorrowingRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeBorrowingRecordToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeBorrowingRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.lenderName, lenderName) || other.lenderName == lenderName)&&(identical(other.lenderContact, lenderContact) || other.lenderContact == lenderContact)&&(identical(other.borrowedAt, borrowedAt) || other.borrowedAt == borrowedAt)&&(identical(other.dueBackAt, dueBackAt) || other.dueBackAt == dueBackAt)&&(identical(other.returnedAt, returnedAt) || other.returnedAt == returnedAt)&&(identical(other.description, description) || other.description == description)&&(identical(other.serialOrPhotoUrl, serialOrPhotoUrl) || other.serialOrPhotoUrl == serialOrPhotoUrl)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,createdAt,updatedAt,groupId,lenderName,lenderContact,borrowedAt,dueBackAt,returnedAt,description,serialOrPhotoUrl,notes);
}

@override
String toString() {
    return 'WardrobeBorrowingRecord(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, groupId: $groupId, lenderName: $lenderName, lenderContact: $lenderContact, borrowedAt: $borrowedAt, dueBackAt: $dueBackAt, returnedAt: $returnedAt, description: $description, serialOrPhotoUrl: $serialOrPhotoUrl, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$WardrobeBorrowingRecordCopyWith<$Res> implements $WardrobeBorrowingRecordCopyWith<$Res> {
  factory _$WardrobeBorrowingRecordCopyWith(_WardrobeBorrowingRecord value, $Res Function(_WardrobeBorrowingRecord) _then) = __$WardrobeBorrowingRecordCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime updatedAt, String groupId, String lenderName, String? lenderContact,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime borrowedAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime dueBackAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? returnedAt, String description, String? serialOrPhotoUrl, String? notes
});




}
/// @nodoc
class __$WardrobeBorrowingRecordCopyWithImpl<$Res>
    implements _$WardrobeBorrowingRecordCopyWith<$Res> {
  __$WardrobeBorrowingRecordCopyWithImpl(this._self, this._then);

  final _WardrobeBorrowingRecord _self;
  final $Res Function(_WardrobeBorrowingRecord) _then;

/// Create a copy of WardrobeBorrowingRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? groupId = null,Object? lenderName = null,Object? lenderContact = freezed,Object? borrowedAt = null,Object? dueBackAt = null,Object? returnedAt = freezed,Object? description = null,Object? serialOrPhotoUrl = freezed,Object? notes = freezed,}) {
  return _then(_WardrobeBorrowingRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,lenderName: null == lenderName ? _self.lenderName : lenderName // ignore: cast_nullable_to_non_nullable
as String,lenderContact: freezed == lenderContact ? _self.lenderContact : lenderContact // ignore: cast_nullable_to_non_nullable
as String?,borrowedAt: null == borrowedAt ? _self.borrowedAt : borrowedAt // ignore: cast_nullable_to_non_nullable
as DateTime,dueBackAt: null == dueBackAt ? _self.dueBackAt : dueBackAt // ignore: cast_nullable_to_non_nullable
as DateTime,returnedAt: freezed == returnedAt ? _self.returnedAt : returnedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,serialOrPhotoUrl: freezed == serialOrPhotoUrl ? _self.serialOrPhotoUrl : serialOrPhotoUrl // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeBorrowRequest {

 String get lenderName; String? get lenderContact;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get borrowedAt;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get dueBackAt; String get description; String? get serialOrPhotoUrl; String? get notes;
/// Create a copy of WardrobeBorrowRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeBorrowRequestCopyWith<WardrobeBorrowRequest> get copyWith => _$WardrobeBorrowRequestCopyWithImpl<WardrobeBorrowRequest>(this as WardrobeBorrowRequest, _$identity);

  /// Serializes this WardrobeBorrowRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeBorrowRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeBorrowRequest&&(identical(other.lenderName, _this.lenderName) || other.lenderName == _this.lenderName)&&(identical(other.lenderContact, _this.lenderContact) || other.lenderContact == _this.lenderContact)&&(identical(other.borrowedAt, _this.borrowedAt) || other.borrowedAt == _this.borrowedAt)&&(identical(other.dueBackAt, _this.dueBackAt) || other.dueBackAt == _this.dueBackAt)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.serialOrPhotoUrl, _this.serialOrPhotoUrl) || other.serialOrPhotoUrl == _this.serialOrPhotoUrl)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeBorrowRequest;
  return Object.hash(runtimeType,_this.lenderName,_this.lenderContact,_this.borrowedAt,_this.dueBackAt,_this.description,_this.serialOrPhotoUrl,_this.notes);
}

@override
String toString() {
  final _this = this as WardrobeBorrowRequest;
  return 'WardrobeBorrowRequest(lenderName: ${_this.lenderName}, lenderContact: ${_this.lenderContact}, borrowedAt: ${_this.borrowedAt}, dueBackAt: ${_this.dueBackAt}, description: ${_this.description}, serialOrPhotoUrl: ${_this.serialOrPhotoUrl}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $WardrobeBorrowRequestCopyWith<$Res>  {
  factory $WardrobeBorrowRequestCopyWith(WardrobeBorrowRequest value, $Res Function(WardrobeBorrowRequest) _then) = _$WardrobeBorrowRequestCopyWithImpl;
@useResult
$Res call({
 String lenderName, String? lenderContact,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? borrowedAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime dueBackAt, String description, String? serialOrPhotoUrl, String? notes
});




}
/// @nodoc
class _$WardrobeBorrowRequestCopyWithImpl<$Res>
    implements $WardrobeBorrowRequestCopyWith<$Res> {
  _$WardrobeBorrowRequestCopyWithImpl(this._self, this._then);

  final WardrobeBorrowRequest _self;
  final $Res Function(WardrobeBorrowRequest) _then;

/// Create a copy of WardrobeBorrowRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lenderName = null,Object? lenderContact = freezed,Object? borrowedAt = freezed,Object? dueBackAt = null,Object? description = null,Object? serialOrPhotoUrl = freezed,Object? notes = freezed,}) {
  return _then(WardrobeBorrowRequest(
lenderName: null == lenderName ? _self.lenderName : lenderName // ignore: cast_nullable_to_non_nullable
as String,lenderContact: freezed == lenderContact ? _self.lenderContact : lenderContact // ignore: cast_nullable_to_non_nullable
as String?,borrowedAt: freezed == borrowedAt ? _self.borrowedAt : borrowedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,dueBackAt: null == dueBackAt ? _self.dueBackAt : dueBackAt // ignore: cast_nullable_to_non_nullable
as DateTime,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,serialOrPhotoUrl: freezed == serialOrPhotoUrl ? _self.serialOrPhotoUrl : serialOrPhotoUrl // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeBorrowRequest].
extension WardrobeBorrowRequestPatterns on WardrobeBorrowRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeBorrowRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeBorrowRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeBorrowRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeBorrowRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeBorrowRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeBorrowRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lenderName,  String? lenderContact, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? borrowedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime dueBackAt,  String description,  String? serialOrPhotoUrl,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeBorrowRequest() when $default != null:
return $default(_that.lenderName,_that.lenderContact,_that.borrowedAt,_that.dueBackAt,_that.description,_that.serialOrPhotoUrl,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lenderName,  String? lenderContact, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? borrowedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime dueBackAt,  String description,  String? serialOrPhotoUrl,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _WardrobeBorrowRequest():
return $default(_that.lenderName,_that.lenderContact,_that.borrowedAt,_that.dueBackAt,_that.description,_that.serialOrPhotoUrl,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lenderName,  String? lenderContact, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? borrowedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime dueBackAt,  String description,  String? serialOrPhotoUrl,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeBorrowRequest() when $default != null:
return $default(_that.lenderName,_that.lenderContact,_that.borrowedAt,_that.dueBackAt,_that.description,_that.serialOrPhotoUrl,_that.notes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeBorrowRequest implements WardrobeBorrowRequest {
  const _WardrobeBorrowRequest({required this.lenderName, this.lenderContact, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.borrowedAt, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.dueBackAt, required this.description, this.serialOrPhotoUrl, this.notes});
  factory _WardrobeBorrowRequest.fromJson(Map<String, dynamic> json) => _$WardrobeBorrowRequestFromJson(json);

@override final  String lenderName;
@override final  String? lenderContact;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? borrowedAt;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime dueBackAt;
@override final  String description;
@override final  String? serialOrPhotoUrl;
@override final  String? notes;

/// Create a copy of WardrobeBorrowRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeBorrowRequestCopyWith<_WardrobeBorrowRequest> get copyWith => __$WardrobeBorrowRequestCopyWithImpl<_WardrobeBorrowRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeBorrowRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeBorrowRequest&&(identical(other.lenderName, lenderName) || other.lenderName == lenderName)&&(identical(other.lenderContact, lenderContact) || other.lenderContact == lenderContact)&&(identical(other.borrowedAt, borrowedAt) || other.borrowedAt == borrowedAt)&&(identical(other.dueBackAt, dueBackAt) || other.dueBackAt == dueBackAt)&&(identical(other.description, description) || other.description == description)&&(identical(other.serialOrPhotoUrl, serialOrPhotoUrl) || other.serialOrPhotoUrl == serialOrPhotoUrl)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lenderName,lenderContact,borrowedAt,dueBackAt,description,serialOrPhotoUrl,notes);
}

@override
String toString() {
    return 'WardrobeBorrowRequest(lenderName: $lenderName, lenderContact: $lenderContact, borrowedAt: $borrowedAt, dueBackAt: $dueBackAt, description: $description, serialOrPhotoUrl: $serialOrPhotoUrl, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$WardrobeBorrowRequestCopyWith<$Res> implements $WardrobeBorrowRequestCopyWith<$Res> {
  factory _$WardrobeBorrowRequestCopyWith(_WardrobeBorrowRequest value, $Res Function(_WardrobeBorrowRequest) _then) = __$WardrobeBorrowRequestCopyWithImpl;
@override @useResult
$Res call({
 String lenderName, String? lenderContact,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? borrowedAt,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime dueBackAt, String description, String? serialOrPhotoUrl, String? notes
});




}
/// @nodoc
class __$WardrobeBorrowRequestCopyWithImpl<$Res>
    implements _$WardrobeBorrowRequestCopyWith<$Res> {
  __$WardrobeBorrowRequestCopyWithImpl(this._self, this._then);

  final _WardrobeBorrowRequest _self;
  final $Res Function(_WardrobeBorrowRequest) _then;

/// Create a copy of WardrobeBorrowRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lenderName = null,Object? lenderContact = freezed,Object? borrowedAt = freezed,Object? dueBackAt = null,Object? description = null,Object? serialOrPhotoUrl = freezed,Object? notes = freezed,}) {
  return _then(_WardrobeBorrowRequest(
lenderName: null == lenderName ? _self.lenderName : lenderName // ignore: cast_nullable_to_non_nullable
as String,lenderContact: freezed == lenderContact ? _self.lenderContact : lenderContact // ignore: cast_nullable_to_non_nullable
as String?,borrowedAt: freezed == borrowedAt ? _self.borrowedAt : borrowedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,dueBackAt: null == dueBackAt ? _self.dueBackAt : dueBackAt // ignore: cast_nullable_to_non_nullable
as DateTime,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,serialOrPhotoUrl: freezed == serialOrPhotoUrl ? _self.serialOrPhotoUrl : serialOrPhotoUrl // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeBorrowReturnRequest {

@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get returnedAt;
/// Create a copy of WardrobeBorrowReturnRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeBorrowReturnRequestCopyWith<WardrobeBorrowReturnRequest> get copyWith => _$WardrobeBorrowReturnRequestCopyWithImpl<WardrobeBorrowReturnRequest>(this as WardrobeBorrowReturnRequest, _$identity);

  /// Serializes this WardrobeBorrowReturnRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeBorrowReturnRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeBorrowReturnRequest&&(identical(other.returnedAt, _this.returnedAt) || other.returnedAt == _this.returnedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeBorrowReturnRequest;
  return Object.hash(runtimeType,_this.returnedAt);
}

@override
String toString() {
  final _this = this as WardrobeBorrowReturnRequest;
  return 'WardrobeBorrowReturnRequest(returnedAt: ${_this.returnedAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeBorrowReturnRequestCopyWith<$Res>  {
  factory $WardrobeBorrowReturnRequestCopyWith(WardrobeBorrowReturnRequest value, $Res Function(WardrobeBorrowReturnRequest) _then) = _$WardrobeBorrowReturnRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? returnedAt
});




}
/// @nodoc
class _$WardrobeBorrowReturnRequestCopyWithImpl<$Res>
    implements $WardrobeBorrowReturnRequestCopyWith<$Res> {
  _$WardrobeBorrowReturnRequestCopyWithImpl(this._self, this._then);

  final WardrobeBorrowReturnRequest _self;
  final $Res Function(WardrobeBorrowReturnRequest) _then;

/// Create a copy of WardrobeBorrowReturnRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? returnedAt = freezed,}) {
  return _then(WardrobeBorrowReturnRequest(
returnedAt: freezed == returnedAt ? _self.returnedAt : returnedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeBorrowReturnRequest].
extension WardrobeBorrowReturnRequestPatterns on WardrobeBorrowReturnRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeBorrowReturnRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeBorrowReturnRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeBorrowReturnRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeBorrowReturnRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeBorrowReturnRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeBorrowReturnRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? returnedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeBorrowReturnRequest() when $default != null:
return $default(_that.returnedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? returnedAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeBorrowReturnRequest():
return $default(_that.returnedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? returnedAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeBorrowReturnRequest() when $default != null:
return $default(_that.returnedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeBorrowReturnRequest implements WardrobeBorrowReturnRequest {
  const _WardrobeBorrowReturnRequest({@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.returnedAt});
  factory _WardrobeBorrowReturnRequest.fromJson(Map<String, dynamic> json) => _$WardrobeBorrowReturnRequestFromJson(json);

@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? returnedAt;

/// Create a copy of WardrobeBorrowReturnRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeBorrowReturnRequestCopyWith<_WardrobeBorrowReturnRequest> get copyWith => __$WardrobeBorrowReturnRequestCopyWithImpl<_WardrobeBorrowReturnRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeBorrowReturnRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeBorrowReturnRequest&&(identical(other.returnedAt, returnedAt) || other.returnedAt == returnedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,returnedAt);
}

@override
String toString() {
    return 'WardrobeBorrowReturnRequest(returnedAt: $returnedAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeBorrowReturnRequestCopyWith<$Res> implements $WardrobeBorrowReturnRequestCopyWith<$Res> {
  factory _$WardrobeBorrowReturnRequestCopyWith(_WardrobeBorrowReturnRequest value, $Res Function(_WardrobeBorrowReturnRequest) _then) = __$WardrobeBorrowReturnRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? returnedAt
});




}
/// @nodoc
class __$WardrobeBorrowReturnRequestCopyWithImpl<$Res>
    implements _$WardrobeBorrowReturnRequestCopyWith<$Res> {
  __$WardrobeBorrowReturnRequestCopyWithImpl(this._self, this._then);

  final _WardrobeBorrowReturnRequest _self;
  final $Res Function(_WardrobeBorrowReturnRequest) _then;

/// Create a copy of WardrobeBorrowReturnRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? returnedAt = freezed,}) {
  return _then(_WardrobeBorrowReturnRequest(
returnedAt: freezed == returnedAt ? _self.returnedAt : returnedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$WardrobeActiveBorrowingResponse {

 List<WardrobeBorrowingRecord> get borrowed;
/// Create a copy of WardrobeActiveBorrowingResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeActiveBorrowingResponseCopyWith<WardrobeActiveBorrowingResponse> get copyWith => _$WardrobeActiveBorrowingResponseCopyWithImpl<WardrobeActiveBorrowingResponse>(this as WardrobeActiveBorrowingResponse, _$identity);

  /// Serializes this WardrobeActiveBorrowingResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeActiveBorrowingResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeActiveBorrowingResponse&&const DeepCollectionEquality().equals(other.borrowed, _this.borrowed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeActiveBorrowingResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.borrowed));
}

@override
String toString() {
  final _this = this as WardrobeActiveBorrowingResponse;
  return 'WardrobeActiveBorrowingResponse(borrowed: ${_this.borrowed})';
}


}

/// @nodoc
abstract mixin class $WardrobeActiveBorrowingResponseCopyWith<$Res>  {
  factory $WardrobeActiveBorrowingResponseCopyWith(WardrobeActiveBorrowingResponse value, $Res Function(WardrobeActiveBorrowingResponse) _then) = _$WardrobeActiveBorrowingResponseCopyWithImpl;
@useResult
$Res call({
 List<WardrobeBorrowingRecord> borrowed
});




}
/// @nodoc
class _$WardrobeActiveBorrowingResponseCopyWithImpl<$Res>
    implements $WardrobeActiveBorrowingResponseCopyWith<$Res> {
  _$WardrobeActiveBorrowingResponseCopyWithImpl(this._self, this._then);

  final WardrobeActiveBorrowingResponse _self;
  final $Res Function(WardrobeActiveBorrowingResponse) _then;

/// Create a copy of WardrobeActiveBorrowingResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? borrowed = null,}) {
  return _then(WardrobeActiveBorrowingResponse(
borrowed: null == borrowed ? _self.borrowed : borrowed // ignore: cast_nullable_to_non_nullable
as List<WardrobeBorrowingRecord>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeActiveBorrowingResponse].
extension WardrobeActiveBorrowingResponsePatterns on WardrobeActiveBorrowingResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeActiveBorrowingResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeActiveBorrowingResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeActiveBorrowingResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeActiveBorrowingResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeActiveBorrowingResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeActiveBorrowingResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobeBorrowingRecord> borrowed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeActiveBorrowingResponse() when $default != null:
return $default(_that.borrowed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobeBorrowingRecord> borrowed)  $default,) {final _that = this;
switch (_that) {
case _WardrobeActiveBorrowingResponse():
return $default(_that.borrowed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobeBorrowingRecord> borrowed)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeActiveBorrowingResponse() when $default != null:
return $default(_that.borrowed);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeActiveBorrowingResponse implements WardrobeActiveBorrowingResponse {
  const _WardrobeActiveBorrowingResponse({ List<WardrobeBorrowingRecord> borrowed = const <WardrobeBorrowingRecord>[]}): _borrowed = borrowed;
  factory _WardrobeActiveBorrowingResponse.fromJson(Map<String, dynamic> json) => _$WardrobeActiveBorrowingResponseFromJson(json);

 final  List<WardrobeBorrowingRecord> _borrowed;
@override@JsonKey() List<WardrobeBorrowingRecord> get borrowed {
  if (_borrowed is EqualUnmodifiableListView) return _borrowed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_borrowed);
}


/// Create a copy of WardrobeActiveBorrowingResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeActiveBorrowingResponseCopyWith<_WardrobeActiveBorrowingResponse> get copyWith => __$WardrobeActiveBorrowingResponseCopyWithImpl<_WardrobeActiveBorrowingResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeActiveBorrowingResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeActiveBorrowingResponse&&const DeepCollectionEquality().equals(other.borrowed, _borrowed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_borrowed));
}

@override
String toString() {
    return 'WardrobeActiveBorrowingResponse(borrowed: $borrowed)';
}


}

/// @nodoc
abstract mixin class _$WardrobeActiveBorrowingResponseCopyWith<$Res> implements $WardrobeActiveBorrowingResponseCopyWith<$Res> {
  factory _$WardrobeActiveBorrowingResponseCopyWith(_WardrobeActiveBorrowingResponse value, $Res Function(_WardrobeActiveBorrowingResponse) _then) = __$WardrobeActiveBorrowingResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobeBorrowingRecord> borrowed
});




}
/// @nodoc
class __$WardrobeActiveBorrowingResponseCopyWithImpl<$Res>
    implements _$WardrobeActiveBorrowingResponseCopyWith<$Res> {
  __$WardrobeActiveBorrowingResponseCopyWithImpl(this._self, this._then);

  final _WardrobeActiveBorrowingResponse _self;
  final $Res Function(_WardrobeActiveBorrowingResponse) _then;

/// Create a copy of WardrobeActiveBorrowingResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? borrowed = null,}) {
  return _then(_WardrobeActiveBorrowingResponse(
borrowed: null == borrowed ? _self._borrowed : borrowed // ignore: cast_nullable_to_non_nullable
as List<WardrobeBorrowingRecord>,
  ));
}


}

// dart format on
