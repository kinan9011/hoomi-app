// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'utilities_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MeterCreate {

 String get name; MeterType get type; String get unit; String get icon; String? get meterNumber; String get notes; bool get active; bool get sumDevices;
/// Create a copy of MeterCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterCreateCopyWith<MeterCreate> get copyWith => _$MeterCreateCopyWithImpl<MeterCreate>(this as MeterCreate, _$identity);

  /// Serializes this MeterCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.meterNumber, _this.meterNumber) || other.meterNumber == _this.meterNumber)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.sumDevices, _this.sumDevices) || other.sumDevices == _this.sumDevices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterCreate;
  return Object.hash(runtimeType,_this.name,_this.type,_this.unit,_this.icon,_this.meterNumber,_this.notes,_this.active,_this.sumDevices);
}

@override
String toString() {
  final _this = this as MeterCreate;
  return 'MeterCreate(name: ${_this.name}, type: ${_this.type}, unit: ${_this.unit}, icon: ${_this.icon}, meterNumber: ${_this.meterNumber}, notes: ${_this.notes}, active: ${_this.active}, sumDevices: ${_this.sumDevices})';
}


}

/// @nodoc
abstract mixin class $MeterCreateCopyWith<$Res>  {
  factory $MeterCreateCopyWith(MeterCreate value, $Res Function(MeterCreate) _then) = _$MeterCreateCopyWithImpl;
@useResult
$Res call({
 String name, MeterType type, String unit, String icon, String? meterNumber, String notes, bool active, bool sumDevices
});




}
/// @nodoc
class _$MeterCreateCopyWithImpl<$Res>
    implements $MeterCreateCopyWith<$Res> {
  _$MeterCreateCopyWithImpl(this._self, this._then);

  final MeterCreate _self;
  final $Res Function(MeterCreate) _then;

/// Create a copy of MeterCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? type = null,Object? unit = null,Object? icon = null,Object? meterNumber = freezed,Object? notes = null,Object? active = null,Object? sumDevices = null,}) {
  return _then(MeterCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MeterType,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,meterNumber: freezed == meterNumber ? _self.meterNumber : meterNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,sumDevices: null == sumDevices ? _self.sumDevices : sumDevices // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterCreate].
extension MeterCreatePatterns on MeterCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterCreate value)  $default,){
final _that = this;
switch (_that) {
case _MeterCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterCreate value)?  $default,){
final _that = this;
switch (_that) {
case _MeterCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  MeterType type,  String unit,  String icon,  String? meterNumber,  String notes,  bool active,  bool sumDevices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterCreate() when $default != null:
return $default(_that.name,_that.type,_that.unit,_that.icon,_that.meterNumber,_that.notes,_that.active,_that.sumDevices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  MeterType type,  String unit,  String icon,  String? meterNumber,  String notes,  bool active,  bool sumDevices)  $default,) {final _that = this;
switch (_that) {
case _MeterCreate():
return $default(_that.name,_that.type,_that.unit,_that.icon,_that.meterNumber,_that.notes,_that.active,_that.sumDevices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  MeterType type,  String unit,  String icon,  String? meterNumber,  String notes,  bool active,  bool sumDevices)?  $default,) {final _that = this;
switch (_that) {
case _MeterCreate() when $default != null:
return $default(_that.name,_that.type,_that.unit,_that.icon,_that.meterNumber,_that.notes,_that.active,_that.sumDevices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterCreate implements MeterCreate {
  const _MeterCreate({required this.name, required this.type, required this.unit, this.icon = 'bolt', this.meterNumber, this.notes = '', this.active = true, this.sumDevices = false});
  factory _MeterCreate.fromJson(Map<String, dynamic> json) => _$MeterCreateFromJson(json);

@override final  String name;
@override final  MeterType type;
@override final  String unit;
@override@JsonKey() final  String icon;
@override final  String? meterNumber;
@override@JsonKey() final  String notes;
@override@JsonKey() final  bool active;
@override@JsonKey() final  bool sumDevices;

/// Create a copy of MeterCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterCreateCopyWith<_MeterCreate> get copyWith => __$MeterCreateCopyWithImpl<_MeterCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.meterNumber, meterNumber) || other.meterNumber == meterNumber)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.active, active) || other.active == active)&&(identical(other.sumDevices, sumDevices) || other.sumDevices == sumDevices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,type,unit,icon,meterNumber,notes,active,sumDevices);
}

@override
String toString() {
    return 'MeterCreate(name: $name, type: $type, unit: $unit, icon: $icon, meterNumber: $meterNumber, notes: $notes, active: $active, sumDevices: $sumDevices)';
}


}

/// @nodoc
abstract mixin class _$MeterCreateCopyWith<$Res> implements $MeterCreateCopyWith<$Res> {
  factory _$MeterCreateCopyWith(_MeterCreate value, $Res Function(_MeterCreate) _then) = __$MeterCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, MeterType type, String unit, String icon, String? meterNumber, String notes, bool active, bool sumDevices
});




}
/// @nodoc
class __$MeterCreateCopyWithImpl<$Res>
    implements _$MeterCreateCopyWith<$Res> {
  __$MeterCreateCopyWithImpl(this._self, this._then);

  final _MeterCreate _self;
  final $Res Function(_MeterCreate) _then;

/// Create a copy of MeterCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? type = null,Object? unit = null,Object? icon = null,Object? meterNumber = freezed,Object? notes = null,Object? active = null,Object? sumDevices = null,}) {
  return _then(_MeterCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MeterType,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,meterNumber: freezed == meterNumber ? _self.meterNumber : meterNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,sumDevices: null == sumDevices ? _self.sumDevices : sumDevices // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MeterUpdate {

 String? get name; MeterType? get type; String? get unit; String? get icon; String? get meterNumber; String? get notes; bool? get active; bool? get sumDevices;
/// Create a copy of MeterUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterUpdateCopyWith<MeterUpdate> get copyWith => _$MeterUpdateCopyWithImpl<MeterUpdate>(this as MeterUpdate, _$identity);

  /// Serializes this MeterUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.meterNumber, _this.meterNumber) || other.meterNumber == _this.meterNumber)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.sumDevices, _this.sumDevices) || other.sumDevices == _this.sumDevices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterUpdate;
  return Object.hash(runtimeType,_this.name,_this.type,_this.unit,_this.icon,_this.meterNumber,_this.notes,_this.active,_this.sumDevices);
}

@override
String toString() {
  final _this = this as MeterUpdate;
  return 'MeterUpdate(name: ${_this.name}, type: ${_this.type}, unit: ${_this.unit}, icon: ${_this.icon}, meterNumber: ${_this.meterNumber}, notes: ${_this.notes}, active: ${_this.active}, sumDevices: ${_this.sumDevices})';
}


}

/// @nodoc
abstract mixin class $MeterUpdateCopyWith<$Res>  {
  factory $MeterUpdateCopyWith(MeterUpdate value, $Res Function(MeterUpdate) _then) = _$MeterUpdateCopyWithImpl;
@useResult
$Res call({
 String? name, MeterType? type, String? unit, String? icon, String? meterNumber, String? notes, bool? active, bool? sumDevices
});




}
/// @nodoc
class _$MeterUpdateCopyWithImpl<$Res>
    implements $MeterUpdateCopyWith<$Res> {
  _$MeterUpdateCopyWithImpl(this._self, this._then);

  final MeterUpdate _self;
  final $Res Function(MeterUpdate) _then;

/// Create a copy of MeterUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? type = freezed,Object? unit = freezed,Object? icon = freezed,Object? meterNumber = freezed,Object? notes = freezed,Object? active = freezed,Object? sumDevices = freezed,}) {
  return _then(MeterUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MeterType?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,meterNumber: freezed == meterNumber ? _self.meterNumber : meterNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,sumDevices: freezed == sumDevices ? _self.sumDevices : sumDevices // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterUpdate].
extension MeterUpdatePatterns on MeterUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterUpdate value)  $default,){
final _that = this;
switch (_that) {
case _MeterUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _MeterUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  MeterType? type,  String? unit,  String? icon,  String? meterNumber,  String? notes,  bool? active,  bool? sumDevices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterUpdate() when $default != null:
return $default(_that.name,_that.type,_that.unit,_that.icon,_that.meterNumber,_that.notes,_that.active,_that.sumDevices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  MeterType? type,  String? unit,  String? icon,  String? meterNumber,  String? notes,  bool? active,  bool? sumDevices)  $default,) {final _that = this;
switch (_that) {
case _MeterUpdate():
return $default(_that.name,_that.type,_that.unit,_that.icon,_that.meterNumber,_that.notes,_that.active,_that.sumDevices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  MeterType? type,  String? unit,  String? icon,  String? meterNumber,  String? notes,  bool? active,  bool? sumDevices)?  $default,) {final _that = this;
switch (_that) {
case _MeterUpdate() when $default != null:
return $default(_that.name,_that.type,_that.unit,_that.icon,_that.meterNumber,_that.notes,_that.active,_that.sumDevices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterUpdate implements MeterUpdate {
  const _MeterUpdate({this.name, this.type, this.unit, this.icon, this.meterNumber, this.notes, this.active, this.sumDevices});
  factory _MeterUpdate.fromJson(Map<String, dynamic> json) => _$MeterUpdateFromJson(json);

@override final  String? name;
@override final  MeterType? type;
@override final  String? unit;
@override final  String? icon;
@override final  String? meterNumber;
@override final  String? notes;
@override final  bool? active;
@override final  bool? sumDevices;

/// Create a copy of MeterUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterUpdateCopyWith<_MeterUpdate> get copyWith => __$MeterUpdateCopyWithImpl<_MeterUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.meterNumber, meterNumber) || other.meterNumber == meterNumber)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.active, active) || other.active == active)&&(identical(other.sumDevices, sumDevices) || other.sumDevices == sumDevices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,type,unit,icon,meterNumber,notes,active,sumDevices);
}

@override
String toString() {
    return 'MeterUpdate(name: $name, type: $type, unit: $unit, icon: $icon, meterNumber: $meterNumber, notes: $notes, active: $active, sumDevices: $sumDevices)';
}


}

/// @nodoc
abstract mixin class _$MeterUpdateCopyWith<$Res> implements $MeterUpdateCopyWith<$Res> {
  factory _$MeterUpdateCopyWith(_MeterUpdate value, $Res Function(_MeterUpdate) _then) = __$MeterUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? name, MeterType? type, String? unit, String? icon, String? meterNumber, String? notes, bool? active, bool? sumDevices
});




}
/// @nodoc
class __$MeterUpdateCopyWithImpl<$Res>
    implements _$MeterUpdateCopyWith<$Res> {
  __$MeterUpdateCopyWithImpl(this._self, this._then);

  final _MeterUpdate _self;
  final $Res Function(_MeterUpdate) _then;

/// Create a copy of MeterUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? type = freezed,Object? unit = freezed,Object? icon = freezed,Object? meterNumber = freezed,Object? notes = freezed,Object? active = freezed,Object? sumDevices = freezed,}) {
  return _then(_MeterUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MeterType?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,meterNumber: freezed == meterNumber ? _self.meterNumber : meterNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,sumDevices: freezed == sumDevices ? _self.sumDevices : sumDevices // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$MeterOut {

 String get id; String get groupId; String get name; MeterType get type; String get unit; String? get icon; String? get meterNumber; String get notes; bool get active;/// When true the meter total (consumption and cost) is the sum of its
/// devices (sub-meters), e.g. one gas contract with a meter per heater.
 bool get sumDevices;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get lastReadingAt;
/// Create a copy of MeterOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterOutCopyWith<MeterOut> get copyWith => _$MeterOutCopyWithImpl<MeterOut>(this as MeterOut, _$identity);

  /// Serializes this MeterOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.meterNumber, _this.meterNumber) || other.meterNumber == _this.meterNumber)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.sumDevices, _this.sumDevices) || other.sumDevices == _this.sumDevices)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.lastReadingAt, _this.lastReadingAt) || other.lastReadingAt == _this.lastReadingAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterOut;
  return Object.hash(runtimeType,_this.id,_this.groupId,_this.name,_this.type,_this.unit,_this.icon,_this.meterNumber,_this.notes,_this.active,_this.sumDevices,_this.createdAt,_this.updatedAt,_this.lastReadingAt);
}

@override
String toString() {
  final _this = this as MeterOut;
  return 'MeterOut(id: ${_this.id}, groupId: ${_this.groupId}, name: ${_this.name}, type: ${_this.type}, unit: ${_this.unit}, icon: ${_this.icon}, meterNumber: ${_this.meterNumber}, notes: ${_this.notes}, active: ${_this.active}, sumDevices: ${_this.sumDevices}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, lastReadingAt: ${_this.lastReadingAt})';
}


}

/// @nodoc
abstract mixin class $MeterOutCopyWith<$Res>  {
  factory $MeterOutCopyWith(MeterOut value, $Res Function(MeterOut) _then) = _$MeterOutCopyWithImpl;
@useResult
$Res call({
 String id, String groupId, String name, MeterType type, String unit, String? icon, String? meterNumber, String notes, bool active, bool sumDevices,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? lastReadingAt
});




}
/// @nodoc
class _$MeterOutCopyWithImpl<$Res>
    implements $MeterOutCopyWith<$Res> {
  _$MeterOutCopyWithImpl(this._self, this._then);

  final MeterOut _self;
  final $Res Function(MeterOut) _then;

/// Create a copy of MeterOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? groupId = null,Object? name = null,Object? type = null,Object? unit = null,Object? icon = freezed,Object? meterNumber = freezed,Object? notes = null,Object? active = null,Object? sumDevices = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? lastReadingAt = freezed,}) {
  return _then(MeterOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MeterType,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,meterNumber: freezed == meterNumber ? _self.meterNumber : meterNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,sumDevices: null == sumDevices ? _self.sumDevices : sumDevices // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastReadingAt: freezed == lastReadingAt ? _self.lastReadingAt : lastReadingAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterOut].
extension MeterOutPatterns on MeterOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterOut value)  $default,){
final _that = this;
switch (_that) {
case _MeterOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterOut value)?  $default,){
final _that = this;
switch (_that) {
case _MeterOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String groupId,  String name,  MeterType type,  String unit,  String? icon,  String? meterNumber,  String notes,  bool active,  bool sumDevices, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? lastReadingAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterOut() when $default != null:
return $default(_that.id,_that.groupId,_that.name,_that.type,_that.unit,_that.icon,_that.meterNumber,_that.notes,_that.active,_that.sumDevices,_that.createdAt,_that.updatedAt,_that.lastReadingAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String groupId,  String name,  MeterType type,  String unit,  String? icon,  String? meterNumber,  String notes,  bool active,  bool sumDevices, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? lastReadingAt)  $default,) {final _that = this;
switch (_that) {
case _MeterOut():
return $default(_that.id,_that.groupId,_that.name,_that.type,_that.unit,_that.icon,_that.meterNumber,_that.notes,_that.active,_that.sumDevices,_that.createdAt,_that.updatedAt,_that.lastReadingAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String groupId,  String name,  MeterType type,  String unit,  String? icon,  String? meterNumber,  String notes,  bool active,  bool sumDevices, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? lastReadingAt)?  $default,) {final _that = this;
switch (_that) {
case _MeterOut() when $default != null:
return $default(_that.id,_that.groupId,_that.name,_that.type,_that.unit,_that.icon,_that.meterNumber,_that.notes,_that.active,_that.sumDevices,_that.createdAt,_that.updatedAt,_that.lastReadingAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterOut implements MeterOut {
  const _MeterOut({required this.id, required this.groupId, required this.name, required this.type, required this.unit, this.icon, this.meterNumber, this.notes = '', this.active = true, this.sumDevices = false, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.lastReadingAt});
  factory _MeterOut.fromJson(Map<String, dynamic> json) => _$MeterOutFromJson(json);

@override final  String id;
@override final  String groupId;
@override final  String name;
@override final  MeterType type;
@override final  String unit;
@override final  String? icon;
@override final  String? meterNumber;
@override@JsonKey() final  String notes;
@override@JsonKey() final  bool active;
/// When true the meter total (consumption and cost) is the sum of its
/// devices (sub-meters), e.g. one gas contract with a meter per heater.
@override@JsonKey() final  bool sumDevices;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? lastReadingAt;

/// Create a copy of MeterOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterOutCopyWith<_MeterOut> get copyWith => __$MeterOutCopyWithImpl<_MeterOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterOut&&(identical(other.id, id) || other.id == id)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.meterNumber, meterNumber) || other.meterNumber == meterNumber)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.active, active) || other.active == active)&&(identical(other.sumDevices, sumDevices) || other.sumDevices == sumDevices)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.lastReadingAt, lastReadingAt) || other.lastReadingAt == lastReadingAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,groupId,name,type,unit,icon,meterNumber,notes,active,sumDevices,createdAt,updatedAt,lastReadingAt);
}

@override
String toString() {
    return 'MeterOut(id: $id, groupId: $groupId, name: $name, type: $type, unit: $unit, icon: $icon, meterNumber: $meterNumber, notes: $notes, active: $active, sumDevices: $sumDevices, createdAt: $createdAt, updatedAt: $updatedAt, lastReadingAt: $lastReadingAt)';
}


}

/// @nodoc
abstract mixin class _$MeterOutCopyWith<$Res> implements $MeterOutCopyWith<$Res> {
  factory _$MeterOutCopyWith(_MeterOut value, $Res Function(_MeterOut) _then) = __$MeterOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String groupId, String name, MeterType type, String unit, String? icon, String? meterNumber, String notes, bool active, bool sumDevices,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? lastReadingAt
});




}
/// @nodoc
class __$MeterOutCopyWithImpl<$Res>
    implements _$MeterOutCopyWith<$Res> {
  __$MeterOutCopyWithImpl(this._self, this._then);

  final _MeterOut _self;
  final $Res Function(_MeterOut) _then;

/// Create a copy of MeterOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? groupId = null,Object? name = null,Object? type = null,Object? unit = null,Object? icon = freezed,Object? meterNumber = freezed,Object? notes = null,Object? active = null,Object? sumDevices = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? lastReadingAt = freezed,}) {
  return _then(_MeterOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MeterType,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,meterNumber: freezed == meterNumber ? _self.meterNumber : meterNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,sumDevices: null == sumDevices ? _self.sumDevices : sumDevices // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastReadingAt: freezed == lastReadingAt ? _self.lastReadingAt : lastReadingAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$MeterContractCreate {

 BillingModel get billingModel; String get provider; String? get contractNumber; String get currency; PeriodKind get periodKind;@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime get periodStart;@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime get validFrom;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? get validUntil; bool get autoRenew; double get basePrice; double get includedUnits; double get unitRate; double get standingCharge; StandingChargeCycle get standingChargeCycle; double get prepaymentAmount; PrepaymentCycle get prepaymentCycle; String get notes; double get allowanceWarnPercent;
/// Create a copy of MeterContractCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterContractCreateCopyWith<MeterContractCreate> get copyWith => _$MeterContractCreateCopyWithImpl<MeterContractCreate>(this as MeterContractCreate, _$identity);

  /// Serializes this MeterContractCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterContractCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterContractCreate&&(identical(other.billingModel, _this.billingModel) || other.billingModel == _this.billingModel)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.contractNumber, _this.contractNumber) || other.contractNumber == _this.contractNumber)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.periodKind, _this.periodKind) || other.periodKind == _this.periodKind)&&(identical(other.periodStart, _this.periodStart) || other.periodStart == _this.periodStart)&&(identical(other.validFrom, _this.validFrom) || other.validFrom == _this.validFrom)&&(identical(other.validUntil, _this.validUntil) || other.validUntil == _this.validUntil)&&(identical(other.autoRenew, _this.autoRenew) || other.autoRenew == _this.autoRenew)&&(identical(other.basePrice, _this.basePrice) || other.basePrice == _this.basePrice)&&(identical(other.includedUnits, _this.includedUnits) || other.includedUnits == _this.includedUnits)&&(identical(other.unitRate, _this.unitRate) || other.unitRate == _this.unitRate)&&(identical(other.standingCharge, _this.standingCharge) || other.standingCharge == _this.standingCharge)&&(identical(other.standingChargeCycle, _this.standingChargeCycle) || other.standingChargeCycle == _this.standingChargeCycle)&&(identical(other.prepaymentAmount, _this.prepaymentAmount) || other.prepaymentAmount == _this.prepaymentAmount)&&(identical(other.prepaymentCycle, _this.prepaymentCycle) || other.prepaymentCycle == _this.prepaymentCycle)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.allowanceWarnPercent, _this.allowanceWarnPercent) || other.allowanceWarnPercent == _this.allowanceWarnPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterContractCreate;
  return Object.hash(runtimeType,_this.billingModel,_this.provider,_this.contractNumber,_this.currency,_this.periodKind,_this.periodStart,_this.validFrom,_this.validUntil,_this.autoRenew,_this.basePrice,_this.includedUnits,_this.unitRate,_this.standingCharge,_this.standingChargeCycle,_this.prepaymentAmount,_this.prepaymentCycle,_this.notes,_this.allowanceWarnPercent);
}

@override
String toString() {
  final _this = this as MeterContractCreate;
  return 'MeterContractCreate(billingModel: ${_this.billingModel}, provider: ${_this.provider}, contractNumber: ${_this.contractNumber}, currency: ${_this.currency}, periodKind: ${_this.periodKind}, periodStart: ${_this.periodStart}, validFrom: ${_this.validFrom}, validUntil: ${_this.validUntil}, autoRenew: ${_this.autoRenew}, basePrice: ${_this.basePrice}, includedUnits: ${_this.includedUnits}, unitRate: ${_this.unitRate}, standingCharge: ${_this.standingCharge}, standingChargeCycle: ${_this.standingChargeCycle}, prepaymentAmount: ${_this.prepaymentAmount}, prepaymentCycle: ${_this.prepaymentCycle}, notes: ${_this.notes}, allowanceWarnPercent: ${_this.allowanceWarnPercent})';
}


}

/// @nodoc
abstract mixin class $MeterContractCreateCopyWith<$Res>  {
  factory $MeterContractCreateCopyWith(MeterContractCreate value, $Res Function(MeterContractCreate) _then) = _$MeterContractCreateCopyWithImpl;
@useResult
$Res call({
 BillingModel billingModel, String provider, String? contractNumber, String currency, PeriodKind periodKind,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime periodStart,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime validFrom,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? validUntil, bool autoRenew, double basePrice, double includedUnits, double unitRate, double standingCharge, StandingChargeCycle standingChargeCycle, double prepaymentAmount, PrepaymentCycle prepaymentCycle, String notes, double allowanceWarnPercent
});




}
/// @nodoc
class _$MeterContractCreateCopyWithImpl<$Res>
    implements $MeterContractCreateCopyWith<$Res> {
  _$MeterContractCreateCopyWithImpl(this._self, this._then);

  final MeterContractCreate _self;
  final $Res Function(MeterContractCreate) _then;

/// Create a copy of MeterContractCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? billingModel = null,Object? provider = null,Object? contractNumber = freezed,Object? currency = null,Object? periodKind = null,Object? periodStart = null,Object? validFrom = null,Object? validUntil = freezed,Object? autoRenew = null,Object? basePrice = null,Object? includedUnits = null,Object? unitRate = null,Object? standingCharge = null,Object? standingChargeCycle = null,Object? prepaymentAmount = null,Object? prepaymentCycle = null,Object? notes = null,Object? allowanceWarnPercent = null,}) {
  return _then(MeterContractCreate(
billingModel: null == billingModel ? _self.billingModel : billingModel // ignore: cast_nullable_to_non_nullable
as BillingModel,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,contractNumber: freezed == contractNumber ? _self.contractNumber : contractNumber // ignore: cast_nullable_to_non_nullable
as String?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,periodKind: null == periodKind ? _self.periodKind : periodKind // ignore: cast_nullable_to_non_nullable
as PeriodKind,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime,validFrom: null == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime,validUntil: freezed == validUntil ? _self.validUntil : validUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,autoRenew: null == autoRenew ? _self.autoRenew : autoRenew // ignore: cast_nullable_to_non_nullable
as bool,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as double,includedUnits: null == includedUnits ? _self.includedUnits : includedUnits // ignore: cast_nullable_to_non_nullable
as double,unitRate: null == unitRate ? _self.unitRate : unitRate // ignore: cast_nullable_to_non_nullable
as double,standingCharge: null == standingCharge ? _self.standingCharge : standingCharge // ignore: cast_nullable_to_non_nullable
as double,standingChargeCycle: null == standingChargeCycle ? _self.standingChargeCycle : standingChargeCycle // ignore: cast_nullable_to_non_nullable
as StandingChargeCycle,prepaymentAmount: null == prepaymentAmount ? _self.prepaymentAmount : prepaymentAmount // ignore: cast_nullable_to_non_nullable
as double,prepaymentCycle: null == prepaymentCycle ? _self.prepaymentCycle : prepaymentCycle // ignore: cast_nullable_to_non_nullable
as PrepaymentCycle,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,allowanceWarnPercent: null == allowanceWarnPercent ? _self.allowanceWarnPercent : allowanceWarnPercent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterContractCreate].
extension MeterContractCreatePatterns on MeterContractCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterContractCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterContractCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterContractCreate value)  $default,){
final _that = this;
switch (_that) {
case _MeterContractCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterContractCreate value)?  $default,){
final _that = this;
switch (_that) {
case _MeterContractCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BillingModel billingModel,  String provider,  String? contractNumber,  String currency,  PeriodKind periodKind, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime periodStart, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime validFrom, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? validUntil,  bool autoRenew,  double basePrice,  double includedUnits,  double unitRate,  double standingCharge,  StandingChargeCycle standingChargeCycle,  double prepaymentAmount,  PrepaymentCycle prepaymentCycle,  String notes,  double allowanceWarnPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterContractCreate() when $default != null:
return $default(_that.billingModel,_that.provider,_that.contractNumber,_that.currency,_that.periodKind,_that.periodStart,_that.validFrom,_that.validUntil,_that.autoRenew,_that.basePrice,_that.includedUnits,_that.unitRate,_that.standingCharge,_that.standingChargeCycle,_that.prepaymentAmount,_that.prepaymentCycle,_that.notes,_that.allowanceWarnPercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BillingModel billingModel,  String provider,  String? contractNumber,  String currency,  PeriodKind periodKind, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime periodStart, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime validFrom, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? validUntil,  bool autoRenew,  double basePrice,  double includedUnits,  double unitRate,  double standingCharge,  StandingChargeCycle standingChargeCycle,  double prepaymentAmount,  PrepaymentCycle prepaymentCycle,  String notes,  double allowanceWarnPercent)  $default,) {final _that = this;
switch (_that) {
case _MeterContractCreate():
return $default(_that.billingModel,_that.provider,_that.contractNumber,_that.currency,_that.periodKind,_that.periodStart,_that.validFrom,_that.validUntil,_that.autoRenew,_that.basePrice,_that.includedUnits,_that.unitRate,_that.standingCharge,_that.standingChargeCycle,_that.prepaymentAmount,_that.prepaymentCycle,_that.notes,_that.allowanceWarnPercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BillingModel billingModel,  String provider,  String? contractNumber,  String currency,  PeriodKind periodKind, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime periodStart, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime validFrom, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? validUntil,  bool autoRenew,  double basePrice,  double includedUnits,  double unitRate,  double standingCharge,  StandingChargeCycle standingChargeCycle,  double prepaymentAmount,  PrepaymentCycle prepaymentCycle,  String notes,  double allowanceWarnPercent)?  $default,) {final _that = this;
switch (_that) {
case _MeterContractCreate() when $default != null:
return $default(_that.billingModel,_that.provider,_that.contractNumber,_that.currency,_that.periodKind,_that.periodStart,_that.validFrom,_that.validUntil,_that.autoRenew,_that.basePrice,_that.includedUnits,_that.unitRate,_that.standingCharge,_that.standingChargeCycle,_that.prepaymentAmount,_that.prepaymentCycle,_that.notes,_that.allowanceWarnPercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterContractCreate implements MeterContractCreate {
  const _MeterContractCreate({required this.billingModel, this.provider = '', this.contractNumber, this.currency = 'EUR', required this.periodKind, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) required this.periodStart, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) required this.validFrom, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) this.validUntil, this.autoRenew = false, this.basePrice = 0.0, this.includedUnits = 0.0, this.unitRate = 0.0, this.standingCharge = 0.0, this.standingChargeCycle = StandingChargeCycle.none, this.prepaymentAmount = 0.0, this.prepaymentCycle = PrepaymentCycle.monthly, this.notes = '', this.allowanceWarnPercent = 90.0});
  factory _MeterContractCreate.fromJson(Map<String, dynamic> json) => _$MeterContractCreateFromJson(json);

@override final  BillingModel billingModel;
@override@JsonKey() final  String provider;
@override final  String? contractNumber;
@override@JsonKey() final  String currency;
@override final  PeriodKind periodKind;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) final  DateTime periodStart;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) final  DateTime validFrom;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) final  DateTime? validUntil;
@override@JsonKey() final  bool autoRenew;
@override@JsonKey() final  double basePrice;
@override@JsonKey() final  double includedUnits;
@override@JsonKey() final  double unitRate;
@override@JsonKey() final  double standingCharge;
@override@JsonKey() final  StandingChargeCycle standingChargeCycle;
@override@JsonKey() final  double prepaymentAmount;
@override@JsonKey() final  PrepaymentCycle prepaymentCycle;
@override@JsonKey() final  String notes;
@override@JsonKey() final  double allowanceWarnPercent;

/// Create a copy of MeterContractCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterContractCreateCopyWith<_MeterContractCreate> get copyWith => __$MeterContractCreateCopyWithImpl<_MeterContractCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterContractCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterContractCreate&&(identical(other.billingModel, billingModel) || other.billingModel == billingModel)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.contractNumber, contractNumber) || other.contractNumber == contractNumber)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.periodKind, periodKind) || other.periodKind == periodKind)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.validFrom, validFrom) || other.validFrom == validFrom)&&(identical(other.validUntil, validUntil) || other.validUntil == validUntil)&&(identical(other.autoRenew, autoRenew) || other.autoRenew == autoRenew)&&(identical(other.basePrice, basePrice) || other.basePrice == basePrice)&&(identical(other.includedUnits, includedUnits) || other.includedUnits == includedUnits)&&(identical(other.unitRate, unitRate) || other.unitRate == unitRate)&&(identical(other.standingCharge, standingCharge) || other.standingCharge == standingCharge)&&(identical(other.standingChargeCycle, standingChargeCycle) || other.standingChargeCycle == standingChargeCycle)&&(identical(other.prepaymentAmount, prepaymentAmount) || other.prepaymentAmount == prepaymentAmount)&&(identical(other.prepaymentCycle, prepaymentCycle) || other.prepaymentCycle == prepaymentCycle)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.allowanceWarnPercent, allowanceWarnPercent) || other.allowanceWarnPercent == allowanceWarnPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,billingModel,provider,contractNumber,currency,periodKind,periodStart,validFrom,validUntil,autoRenew,basePrice,includedUnits,unitRate,standingCharge,standingChargeCycle,prepaymentAmount,prepaymentCycle,notes,allowanceWarnPercent);
}

@override
String toString() {
    return 'MeterContractCreate(billingModel: $billingModel, provider: $provider, contractNumber: $contractNumber, currency: $currency, periodKind: $periodKind, periodStart: $periodStart, validFrom: $validFrom, validUntil: $validUntil, autoRenew: $autoRenew, basePrice: $basePrice, includedUnits: $includedUnits, unitRate: $unitRate, standingCharge: $standingCharge, standingChargeCycle: $standingChargeCycle, prepaymentAmount: $prepaymentAmount, prepaymentCycle: $prepaymentCycle, notes: $notes, allowanceWarnPercent: $allowanceWarnPercent)';
}


}

/// @nodoc
abstract mixin class _$MeterContractCreateCopyWith<$Res> implements $MeterContractCreateCopyWith<$Res> {
  factory _$MeterContractCreateCopyWith(_MeterContractCreate value, $Res Function(_MeterContractCreate) _then) = __$MeterContractCreateCopyWithImpl;
@override @useResult
$Res call({
 BillingModel billingModel, String provider, String? contractNumber, String currency, PeriodKind periodKind,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime periodStart,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime validFrom,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? validUntil, bool autoRenew, double basePrice, double includedUnits, double unitRate, double standingCharge, StandingChargeCycle standingChargeCycle, double prepaymentAmount, PrepaymentCycle prepaymentCycle, String notes, double allowanceWarnPercent
});




}
/// @nodoc
class __$MeterContractCreateCopyWithImpl<$Res>
    implements _$MeterContractCreateCopyWith<$Res> {
  __$MeterContractCreateCopyWithImpl(this._self, this._then);

  final _MeterContractCreate _self;
  final $Res Function(_MeterContractCreate) _then;

/// Create a copy of MeterContractCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? billingModel = null,Object? provider = null,Object? contractNumber = freezed,Object? currency = null,Object? periodKind = null,Object? periodStart = null,Object? validFrom = null,Object? validUntil = freezed,Object? autoRenew = null,Object? basePrice = null,Object? includedUnits = null,Object? unitRate = null,Object? standingCharge = null,Object? standingChargeCycle = null,Object? prepaymentAmount = null,Object? prepaymentCycle = null,Object? notes = null,Object? allowanceWarnPercent = null,}) {
  return _then(_MeterContractCreate(
billingModel: null == billingModel ? _self.billingModel : billingModel // ignore: cast_nullable_to_non_nullable
as BillingModel,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,contractNumber: freezed == contractNumber ? _self.contractNumber : contractNumber // ignore: cast_nullable_to_non_nullable
as String?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,periodKind: null == periodKind ? _self.periodKind : periodKind // ignore: cast_nullable_to_non_nullable
as PeriodKind,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime,validFrom: null == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime,validUntil: freezed == validUntil ? _self.validUntil : validUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,autoRenew: null == autoRenew ? _self.autoRenew : autoRenew // ignore: cast_nullable_to_non_nullable
as bool,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as double,includedUnits: null == includedUnits ? _self.includedUnits : includedUnits // ignore: cast_nullable_to_non_nullable
as double,unitRate: null == unitRate ? _self.unitRate : unitRate // ignore: cast_nullable_to_non_nullable
as double,standingCharge: null == standingCharge ? _self.standingCharge : standingCharge // ignore: cast_nullable_to_non_nullable
as double,standingChargeCycle: null == standingChargeCycle ? _self.standingChargeCycle : standingChargeCycle // ignore: cast_nullable_to_non_nullable
as StandingChargeCycle,prepaymentAmount: null == prepaymentAmount ? _self.prepaymentAmount : prepaymentAmount // ignore: cast_nullable_to_non_nullable
as double,prepaymentCycle: null == prepaymentCycle ? _self.prepaymentCycle : prepaymentCycle // ignore: cast_nullable_to_non_nullable
as PrepaymentCycle,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,allowanceWarnPercent: null == allowanceWarnPercent ? _self.allowanceWarnPercent : allowanceWarnPercent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$MeterContractUpdate {

 BillingModel? get billingModel; String? get provider; String? get contractNumber; String? get currency; PeriodKind? get periodKind;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? get periodStart;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? get validFrom;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? get validUntil;/// True removes the end date; a null [validUntil] alone means unchanged.
 bool get clearValidUntil; bool? get autoRenew; double? get basePrice; double? get includedUnits; double? get unitRate; double? get standingCharge; StandingChargeCycle? get standingChargeCycle; double? get prepaymentAmount; PrepaymentCycle? get prepaymentCycle; String? get notes; double? get allowanceWarnPercent;
/// Create a copy of MeterContractUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterContractUpdateCopyWith<MeterContractUpdate> get copyWith => _$MeterContractUpdateCopyWithImpl<MeterContractUpdate>(this as MeterContractUpdate, _$identity);

  /// Serializes this MeterContractUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterContractUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterContractUpdate&&(identical(other.billingModel, _this.billingModel) || other.billingModel == _this.billingModel)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.contractNumber, _this.contractNumber) || other.contractNumber == _this.contractNumber)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.periodKind, _this.periodKind) || other.periodKind == _this.periodKind)&&(identical(other.periodStart, _this.periodStart) || other.periodStart == _this.periodStart)&&(identical(other.validFrom, _this.validFrom) || other.validFrom == _this.validFrom)&&(identical(other.validUntil, _this.validUntil) || other.validUntil == _this.validUntil)&&(identical(other.clearValidUntil, _this.clearValidUntil) || other.clearValidUntil == _this.clearValidUntil)&&(identical(other.autoRenew, _this.autoRenew) || other.autoRenew == _this.autoRenew)&&(identical(other.basePrice, _this.basePrice) || other.basePrice == _this.basePrice)&&(identical(other.includedUnits, _this.includedUnits) || other.includedUnits == _this.includedUnits)&&(identical(other.unitRate, _this.unitRate) || other.unitRate == _this.unitRate)&&(identical(other.standingCharge, _this.standingCharge) || other.standingCharge == _this.standingCharge)&&(identical(other.standingChargeCycle, _this.standingChargeCycle) || other.standingChargeCycle == _this.standingChargeCycle)&&(identical(other.prepaymentAmount, _this.prepaymentAmount) || other.prepaymentAmount == _this.prepaymentAmount)&&(identical(other.prepaymentCycle, _this.prepaymentCycle) || other.prepaymentCycle == _this.prepaymentCycle)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.allowanceWarnPercent, _this.allowanceWarnPercent) || other.allowanceWarnPercent == _this.allowanceWarnPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterContractUpdate;
  return Object.hashAll([runtimeType,_this.billingModel,_this.provider,_this.contractNumber,_this.currency,_this.periodKind,_this.periodStart,_this.validFrom,_this.validUntil,_this.clearValidUntil,_this.autoRenew,_this.basePrice,_this.includedUnits,_this.unitRate,_this.standingCharge,_this.standingChargeCycle,_this.prepaymentAmount,_this.prepaymentCycle,_this.notes,_this.allowanceWarnPercent]);
}

@override
String toString() {
  final _this = this as MeterContractUpdate;
  return 'MeterContractUpdate(billingModel: ${_this.billingModel}, provider: ${_this.provider}, contractNumber: ${_this.contractNumber}, currency: ${_this.currency}, periodKind: ${_this.periodKind}, periodStart: ${_this.periodStart}, validFrom: ${_this.validFrom}, validUntil: ${_this.validUntil}, clearValidUntil: ${_this.clearValidUntil}, autoRenew: ${_this.autoRenew}, basePrice: ${_this.basePrice}, includedUnits: ${_this.includedUnits}, unitRate: ${_this.unitRate}, standingCharge: ${_this.standingCharge}, standingChargeCycle: ${_this.standingChargeCycle}, prepaymentAmount: ${_this.prepaymentAmount}, prepaymentCycle: ${_this.prepaymentCycle}, notes: ${_this.notes}, allowanceWarnPercent: ${_this.allowanceWarnPercent})';
}


}

/// @nodoc
abstract mixin class $MeterContractUpdateCopyWith<$Res>  {
  factory $MeterContractUpdateCopyWith(MeterContractUpdate value, $Res Function(MeterContractUpdate) _then) = _$MeterContractUpdateCopyWithImpl;
@useResult
$Res call({
 BillingModel? billingModel, String? provider, String? contractNumber, String? currency, PeriodKind? periodKind,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? periodStart,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? validFrom,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? validUntil, bool clearValidUntil, bool? autoRenew, double? basePrice, double? includedUnits, double? unitRate, double? standingCharge, StandingChargeCycle? standingChargeCycle, double? prepaymentAmount, PrepaymentCycle? prepaymentCycle, String? notes, double? allowanceWarnPercent
});




}
/// @nodoc
class _$MeterContractUpdateCopyWithImpl<$Res>
    implements $MeterContractUpdateCopyWith<$Res> {
  _$MeterContractUpdateCopyWithImpl(this._self, this._then);

  final MeterContractUpdate _self;
  final $Res Function(MeterContractUpdate) _then;

/// Create a copy of MeterContractUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? billingModel = freezed,Object? provider = freezed,Object? contractNumber = freezed,Object? currency = freezed,Object? periodKind = freezed,Object? periodStart = freezed,Object? validFrom = freezed,Object? validUntil = freezed,Object? clearValidUntil = null,Object? autoRenew = freezed,Object? basePrice = freezed,Object? includedUnits = freezed,Object? unitRate = freezed,Object? standingCharge = freezed,Object? standingChargeCycle = freezed,Object? prepaymentAmount = freezed,Object? prepaymentCycle = freezed,Object? notes = freezed,Object? allowanceWarnPercent = freezed,}) {
  return _then(MeterContractUpdate(
billingModel: freezed == billingModel ? _self.billingModel : billingModel // ignore: cast_nullable_to_non_nullable
as BillingModel?,provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String?,contractNumber: freezed == contractNumber ? _self.contractNumber : contractNumber // ignore: cast_nullable_to_non_nullable
as String?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,periodKind: freezed == periodKind ? _self.periodKind : periodKind // ignore: cast_nullable_to_non_nullable
as PeriodKind?,periodStart: freezed == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime?,validFrom: freezed == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,validUntil: freezed == validUntil ? _self.validUntil : validUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,clearValidUntil: null == clearValidUntil ? _self.clearValidUntil : clearValidUntil // ignore: cast_nullable_to_non_nullable
as bool,autoRenew: freezed == autoRenew ? _self.autoRenew : autoRenew // ignore: cast_nullable_to_non_nullable
as bool?,basePrice: freezed == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as double?,includedUnits: freezed == includedUnits ? _self.includedUnits : includedUnits // ignore: cast_nullable_to_non_nullable
as double?,unitRate: freezed == unitRate ? _self.unitRate : unitRate // ignore: cast_nullable_to_non_nullable
as double?,standingCharge: freezed == standingCharge ? _self.standingCharge : standingCharge // ignore: cast_nullable_to_non_nullable
as double?,standingChargeCycle: freezed == standingChargeCycle ? _self.standingChargeCycle : standingChargeCycle // ignore: cast_nullable_to_non_nullable
as StandingChargeCycle?,prepaymentAmount: freezed == prepaymentAmount ? _self.prepaymentAmount : prepaymentAmount // ignore: cast_nullable_to_non_nullable
as double?,prepaymentCycle: freezed == prepaymentCycle ? _self.prepaymentCycle : prepaymentCycle // ignore: cast_nullable_to_non_nullable
as PrepaymentCycle?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,allowanceWarnPercent: freezed == allowanceWarnPercent ? _self.allowanceWarnPercent : allowanceWarnPercent // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterContractUpdate].
extension MeterContractUpdatePatterns on MeterContractUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterContractUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterContractUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterContractUpdate value)  $default,){
final _that = this;
switch (_that) {
case _MeterContractUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterContractUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _MeterContractUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BillingModel? billingModel,  String? provider,  String? contractNumber,  String? currency,  PeriodKind? periodKind, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? periodStart, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? validFrom, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? validUntil,  bool clearValidUntil,  bool? autoRenew,  double? basePrice,  double? includedUnits,  double? unitRate,  double? standingCharge,  StandingChargeCycle? standingChargeCycle,  double? prepaymentAmount,  PrepaymentCycle? prepaymentCycle,  String? notes,  double? allowanceWarnPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterContractUpdate() when $default != null:
return $default(_that.billingModel,_that.provider,_that.contractNumber,_that.currency,_that.periodKind,_that.periodStart,_that.validFrom,_that.validUntil,_that.clearValidUntil,_that.autoRenew,_that.basePrice,_that.includedUnits,_that.unitRate,_that.standingCharge,_that.standingChargeCycle,_that.prepaymentAmount,_that.prepaymentCycle,_that.notes,_that.allowanceWarnPercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BillingModel? billingModel,  String? provider,  String? contractNumber,  String? currency,  PeriodKind? periodKind, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? periodStart, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? validFrom, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? validUntil,  bool clearValidUntil,  bool? autoRenew,  double? basePrice,  double? includedUnits,  double? unitRate,  double? standingCharge,  StandingChargeCycle? standingChargeCycle,  double? prepaymentAmount,  PrepaymentCycle? prepaymentCycle,  String? notes,  double? allowanceWarnPercent)  $default,) {final _that = this;
switch (_that) {
case _MeterContractUpdate():
return $default(_that.billingModel,_that.provider,_that.contractNumber,_that.currency,_that.periodKind,_that.periodStart,_that.validFrom,_that.validUntil,_that.clearValidUntil,_that.autoRenew,_that.basePrice,_that.includedUnits,_that.unitRate,_that.standingCharge,_that.standingChargeCycle,_that.prepaymentAmount,_that.prepaymentCycle,_that.notes,_that.allowanceWarnPercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BillingModel? billingModel,  String? provider,  String? contractNumber,  String? currency,  PeriodKind? periodKind, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? periodStart, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? validFrom, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? validUntil,  bool clearValidUntil,  bool? autoRenew,  double? basePrice,  double? includedUnits,  double? unitRate,  double? standingCharge,  StandingChargeCycle? standingChargeCycle,  double? prepaymentAmount,  PrepaymentCycle? prepaymentCycle,  String? notes,  double? allowanceWarnPercent)?  $default,) {final _that = this;
switch (_that) {
case _MeterContractUpdate() when $default != null:
return $default(_that.billingModel,_that.provider,_that.contractNumber,_that.currency,_that.periodKind,_that.periodStart,_that.validFrom,_that.validUntil,_that.clearValidUntil,_that.autoRenew,_that.basePrice,_that.includedUnits,_that.unitRate,_that.standingCharge,_that.standingChargeCycle,_that.prepaymentAmount,_that.prepaymentCycle,_that.notes,_that.allowanceWarnPercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterContractUpdate implements MeterContractUpdate {
  const _MeterContractUpdate({this.billingModel, this.provider, this.contractNumber, this.currency, this.periodKind, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) this.periodStart, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) this.validFrom, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) this.validUntil, this.clearValidUntil = false, this.autoRenew, this.basePrice, this.includedUnits, this.unitRate, this.standingCharge, this.standingChargeCycle, this.prepaymentAmount, this.prepaymentCycle, this.notes, this.allowanceWarnPercent});
  factory _MeterContractUpdate.fromJson(Map<String, dynamic> json) => _$MeterContractUpdateFromJson(json);

@override final  BillingModel? billingModel;
@override final  String? provider;
@override final  String? contractNumber;
@override final  String? currency;
@override final  PeriodKind? periodKind;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) final  DateTime? periodStart;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) final  DateTime? validFrom;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) final  DateTime? validUntil;
/// True removes the end date; a null [validUntil] alone means unchanged.
@override@JsonKey() final  bool clearValidUntil;
@override final  bool? autoRenew;
@override final  double? basePrice;
@override final  double? includedUnits;
@override final  double? unitRate;
@override final  double? standingCharge;
@override final  StandingChargeCycle? standingChargeCycle;
@override final  double? prepaymentAmount;
@override final  PrepaymentCycle? prepaymentCycle;
@override final  String? notes;
@override final  double? allowanceWarnPercent;

/// Create a copy of MeterContractUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterContractUpdateCopyWith<_MeterContractUpdate> get copyWith => __$MeterContractUpdateCopyWithImpl<_MeterContractUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterContractUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterContractUpdate&&(identical(other.billingModel, billingModel) || other.billingModel == billingModel)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.contractNumber, contractNumber) || other.contractNumber == contractNumber)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.periodKind, periodKind) || other.periodKind == periodKind)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.validFrom, validFrom) || other.validFrom == validFrom)&&(identical(other.validUntil, validUntil) || other.validUntil == validUntil)&&(identical(other.clearValidUntil, clearValidUntil) || other.clearValidUntil == clearValidUntil)&&(identical(other.autoRenew, autoRenew) || other.autoRenew == autoRenew)&&(identical(other.basePrice, basePrice) || other.basePrice == basePrice)&&(identical(other.includedUnits, includedUnits) || other.includedUnits == includedUnits)&&(identical(other.unitRate, unitRate) || other.unitRate == unitRate)&&(identical(other.standingCharge, standingCharge) || other.standingCharge == standingCharge)&&(identical(other.standingChargeCycle, standingChargeCycle) || other.standingChargeCycle == standingChargeCycle)&&(identical(other.prepaymentAmount, prepaymentAmount) || other.prepaymentAmount == prepaymentAmount)&&(identical(other.prepaymentCycle, prepaymentCycle) || other.prepaymentCycle == prepaymentCycle)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.allowanceWarnPercent, allowanceWarnPercent) || other.allowanceWarnPercent == allowanceWarnPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,billingModel,provider,contractNumber,currency,periodKind,periodStart,validFrom,validUntil,clearValidUntil,autoRenew,basePrice,includedUnits,unitRate,standingCharge,standingChargeCycle,prepaymentAmount,prepaymentCycle,notes,allowanceWarnPercent]);
}

@override
String toString() {
    return 'MeterContractUpdate(billingModel: $billingModel, provider: $provider, contractNumber: $contractNumber, currency: $currency, periodKind: $periodKind, periodStart: $periodStart, validFrom: $validFrom, validUntil: $validUntil, clearValidUntil: $clearValidUntil, autoRenew: $autoRenew, basePrice: $basePrice, includedUnits: $includedUnits, unitRate: $unitRate, standingCharge: $standingCharge, standingChargeCycle: $standingChargeCycle, prepaymentAmount: $prepaymentAmount, prepaymentCycle: $prepaymentCycle, notes: $notes, allowanceWarnPercent: $allowanceWarnPercent)';
}


}

/// @nodoc
abstract mixin class _$MeterContractUpdateCopyWith<$Res> implements $MeterContractUpdateCopyWith<$Res> {
  factory _$MeterContractUpdateCopyWith(_MeterContractUpdate value, $Res Function(_MeterContractUpdate) _then) = __$MeterContractUpdateCopyWithImpl;
@override @useResult
$Res call({
 BillingModel? billingModel, String? provider, String? contractNumber, String? currency, PeriodKind? periodKind,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? periodStart,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? validFrom,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? validUntil, bool clearValidUntil, bool? autoRenew, double? basePrice, double? includedUnits, double? unitRate, double? standingCharge, StandingChargeCycle? standingChargeCycle, double? prepaymentAmount, PrepaymentCycle? prepaymentCycle, String? notes, double? allowanceWarnPercent
});




}
/// @nodoc
class __$MeterContractUpdateCopyWithImpl<$Res>
    implements _$MeterContractUpdateCopyWith<$Res> {
  __$MeterContractUpdateCopyWithImpl(this._self, this._then);

  final _MeterContractUpdate _self;
  final $Res Function(_MeterContractUpdate) _then;

/// Create a copy of MeterContractUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? billingModel = freezed,Object? provider = freezed,Object? contractNumber = freezed,Object? currency = freezed,Object? periodKind = freezed,Object? periodStart = freezed,Object? validFrom = freezed,Object? validUntil = freezed,Object? clearValidUntil = null,Object? autoRenew = freezed,Object? basePrice = freezed,Object? includedUnits = freezed,Object? unitRate = freezed,Object? standingCharge = freezed,Object? standingChargeCycle = freezed,Object? prepaymentAmount = freezed,Object? prepaymentCycle = freezed,Object? notes = freezed,Object? allowanceWarnPercent = freezed,}) {
  return _then(_MeterContractUpdate(
billingModel: freezed == billingModel ? _self.billingModel : billingModel // ignore: cast_nullable_to_non_nullable
as BillingModel?,provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String?,contractNumber: freezed == contractNumber ? _self.contractNumber : contractNumber // ignore: cast_nullable_to_non_nullable
as String?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,periodKind: freezed == periodKind ? _self.periodKind : periodKind // ignore: cast_nullable_to_non_nullable
as PeriodKind?,periodStart: freezed == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime?,validFrom: freezed == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,validUntil: freezed == validUntil ? _self.validUntil : validUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,clearValidUntil: null == clearValidUntil ? _self.clearValidUntil : clearValidUntil // ignore: cast_nullable_to_non_nullable
as bool,autoRenew: freezed == autoRenew ? _self.autoRenew : autoRenew // ignore: cast_nullable_to_non_nullable
as bool?,basePrice: freezed == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as double?,includedUnits: freezed == includedUnits ? _self.includedUnits : includedUnits // ignore: cast_nullable_to_non_nullable
as double?,unitRate: freezed == unitRate ? _self.unitRate : unitRate // ignore: cast_nullable_to_non_nullable
as double?,standingCharge: freezed == standingCharge ? _self.standingCharge : standingCharge // ignore: cast_nullable_to_non_nullable
as double?,standingChargeCycle: freezed == standingChargeCycle ? _self.standingChargeCycle : standingChargeCycle // ignore: cast_nullable_to_non_nullable
as StandingChargeCycle?,prepaymentAmount: freezed == prepaymentAmount ? _self.prepaymentAmount : prepaymentAmount // ignore: cast_nullable_to_non_nullable
as double?,prepaymentCycle: freezed == prepaymentCycle ? _self.prepaymentCycle : prepaymentCycle // ignore: cast_nullable_to_non_nullable
as PrepaymentCycle?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,allowanceWarnPercent: freezed == allowanceWarnPercent ? _self.allowanceWarnPercent : allowanceWarnPercent // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$MeterContractOut {

 String get id; String get groupId; String get meterId; BillingModel get billingModel; String get provider; String? get contractNumber; String get currency; PeriodKind get periodKind;@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime get periodStart;@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime get validFrom;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? get validUntil; bool get autoRenew; double get basePrice; double get includedUnits; double get unitRate; double get standingCharge; StandingChargeCycle get standingChargeCycle; double get prepaymentAmount; PrepaymentCycle get prepaymentCycle; String get notes; double get allowanceWarnPercent;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of MeterContractOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterContractOutCopyWith<MeterContractOut> get copyWith => _$MeterContractOutCopyWithImpl<MeterContractOut>(this as MeterContractOut, _$identity);

  /// Serializes this MeterContractOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterContractOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterContractOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.meterId, _this.meterId) || other.meterId == _this.meterId)&&(identical(other.billingModel, _this.billingModel) || other.billingModel == _this.billingModel)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.contractNumber, _this.contractNumber) || other.contractNumber == _this.contractNumber)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.periodKind, _this.periodKind) || other.periodKind == _this.periodKind)&&(identical(other.periodStart, _this.periodStart) || other.periodStart == _this.periodStart)&&(identical(other.validFrom, _this.validFrom) || other.validFrom == _this.validFrom)&&(identical(other.validUntil, _this.validUntil) || other.validUntil == _this.validUntil)&&(identical(other.autoRenew, _this.autoRenew) || other.autoRenew == _this.autoRenew)&&(identical(other.basePrice, _this.basePrice) || other.basePrice == _this.basePrice)&&(identical(other.includedUnits, _this.includedUnits) || other.includedUnits == _this.includedUnits)&&(identical(other.unitRate, _this.unitRate) || other.unitRate == _this.unitRate)&&(identical(other.standingCharge, _this.standingCharge) || other.standingCharge == _this.standingCharge)&&(identical(other.standingChargeCycle, _this.standingChargeCycle) || other.standingChargeCycle == _this.standingChargeCycle)&&(identical(other.prepaymentAmount, _this.prepaymentAmount) || other.prepaymentAmount == _this.prepaymentAmount)&&(identical(other.prepaymentCycle, _this.prepaymentCycle) || other.prepaymentCycle == _this.prepaymentCycle)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.allowanceWarnPercent, _this.allowanceWarnPercent) || other.allowanceWarnPercent == _this.allowanceWarnPercent)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterContractOut;
  return Object.hashAll([runtimeType,_this.id,_this.groupId,_this.meterId,_this.billingModel,_this.provider,_this.contractNumber,_this.currency,_this.periodKind,_this.periodStart,_this.validFrom,_this.validUntil,_this.autoRenew,_this.basePrice,_this.includedUnits,_this.unitRate,_this.standingCharge,_this.standingChargeCycle,_this.prepaymentAmount,_this.prepaymentCycle,_this.notes,_this.allowanceWarnPercent,_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as MeterContractOut;
  return 'MeterContractOut(id: ${_this.id}, groupId: ${_this.groupId}, meterId: ${_this.meterId}, billingModel: ${_this.billingModel}, provider: ${_this.provider}, contractNumber: ${_this.contractNumber}, currency: ${_this.currency}, periodKind: ${_this.periodKind}, periodStart: ${_this.periodStart}, validFrom: ${_this.validFrom}, validUntil: ${_this.validUntil}, autoRenew: ${_this.autoRenew}, basePrice: ${_this.basePrice}, includedUnits: ${_this.includedUnits}, unitRate: ${_this.unitRate}, standingCharge: ${_this.standingCharge}, standingChargeCycle: ${_this.standingChargeCycle}, prepaymentAmount: ${_this.prepaymentAmount}, prepaymentCycle: ${_this.prepaymentCycle}, notes: ${_this.notes}, allowanceWarnPercent: ${_this.allowanceWarnPercent}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $MeterContractOutCopyWith<$Res>  {
  factory $MeterContractOutCopyWith(MeterContractOut value, $Res Function(MeterContractOut) _then) = _$MeterContractOutCopyWithImpl;
@useResult
$Res call({
 String id, String groupId, String meterId, BillingModel billingModel, String provider, String? contractNumber, String currency, PeriodKind periodKind,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime periodStart,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime validFrom,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? validUntil, bool autoRenew, double basePrice, double includedUnits, double unitRate, double standingCharge, StandingChargeCycle standingChargeCycle, double prepaymentAmount, PrepaymentCycle prepaymentCycle, String notes, double allowanceWarnPercent,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$MeterContractOutCopyWithImpl<$Res>
    implements $MeterContractOutCopyWith<$Res> {
  _$MeterContractOutCopyWithImpl(this._self, this._then);

  final MeterContractOut _self;
  final $Res Function(MeterContractOut) _then;

/// Create a copy of MeterContractOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? groupId = null,Object? meterId = null,Object? billingModel = null,Object? provider = null,Object? contractNumber = freezed,Object? currency = null,Object? periodKind = null,Object? periodStart = null,Object? validFrom = null,Object? validUntil = freezed,Object? autoRenew = null,Object? basePrice = null,Object? includedUnits = null,Object? unitRate = null,Object? standingCharge = null,Object? standingChargeCycle = null,Object? prepaymentAmount = null,Object? prepaymentCycle = null,Object? notes = null,Object? allowanceWarnPercent = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(MeterContractOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,meterId: null == meterId ? _self.meterId : meterId // ignore: cast_nullable_to_non_nullable
as String,billingModel: null == billingModel ? _self.billingModel : billingModel // ignore: cast_nullable_to_non_nullable
as BillingModel,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,contractNumber: freezed == contractNumber ? _self.contractNumber : contractNumber // ignore: cast_nullable_to_non_nullable
as String?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,periodKind: null == periodKind ? _self.periodKind : periodKind // ignore: cast_nullable_to_non_nullable
as PeriodKind,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime,validFrom: null == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime,validUntil: freezed == validUntil ? _self.validUntil : validUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,autoRenew: null == autoRenew ? _self.autoRenew : autoRenew // ignore: cast_nullable_to_non_nullable
as bool,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as double,includedUnits: null == includedUnits ? _self.includedUnits : includedUnits // ignore: cast_nullable_to_non_nullable
as double,unitRate: null == unitRate ? _self.unitRate : unitRate // ignore: cast_nullable_to_non_nullable
as double,standingCharge: null == standingCharge ? _self.standingCharge : standingCharge // ignore: cast_nullable_to_non_nullable
as double,standingChargeCycle: null == standingChargeCycle ? _self.standingChargeCycle : standingChargeCycle // ignore: cast_nullable_to_non_nullable
as StandingChargeCycle,prepaymentAmount: null == prepaymentAmount ? _self.prepaymentAmount : prepaymentAmount // ignore: cast_nullable_to_non_nullable
as double,prepaymentCycle: null == prepaymentCycle ? _self.prepaymentCycle : prepaymentCycle // ignore: cast_nullable_to_non_nullable
as PrepaymentCycle,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,allowanceWarnPercent: null == allowanceWarnPercent ? _self.allowanceWarnPercent : allowanceWarnPercent // ignore: cast_nullable_to_non_nullable
as double,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterContractOut].
extension MeterContractOutPatterns on MeterContractOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterContractOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterContractOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterContractOut value)  $default,){
final _that = this;
switch (_that) {
case _MeterContractOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterContractOut value)?  $default,){
final _that = this;
switch (_that) {
case _MeterContractOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String groupId,  String meterId,  BillingModel billingModel,  String provider,  String? contractNumber,  String currency,  PeriodKind periodKind, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime periodStart, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime validFrom, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? validUntil,  bool autoRenew,  double basePrice,  double includedUnits,  double unitRate,  double standingCharge,  StandingChargeCycle standingChargeCycle,  double prepaymentAmount,  PrepaymentCycle prepaymentCycle,  String notes,  double allowanceWarnPercent, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterContractOut() when $default != null:
return $default(_that.id,_that.groupId,_that.meterId,_that.billingModel,_that.provider,_that.contractNumber,_that.currency,_that.periodKind,_that.periodStart,_that.validFrom,_that.validUntil,_that.autoRenew,_that.basePrice,_that.includedUnits,_that.unitRate,_that.standingCharge,_that.standingChargeCycle,_that.prepaymentAmount,_that.prepaymentCycle,_that.notes,_that.allowanceWarnPercent,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String groupId,  String meterId,  BillingModel billingModel,  String provider,  String? contractNumber,  String currency,  PeriodKind periodKind, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime periodStart, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime validFrom, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? validUntil,  bool autoRenew,  double basePrice,  double includedUnits,  double unitRate,  double standingCharge,  StandingChargeCycle standingChargeCycle,  double prepaymentAmount,  PrepaymentCycle prepaymentCycle,  String notes,  double allowanceWarnPercent, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MeterContractOut():
return $default(_that.id,_that.groupId,_that.meterId,_that.billingModel,_that.provider,_that.contractNumber,_that.currency,_that.periodKind,_that.periodStart,_that.validFrom,_that.validUntil,_that.autoRenew,_that.basePrice,_that.includedUnits,_that.unitRate,_that.standingCharge,_that.standingChargeCycle,_that.prepaymentAmount,_that.prepaymentCycle,_that.notes,_that.allowanceWarnPercent,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String groupId,  String meterId,  BillingModel billingModel,  String provider,  String? contractNumber,  String currency,  PeriodKind periodKind, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime periodStart, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime validFrom, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? validUntil,  bool autoRenew,  double basePrice,  double includedUnits,  double unitRate,  double standingCharge,  StandingChargeCycle standingChargeCycle,  double prepaymentAmount,  PrepaymentCycle prepaymentCycle,  String notes,  double allowanceWarnPercent, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MeterContractOut() when $default != null:
return $default(_that.id,_that.groupId,_that.meterId,_that.billingModel,_that.provider,_that.contractNumber,_that.currency,_that.periodKind,_that.periodStart,_that.validFrom,_that.validUntil,_that.autoRenew,_that.basePrice,_that.includedUnits,_that.unitRate,_that.standingCharge,_that.standingChargeCycle,_that.prepaymentAmount,_that.prepaymentCycle,_that.notes,_that.allowanceWarnPercent,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterContractOut implements MeterContractOut {
  const _MeterContractOut({required this.id, required this.groupId, required this.meterId, required this.billingModel, required this.provider, this.contractNumber, required this.currency, required this.periodKind, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) required this.periodStart, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) required this.validFrom, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) this.validUntil, required this.autoRenew, this.basePrice = 0.0, this.includedUnits = 0.0, this.unitRate = 0.0, this.standingCharge = 0.0, this.standingChargeCycle = StandingChargeCycle.none, this.prepaymentAmount = 0.0, this.prepaymentCycle = PrepaymentCycle.monthly, this.notes = '', this.allowanceWarnPercent = 90.0, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _MeterContractOut.fromJson(Map<String, dynamic> json) => _$MeterContractOutFromJson(json);

@override final  String id;
@override final  String groupId;
@override final  String meterId;
@override final  BillingModel billingModel;
@override final  String provider;
@override final  String? contractNumber;
@override final  String currency;
@override final  PeriodKind periodKind;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) final  DateTime periodStart;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) final  DateTime validFrom;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) final  DateTime? validUntil;
@override final  bool autoRenew;
@override@JsonKey() final  double basePrice;
@override@JsonKey() final  double includedUnits;
@override@JsonKey() final  double unitRate;
@override@JsonKey() final  double standingCharge;
@override@JsonKey() final  StandingChargeCycle standingChargeCycle;
@override@JsonKey() final  double prepaymentAmount;
@override@JsonKey() final  PrepaymentCycle prepaymentCycle;
@override@JsonKey() final  String notes;
@override@JsonKey() final  double allowanceWarnPercent;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of MeterContractOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterContractOutCopyWith<_MeterContractOut> get copyWith => __$MeterContractOutCopyWithImpl<_MeterContractOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterContractOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterContractOut&&(identical(other.id, id) || other.id == id)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.meterId, meterId) || other.meterId == meterId)&&(identical(other.billingModel, billingModel) || other.billingModel == billingModel)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.contractNumber, contractNumber) || other.contractNumber == contractNumber)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.periodKind, periodKind) || other.periodKind == periodKind)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.validFrom, validFrom) || other.validFrom == validFrom)&&(identical(other.validUntil, validUntil) || other.validUntil == validUntil)&&(identical(other.autoRenew, autoRenew) || other.autoRenew == autoRenew)&&(identical(other.basePrice, basePrice) || other.basePrice == basePrice)&&(identical(other.includedUnits, includedUnits) || other.includedUnits == includedUnits)&&(identical(other.unitRate, unitRate) || other.unitRate == unitRate)&&(identical(other.standingCharge, standingCharge) || other.standingCharge == standingCharge)&&(identical(other.standingChargeCycle, standingChargeCycle) || other.standingChargeCycle == standingChargeCycle)&&(identical(other.prepaymentAmount, prepaymentAmount) || other.prepaymentAmount == prepaymentAmount)&&(identical(other.prepaymentCycle, prepaymentCycle) || other.prepaymentCycle == prepaymentCycle)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.allowanceWarnPercent, allowanceWarnPercent) || other.allowanceWarnPercent == allowanceWarnPercent)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,groupId,meterId,billingModel,provider,contractNumber,currency,periodKind,periodStart,validFrom,validUntil,autoRenew,basePrice,includedUnits,unitRate,standingCharge,standingChargeCycle,prepaymentAmount,prepaymentCycle,notes,allowanceWarnPercent,createdAt,updatedAt]);
}

@override
String toString() {
    return 'MeterContractOut(id: $id, groupId: $groupId, meterId: $meterId, billingModel: $billingModel, provider: $provider, contractNumber: $contractNumber, currency: $currency, periodKind: $periodKind, periodStart: $periodStart, validFrom: $validFrom, validUntil: $validUntil, autoRenew: $autoRenew, basePrice: $basePrice, includedUnits: $includedUnits, unitRate: $unitRate, standingCharge: $standingCharge, standingChargeCycle: $standingChargeCycle, prepaymentAmount: $prepaymentAmount, prepaymentCycle: $prepaymentCycle, notes: $notes, allowanceWarnPercent: $allowanceWarnPercent, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MeterContractOutCopyWith<$Res> implements $MeterContractOutCopyWith<$Res> {
  factory _$MeterContractOutCopyWith(_MeterContractOut value, $Res Function(_MeterContractOut) _then) = __$MeterContractOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String groupId, String meterId, BillingModel billingModel, String provider, String? contractNumber, String currency, PeriodKind periodKind,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime periodStart,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime validFrom,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? validUntil, bool autoRenew, double basePrice, double includedUnits, double unitRate, double standingCharge, StandingChargeCycle standingChargeCycle, double prepaymentAmount, PrepaymentCycle prepaymentCycle, String notes, double allowanceWarnPercent,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$MeterContractOutCopyWithImpl<$Res>
    implements _$MeterContractOutCopyWith<$Res> {
  __$MeterContractOutCopyWithImpl(this._self, this._then);

  final _MeterContractOut _self;
  final $Res Function(_MeterContractOut) _then;

/// Create a copy of MeterContractOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? groupId = null,Object? meterId = null,Object? billingModel = null,Object? provider = null,Object? contractNumber = freezed,Object? currency = null,Object? periodKind = null,Object? periodStart = null,Object? validFrom = null,Object? validUntil = freezed,Object? autoRenew = null,Object? basePrice = null,Object? includedUnits = null,Object? unitRate = null,Object? standingCharge = null,Object? standingChargeCycle = null,Object? prepaymentAmount = null,Object? prepaymentCycle = null,Object? notes = null,Object? allowanceWarnPercent = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_MeterContractOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,meterId: null == meterId ? _self.meterId : meterId // ignore: cast_nullable_to_non_nullable
as String,billingModel: null == billingModel ? _self.billingModel : billingModel // ignore: cast_nullable_to_non_nullable
as BillingModel,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,contractNumber: freezed == contractNumber ? _self.contractNumber : contractNumber // ignore: cast_nullable_to_non_nullable
as String?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,periodKind: null == periodKind ? _self.periodKind : periodKind // ignore: cast_nullable_to_non_nullable
as PeriodKind,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime,validFrom: null == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime,validUntil: freezed == validUntil ? _self.validUntil : validUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,autoRenew: null == autoRenew ? _self.autoRenew : autoRenew // ignore: cast_nullable_to_non_nullable
as bool,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as double,includedUnits: null == includedUnits ? _self.includedUnits : includedUnits // ignore: cast_nullable_to_non_nullable
as double,unitRate: null == unitRate ? _self.unitRate : unitRate // ignore: cast_nullable_to_non_nullable
as double,standingCharge: null == standingCharge ? _self.standingCharge : standingCharge // ignore: cast_nullable_to_non_nullable
as double,standingChargeCycle: null == standingChargeCycle ? _self.standingChargeCycle : standingChargeCycle // ignore: cast_nullable_to_non_nullable
as StandingChargeCycle,prepaymentAmount: null == prepaymentAmount ? _self.prepaymentAmount : prepaymentAmount // ignore: cast_nullable_to_non_nullable
as double,prepaymentCycle: null == prepaymentCycle ? _self.prepaymentCycle : prepaymentCycle // ignore: cast_nullable_to_non_nullable
as PrepaymentCycle,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,allowanceWarnPercent: null == allowanceWarnPercent ? _self.allowanceWarnPercent : allowanceWarnPercent // ignore: cast_nullable_to_non_nullable
as double,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$PrepaymentAdjustmentCreate {

 double get amount;@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime get effectiveFrom; String get note;
/// Create a copy of PrepaymentAdjustmentCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrepaymentAdjustmentCreateCopyWith<PrepaymentAdjustmentCreate> get copyWith => _$PrepaymentAdjustmentCreateCopyWithImpl<PrepaymentAdjustmentCreate>(this as PrepaymentAdjustmentCreate, _$identity);

  /// Serializes this PrepaymentAdjustmentCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PrepaymentAdjustmentCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrepaymentAdjustmentCreate&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.effectiveFrom, _this.effectiveFrom) || other.effectiveFrom == _this.effectiveFrom)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PrepaymentAdjustmentCreate;
  return Object.hash(runtimeType,_this.amount,_this.effectiveFrom,_this.note);
}

@override
String toString() {
  final _this = this as PrepaymentAdjustmentCreate;
  return 'PrepaymentAdjustmentCreate(amount: ${_this.amount}, effectiveFrom: ${_this.effectiveFrom}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $PrepaymentAdjustmentCreateCopyWith<$Res>  {
  factory $PrepaymentAdjustmentCreateCopyWith(PrepaymentAdjustmentCreate value, $Res Function(PrepaymentAdjustmentCreate) _then) = _$PrepaymentAdjustmentCreateCopyWithImpl;
@useResult
$Res call({
 double amount,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime effectiveFrom, String note
});




}
/// @nodoc
class _$PrepaymentAdjustmentCreateCopyWithImpl<$Res>
    implements $PrepaymentAdjustmentCreateCopyWith<$Res> {
  _$PrepaymentAdjustmentCreateCopyWithImpl(this._self, this._then);

  final PrepaymentAdjustmentCreate _self;
  final $Res Function(PrepaymentAdjustmentCreate) _then;

/// Create a copy of PrepaymentAdjustmentCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = null,Object? effectiveFrom = null,Object? note = null,}) {
  return _then(PrepaymentAdjustmentCreate(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,effectiveFrom: null == effectiveFrom ? _self.effectiveFrom : effectiveFrom // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PrepaymentAdjustmentCreate].
extension PrepaymentAdjustmentCreatePatterns on PrepaymentAdjustmentCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrepaymentAdjustmentCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrepaymentAdjustmentCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrepaymentAdjustmentCreate value)  $default,){
final _that = this;
switch (_that) {
case _PrepaymentAdjustmentCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrepaymentAdjustmentCreate value)?  $default,){
final _that = this;
switch (_that) {
case _PrepaymentAdjustmentCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double amount, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime effectiveFrom,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrepaymentAdjustmentCreate() when $default != null:
return $default(_that.amount,_that.effectiveFrom,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double amount, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime effectiveFrom,  String note)  $default,) {final _that = this;
switch (_that) {
case _PrepaymentAdjustmentCreate():
return $default(_that.amount,_that.effectiveFrom,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double amount, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime effectiveFrom,  String note)?  $default,) {final _that = this;
switch (_that) {
case _PrepaymentAdjustmentCreate() when $default != null:
return $default(_that.amount,_that.effectiveFrom,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrepaymentAdjustmentCreate implements PrepaymentAdjustmentCreate {
  const _PrepaymentAdjustmentCreate({this.amount = 0.0, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) required this.effectiveFrom, this.note = ''});
  factory _PrepaymentAdjustmentCreate.fromJson(Map<String, dynamic> json) => _$PrepaymentAdjustmentCreateFromJson(json);

@override@JsonKey() final  double amount;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) final  DateTime effectiveFrom;
@override@JsonKey() final  String note;

/// Create a copy of PrepaymentAdjustmentCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrepaymentAdjustmentCreateCopyWith<_PrepaymentAdjustmentCreate> get copyWith => __$PrepaymentAdjustmentCreateCopyWithImpl<_PrepaymentAdjustmentCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrepaymentAdjustmentCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrepaymentAdjustmentCreate&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.effectiveFrom, effectiveFrom) || other.effectiveFrom == effectiveFrom)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,amount,effectiveFrom,note);
}

@override
String toString() {
    return 'PrepaymentAdjustmentCreate(amount: $amount, effectiveFrom: $effectiveFrom, note: $note)';
}


}

/// @nodoc
abstract mixin class _$PrepaymentAdjustmentCreateCopyWith<$Res> implements $PrepaymentAdjustmentCreateCopyWith<$Res> {
  factory _$PrepaymentAdjustmentCreateCopyWith(_PrepaymentAdjustmentCreate value, $Res Function(_PrepaymentAdjustmentCreate) _then) = __$PrepaymentAdjustmentCreateCopyWithImpl;
@override @useResult
$Res call({
 double amount,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime effectiveFrom, String note
});




}
/// @nodoc
class __$PrepaymentAdjustmentCreateCopyWithImpl<$Res>
    implements _$PrepaymentAdjustmentCreateCopyWith<$Res> {
  __$PrepaymentAdjustmentCreateCopyWithImpl(this._self, this._then);

  final _PrepaymentAdjustmentCreate _self;
  final $Res Function(_PrepaymentAdjustmentCreate) _then;

/// Create a copy of PrepaymentAdjustmentCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? effectiveFrom = null,Object? note = null,}) {
  return _then(_PrepaymentAdjustmentCreate(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,effectiveFrom: null == effectiveFrom ? _self.effectiveFrom : effectiveFrom // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PrepaymentAdjustmentUpdate {

 double? get amount;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? get effectiveFrom; String? get note;
/// Create a copy of PrepaymentAdjustmentUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrepaymentAdjustmentUpdateCopyWith<PrepaymentAdjustmentUpdate> get copyWith => _$PrepaymentAdjustmentUpdateCopyWithImpl<PrepaymentAdjustmentUpdate>(this as PrepaymentAdjustmentUpdate, _$identity);

  /// Serializes this PrepaymentAdjustmentUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PrepaymentAdjustmentUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrepaymentAdjustmentUpdate&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.effectiveFrom, _this.effectiveFrom) || other.effectiveFrom == _this.effectiveFrom)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PrepaymentAdjustmentUpdate;
  return Object.hash(runtimeType,_this.amount,_this.effectiveFrom,_this.note);
}

@override
String toString() {
  final _this = this as PrepaymentAdjustmentUpdate;
  return 'PrepaymentAdjustmentUpdate(amount: ${_this.amount}, effectiveFrom: ${_this.effectiveFrom}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $PrepaymentAdjustmentUpdateCopyWith<$Res>  {
  factory $PrepaymentAdjustmentUpdateCopyWith(PrepaymentAdjustmentUpdate value, $Res Function(PrepaymentAdjustmentUpdate) _then) = _$PrepaymentAdjustmentUpdateCopyWithImpl;
@useResult
$Res call({
 double? amount,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? effectiveFrom, String? note
});




}
/// @nodoc
class _$PrepaymentAdjustmentUpdateCopyWithImpl<$Res>
    implements $PrepaymentAdjustmentUpdateCopyWith<$Res> {
  _$PrepaymentAdjustmentUpdateCopyWithImpl(this._self, this._then);

  final PrepaymentAdjustmentUpdate _self;
  final $Res Function(PrepaymentAdjustmentUpdate) _then;

/// Create a copy of PrepaymentAdjustmentUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? effectiveFrom = freezed,Object? note = freezed,}) {
  return _then(PrepaymentAdjustmentUpdate(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,effectiveFrom: freezed == effectiveFrom ? _self.effectiveFrom : effectiveFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PrepaymentAdjustmentUpdate].
extension PrepaymentAdjustmentUpdatePatterns on PrepaymentAdjustmentUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrepaymentAdjustmentUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrepaymentAdjustmentUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrepaymentAdjustmentUpdate value)  $default,){
final _that = this;
switch (_that) {
case _PrepaymentAdjustmentUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrepaymentAdjustmentUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _PrepaymentAdjustmentUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? amount, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? effectiveFrom,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrepaymentAdjustmentUpdate() when $default != null:
return $default(_that.amount,_that.effectiveFrom,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? amount, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? effectiveFrom,  String? note)  $default,) {final _that = this;
switch (_that) {
case _PrepaymentAdjustmentUpdate():
return $default(_that.amount,_that.effectiveFrom,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? amount, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? effectiveFrom,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _PrepaymentAdjustmentUpdate() when $default != null:
return $default(_that.amount,_that.effectiveFrom,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrepaymentAdjustmentUpdate implements PrepaymentAdjustmentUpdate {
  const _PrepaymentAdjustmentUpdate({this.amount, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) this.effectiveFrom, this.note});
  factory _PrepaymentAdjustmentUpdate.fromJson(Map<String, dynamic> json) => _$PrepaymentAdjustmentUpdateFromJson(json);

@override final  double? amount;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) final  DateTime? effectiveFrom;
@override final  String? note;

/// Create a copy of PrepaymentAdjustmentUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrepaymentAdjustmentUpdateCopyWith<_PrepaymentAdjustmentUpdate> get copyWith => __$PrepaymentAdjustmentUpdateCopyWithImpl<_PrepaymentAdjustmentUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrepaymentAdjustmentUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrepaymentAdjustmentUpdate&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.effectiveFrom, effectiveFrom) || other.effectiveFrom == effectiveFrom)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,amount,effectiveFrom,note);
}

@override
String toString() {
    return 'PrepaymentAdjustmentUpdate(amount: $amount, effectiveFrom: $effectiveFrom, note: $note)';
}


}

/// @nodoc
abstract mixin class _$PrepaymentAdjustmentUpdateCopyWith<$Res> implements $PrepaymentAdjustmentUpdateCopyWith<$Res> {
  factory _$PrepaymentAdjustmentUpdateCopyWith(_PrepaymentAdjustmentUpdate value, $Res Function(_PrepaymentAdjustmentUpdate) _then) = __$PrepaymentAdjustmentUpdateCopyWithImpl;
@override @useResult
$Res call({
 double? amount,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? effectiveFrom, String? note
});




}
/// @nodoc
class __$PrepaymentAdjustmentUpdateCopyWithImpl<$Res>
    implements _$PrepaymentAdjustmentUpdateCopyWith<$Res> {
  __$PrepaymentAdjustmentUpdateCopyWithImpl(this._self, this._then);

  final _PrepaymentAdjustmentUpdate _self;
  final $Res Function(_PrepaymentAdjustmentUpdate) _then;

/// Create a copy of PrepaymentAdjustmentUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? effectiveFrom = freezed,Object? note = freezed,}) {
  return _then(_PrepaymentAdjustmentUpdate(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,effectiveFrom: freezed == effectiveFrom ? _self.effectiveFrom : effectiveFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PrepaymentAdjustmentOut {

 String get id; String get groupId; String get contractId; double get amount;@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime get effectiveFrom; String get note;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of PrepaymentAdjustmentOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrepaymentAdjustmentOutCopyWith<PrepaymentAdjustmentOut> get copyWith => _$PrepaymentAdjustmentOutCopyWithImpl<PrepaymentAdjustmentOut>(this as PrepaymentAdjustmentOut, _$identity);

  /// Serializes this PrepaymentAdjustmentOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PrepaymentAdjustmentOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrepaymentAdjustmentOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.contractId, _this.contractId) || other.contractId == _this.contractId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.effectiveFrom, _this.effectiveFrom) || other.effectiveFrom == _this.effectiveFrom)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PrepaymentAdjustmentOut;
  return Object.hash(runtimeType,_this.id,_this.groupId,_this.contractId,_this.amount,_this.effectiveFrom,_this.note,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as PrepaymentAdjustmentOut;
  return 'PrepaymentAdjustmentOut(id: ${_this.id}, groupId: ${_this.groupId}, contractId: ${_this.contractId}, amount: ${_this.amount}, effectiveFrom: ${_this.effectiveFrom}, note: ${_this.note}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $PrepaymentAdjustmentOutCopyWith<$Res>  {
  factory $PrepaymentAdjustmentOutCopyWith(PrepaymentAdjustmentOut value, $Res Function(PrepaymentAdjustmentOut) _then) = _$PrepaymentAdjustmentOutCopyWithImpl;
@useResult
$Res call({
 String id, String groupId, String contractId, double amount,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime effectiveFrom, String note,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$PrepaymentAdjustmentOutCopyWithImpl<$Res>
    implements $PrepaymentAdjustmentOutCopyWith<$Res> {
  _$PrepaymentAdjustmentOutCopyWithImpl(this._self, this._then);

  final PrepaymentAdjustmentOut _self;
  final $Res Function(PrepaymentAdjustmentOut) _then;

/// Create a copy of PrepaymentAdjustmentOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? groupId = null,Object? contractId = null,Object? amount = null,Object? effectiveFrom = null,Object? note = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(PrepaymentAdjustmentOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,contractId: null == contractId ? _self.contractId : contractId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,effectiveFrom: null == effectiveFrom ? _self.effectiveFrom : effectiveFrom // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PrepaymentAdjustmentOut].
extension PrepaymentAdjustmentOutPatterns on PrepaymentAdjustmentOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrepaymentAdjustmentOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrepaymentAdjustmentOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrepaymentAdjustmentOut value)  $default,){
final _that = this;
switch (_that) {
case _PrepaymentAdjustmentOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrepaymentAdjustmentOut value)?  $default,){
final _that = this;
switch (_that) {
case _PrepaymentAdjustmentOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String groupId,  String contractId,  double amount, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime effectiveFrom,  String note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrepaymentAdjustmentOut() when $default != null:
return $default(_that.id,_that.groupId,_that.contractId,_that.amount,_that.effectiveFrom,_that.note,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String groupId,  String contractId,  double amount, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime effectiveFrom,  String note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _PrepaymentAdjustmentOut():
return $default(_that.id,_that.groupId,_that.contractId,_that.amount,_that.effectiveFrom,_that.note,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String groupId,  String contractId,  double amount, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime effectiveFrom,  String note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _PrepaymentAdjustmentOut() when $default != null:
return $default(_that.id,_that.groupId,_that.contractId,_that.amount,_that.effectiveFrom,_that.note,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrepaymentAdjustmentOut implements PrepaymentAdjustmentOut {
  const _PrepaymentAdjustmentOut({required this.id, required this.groupId, required this.contractId, required this.amount, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) required this.effectiveFrom, this.note = '', @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _PrepaymentAdjustmentOut.fromJson(Map<String, dynamic> json) => _$PrepaymentAdjustmentOutFromJson(json);

@override final  String id;
@override final  String groupId;
@override final  String contractId;
@override final  double amount;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) final  DateTime effectiveFrom;
@override@JsonKey() final  String note;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of PrepaymentAdjustmentOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrepaymentAdjustmentOutCopyWith<_PrepaymentAdjustmentOut> get copyWith => __$PrepaymentAdjustmentOutCopyWithImpl<_PrepaymentAdjustmentOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrepaymentAdjustmentOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrepaymentAdjustmentOut&&(identical(other.id, id) || other.id == id)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.contractId, contractId) || other.contractId == contractId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.effectiveFrom, effectiveFrom) || other.effectiveFrom == effectiveFrom)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,groupId,contractId,amount,effectiveFrom,note,createdAt,updatedAt);
}

@override
String toString() {
    return 'PrepaymentAdjustmentOut(id: $id, groupId: $groupId, contractId: $contractId, amount: $amount, effectiveFrom: $effectiveFrom, note: $note, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$PrepaymentAdjustmentOutCopyWith<$Res> implements $PrepaymentAdjustmentOutCopyWith<$Res> {
  factory _$PrepaymentAdjustmentOutCopyWith(_PrepaymentAdjustmentOut value, $Res Function(_PrepaymentAdjustmentOut) _then) = __$PrepaymentAdjustmentOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String groupId, String contractId, double amount,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime effectiveFrom, String note,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$PrepaymentAdjustmentOutCopyWithImpl<$Res>
    implements _$PrepaymentAdjustmentOutCopyWith<$Res> {
  __$PrepaymentAdjustmentOutCopyWithImpl(this._self, this._then);

  final _PrepaymentAdjustmentOut _self;
  final $Res Function(_PrepaymentAdjustmentOut) _then;

/// Create a copy of PrepaymentAdjustmentOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? groupId = null,Object? contractId = null,Object? amount = null,Object? effectiveFrom = null,Object? note = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_PrepaymentAdjustmentOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,contractId: null == contractId ? _self.contractId : contractId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,effectiveFrom: null == effectiveFrom ? _self.effectiveFrom : effectiveFrom // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$MeterPaymentCreate {

 double get amount;@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime get paidAt; String get note;
/// Create a copy of MeterPaymentCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterPaymentCreateCopyWith<MeterPaymentCreate> get copyWith => _$MeterPaymentCreateCopyWithImpl<MeterPaymentCreate>(this as MeterPaymentCreate, _$identity);

  /// Serializes this MeterPaymentCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterPaymentCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterPaymentCreate&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.paidAt, _this.paidAt) || other.paidAt == _this.paidAt)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterPaymentCreate;
  return Object.hash(runtimeType,_this.amount,_this.paidAt,_this.note);
}

@override
String toString() {
  final _this = this as MeterPaymentCreate;
  return 'MeterPaymentCreate(amount: ${_this.amount}, paidAt: ${_this.paidAt}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $MeterPaymentCreateCopyWith<$Res>  {
  factory $MeterPaymentCreateCopyWith(MeterPaymentCreate value, $Res Function(MeterPaymentCreate) _then) = _$MeterPaymentCreateCopyWithImpl;
@useResult
$Res call({
 double amount,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime paidAt, String note
});




}
/// @nodoc
class _$MeterPaymentCreateCopyWithImpl<$Res>
    implements $MeterPaymentCreateCopyWith<$Res> {
  _$MeterPaymentCreateCopyWithImpl(this._self, this._then);

  final MeterPaymentCreate _self;
  final $Res Function(MeterPaymentCreate) _then;

/// Create a copy of MeterPaymentCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = null,Object? paidAt = null,Object? note = null,}) {
  return _then(MeterPaymentCreate(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterPaymentCreate].
extension MeterPaymentCreatePatterns on MeterPaymentCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterPaymentCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterPaymentCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterPaymentCreate value)  $default,){
final _that = this;
switch (_that) {
case _MeterPaymentCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterPaymentCreate value)?  $default,){
final _that = this;
switch (_that) {
case _MeterPaymentCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double amount, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime paidAt,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterPaymentCreate() when $default != null:
return $default(_that.amount,_that.paidAt,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double amount, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime paidAt,  String note)  $default,) {final _that = this;
switch (_that) {
case _MeterPaymentCreate():
return $default(_that.amount,_that.paidAt,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double amount, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime paidAt,  String note)?  $default,) {final _that = this;
switch (_that) {
case _MeterPaymentCreate() when $default != null:
return $default(_that.amount,_that.paidAt,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterPaymentCreate implements MeterPaymentCreate {
  const _MeterPaymentCreate({this.amount = 0.0, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) required this.paidAt, this.note = ''});
  factory _MeterPaymentCreate.fromJson(Map<String, dynamic> json) => _$MeterPaymentCreateFromJson(json);

@override@JsonKey() final  double amount;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) final  DateTime paidAt;
@override@JsonKey() final  String note;

/// Create a copy of MeterPaymentCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterPaymentCreateCopyWith<_MeterPaymentCreate> get copyWith => __$MeterPaymentCreateCopyWithImpl<_MeterPaymentCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterPaymentCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterPaymentCreate&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,amount,paidAt,note);
}

@override
String toString() {
    return 'MeterPaymentCreate(amount: $amount, paidAt: $paidAt, note: $note)';
}


}

/// @nodoc
abstract mixin class _$MeterPaymentCreateCopyWith<$Res> implements $MeterPaymentCreateCopyWith<$Res> {
  factory _$MeterPaymentCreateCopyWith(_MeterPaymentCreate value, $Res Function(_MeterPaymentCreate) _then) = __$MeterPaymentCreateCopyWithImpl;
@override @useResult
$Res call({
 double amount,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime paidAt, String note
});




}
/// @nodoc
class __$MeterPaymentCreateCopyWithImpl<$Res>
    implements _$MeterPaymentCreateCopyWith<$Res> {
  __$MeterPaymentCreateCopyWithImpl(this._self, this._then);

  final _MeterPaymentCreate _self;
  final $Res Function(_MeterPaymentCreate) _then;

/// Create a copy of MeterPaymentCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? paidAt = null,Object? note = null,}) {
  return _then(_MeterPaymentCreate(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MeterPaymentUpdate {

 double? get amount;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get paidAt; String? get note;
/// Create a copy of MeterPaymentUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterPaymentUpdateCopyWith<MeterPaymentUpdate> get copyWith => _$MeterPaymentUpdateCopyWithImpl<MeterPaymentUpdate>(this as MeterPaymentUpdate, _$identity);

  /// Serializes this MeterPaymentUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterPaymentUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterPaymentUpdate&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.paidAt, _this.paidAt) || other.paidAt == _this.paidAt)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterPaymentUpdate;
  return Object.hash(runtimeType,_this.amount,_this.paidAt,_this.note);
}

@override
String toString() {
  final _this = this as MeterPaymentUpdate;
  return 'MeterPaymentUpdate(amount: ${_this.amount}, paidAt: ${_this.paidAt}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $MeterPaymentUpdateCopyWith<$Res>  {
  factory $MeterPaymentUpdateCopyWith(MeterPaymentUpdate value, $Res Function(MeterPaymentUpdate) _then) = _$MeterPaymentUpdateCopyWithImpl;
@useResult
$Res call({
 double? amount,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? paidAt, String? note
});




}
/// @nodoc
class _$MeterPaymentUpdateCopyWithImpl<$Res>
    implements $MeterPaymentUpdateCopyWith<$Res> {
  _$MeterPaymentUpdateCopyWithImpl(this._self, this._then);

  final MeterPaymentUpdate _self;
  final $Res Function(MeterPaymentUpdate) _then;

/// Create a copy of MeterPaymentUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? paidAt = freezed,Object? note = freezed,}) {
  return _then(MeterPaymentUpdate(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterPaymentUpdate].
extension MeterPaymentUpdatePatterns on MeterPaymentUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterPaymentUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterPaymentUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterPaymentUpdate value)  $default,){
final _that = this;
switch (_that) {
case _MeterPaymentUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterPaymentUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _MeterPaymentUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? amount, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? paidAt,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterPaymentUpdate() when $default != null:
return $default(_that.amount,_that.paidAt,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? amount, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? paidAt,  String? note)  $default,) {final _that = this;
switch (_that) {
case _MeterPaymentUpdate():
return $default(_that.amount,_that.paidAt,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? amount, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? paidAt,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _MeterPaymentUpdate() when $default != null:
return $default(_that.amount,_that.paidAt,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterPaymentUpdate implements MeterPaymentUpdate {
  const _MeterPaymentUpdate({this.amount, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.paidAt, this.note});
  factory _MeterPaymentUpdate.fromJson(Map<String, dynamic> json) => _$MeterPaymentUpdateFromJson(json);

@override final  double? amount;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? paidAt;
@override final  String? note;

/// Create a copy of MeterPaymentUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterPaymentUpdateCopyWith<_MeterPaymentUpdate> get copyWith => __$MeterPaymentUpdateCopyWithImpl<_MeterPaymentUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterPaymentUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterPaymentUpdate&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,amount,paidAt,note);
}

@override
String toString() {
    return 'MeterPaymentUpdate(amount: $amount, paidAt: $paidAt, note: $note)';
}


}

/// @nodoc
abstract mixin class _$MeterPaymentUpdateCopyWith<$Res> implements $MeterPaymentUpdateCopyWith<$Res> {
  factory _$MeterPaymentUpdateCopyWith(_MeterPaymentUpdate value, $Res Function(_MeterPaymentUpdate) _then) = __$MeterPaymentUpdateCopyWithImpl;
@override @useResult
$Res call({
 double? amount,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? paidAt, String? note
});




}
/// @nodoc
class __$MeterPaymentUpdateCopyWithImpl<$Res>
    implements _$MeterPaymentUpdateCopyWith<$Res> {
  __$MeterPaymentUpdateCopyWithImpl(this._self, this._then);

  final _MeterPaymentUpdate _self;
  final $Res Function(_MeterPaymentUpdate) _then;

/// Create a copy of MeterPaymentUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? paidAt = freezed,Object? note = freezed,}) {
  return _then(_MeterPaymentUpdate(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MeterPaymentOut {

 String get id; String get groupId; String get contractId; double get amount;@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime get paidAt; String get note;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of MeterPaymentOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterPaymentOutCopyWith<MeterPaymentOut> get copyWith => _$MeterPaymentOutCopyWithImpl<MeterPaymentOut>(this as MeterPaymentOut, _$identity);

  /// Serializes this MeterPaymentOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterPaymentOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterPaymentOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.contractId, _this.contractId) || other.contractId == _this.contractId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.paidAt, _this.paidAt) || other.paidAt == _this.paidAt)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterPaymentOut;
  return Object.hash(runtimeType,_this.id,_this.groupId,_this.contractId,_this.amount,_this.paidAt,_this.note,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as MeterPaymentOut;
  return 'MeterPaymentOut(id: ${_this.id}, groupId: ${_this.groupId}, contractId: ${_this.contractId}, amount: ${_this.amount}, paidAt: ${_this.paidAt}, note: ${_this.note}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $MeterPaymentOutCopyWith<$Res>  {
  factory $MeterPaymentOutCopyWith(MeterPaymentOut value, $Res Function(MeterPaymentOut) _then) = _$MeterPaymentOutCopyWithImpl;
@useResult
$Res call({
 String id, String groupId, String contractId, double amount,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime paidAt, String note,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$MeterPaymentOutCopyWithImpl<$Res>
    implements $MeterPaymentOutCopyWith<$Res> {
  _$MeterPaymentOutCopyWithImpl(this._self, this._then);

  final MeterPaymentOut _self;
  final $Res Function(MeterPaymentOut) _then;

/// Create a copy of MeterPaymentOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? groupId = null,Object? contractId = null,Object? amount = null,Object? paidAt = null,Object? note = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(MeterPaymentOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,contractId: null == contractId ? _self.contractId : contractId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterPaymentOut].
extension MeterPaymentOutPatterns on MeterPaymentOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterPaymentOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterPaymentOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterPaymentOut value)  $default,){
final _that = this;
switch (_that) {
case _MeterPaymentOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterPaymentOut value)?  $default,){
final _that = this;
switch (_that) {
case _MeterPaymentOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String groupId,  String contractId,  double amount, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime paidAt,  String note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterPaymentOut() when $default != null:
return $default(_that.id,_that.groupId,_that.contractId,_that.amount,_that.paidAt,_that.note,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String groupId,  String contractId,  double amount, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime paidAt,  String note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MeterPaymentOut():
return $default(_that.id,_that.groupId,_that.contractId,_that.amount,_that.paidAt,_that.note,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String groupId,  String contractId,  double amount, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime paidAt,  String note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MeterPaymentOut() when $default != null:
return $default(_that.id,_that.groupId,_that.contractId,_that.amount,_that.paidAt,_that.note,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterPaymentOut implements MeterPaymentOut {
  const _MeterPaymentOut({required this.id, required this.groupId, required this.contractId, required this.amount, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) required this.paidAt, this.note = '', @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _MeterPaymentOut.fromJson(Map<String, dynamic> json) => _$MeterPaymentOutFromJson(json);

@override final  String id;
@override final  String groupId;
@override final  String contractId;
@override final  double amount;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) final  DateTime paidAt;
@override@JsonKey() final  String note;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of MeterPaymentOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterPaymentOutCopyWith<_MeterPaymentOut> get copyWith => __$MeterPaymentOutCopyWithImpl<_MeterPaymentOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterPaymentOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterPaymentOut&&(identical(other.id, id) || other.id == id)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.contractId, contractId) || other.contractId == contractId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,groupId,contractId,amount,paidAt,note,createdAt,updatedAt);
}

@override
String toString() {
    return 'MeterPaymentOut(id: $id, groupId: $groupId, contractId: $contractId, amount: $amount, paidAt: $paidAt, note: $note, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MeterPaymentOutCopyWith<$Res> implements $MeterPaymentOutCopyWith<$Res> {
  factory _$MeterPaymentOutCopyWith(_MeterPaymentOut value, $Res Function(_MeterPaymentOut) _then) = __$MeterPaymentOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String groupId, String contractId, double amount,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime paidAt, String note,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$MeterPaymentOutCopyWithImpl<$Res>
    implements _$MeterPaymentOutCopyWith<$Res> {
  __$MeterPaymentOutCopyWithImpl(this._self, this._then);

  final _MeterPaymentOut _self;
  final $Res Function(_MeterPaymentOut) _then;

/// Create a copy of MeterPaymentOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? groupId = null,Object? contractId = null,Object? amount = null,Object? paidAt = null,Object? note = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_MeterPaymentOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,contractId: null == contractId ? _self.contractId : contractId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$MeterDeviceCreate {

 String get meterId; String get name; String? get externalId; String? get icon; bool get active;
/// Create a copy of MeterDeviceCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterDeviceCreateCopyWith<MeterDeviceCreate> get copyWith => _$MeterDeviceCreateCopyWithImpl<MeterDeviceCreate>(this as MeterDeviceCreate, _$identity);

  /// Serializes this MeterDeviceCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterDeviceCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterDeviceCreate&&(identical(other.meterId, _this.meterId) || other.meterId == _this.meterId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterDeviceCreate;
  return Object.hash(runtimeType,_this.meterId,_this.name,_this.externalId,_this.icon,_this.active);
}

@override
String toString() {
  final _this = this as MeterDeviceCreate;
  return 'MeterDeviceCreate(meterId: ${_this.meterId}, name: ${_this.name}, externalId: ${_this.externalId}, icon: ${_this.icon}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $MeterDeviceCreateCopyWith<$Res>  {
  factory $MeterDeviceCreateCopyWith(MeterDeviceCreate value, $Res Function(MeterDeviceCreate) _then) = _$MeterDeviceCreateCopyWithImpl;
@useResult
$Res call({
 String meterId, String name, String? externalId, String? icon, bool active
});




}
/// @nodoc
class _$MeterDeviceCreateCopyWithImpl<$Res>
    implements $MeterDeviceCreateCopyWith<$Res> {
  _$MeterDeviceCreateCopyWithImpl(this._self, this._then);

  final MeterDeviceCreate _self;
  final $Res Function(MeterDeviceCreate) _then;

/// Create a copy of MeterDeviceCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? meterId = null,Object? name = null,Object? externalId = freezed,Object? icon = freezed,Object? active = null,}) {
  return _then(MeterDeviceCreate(
meterId: null == meterId ? _self.meterId : meterId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterDeviceCreate].
extension MeterDeviceCreatePatterns on MeterDeviceCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterDeviceCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterDeviceCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterDeviceCreate value)  $default,){
final _that = this;
switch (_that) {
case _MeterDeviceCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterDeviceCreate value)?  $default,){
final _that = this;
switch (_that) {
case _MeterDeviceCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String meterId,  String name,  String? externalId,  String? icon,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterDeviceCreate() when $default != null:
return $default(_that.meterId,_that.name,_that.externalId,_that.icon,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String meterId,  String name,  String? externalId,  String? icon,  bool active)  $default,) {final _that = this;
switch (_that) {
case _MeterDeviceCreate():
return $default(_that.meterId,_that.name,_that.externalId,_that.icon,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String meterId,  String name,  String? externalId,  String? icon,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _MeterDeviceCreate() when $default != null:
return $default(_that.meterId,_that.name,_that.externalId,_that.icon,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterDeviceCreate implements MeterDeviceCreate {
  const _MeterDeviceCreate({required this.meterId, required this.name, this.externalId, this.icon, this.active = true});
  factory _MeterDeviceCreate.fromJson(Map<String, dynamic> json) => _$MeterDeviceCreateFromJson(json);

@override final  String meterId;
@override final  String name;
@override final  String? externalId;
@override final  String? icon;
@override@JsonKey() final  bool active;

/// Create a copy of MeterDeviceCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterDeviceCreateCopyWith<_MeterDeviceCreate> get copyWith => __$MeterDeviceCreateCopyWithImpl<_MeterDeviceCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterDeviceCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterDeviceCreate&&(identical(other.meterId, meterId) || other.meterId == meterId)&&(identical(other.name, name) || other.name == name)&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,meterId,name,externalId,icon,active);
}

@override
String toString() {
    return 'MeterDeviceCreate(meterId: $meterId, name: $name, externalId: $externalId, icon: $icon, active: $active)';
}


}

/// @nodoc
abstract mixin class _$MeterDeviceCreateCopyWith<$Res> implements $MeterDeviceCreateCopyWith<$Res> {
  factory _$MeterDeviceCreateCopyWith(_MeterDeviceCreate value, $Res Function(_MeterDeviceCreate) _then) = __$MeterDeviceCreateCopyWithImpl;
@override @useResult
$Res call({
 String meterId, String name, String? externalId, String? icon, bool active
});




}
/// @nodoc
class __$MeterDeviceCreateCopyWithImpl<$Res>
    implements _$MeterDeviceCreateCopyWith<$Res> {
  __$MeterDeviceCreateCopyWithImpl(this._self, this._then);

  final _MeterDeviceCreate _self;
  final $Res Function(_MeterDeviceCreate) _then;

/// Create a copy of MeterDeviceCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? meterId = null,Object? name = null,Object? externalId = freezed,Object? icon = freezed,Object? active = null,}) {
  return _then(_MeterDeviceCreate(
meterId: null == meterId ? _self.meterId : meterId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MeterDeviceUpdate {

 String? get name; String? get externalId; String? get icon; bool? get active;
/// Create a copy of MeterDeviceUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterDeviceUpdateCopyWith<MeterDeviceUpdate> get copyWith => _$MeterDeviceUpdateCopyWithImpl<MeterDeviceUpdate>(this as MeterDeviceUpdate, _$identity);

  /// Serializes this MeterDeviceUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterDeviceUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterDeviceUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterDeviceUpdate;
  return Object.hash(runtimeType,_this.name,_this.externalId,_this.icon,_this.active);
}

@override
String toString() {
  final _this = this as MeterDeviceUpdate;
  return 'MeterDeviceUpdate(name: ${_this.name}, externalId: ${_this.externalId}, icon: ${_this.icon}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $MeterDeviceUpdateCopyWith<$Res>  {
  factory $MeterDeviceUpdateCopyWith(MeterDeviceUpdate value, $Res Function(MeterDeviceUpdate) _then) = _$MeterDeviceUpdateCopyWithImpl;
@useResult
$Res call({
 String? name, String? externalId, String? icon, bool? active
});




}
/// @nodoc
class _$MeterDeviceUpdateCopyWithImpl<$Res>
    implements $MeterDeviceUpdateCopyWith<$Res> {
  _$MeterDeviceUpdateCopyWithImpl(this._self, this._then);

  final MeterDeviceUpdate _self;
  final $Res Function(MeterDeviceUpdate) _then;

/// Create a copy of MeterDeviceUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? externalId = freezed,Object? icon = freezed,Object? active = freezed,}) {
  return _then(MeterDeviceUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterDeviceUpdate].
extension MeterDeviceUpdatePatterns on MeterDeviceUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterDeviceUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterDeviceUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterDeviceUpdate value)  $default,){
final _that = this;
switch (_that) {
case _MeterDeviceUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterDeviceUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _MeterDeviceUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? externalId,  String? icon,  bool? active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterDeviceUpdate() when $default != null:
return $default(_that.name,_that.externalId,_that.icon,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? externalId,  String? icon,  bool? active)  $default,) {final _that = this;
switch (_that) {
case _MeterDeviceUpdate():
return $default(_that.name,_that.externalId,_that.icon,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? externalId,  String? icon,  bool? active)?  $default,) {final _that = this;
switch (_that) {
case _MeterDeviceUpdate() when $default != null:
return $default(_that.name,_that.externalId,_that.icon,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterDeviceUpdate implements MeterDeviceUpdate {
  const _MeterDeviceUpdate({this.name, this.externalId, this.icon, this.active});
  factory _MeterDeviceUpdate.fromJson(Map<String, dynamic> json) => _$MeterDeviceUpdateFromJson(json);

@override final  String? name;
@override final  String? externalId;
@override final  String? icon;
@override final  bool? active;

/// Create a copy of MeterDeviceUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterDeviceUpdateCopyWith<_MeterDeviceUpdate> get copyWith => __$MeterDeviceUpdateCopyWithImpl<_MeterDeviceUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterDeviceUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterDeviceUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,externalId,icon,active);
}

@override
String toString() {
    return 'MeterDeviceUpdate(name: $name, externalId: $externalId, icon: $icon, active: $active)';
}


}

/// @nodoc
abstract mixin class _$MeterDeviceUpdateCopyWith<$Res> implements $MeterDeviceUpdateCopyWith<$Res> {
  factory _$MeterDeviceUpdateCopyWith(_MeterDeviceUpdate value, $Res Function(_MeterDeviceUpdate) _then) = __$MeterDeviceUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? externalId, String? icon, bool? active
});




}
/// @nodoc
class __$MeterDeviceUpdateCopyWithImpl<$Res>
    implements _$MeterDeviceUpdateCopyWith<$Res> {
  __$MeterDeviceUpdateCopyWithImpl(this._self, this._then);

  final _MeterDeviceUpdate _self;
  final $Res Function(_MeterDeviceUpdate) _then;

/// Create a copy of MeterDeviceUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? externalId = freezed,Object? icon = freezed,Object? active = freezed,}) {
  return _then(_MeterDeviceUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$MeterDeviceOut {

 String get id; String get groupId; String get meterId; String get name; String? get externalId; String? get icon; bool get active;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of MeterDeviceOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterDeviceOutCopyWith<MeterDeviceOut> get copyWith => _$MeterDeviceOutCopyWithImpl<MeterDeviceOut>(this as MeterDeviceOut, _$identity);

  /// Serializes this MeterDeviceOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterDeviceOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterDeviceOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.meterId, _this.meterId) || other.meterId == _this.meterId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterDeviceOut;
  return Object.hash(runtimeType,_this.id,_this.groupId,_this.meterId,_this.name,_this.externalId,_this.icon,_this.active,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as MeterDeviceOut;
  return 'MeterDeviceOut(id: ${_this.id}, groupId: ${_this.groupId}, meterId: ${_this.meterId}, name: ${_this.name}, externalId: ${_this.externalId}, icon: ${_this.icon}, active: ${_this.active}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $MeterDeviceOutCopyWith<$Res>  {
  factory $MeterDeviceOutCopyWith(MeterDeviceOut value, $Res Function(MeterDeviceOut) _then) = _$MeterDeviceOutCopyWithImpl;
@useResult
$Res call({
 String id, String groupId, String meterId, String name, String? externalId, String? icon, bool active,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$MeterDeviceOutCopyWithImpl<$Res>
    implements $MeterDeviceOutCopyWith<$Res> {
  _$MeterDeviceOutCopyWithImpl(this._self, this._then);

  final MeterDeviceOut _self;
  final $Res Function(MeterDeviceOut) _then;

/// Create a copy of MeterDeviceOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? groupId = null,Object? meterId = null,Object? name = null,Object? externalId = freezed,Object? icon = freezed,Object? active = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(MeterDeviceOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,meterId: null == meterId ? _self.meterId : meterId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterDeviceOut].
extension MeterDeviceOutPatterns on MeterDeviceOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterDeviceOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterDeviceOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterDeviceOut value)  $default,){
final _that = this;
switch (_that) {
case _MeterDeviceOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterDeviceOut value)?  $default,){
final _that = this;
switch (_that) {
case _MeterDeviceOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String groupId,  String meterId,  String name,  String? externalId,  String? icon,  bool active, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterDeviceOut() when $default != null:
return $default(_that.id,_that.groupId,_that.meterId,_that.name,_that.externalId,_that.icon,_that.active,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String groupId,  String meterId,  String name,  String? externalId,  String? icon,  bool active, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MeterDeviceOut():
return $default(_that.id,_that.groupId,_that.meterId,_that.name,_that.externalId,_that.icon,_that.active,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String groupId,  String meterId,  String name,  String? externalId,  String? icon,  bool active, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MeterDeviceOut() when $default != null:
return $default(_that.id,_that.groupId,_that.meterId,_that.name,_that.externalId,_that.icon,_that.active,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterDeviceOut implements MeterDeviceOut {
  const _MeterDeviceOut({required this.id, required this.groupId, required this.meterId, required this.name, this.externalId, this.icon, this.active = true, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _MeterDeviceOut.fromJson(Map<String, dynamic> json) => _$MeterDeviceOutFromJson(json);

@override final  String id;
@override final  String groupId;
@override final  String meterId;
@override final  String name;
@override final  String? externalId;
@override final  String? icon;
@override@JsonKey() final  bool active;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of MeterDeviceOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterDeviceOutCopyWith<_MeterDeviceOut> get copyWith => __$MeterDeviceOutCopyWithImpl<_MeterDeviceOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterDeviceOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterDeviceOut&&(identical(other.id, id) || other.id == id)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.meterId, meterId) || other.meterId == meterId)&&(identical(other.name, name) || other.name == name)&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.active, active) || other.active == active)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,groupId,meterId,name,externalId,icon,active,createdAt,updatedAt);
}

@override
String toString() {
    return 'MeterDeviceOut(id: $id, groupId: $groupId, meterId: $meterId, name: $name, externalId: $externalId, icon: $icon, active: $active, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MeterDeviceOutCopyWith<$Res> implements $MeterDeviceOutCopyWith<$Res> {
  factory _$MeterDeviceOutCopyWith(_MeterDeviceOut value, $Res Function(_MeterDeviceOut) _then) = __$MeterDeviceOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String groupId, String meterId, String name, String? externalId, String? icon, bool active,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$MeterDeviceOutCopyWithImpl<$Res>
    implements _$MeterDeviceOutCopyWith<$Res> {
  __$MeterDeviceOutCopyWithImpl(this._self, this._then);

  final _MeterDeviceOut _self;
  final $Res Function(_MeterDeviceOut) _then;

/// Create a copy of MeterDeviceOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? groupId = null,Object? meterId = null,Object? name = null,Object? externalId = freezed,Object? icon = freezed,Object? active = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_MeterDeviceOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,meterId: null == meterId ? _self.meterId : meterId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$MeterReadingCreate {

@JsonKey(name: 'MeterID') String? get meterId; String? get deviceId; double get value; ReadingType get readingType;@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime get readingAt; ReadingSource get source; String get note;
/// Create a copy of MeterReadingCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterReadingCreateCopyWith<MeterReadingCreate> get copyWith => _$MeterReadingCreateCopyWithImpl<MeterReadingCreate>(this as MeterReadingCreate, _$identity);

  /// Serializes this MeterReadingCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterReadingCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterReadingCreate&&(identical(other.meterId, _this.meterId) || other.meterId == _this.meterId)&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.readingType, _this.readingType) || other.readingType == _this.readingType)&&(identical(other.readingAt, _this.readingAt) || other.readingAt == _this.readingAt)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterReadingCreate;
  return Object.hash(runtimeType,_this.meterId,_this.deviceId,_this.value,_this.readingType,_this.readingAt,_this.source,_this.note);
}

@override
String toString() {
  final _this = this as MeterReadingCreate;
  return 'MeterReadingCreate(meterId: ${_this.meterId}, deviceId: ${_this.deviceId}, value: ${_this.value}, readingType: ${_this.readingType}, readingAt: ${_this.readingAt}, source: ${_this.source}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $MeterReadingCreateCopyWith<$Res>  {
  factory $MeterReadingCreateCopyWith(MeterReadingCreate value, $Res Function(MeterReadingCreate) _then) = _$MeterReadingCreateCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MeterID') String? meterId, String? deviceId, double value, ReadingType readingType,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime readingAt, ReadingSource source, String note
});




}
/// @nodoc
class _$MeterReadingCreateCopyWithImpl<$Res>
    implements $MeterReadingCreateCopyWith<$Res> {
  _$MeterReadingCreateCopyWithImpl(this._self, this._then);

  final MeterReadingCreate _self;
  final $Res Function(MeterReadingCreate) _then;

/// Create a copy of MeterReadingCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? meterId = freezed,Object? deviceId = freezed,Object? value = null,Object? readingType = null,Object? readingAt = null,Object? source = null,Object? note = null,}) {
  return _then(MeterReadingCreate(
meterId: freezed == meterId ? _self.meterId : meterId // ignore: cast_nullable_to_non_nullable
as String?,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,readingType: null == readingType ? _self.readingType : readingType // ignore: cast_nullable_to_non_nullable
as ReadingType,readingAt: null == readingAt ? _self.readingAt : readingAt // ignore: cast_nullable_to_non_nullable
as DateTime,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ReadingSource,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterReadingCreate].
extension MeterReadingCreatePatterns on MeterReadingCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterReadingCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterReadingCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterReadingCreate value)  $default,){
final _that = this;
switch (_that) {
case _MeterReadingCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterReadingCreate value)?  $default,){
final _that = this;
switch (_that) {
case _MeterReadingCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MeterID')  String? meterId,  String? deviceId,  double value,  ReadingType readingType, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime readingAt,  ReadingSource source,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterReadingCreate() when $default != null:
return $default(_that.meterId,_that.deviceId,_that.value,_that.readingType,_that.readingAt,_that.source,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MeterID')  String? meterId,  String? deviceId,  double value,  ReadingType readingType, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime readingAt,  ReadingSource source,  String note)  $default,) {final _that = this;
switch (_that) {
case _MeterReadingCreate():
return $default(_that.meterId,_that.deviceId,_that.value,_that.readingType,_that.readingAt,_that.source,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MeterID')  String? meterId,  String? deviceId,  double value,  ReadingType readingType, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime readingAt,  ReadingSource source,  String note)?  $default,) {final _that = this;
switch (_that) {
case _MeterReadingCreate() when $default != null:
return $default(_that.meterId,_that.deviceId,_that.value,_that.readingType,_that.readingAt,_that.source,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterReadingCreate implements MeterReadingCreate {
  const _MeterReadingCreate({@JsonKey(name: 'MeterID') this.meterId, this.deviceId, required this.value, required this.readingType, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) required this.readingAt, this.source = ReadingSource.manual, this.note = ''});
  factory _MeterReadingCreate.fromJson(Map<String, dynamic> json) => _$MeterReadingCreateFromJson(json);

@override@JsonKey(name: 'MeterID') final  String? meterId;
@override final  String? deviceId;
@override final  double value;
@override final  ReadingType readingType;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) final  DateTime readingAt;
@override@JsonKey() final  ReadingSource source;
@override@JsonKey() final  String note;

/// Create a copy of MeterReadingCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterReadingCreateCopyWith<_MeterReadingCreate> get copyWith => __$MeterReadingCreateCopyWithImpl<_MeterReadingCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterReadingCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterReadingCreate&&(identical(other.meterId, meterId) || other.meterId == meterId)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.value, value) || other.value == value)&&(identical(other.readingType, readingType) || other.readingType == readingType)&&(identical(other.readingAt, readingAt) || other.readingAt == readingAt)&&(identical(other.source, source) || other.source == source)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,meterId,deviceId,value,readingType,readingAt,source,note);
}

@override
String toString() {
    return 'MeterReadingCreate(meterId: $meterId, deviceId: $deviceId, value: $value, readingType: $readingType, readingAt: $readingAt, source: $source, note: $note)';
}


}

/// @nodoc
abstract mixin class _$MeterReadingCreateCopyWith<$Res> implements $MeterReadingCreateCopyWith<$Res> {
  factory _$MeterReadingCreateCopyWith(_MeterReadingCreate value, $Res Function(_MeterReadingCreate) _then) = __$MeterReadingCreateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MeterID') String? meterId, String? deviceId, double value, ReadingType readingType,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime readingAt, ReadingSource source, String note
});




}
/// @nodoc
class __$MeterReadingCreateCopyWithImpl<$Res>
    implements _$MeterReadingCreateCopyWith<$Res> {
  __$MeterReadingCreateCopyWithImpl(this._self, this._then);

  final _MeterReadingCreate _self;
  final $Res Function(_MeterReadingCreate) _then;

/// Create a copy of MeterReadingCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? meterId = freezed,Object? deviceId = freezed,Object? value = null,Object? readingType = null,Object? readingAt = null,Object? source = null,Object? note = null,}) {
  return _then(_MeterReadingCreate(
meterId: freezed == meterId ? _self.meterId : meterId // ignore: cast_nullable_to_non_nullable
as String?,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,readingType: null == readingType ? _self.readingType : readingType // ignore: cast_nullable_to_non_nullable
as ReadingType,readingAt: null == readingAt ? _self.readingAt : readingAt // ignore: cast_nullable_to_non_nullable
as DateTime,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ReadingSource,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MeterReadingUpdate {

 double? get value;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get readingAt; String? get note;
/// Create a copy of MeterReadingUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterReadingUpdateCopyWith<MeterReadingUpdate> get copyWith => _$MeterReadingUpdateCopyWithImpl<MeterReadingUpdate>(this as MeterReadingUpdate, _$identity);

  /// Serializes this MeterReadingUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterReadingUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterReadingUpdate&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.readingAt, _this.readingAt) || other.readingAt == _this.readingAt)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterReadingUpdate;
  return Object.hash(runtimeType,_this.value,_this.readingAt,_this.note);
}

@override
String toString() {
  final _this = this as MeterReadingUpdate;
  return 'MeterReadingUpdate(value: ${_this.value}, readingAt: ${_this.readingAt}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $MeterReadingUpdateCopyWith<$Res>  {
  factory $MeterReadingUpdateCopyWith(MeterReadingUpdate value, $Res Function(MeterReadingUpdate) _then) = _$MeterReadingUpdateCopyWithImpl;
@useResult
$Res call({
 double? value,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? readingAt, String? note
});




}
/// @nodoc
class _$MeterReadingUpdateCopyWithImpl<$Res>
    implements $MeterReadingUpdateCopyWith<$Res> {
  _$MeterReadingUpdateCopyWithImpl(this._self, this._then);

  final MeterReadingUpdate _self;
  final $Res Function(MeterReadingUpdate) _then;

/// Create a copy of MeterReadingUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = freezed,Object? readingAt = freezed,Object? note = freezed,}) {
  return _then(MeterReadingUpdate(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double?,readingAt: freezed == readingAt ? _self.readingAt : readingAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterReadingUpdate].
extension MeterReadingUpdatePatterns on MeterReadingUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterReadingUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterReadingUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterReadingUpdate value)  $default,){
final _that = this;
switch (_that) {
case _MeterReadingUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterReadingUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _MeterReadingUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? value, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? readingAt,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterReadingUpdate() when $default != null:
return $default(_that.value,_that.readingAt,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? value, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? readingAt,  String? note)  $default,) {final _that = this;
switch (_that) {
case _MeterReadingUpdate():
return $default(_that.value,_that.readingAt,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? value, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? readingAt,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _MeterReadingUpdate() when $default != null:
return $default(_that.value,_that.readingAt,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterReadingUpdate implements MeterReadingUpdate {
  const _MeterReadingUpdate({this.value, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.readingAt, this.note});
  factory _MeterReadingUpdate.fromJson(Map<String, dynamic> json) => _$MeterReadingUpdateFromJson(json);

@override final  double? value;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? readingAt;
@override final  String? note;

/// Create a copy of MeterReadingUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterReadingUpdateCopyWith<_MeterReadingUpdate> get copyWith => __$MeterReadingUpdateCopyWithImpl<_MeterReadingUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterReadingUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterReadingUpdate&&(identical(other.value, value) || other.value == value)&&(identical(other.readingAt, readingAt) || other.readingAt == readingAt)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,value,readingAt,note);
}

@override
String toString() {
    return 'MeterReadingUpdate(value: $value, readingAt: $readingAt, note: $note)';
}


}

/// @nodoc
abstract mixin class _$MeterReadingUpdateCopyWith<$Res> implements $MeterReadingUpdateCopyWith<$Res> {
  factory _$MeterReadingUpdateCopyWith(_MeterReadingUpdate value, $Res Function(_MeterReadingUpdate) _then) = __$MeterReadingUpdateCopyWithImpl;
@override @useResult
$Res call({
 double? value,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? readingAt, String? note
});




}
/// @nodoc
class __$MeterReadingUpdateCopyWithImpl<$Res>
    implements _$MeterReadingUpdateCopyWith<$Res> {
  __$MeterReadingUpdateCopyWithImpl(this._self, this._then);

  final _MeterReadingUpdate _self;
  final $Res Function(_MeterReadingUpdate) _then;

/// Create a copy of MeterReadingUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? readingAt = freezed,Object? note = freezed,}) {
  return _then(_MeterReadingUpdate(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double?,readingAt: freezed == readingAt ? _self.readingAt : readingAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ImportReadingRow {

@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime get readingAt; double get value; ReadingType get readingType; ReadingSource get source; String? get deviceId; String get note;
/// Create a copy of ImportReadingRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportReadingRowCopyWith<ImportReadingRow> get copyWith => _$ImportReadingRowCopyWithImpl<ImportReadingRow>(this as ImportReadingRow, _$identity);

  /// Serializes this ImportReadingRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImportReadingRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportReadingRow&&(identical(other.readingAt, _this.readingAt) || other.readingAt == _this.readingAt)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.readingType, _this.readingType) || other.readingType == _this.readingType)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImportReadingRow;
  return Object.hash(runtimeType,_this.readingAt,_this.value,_this.readingType,_this.source,_this.deviceId,_this.note);
}

@override
String toString() {
  final _this = this as ImportReadingRow;
  return 'ImportReadingRow(readingAt: ${_this.readingAt}, value: ${_this.value}, readingType: ${_this.readingType}, source: ${_this.source}, deviceId: ${_this.deviceId}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $ImportReadingRowCopyWith<$Res>  {
  factory $ImportReadingRowCopyWith(ImportReadingRow value, $Res Function(ImportReadingRow) _then) = _$ImportReadingRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime readingAt, double value, ReadingType readingType, ReadingSource source, String? deviceId, String note
});




}
/// @nodoc
class _$ImportReadingRowCopyWithImpl<$Res>
    implements $ImportReadingRowCopyWith<$Res> {
  _$ImportReadingRowCopyWithImpl(this._self, this._then);

  final ImportReadingRow _self;
  final $Res Function(ImportReadingRow) _then;

/// Create a copy of ImportReadingRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? readingAt = null,Object? value = null,Object? readingType = null,Object? source = null,Object? deviceId = freezed,Object? note = null,}) {
  return _then(ImportReadingRow(
readingAt: null == readingAt ? _self.readingAt : readingAt // ignore: cast_nullable_to_non_nullable
as DateTime,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,readingType: null == readingType ? _self.readingType : readingType // ignore: cast_nullable_to_non_nullable
as ReadingType,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ReadingSource,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportReadingRow].
extension ImportReadingRowPatterns on ImportReadingRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportReadingRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportReadingRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportReadingRow value)  $default,){
final _that = this;
switch (_that) {
case _ImportReadingRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportReadingRow value)?  $default,){
final _that = this;
switch (_that) {
case _ImportReadingRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime readingAt,  double value,  ReadingType readingType,  ReadingSource source,  String? deviceId,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportReadingRow() when $default != null:
return $default(_that.readingAt,_that.value,_that.readingType,_that.source,_that.deviceId,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime readingAt,  double value,  ReadingType readingType,  ReadingSource source,  String? deviceId,  String note)  $default,) {final _that = this;
switch (_that) {
case _ImportReadingRow():
return $default(_that.readingAt,_that.value,_that.readingType,_that.source,_that.deviceId,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime readingAt,  double value,  ReadingType readingType,  ReadingSource source,  String? deviceId,  String note)?  $default,) {final _that = this;
switch (_that) {
case _ImportReadingRow() when $default != null:
return $default(_that.readingAt,_that.value,_that.readingType,_that.source,_that.deviceId,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportReadingRow implements ImportReadingRow {
  const _ImportReadingRow({@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) required this.readingAt, required this.value, required this.readingType, this.source = ReadingSource.manual, this.deviceId, this.note = ''});
  factory _ImportReadingRow.fromJson(Map<String, dynamic> json) => _$ImportReadingRowFromJson(json);

@override@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) final  DateTime readingAt;
@override final  double value;
@override final  ReadingType readingType;
@override@JsonKey() final  ReadingSource source;
@override final  String? deviceId;
@override@JsonKey() final  String note;

/// Create a copy of ImportReadingRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportReadingRowCopyWith<_ImportReadingRow> get copyWith => __$ImportReadingRowCopyWithImpl<_ImportReadingRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportReadingRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportReadingRow&&(identical(other.readingAt, readingAt) || other.readingAt == readingAt)&&(identical(other.value, value) || other.value == value)&&(identical(other.readingType, readingType) || other.readingType == readingType)&&(identical(other.source, source) || other.source == source)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,readingAt,value,readingType,source,deviceId,note);
}

@override
String toString() {
    return 'ImportReadingRow(readingAt: $readingAt, value: $value, readingType: $readingType, source: $source, deviceId: $deviceId, note: $note)';
}


}

/// @nodoc
abstract mixin class _$ImportReadingRowCopyWith<$Res> implements $ImportReadingRowCopyWith<$Res> {
  factory _$ImportReadingRowCopyWith(_ImportReadingRow value, $Res Function(_ImportReadingRow) _then) = __$ImportReadingRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime readingAt, double value, ReadingType readingType, ReadingSource source, String? deviceId, String note
});




}
/// @nodoc
class __$ImportReadingRowCopyWithImpl<$Res>
    implements _$ImportReadingRowCopyWith<$Res> {
  __$ImportReadingRowCopyWithImpl(this._self, this._then);

  final _ImportReadingRow _self;
  final $Res Function(_ImportReadingRow) _then;

/// Create a copy of ImportReadingRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? readingAt = null,Object? value = null,Object? readingType = null,Object? source = null,Object? deviceId = freezed,Object? note = null,}) {
  return _then(_ImportReadingRow(
readingAt: null == readingAt ? _self.readingAt : readingAt // ignore: cast_nullable_to_non_nullable
as DateTime,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,readingType: null == readingType ? _self.readingType : readingType // ignore: cast_nullable_to_non_nullable
as ReadingType,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ReadingSource,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ImportReadingsResult {

 int get imported; List<ImportRowError> get failed;
/// Create a copy of ImportReadingsResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportReadingsResultCopyWith<ImportReadingsResult> get copyWith => _$ImportReadingsResultCopyWithImpl<ImportReadingsResult>(this as ImportReadingsResult, _$identity);

  /// Serializes this ImportReadingsResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImportReadingsResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportReadingsResult&&(identical(other.imported, _this.imported) || other.imported == _this.imported)&&const DeepCollectionEquality().equals(other.failed, _this.failed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImportReadingsResult;
  return Object.hash(runtimeType,_this.imported,const DeepCollectionEquality().hash(_this.failed));
}

@override
String toString() {
  final _this = this as ImportReadingsResult;
  return 'ImportReadingsResult(imported: ${_this.imported}, failed: ${_this.failed})';
}


}

/// @nodoc
abstract mixin class $ImportReadingsResultCopyWith<$Res>  {
  factory $ImportReadingsResultCopyWith(ImportReadingsResult value, $Res Function(ImportReadingsResult) _then) = _$ImportReadingsResultCopyWithImpl;
@useResult
$Res call({
 int imported, List<ImportRowError> failed
});




}
/// @nodoc
class _$ImportReadingsResultCopyWithImpl<$Res>
    implements $ImportReadingsResultCopyWith<$Res> {
  _$ImportReadingsResultCopyWithImpl(this._self, this._then);

  final ImportReadingsResult _self;
  final $Res Function(ImportReadingsResult) _then;

/// Create a copy of ImportReadingsResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imported = null,Object? failed = null,}) {
  return _then(ImportReadingsResult(
imported: null == imported ? _self.imported : imported // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as List<ImportRowError>,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportReadingsResult].
extension ImportReadingsResultPatterns on ImportReadingsResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportReadingsResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportReadingsResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportReadingsResult value)  $default,){
final _that = this;
switch (_that) {
case _ImportReadingsResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportReadingsResult value)?  $default,){
final _that = this;
switch (_that) {
case _ImportReadingsResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int imported,  List<ImportRowError> failed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportReadingsResult() when $default != null:
return $default(_that.imported,_that.failed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int imported,  List<ImportRowError> failed)  $default,) {final _that = this;
switch (_that) {
case _ImportReadingsResult():
return $default(_that.imported,_that.failed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int imported,  List<ImportRowError> failed)?  $default,) {final _that = this;
switch (_that) {
case _ImportReadingsResult() when $default != null:
return $default(_that.imported,_that.failed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportReadingsResult implements ImportReadingsResult {
  const _ImportReadingsResult({this.imported = 0,  List<ImportRowError> failed = const []}): _failed = failed;
  factory _ImportReadingsResult.fromJson(Map<String, dynamic> json) => _$ImportReadingsResultFromJson(json);

@override@JsonKey() final  int imported;
 final  List<ImportRowError> _failed;
@override@JsonKey() List<ImportRowError> get failed {
  if (_failed is EqualUnmodifiableListView) return _failed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_failed);
}


/// Create a copy of ImportReadingsResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportReadingsResultCopyWith<_ImportReadingsResult> get copyWith => __$ImportReadingsResultCopyWithImpl<_ImportReadingsResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportReadingsResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportReadingsResult&&(identical(other.imported, imported) || other.imported == imported)&&const DeepCollectionEquality().equals(other.failed, _failed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,imported,const DeepCollectionEquality().hash(_failed));
}

@override
String toString() {
    return 'ImportReadingsResult(imported: $imported, failed: $failed)';
}


}

/// @nodoc
abstract mixin class _$ImportReadingsResultCopyWith<$Res> implements $ImportReadingsResultCopyWith<$Res> {
  factory _$ImportReadingsResultCopyWith(_ImportReadingsResult value, $Res Function(_ImportReadingsResult) _then) = __$ImportReadingsResultCopyWithImpl;
@override @useResult
$Res call({
 int imported, List<ImportRowError> failed
});




}
/// @nodoc
class __$ImportReadingsResultCopyWithImpl<$Res>
    implements _$ImportReadingsResultCopyWith<$Res> {
  __$ImportReadingsResultCopyWithImpl(this._self, this._then);

  final _ImportReadingsResult _self;
  final $Res Function(_ImportReadingsResult) _then;

/// Create a copy of ImportReadingsResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imported = null,Object? failed = null,}) {
  return _then(_ImportReadingsResult(
imported: null == imported ? _self.imported : imported // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self._failed : failed // ignore: cast_nullable_to_non_nullable
as List<ImportRowError>,
  ));
}


}


/// @nodoc
mixin _$ImportRowError {

 int get row; String get error;
/// Create a copy of ImportRowError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportRowErrorCopyWith<ImportRowError> get copyWith => _$ImportRowErrorCopyWithImpl<ImportRowError>(this as ImportRowError, _$identity);

  /// Serializes this ImportRowError to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImportRowError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportRowError&&(identical(other.row, _this.row) || other.row == _this.row)&&(identical(other.error, _this.error) || other.error == _this.error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImportRowError;
  return Object.hash(runtimeType,_this.row,_this.error);
}

@override
String toString() {
  final _this = this as ImportRowError;
  return 'ImportRowError(row: ${_this.row}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $ImportRowErrorCopyWith<$Res>  {
  factory $ImportRowErrorCopyWith(ImportRowError value, $Res Function(ImportRowError) _then) = _$ImportRowErrorCopyWithImpl;
@useResult
$Res call({
 int row, String error
});




}
/// @nodoc
class _$ImportRowErrorCopyWithImpl<$Res>
    implements $ImportRowErrorCopyWith<$Res> {
  _$ImportRowErrorCopyWithImpl(this._self, this._then);

  final ImportRowError _self;
  final $Res Function(ImportRowError) _then;

/// Create a copy of ImportRowError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? row = null,Object? error = null,}) {
  return _then(ImportRowError(
row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as int,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportRowError].
extension ImportRowErrorPatterns on ImportRowError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportRowError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportRowError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportRowError value)  $default,){
final _that = this;
switch (_that) {
case _ImportRowError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportRowError value)?  $default,){
final _that = this;
switch (_that) {
case _ImportRowError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int row,  String error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportRowError() when $default != null:
return $default(_that.row,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int row,  String error)  $default,) {final _that = this;
switch (_that) {
case _ImportRowError():
return $default(_that.row,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int row,  String error)?  $default,) {final _that = this;
switch (_that) {
case _ImportRowError() when $default != null:
return $default(_that.row,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportRowError implements ImportRowError {
  const _ImportRowError({required this.row, required this.error});
  factory _ImportRowError.fromJson(Map<String, dynamic> json) => _$ImportRowErrorFromJson(json);

@override final  int row;
@override final  String error;

/// Create a copy of ImportRowError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportRowErrorCopyWith<_ImportRowError> get copyWith => __$ImportRowErrorCopyWithImpl<_ImportRowError>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportRowErrorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportRowError&&(identical(other.row, row) || other.row == row)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,row,error);
}

@override
String toString() {
    return 'ImportRowError(row: $row, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ImportRowErrorCopyWith<$Res> implements $ImportRowErrorCopyWith<$Res> {
  factory _$ImportRowErrorCopyWith(_ImportRowError value, $Res Function(_ImportRowError) _then) = __$ImportRowErrorCopyWithImpl;
@override @useResult
$Res call({
 int row, String error
});




}
/// @nodoc
class __$ImportRowErrorCopyWithImpl<$Res>
    implements _$ImportRowErrorCopyWith<$Res> {
  __$ImportRowErrorCopyWithImpl(this._self, this._then);

  final _ImportRowError _self;
  final $Res Function(_ImportRowError) _then;

/// Create a copy of ImportRowError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? row = null,Object? error = null,}) {
  return _then(_ImportRowError(
row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as int,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$IngestReadingItem {

@JsonKey(name: 'meter_id') String get meterId;@JsonKey(name: 'external_id') String? get externalId; String get type; double get value; DateTime get at; String? get source;
/// Create a copy of IngestReadingItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IngestReadingItemCopyWith<IngestReadingItem> get copyWith => _$IngestReadingItemCopyWithImpl<IngestReadingItem>(this as IngestReadingItem, _$identity);

  /// Serializes this IngestReadingItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IngestReadingItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IngestReadingItem&&(identical(other.meterId, _this.meterId) || other.meterId == _this.meterId)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.source, _this.source) || other.source == _this.source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IngestReadingItem;
  return Object.hash(runtimeType,_this.meterId,_this.externalId,_this.type,_this.value,_this.at,_this.source);
}

@override
String toString() {
  final _this = this as IngestReadingItem;
  return 'IngestReadingItem(meterId: ${_this.meterId}, externalId: ${_this.externalId}, type: ${_this.type}, value: ${_this.value}, at: ${_this.at}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $IngestReadingItemCopyWith<$Res>  {
  factory $IngestReadingItemCopyWith(IngestReadingItem value, $Res Function(IngestReadingItem) _then) = _$IngestReadingItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'meter_id') String meterId,@JsonKey(name: 'external_id') String? externalId, String type, double value, DateTime at, String? source
});




}
/// @nodoc
class _$IngestReadingItemCopyWithImpl<$Res>
    implements $IngestReadingItemCopyWith<$Res> {
  _$IngestReadingItemCopyWithImpl(this._self, this._then);

  final IngestReadingItem _self;
  final $Res Function(IngestReadingItem) _then;

/// Create a copy of IngestReadingItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? meterId = null,Object? externalId = freezed,Object? type = null,Object? value = null,Object? at = null,Object? source = freezed,}) {
  return _then(IngestReadingItem(
meterId: null == meterId ? _self.meterId : meterId // ignore: cast_nullable_to_non_nullable
as String,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [IngestReadingItem].
extension IngestReadingItemPatterns on IngestReadingItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IngestReadingItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IngestReadingItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IngestReadingItem value)  $default,){
final _that = this;
switch (_that) {
case _IngestReadingItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IngestReadingItem value)?  $default,){
final _that = this;
switch (_that) {
case _IngestReadingItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'meter_id')  String meterId, @JsonKey(name: 'external_id')  String? externalId,  String type,  double value,  DateTime at,  String? source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IngestReadingItem() when $default != null:
return $default(_that.meterId,_that.externalId,_that.type,_that.value,_that.at,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'meter_id')  String meterId, @JsonKey(name: 'external_id')  String? externalId,  String type,  double value,  DateTime at,  String? source)  $default,) {final _that = this;
switch (_that) {
case _IngestReadingItem():
return $default(_that.meterId,_that.externalId,_that.type,_that.value,_that.at,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'meter_id')  String meterId, @JsonKey(name: 'external_id')  String? externalId,  String type,  double value,  DateTime at,  String? source)?  $default,) {final _that = this;
switch (_that) {
case _IngestReadingItem() when $default != null:
return $default(_that.meterId,_that.externalId,_that.type,_that.value,_that.at,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IngestReadingItem implements IngestReadingItem {
  const _IngestReadingItem({@JsonKey(name: 'meter_id') required this.meterId, @JsonKey(name: 'external_id') this.externalId, required this.type, required this.value, required this.at, this.source});
  factory _IngestReadingItem.fromJson(Map<String, dynamic> json) => _$IngestReadingItemFromJson(json);

@override@JsonKey(name: 'meter_id') final  String meterId;
@override@JsonKey(name: 'external_id') final  String? externalId;
@override final  String type;
@override final  double value;
@override final  DateTime at;
@override final  String? source;

/// Create a copy of IngestReadingItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IngestReadingItemCopyWith<_IngestReadingItem> get copyWith => __$IngestReadingItemCopyWithImpl<_IngestReadingItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IngestReadingItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IngestReadingItem&&(identical(other.meterId, meterId) || other.meterId == meterId)&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.type, type) || other.type == type)&&(identical(other.value, value) || other.value == value)&&(identical(other.at, at) || other.at == at)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,meterId,externalId,type,value,at,source);
}

@override
String toString() {
    return 'IngestReadingItem(meterId: $meterId, externalId: $externalId, type: $type, value: $value, at: $at, source: $source)';
}


}

/// @nodoc
abstract mixin class _$IngestReadingItemCopyWith<$Res> implements $IngestReadingItemCopyWith<$Res> {
  factory _$IngestReadingItemCopyWith(_IngestReadingItem value, $Res Function(_IngestReadingItem) _then) = __$IngestReadingItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'meter_id') String meterId,@JsonKey(name: 'external_id') String? externalId, String type, double value, DateTime at, String? source
});




}
/// @nodoc
class __$IngestReadingItemCopyWithImpl<$Res>
    implements _$IngestReadingItemCopyWith<$Res> {
  __$IngestReadingItemCopyWithImpl(this._self, this._then);

  final _IngestReadingItem _self;
  final $Res Function(_IngestReadingItem) _then;

/// Create a copy of IngestReadingItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? meterId = null,Object? externalId = freezed,Object? type = null,Object? value = null,Object? at = null,Object? source = freezed,}) {
  return _then(_IngestReadingItem(
meterId: null == meterId ? _self.meterId : meterId // ignore: cast_nullable_to_non_nullable
as String,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$IngestItemResult {

 int get index; String get status; String? get error;
/// Create a copy of IngestItemResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IngestItemResultCopyWith<IngestItemResult> get copyWith => _$IngestItemResultCopyWithImpl<IngestItemResult>(this as IngestItemResult, _$identity);

  /// Serializes this IngestItemResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IngestItemResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IngestItemResult&&(identical(other.index, _this.index) || other.index == _this.index)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.error, _this.error) || other.error == _this.error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IngestItemResult;
  return Object.hash(runtimeType,_this.index,_this.status,_this.error);
}

@override
String toString() {
  final _this = this as IngestItemResult;
  return 'IngestItemResult(index: ${_this.index}, status: ${_this.status}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $IngestItemResultCopyWith<$Res>  {
  factory $IngestItemResultCopyWith(IngestItemResult value, $Res Function(IngestItemResult) _then) = _$IngestItemResultCopyWithImpl;
@useResult
$Res call({
 int index, String status, String? error
});




}
/// @nodoc
class _$IngestItemResultCopyWithImpl<$Res>
    implements $IngestItemResultCopyWith<$Res> {
  _$IngestItemResultCopyWithImpl(this._self, this._then);

  final IngestItemResult _self;
  final $Res Function(IngestItemResult) _then;

/// Create a copy of IngestItemResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,Object? status = null,Object? error = freezed,}) {
  return _then(IngestItemResult(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [IngestItemResult].
extension IngestItemResultPatterns on IngestItemResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IngestItemResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IngestItemResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IngestItemResult value)  $default,){
final _that = this;
switch (_that) {
case _IngestItemResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IngestItemResult value)?  $default,){
final _that = this;
switch (_that) {
case _IngestItemResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int index,  String status,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IngestItemResult() when $default != null:
return $default(_that.index,_that.status,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int index,  String status,  String? error)  $default,) {final _that = this;
switch (_that) {
case _IngestItemResult():
return $default(_that.index,_that.status,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int index,  String status,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _IngestItemResult() when $default != null:
return $default(_that.index,_that.status,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IngestItemResult implements IngestItemResult {
  const _IngestItemResult({required this.index, required this.status, this.error});
  factory _IngestItemResult.fromJson(Map<String, dynamic> json) => _$IngestItemResultFromJson(json);

@override final  int index;
@override final  String status;
@override final  String? error;

/// Create a copy of IngestItemResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IngestItemResultCopyWith<_IngestItemResult> get copyWith => __$IngestItemResultCopyWithImpl<_IngestItemResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IngestItemResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IngestItemResult&&(identical(other.index, index) || other.index == index)&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,index,status,error);
}

@override
String toString() {
    return 'IngestItemResult(index: $index, status: $status, error: $error)';
}


}

/// @nodoc
abstract mixin class _$IngestItemResultCopyWith<$Res> implements $IngestItemResultCopyWith<$Res> {
  factory _$IngestItemResultCopyWith(_IngestItemResult value, $Res Function(_IngestItemResult) _then) = __$IngestItemResultCopyWithImpl;
@override @useResult
$Res call({
 int index, String status, String? error
});




}
/// @nodoc
class __$IngestItemResultCopyWithImpl<$Res>
    implements _$IngestItemResultCopyWith<$Res> {
  __$IngestItemResultCopyWithImpl(this._self, this._then);

  final _IngestItemResult _self;
  final $Res Function(_IngestItemResult) _then;

/// Create a copy of IngestItemResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,Object? status = null,Object? error = freezed,}) {
  return _then(_IngestItemResult(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$IngestResponse {

 int get accepted; int get duplicate; int get errors; List<IngestItemResult> get results;
/// Create a copy of IngestResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IngestResponseCopyWith<IngestResponse> get copyWith => _$IngestResponseCopyWithImpl<IngestResponse>(this as IngestResponse, _$identity);

  /// Serializes this IngestResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IngestResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IngestResponse&&(identical(other.accepted, _this.accepted) || other.accepted == _this.accepted)&&(identical(other.duplicate, _this.duplicate) || other.duplicate == _this.duplicate)&&(identical(other.errors, _this.errors) || other.errors == _this.errors)&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IngestResponse;
  return Object.hash(runtimeType,_this.accepted,_this.duplicate,_this.errors,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as IngestResponse;
  return 'IngestResponse(accepted: ${_this.accepted}, duplicate: ${_this.duplicate}, errors: ${_this.errors}, results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $IngestResponseCopyWith<$Res>  {
  factory $IngestResponseCopyWith(IngestResponse value, $Res Function(IngestResponse) _then) = _$IngestResponseCopyWithImpl;
@useResult
$Res call({
 int accepted, int duplicate, int errors, List<IngestItemResult> results
});




}
/// @nodoc
class _$IngestResponseCopyWithImpl<$Res>
    implements $IngestResponseCopyWith<$Res> {
  _$IngestResponseCopyWithImpl(this._self, this._then);

  final IngestResponse _self;
  final $Res Function(IngestResponse) _then;

/// Create a copy of IngestResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accepted = null,Object? duplicate = null,Object? errors = null,Object? results = null,}) {
  return _then(IngestResponse(
accepted: null == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as int,duplicate: null == duplicate ? _self.duplicate : duplicate // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<IngestItemResult>,
  ));
}

}


/// Adds pattern-matching-related methods to [IngestResponse].
extension IngestResponsePatterns on IngestResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IngestResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IngestResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IngestResponse value)  $default,){
final _that = this;
switch (_that) {
case _IngestResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IngestResponse value)?  $default,){
final _that = this;
switch (_that) {
case _IngestResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int accepted,  int duplicate,  int errors,  List<IngestItemResult> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IngestResponse() when $default != null:
return $default(_that.accepted,_that.duplicate,_that.errors,_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int accepted,  int duplicate,  int errors,  List<IngestItemResult> results)  $default,) {final _that = this;
switch (_that) {
case _IngestResponse():
return $default(_that.accepted,_that.duplicate,_that.errors,_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int accepted,  int duplicate,  int errors,  List<IngestItemResult> results)?  $default,) {final _that = this;
switch (_that) {
case _IngestResponse() when $default != null:
return $default(_that.accepted,_that.duplicate,_that.errors,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IngestResponse implements IngestResponse {
  const _IngestResponse({this.accepted = 0, this.duplicate = 0, this.errors = 0,  List<IngestItemResult> results = const []}): _results = results;
  factory _IngestResponse.fromJson(Map<String, dynamic> json) => _$IngestResponseFromJson(json);

@override@JsonKey() final  int accepted;
@override@JsonKey() final  int duplicate;
@override@JsonKey() final  int errors;
 final  List<IngestItemResult> _results;
@override@JsonKey() List<IngestItemResult> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of IngestResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IngestResponseCopyWith<_IngestResponse> get copyWith => __$IngestResponseCopyWithImpl<_IngestResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IngestResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IngestResponse&&(identical(other.accepted, accepted) || other.accepted == accepted)&&(identical(other.duplicate, duplicate) || other.duplicate == duplicate)&&(identical(other.errors, errors) || other.errors == errors)&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,accepted,duplicate,errors,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'IngestResponse(accepted: $accepted, duplicate: $duplicate, errors: $errors, results: $results)';
}


}

/// @nodoc
abstract mixin class _$IngestResponseCopyWith<$Res> implements $IngestResponseCopyWith<$Res> {
  factory _$IngestResponseCopyWith(_IngestResponse value, $Res Function(_IngestResponse) _then) = __$IngestResponseCopyWithImpl;
@override @useResult
$Res call({
 int accepted, int duplicate, int errors, List<IngestItemResult> results
});




}
/// @nodoc
class __$IngestResponseCopyWithImpl<$Res>
    implements _$IngestResponseCopyWith<$Res> {
  __$IngestResponseCopyWithImpl(this._self, this._then);

  final _IngestResponse _self;
  final $Res Function(_IngestResponse) _then;

/// Create a copy of IngestResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accepted = null,Object? duplicate = null,Object? errors = null,Object? results = null,}) {
  return _then(_IngestResponse(
accepted: null == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as int,duplicate: null == duplicate ? _self.duplicate : duplicate // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<IngestItemResult>,
  ));
}


}


/// @nodoc
mixin _$MeterReadingOut {

 String get id; String get groupId; String get meterId; String? get deviceId; double get value; ReadingType get readingType;@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime get readingAt; ReadingSource get source; String? get externalId; String get note;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of MeterReadingOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterReadingOutCopyWith<MeterReadingOut> get copyWith => _$MeterReadingOutCopyWithImpl<MeterReadingOut>(this as MeterReadingOut, _$identity);

  /// Serializes this MeterReadingOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterReadingOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterReadingOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.meterId, _this.meterId) || other.meterId == _this.meterId)&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.readingType, _this.readingType) || other.readingType == _this.readingType)&&(identical(other.readingAt, _this.readingAt) || other.readingAt == _this.readingAt)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterReadingOut;
  return Object.hash(runtimeType,_this.id,_this.groupId,_this.meterId,_this.deviceId,_this.value,_this.readingType,_this.readingAt,_this.source,_this.externalId,_this.note,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as MeterReadingOut;
  return 'MeterReadingOut(id: ${_this.id}, groupId: ${_this.groupId}, meterId: ${_this.meterId}, deviceId: ${_this.deviceId}, value: ${_this.value}, readingType: ${_this.readingType}, readingAt: ${_this.readingAt}, source: ${_this.source}, externalId: ${_this.externalId}, note: ${_this.note}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $MeterReadingOutCopyWith<$Res>  {
  factory $MeterReadingOutCopyWith(MeterReadingOut value, $Res Function(MeterReadingOut) _then) = _$MeterReadingOutCopyWithImpl;
@useResult
$Res call({
 String id, String groupId, String meterId, String? deviceId, double value, ReadingType readingType,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime readingAt, ReadingSource source, String? externalId, String note,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$MeterReadingOutCopyWithImpl<$Res>
    implements $MeterReadingOutCopyWith<$Res> {
  _$MeterReadingOutCopyWithImpl(this._self, this._then);

  final MeterReadingOut _self;
  final $Res Function(MeterReadingOut) _then;

/// Create a copy of MeterReadingOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? groupId = null,Object? meterId = null,Object? deviceId = freezed,Object? value = null,Object? readingType = null,Object? readingAt = null,Object? source = null,Object? externalId = freezed,Object? note = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(MeterReadingOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,meterId: null == meterId ? _self.meterId : meterId // ignore: cast_nullable_to_non_nullable
as String,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,readingType: null == readingType ? _self.readingType : readingType // ignore: cast_nullable_to_non_nullable
as ReadingType,readingAt: null == readingAt ? _self.readingAt : readingAt // ignore: cast_nullable_to_non_nullable
as DateTime,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ReadingSource,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterReadingOut].
extension MeterReadingOutPatterns on MeterReadingOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterReadingOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterReadingOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterReadingOut value)  $default,){
final _that = this;
switch (_that) {
case _MeterReadingOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterReadingOut value)?  $default,){
final _that = this;
switch (_that) {
case _MeterReadingOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String groupId,  String meterId,  String? deviceId,  double value,  ReadingType readingType, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime readingAt,  ReadingSource source,  String? externalId,  String note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterReadingOut() when $default != null:
return $default(_that.id,_that.groupId,_that.meterId,_that.deviceId,_that.value,_that.readingType,_that.readingAt,_that.source,_that.externalId,_that.note,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String groupId,  String meterId,  String? deviceId,  double value,  ReadingType readingType, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime readingAt,  ReadingSource source,  String? externalId,  String note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MeterReadingOut():
return $default(_that.id,_that.groupId,_that.meterId,_that.deviceId,_that.value,_that.readingType,_that.readingAt,_that.source,_that.externalId,_that.note,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String groupId,  String meterId,  String? deviceId,  double value,  ReadingType readingType, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime readingAt,  ReadingSource source,  String? externalId,  String note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MeterReadingOut() when $default != null:
return $default(_that.id,_that.groupId,_that.meterId,_that.deviceId,_that.value,_that.readingType,_that.readingAt,_that.source,_that.externalId,_that.note,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterReadingOut implements MeterReadingOut {
  const _MeterReadingOut({required this.id, required this.groupId, required this.meterId, this.deviceId, required this.value, required this.readingType, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) required this.readingAt, required this.source, this.externalId, this.note = '', @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _MeterReadingOut.fromJson(Map<String, dynamic> json) => _$MeterReadingOutFromJson(json);

@override final  String id;
@override final  String groupId;
@override final  String meterId;
@override final  String? deviceId;
@override final  double value;
@override final  ReadingType readingType;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) final  DateTime readingAt;
@override final  ReadingSource source;
@override final  String? externalId;
@override@JsonKey() final  String note;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of MeterReadingOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterReadingOutCopyWith<_MeterReadingOut> get copyWith => __$MeterReadingOutCopyWithImpl<_MeterReadingOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterReadingOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterReadingOut&&(identical(other.id, id) || other.id == id)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.meterId, meterId) || other.meterId == meterId)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.value, value) || other.value == value)&&(identical(other.readingType, readingType) || other.readingType == readingType)&&(identical(other.readingAt, readingAt) || other.readingAt == readingAt)&&(identical(other.source, source) || other.source == source)&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,groupId,meterId,deviceId,value,readingType,readingAt,source,externalId,note,createdAt,updatedAt);
}

@override
String toString() {
    return 'MeterReadingOut(id: $id, groupId: $groupId, meterId: $meterId, deviceId: $deviceId, value: $value, readingType: $readingType, readingAt: $readingAt, source: $source, externalId: $externalId, note: $note, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MeterReadingOutCopyWith<$Res> implements $MeterReadingOutCopyWith<$Res> {
  factory _$MeterReadingOutCopyWith(_MeterReadingOut value, $Res Function(_MeterReadingOut) _then) = __$MeterReadingOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String groupId, String meterId, String? deviceId, double value, ReadingType readingType,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime readingAt, ReadingSource source, String? externalId, String note,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$MeterReadingOutCopyWithImpl<$Res>
    implements _$MeterReadingOutCopyWith<$Res> {
  __$MeterReadingOutCopyWithImpl(this._self, this._then);

  final _MeterReadingOut _self;
  final $Res Function(_MeterReadingOut) _then;

/// Create a copy of MeterReadingOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? groupId = null,Object? meterId = null,Object? deviceId = freezed,Object? value = null,Object? readingType = null,Object? readingAt = null,Object? source = null,Object? externalId = freezed,Object? note = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_MeterReadingOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,meterId: null == meterId ? _self.meterId : meterId // ignore: cast_nullable_to_non_nullable
as String,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,readingType: null == readingType ? _self.readingType : readingType // ignore: cast_nullable_to_non_nullable
as ReadingType,readingAt: null == readingAt ? _self.readingAt : readingAt // ignore: cast_nullable_to_non_nullable
as DateTime,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ReadingSource,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$CostResult {

 double get baseCost; double get overageCost; double get standingCost; double get total;
/// Create a copy of CostResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CostResultCopyWith<CostResult> get copyWith => _$CostResultCopyWithImpl<CostResult>(this as CostResult, _$identity);

  /// Serializes this CostResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CostResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CostResult&&(identical(other.baseCost, _this.baseCost) || other.baseCost == _this.baseCost)&&(identical(other.overageCost, _this.overageCost) || other.overageCost == _this.overageCost)&&(identical(other.standingCost, _this.standingCost) || other.standingCost == _this.standingCost)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CostResult;
  return Object.hash(runtimeType,_this.baseCost,_this.overageCost,_this.standingCost,_this.total);
}

@override
String toString() {
  final _this = this as CostResult;
  return 'CostResult(baseCost: ${_this.baseCost}, overageCost: ${_this.overageCost}, standingCost: ${_this.standingCost}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $CostResultCopyWith<$Res>  {
  factory $CostResultCopyWith(CostResult value, $Res Function(CostResult) _then) = _$CostResultCopyWithImpl;
@useResult
$Res call({
 double baseCost, double overageCost, double standingCost, double total
});




}
/// @nodoc
class _$CostResultCopyWithImpl<$Res>
    implements $CostResultCopyWith<$Res> {
  _$CostResultCopyWithImpl(this._self, this._then);

  final CostResult _self;
  final $Res Function(CostResult) _then;

/// Create a copy of CostResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseCost = null,Object? overageCost = null,Object? standingCost = null,Object? total = null,}) {
  return _then(CostResult(
baseCost: null == baseCost ? _self.baseCost : baseCost // ignore: cast_nullable_to_non_nullable
as double,overageCost: null == overageCost ? _self.overageCost : overageCost // ignore: cast_nullable_to_non_nullable
as double,standingCost: null == standingCost ? _self.standingCost : standingCost // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [CostResult].
extension CostResultPatterns on CostResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CostResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CostResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CostResult value)  $default,){
final _that = this;
switch (_that) {
case _CostResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CostResult value)?  $default,){
final _that = this;
switch (_that) {
case _CostResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double baseCost,  double overageCost,  double standingCost,  double total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CostResult() when $default != null:
return $default(_that.baseCost,_that.overageCost,_that.standingCost,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double baseCost,  double overageCost,  double standingCost,  double total)  $default,) {final _that = this;
switch (_that) {
case _CostResult():
return $default(_that.baseCost,_that.overageCost,_that.standingCost,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double baseCost,  double overageCost,  double standingCost,  double total)?  $default,) {final _that = this;
switch (_that) {
case _CostResult() when $default != null:
return $default(_that.baseCost,_that.overageCost,_that.standingCost,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CostResult implements CostResult {
  const _CostResult({this.baseCost = 0.0, this.overageCost = 0.0, this.standingCost = 0.0, this.total = 0.0});
  factory _CostResult.fromJson(Map<String, dynamic> json) => _$CostResultFromJson(json);

@override@JsonKey() final  double baseCost;
@override@JsonKey() final  double overageCost;
@override@JsonKey() final  double standingCost;
@override@JsonKey() final  double total;

/// Create a copy of CostResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CostResultCopyWith<_CostResult> get copyWith => __$CostResultCopyWithImpl<_CostResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CostResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CostResult&&(identical(other.baseCost, baseCost) || other.baseCost == baseCost)&&(identical(other.overageCost, overageCost) || other.overageCost == overageCost)&&(identical(other.standingCost, standingCost) || other.standingCost == standingCost)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,baseCost,overageCost,standingCost,total);
}

@override
String toString() {
    return 'CostResult(baseCost: $baseCost, overageCost: $overageCost, standingCost: $standingCost, total: $total)';
}


}

/// @nodoc
abstract mixin class _$CostResultCopyWith<$Res> implements $CostResultCopyWith<$Res> {
  factory _$CostResultCopyWith(_CostResult value, $Res Function(_CostResult) _then) = __$CostResultCopyWithImpl;
@override @useResult
$Res call({
 double baseCost, double overageCost, double standingCost, double total
});




}
/// @nodoc
class __$CostResultCopyWithImpl<$Res>
    implements _$CostResultCopyWith<$Res> {
  __$CostResultCopyWithImpl(this._self, this._then);

  final _CostResult _self;
  final $Res Function(_CostResult) _then;

/// Create a copy of CostResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseCost = null,Object? overageCost = null,Object? standingCost = null,Object? total = null,}) {
  return _then(_CostResult(
baseCost: null == baseCost ? _self.baseCost : baseCost // ignore: cast_nullable_to_non_nullable
as double,overageCost: null == overageCost ? _self.overageCost : overageCost // ignore: cast_nullable_to_non_nullable
as double,standingCost: null == standingCost ? _self.standingCost : standingCost // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$Projection {

 double get projectedCost; double get projectedPrepaid; double get projectedSettlement;
/// Create a copy of Projection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectionCopyWith<Projection> get copyWith => _$ProjectionCopyWithImpl<Projection>(this as Projection, _$identity);

  /// Serializes this Projection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Projection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Projection&&(identical(other.projectedCost, _this.projectedCost) || other.projectedCost == _this.projectedCost)&&(identical(other.projectedPrepaid, _this.projectedPrepaid) || other.projectedPrepaid == _this.projectedPrepaid)&&(identical(other.projectedSettlement, _this.projectedSettlement) || other.projectedSettlement == _this.projectedSettlement));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Projection;
  return Object.hash(runtimeType,_this.projectedCost,_this.projectedPrepaid,_this.projectedSettlement);
}

@override
String toString() {
  final _this = this as Projection;
  return 'Projection(projectedCost: ${_this.projectedCost}, projectedPrepaid: ${_this.projectedPrepaid}, projectedSettlement: ${_this.projectedSettlement})';
}


}

/// @nodoc
abstract mixin class $ProjectionCopyWith<$Res>  {
  factory $ProjectionCopyWith(Projection value, $Res Function(Projection) _then) = _$ProjectionCopyWithImpl;
@useResult
$Res call({
 double projectedCost, double projectedPrepaid, double projectedSettlement
});




}
/// @nodoc
class _$ProjectionCopyWithImpl<$Res>
    implements $ProjectionCopyWith<$Res> {
  _$ProjectionCopyWithImpl(this._self, this._then);

  final Projection _self;
  final $Res Function(Projection) _then;

/// Create a copy of Projection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? projectedCost = null,Object? projectedPrepaid = null,Object? projectedSettlement = null,}) {
  return _then(Projection(
projectedCost: null == projectedCost ? _self.projectedCost : projectedCost // ignore: cast_nullable_to_non_nullable
as double,projectedPrepaid: null == projectedPrepaid ? _self.projectedPrepaid : projectedPrepaid // ignore: cast_nullable_to_non_nullable
as double,projectedSettlement: null == projectedSettlement ? _self.projectedSettlement : projectedSettlement // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Projection].
extension ProjectionPatterns on Projection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Projection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Projection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Projection value)  $default,){
final _that = this;
switch (_that) {
case _Projection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Projection value)?  $default,){
final _that = this;
switch (_that) {
case _Projection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double projectedCost,  double projectedPrepaid,  double projectedSettlement)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Projection() when $default != null:
return $default(_that.projectedCost,_that.projectedPrepaid,_that.projectedSettlement);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double projectedCost,  double projectedPrepaid,  double projectedSettlement)  $default,) {final _that = this;
switch (_that) {
case _Projection():
return $default(_that.projectedCost,_that.projectedPrepaid,_that.projectedSettlement);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double projectedCost,  double projectedPrepaid,  double projectedSettlement)?  $default,) {final _that = this;
switch (_that) {
case _Projection() when $default != null:
return $default(_that.projectedCost,_that.projectedPrepaid,_that.projectedSettlement);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Projection implements Projection {
  const _Projection({this.projectedCost = 0.0, this.projectedPrepaid = 0.0, this.projectedSettlement = 0.0});
  factory _Projection.fromJson(Map<String, dynamic> json) => _$ProjectionFromJson(json);

@override@JsonKey() final  double projectedCost;
@override@JsonKey() final  double projectedPrepaid;
@override@JsonKey() final  double projectedSettlement;

/// Create a copy of Projection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProjectionCopyWith<_Projection> get copyWith => __$ProjectionCopyWithImpl<_Projection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProjectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Projection&&(identical(other.projectedCost, projectedCost) || other.projectedCost == projectedCost)&&(identical(other.projectedPrepaid, projectedPrepaid) || other.projectedPrepaid == projectedPrepaid)&&(identical(other.projectedSettlement, projectedSettlement) || other.projectedSettlement == projectedSettlement));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,projectedCost,projectedPrepaid,projectedSettlement);
}

@override
String toString() {
    return 'Projection(projectedCost: $projectedCost, projectedPrepaid: $projectedPrepaid, projectedSettlement: $projectedSettlement)';
}


}

/// @nodoc
abstract mixin class _$ProjectionCopyWith<$Res> implements $ProjectionCopyWith<$Res> {
  factory _$ProjectionCopyWith(_Projection value, $Res Function(_Projection) _then) = __$ProjectionCopyWithImpl;
@override @useResult
$Res call({
 double projectedCost, double projectedPrepaid, double projectedSettlement
});




}
/// @nodoc
class __$ProjectionCopyWithImpl<$Res>
    implements _$ProjectionCopyWith<$Res> {
  __$ProjectionCopyWithImpl(this._self, this._then);

  final _Projection _self;
  final $Res Function(_Projection) _then;

/// Create a copy of Projection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? projectedCost = null,Object? projectedPrepaid = null,Object? projectedSettlement = null,}) {
  return _then(_Projection(
projectedCost: null == projectedCost ? _self.projectedCost : projectedCost // ignore: cast_nullable_to_non_nullable
as double,projectedPrepaid: null == projectedPrepaid ? _self.projectedPrepaid : projectedPrepaid // ignore: cast_nullable_to_non_nullable
as double,projectedSettlement: null == projectedSettlement ? _self.projectedSettlement : projectedSettlement // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$TimeSeriesBucket {

 DateTime get at; double get consumption; double? get cost;
/// Create a copy of TimeSeriesBucket
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimeSeriesBucketCopyWith<TimeSeriesBucket> get copyWith => _$TimeSeriesBucketCopyWithImpl<TimeSeriesBucket>(this as TimeSeriesBucket, _$identity);

  /// Serializes this TimeSeriesBucket to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TimeSeriesBucket;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimeSeriesBucket&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.consumption, _this.consumption) || other.consumption == _this.consumption)&&(identical(other.cost, _this.cost) || other.cost == _this.cost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TimeSeriesBucket;
  return Object.hash(runtimeType,_this.at,_this.consumption,_this.cost);
}

@override
String toString() {
  final _this = this as TimeSeriesBucket;
  return 'TimeSeriesBucket(at: ${_this.at}, consumption: ${_this.consumption}, cost: ${_this.cost})';
}


}

/// @nodoc
abstract mixin class $TimeSeriesBucketCopyWith<$Res>  {
  factory $TimeSeriesBucketCopyWith(TimeSeriesBucket value, $Res Function(TimeSeriesBucket) _then) = _$TimeSeriesBucketCopyWithImpl;
@useResult
$Res call({
 DateTime at, double consumption, double? cost
});




}
/// @nodoc
class _$TimeSeriesBucketCopyWithImpl<$Res>
    implements $TimeSeriesBucketCopyWith<$Res> {
  _$TimeSeriesBucketCopyWithImpl(this._self, this._then);

  final TimeSeriesBucket _self;
  final $Res Function(TimeSeriesBucket) _then;

/// Create a copy of TimeSeriesBucket
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? at = null,Object? consumption = null,Object? cost = freezed,}) {
  return _then(TimeSeriesBucket(
at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,consumption: null == consumption ? _self.consumption : consumption // ignore: cast_nullable_to_non_nullable
as double,cost: freezed == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [TimeSeriesBucket].
extension TimeSeriesBucketPatterns on TimeSeriesBucket {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimeSeriesBucket value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimeSeriesBucket() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimeSeriesBucket value)  $default,){
final _that = this;
switch (_that) {
case _TimeSeriesBucket():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimeSeriesBucket value)?  $default,){
final _that = this;
switch (_that) {
case _TimeSeriesBucket() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime at,  double consumption,  double? cost)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimeSeriesBucket() when $default != null:
return $default(_that.at,_that.consumption,_that.cost);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime at,  double consumption,  double? cost)  $default,) {final _that = this;
switch (_that) {
case _TimeSeriesBucket():
return $default(_that.at,_that.consumption,_that.cost);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime at,  double consumption,  double? cost)?  $default,) {final _that = this;
switch (_that) {
case _TimeSeriesBucket() when $default != null:
return $default(_that.at,_that.consumption,_that.cost);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimeSeriesBucket implements TimeSeriesBucket {
  const _TimeSeriesBucket({required this.at, this.consumption = 0.0, this.cost});
  factory _TimeSeriesBucket.fromJson(Map<String, dynamic> json) => _$TimeSeriesBucketFromJson(json);

@override final  DateTime at;
@override@JsonKey() final  double consumption;
@override final  double? cost;

/// Create a copy of TimeSeriesBucket
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimeSeriesBucketCopyWith<_TimeSeriesBucket> get copyWith => __$TimeSeriesBucketCopyWithImpl<_TimeSeriesBucket>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimeSeriesBucketToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimeSeriesBucket&&(identical(other.at, at) || other.at == at)&&(identical(other.consumption, consumption) || other.consumption == consumption)&&(identical(other.cost, cost) || other.cost == cost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,at,consumption,cost);
}

@override
String toString() {
    return 'TimeSeriesBucket(at: $at, consumption: $consumption, cost: $cost)';
}


}

/// @nodoc
abstract mixin class _$TimeSeriesBucketCopyWith<$Res> implements $TimeSeriesBucketCopyWith<$Res> {
  factory _$TimeSeriesBucketCopyWith(_TimeSeriesBucket value, $Res Function(_TimeSeriesBucket) _then) = __$TimeSeriesBucketCopyWithImpl;
@override @useResult
$Res call({
 DateTime at, double consumption, double? cost
});




}
/// @nodoc
class __$TimeSeriesBucketCopyWithImpl<$Res>
    implements _$TimeSeriesBucketCopyWith<$Res> {
  __$TimeSeriesBucketCopyWithImpl(this._self, this._then);

  final _TimeSeriesBucket _self;
  final $Res Function(_TimeSeriesBucket) _then;

/// Create a copy of TimeSeriesBucket
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? at = null,Object? consumption = null,Object? cost = freezed,}) {
  return _then(_TimeSeriesBucket(
at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,consumption: null == consumption ? _self.consumption : consumption // ignore: cast_nullable_to_non_nullable
as double,cost: freezed == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$DeviceBreakdownItem {

 String get deviceId; String get deviceName; double get consumed;
/// Create a copy of DeviceBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceBreakdownItemCopyWith<DeviceBreakdownItem> get copyWith => _$DeviceBreakdownItemCopyWithImpl<DeviceBreakdownItem>(this as DeviceBreakdownItem, _$identity);

  /// Serializes this DeviceBreakdownItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DeviceBreakdownItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceBreakdownItem&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.deviceName, _this.deviceName) || other.deviceName == _this.deviceName)&&(identical(other.consumed, _this.consumed) || other.consumed == _this.consumed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DeviceBreakdownItem;
  return Object.hash(runtimeType,_this.deviceId,_this.deviceName,_this.consumed);
}

@override
String toString() {
  final _this = this as DeviceBreakdownItem;
  return 'DeviceBreakdownItem(deviceId: ${_this.deviceId}, deviceName: ${_this.deviceName}, consumed: ${_this.consumed})';
}


}

/// @nodoc
abstract mixin class $DeviceBreakdownItemCopyWith<$Res>  {
  factory $DeviceBreakdownItemCopyWith(DeviceBreakdownItem value, $Res Function(DeviceBreakdownItem) _then) = _$DeviceBreakdownItemCopyWithImpl;
@useResult
$Res call({
 String deviceId, String deviceName, double consumed
});




}
/// @nodoc
class _$DeviceBreakdownItemCopyWithImpl<$Res>
    implements $DeviceBreakdownItemCopyWith<$Res> {
  _$DeviceBreakdownItemCopyWithImpl(this._self, this._then);

  final DeviceBreakdownItem _self;
  final $Res Function(DeviceBreakdownItem) _then;

/// Create a copy of DeviceBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deviceId = null,Object? deviceName = null,Object? consumed = null,}) {
  return _then(DeviceBreakdownItem(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,deviceName: null == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String,consumed: null == consumed ? _self.consumed : consumed // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceBreakdownItem].
extension DeviceBreakdownItemPatterns on DeviceBreakdownItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceBreakdownItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceBreakdownItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceBreakdownItem value)  $default,){
final _that = this;
switch (_that) {
case _DeviceBreakdownItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceBreakdownItem value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceBreakdownItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String deviceId,  String deviceName,  double consumed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceBreakdownItem() when $default != null:
return $default(_that.deviceId,_that.deviceName,_that.consumed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String deviceId,  String deviceName,  double consumed)  $default,) {final _that = this;
switch (_that) {
case _DeviceBreakdownItem():
return $default(_that.deviceId,_that.deviceName,_that.consumed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String deviceId,  String deviceName,  double consumed)?  $default,) {final _that = this;
switch (_that) {
case _DeviceBreakdownItem() when $default != null:
return $default(_that.deviceId,_that.deviceName,_that.consumed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceBreakdownItem implements DeviceBreakdownItem {
  const _DeviceBreakdownItem({required this.deviceId, required this.deviceName, this.consumed = 0.0});
  factory _DeviceBreakdownItem.fromJson(Map<String, dynamic> json) => _$DeviceBreakdownItemFromJson(json);

@override final  String deviceId;
@override final  String deviceName;
@override@JsonKey() final  double consumed;

/// Create a copy of DeviceBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceBreakdownItemCopyWith<_DeviceBreakdownItem> get copyWith => __$DeviceBreakdownItemCopyWithImpl<_DeviceBreakdownItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceBreakdownItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceBreakdownItem&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.deviceName, deviceName) || other.deviceName == deviceName)&&(identical(other.consumed, consumed) || other.consumed == consumed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deviceId,deviceName,consumed);
}

@override
String toString() {
    return 'DeviceBreakdownItem(deviceId: $deviceId, deviceName: $deviceName, consumed: $consumed)';
}


}

/// @nodoc
abstract mixin class _$DeviceBreakdownItemCopyWith<$Res> implements $DeviceBreakdownItemCopyWith<$Res> {
  factory _$DeviceBreakdownItemCopyWith(_DeviceBreakdownItem value, $Res Function(_DeviceBreakdownItem) _then) = __$DeviceBreakdownItemCopyWithImpl;
@override @useResult
$Res call({
 String deviceId, String deviceName, double consumed
});




}
/// @nodoc
class __$DeviceBreakdownItemCopyWithImpl<$Res>
    implements _$DeviceBreakdownItemCopyWith<$Res> {
  __$DeviceBreakdownItemCopyWithImpl(this._self, this._then);

  final _DeviceBreakdownItem _self;
  final $Res Function(_DeviceBreakdownItem) _then;

/// Create a copy of DeviceBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deviceId = null,Object? deviceName = null,Object? consumed = null,}) {
  return _then(_DeviceBreakdownItem(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,deviceName: null == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String,consumed: null == consumed ? _self.consumed : consumed // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$AnomalyOut {

 String get readingId; double get value;@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime get readingAt; double get mean; double get stdDev; double get deviation;
/// Create a copy of AnomalyOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnomalyOutCopyWith<AnomalyOut> get copyWith => _$AnomalyOutCopyWithImpl<AnomalyOut>(this as AnomalyOut, _$identity);

  /// Serializes this AnomalyOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnomalyOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnomalyOut&&(identical(other.readingId, _this.readingId) || other.readingId == _this.readingId)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.readingAt, _this.readingAt) || other.readingAt == _this.readingAt)&&(identical(other.mean, _this.mean) || other.mean == _this.mean)&&(identical(other.stdDev, _this.stdDev) || other.stdDev == _this.stdDev)&&(identical(other.deviation, _this.deviation) || other.deviation == _this.deviation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnomalyOut;
  return Object.hash(runtimeType,_this.readingId,_this.value,_this.readingAt,_this.mean,_this.stdDev,_this.deviation);
}

@override
String toString() {
  final _this = this as AnomalyOut;
  return 'AnomalyOut(readingId: ${_this.readingId}, value: ${_this.value}, readingAt: ${_this.readingAt}, mean: ${_this.mean}, stdDev: ${_this.stdDev}, deviation: ${_this.deviation})';
}


}

/// @nodoc
abstract mixin class $AnomalyOutCopyWith<$Res>  {
  factory $AnomalyOutCopyWith(AnomalyOut value, $Res Function(AnomalyOut) _then) = _$AnomalyOutCopyWithImpl;
@useResult
$Res call({
 String readingId, double value,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime readingAt, double mean, double stdDev, double deviation
});




}
/// @nodoc
class _$AnomalyOutCopyWithImpl<$Res>
    implements $AnomalyOutCopyWith<$Res> {
  _$AnomalyOutCopyWithImpl(this._self, this._then);

  final AnomalyOut _self;
  final $Res Function(AnomalyOut) _then;

/// Create a copy of AnomalyOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? readingId = null,Object? value = null,Object? readingAt = null,Object? mean = null,Object? stdDev = null,Object? deviation = null,}) {
  return _then(AnomalyOut(
readingId: null == readingId ? _self.readingId : readingId // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,readingAt: null == readingAt ? _self.readingAt : readingAt // ignore: cast_nullable_to_non_nullable
as DateTime,mean: null == mean ? _self.mean : mean // ignore: cast_nullable_to_non_nullable
as double,stdDev: null == stdDev ? _self.stdDev : stdDev // ignore: cast_nullable_to_non_nullable
as double,deviation: null == deviation ? _self.deviation : deviation // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AnomalyOut].
extension AnomalyOutPatterns on AnomalyOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnomalyOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnomalyOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnomalyOut value)  $default,){
final _that = this;
switch (_that) {
case _AnomalyOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnomalyOut value)?  $default,){
final _that = this;
switch (_that) {
case _AnomalyOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String readingId,  double value, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime readingAt,  double mean,  double stdDev,  double deviation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnomalyOut() when $default != null:
return $default(_that.readingId,_that.value,_that.readingAt,_that.mean,_that.stdDev,_that.deviation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String readingId,  double value, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime readingAt,  double mean,  double stdDev,  double deviation)  $default,) {final _that = this;
switch (_that) {
case _AnomalyOut():
return $default(_that.readingId,_that.value,_that.readingAt,_that.mean,_that.stdDev,_that.deviation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String readingId,  double value, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)  DateTime readingAt,  double mean,  double stdDev,  double deviation)?  $default,) {final _that = this;
switch (_that) {
case _AnomalyOut() when $default != null:
return $default(_that.readingId,_that.value,_that.readingAt,_that.mean,_that.stdDev,_that.deviation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnomalyOut implements AnomalyOut {
  const _AnomalyOut({required this.readingId, required this.value, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) required this.readingAt, this.mean = 0.0, this.stdDev = 0.0, this.deviation = 0.0});
  factory _AnomalyOut.fromJson(Map<String, dynamic> json) => _$AnomalyOutFromJson(json);

@override final  String readingId;
@override final  double value;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) final  DateTime readingAt;
@override@JsonKey() final  double mean;
@override@JsonKey() final  double stdDev;
@override@JsonKey() final  double deviation;

/// Create a copy of AnomalyOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnomalyOutCopyWith<_AnomalyOut> get copyWith => __$AnomalyOutCopyWithImpl<_AnomalyOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnomalyOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnomalyOut&&(identical(other.readingId, readingId) || other.readingId == readingId)&&(identical(other.value, value) || other.value == value)&&(identical(other.readingAt, readingAt) || other.readingAt == readingAt)&&(identical(other.mean, mean) || other.mean == mean)&&(identical(other.stdDev, stdDev) || other.stdDev == stdDev)&&(identical(other.deviation, deviation) || other.deviation == deviation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,readingId,value,readingAt,mean,stdDev,deviation);
}

@override
String toString() {
    return 'AnomalyOut(readingId: $readingId, value: $value, readingAt: $readingAt, mean: $mean, stdDev: $stdDev, deviation: $deviation)';
}


}

/// @nodoc
abstract mixin class _$AnomalyOutCopyWith<$Res> implements $AnomalyOutCopyWith<$Res> {
  factory _$AnomalyOutCopyWith(_AnomalyOut value, $Res Function(_AnomalyOut) _then) = __$AnomalyOutCopyWithImpl;
@override @useResult
$Res call({
 String readingId, double value,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime) DateTime readingAt, double mean, double stdDev, double deviation
});




}
/// @nodoc
class __$AnomalyOutCopyWithImpl<$Res>
    implements _$AnomalyOutCopyWith<$Res> {
  __$AnomalyOutCopyWithImpl(this._self, this._then);

  final _AnomalyOut _self;
  final $Res Function(_AnomalyOut) _then;

/// Create a copy of AnomalyOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? readingId = null,Object? value = null,Object? readingAt = null,Object? mean = null,Object? stdDev = null,Object? deviation = null,}) {
  return _then(_AnomalyOut(
readingId: null == readingId ? _self.readingId : readingId // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,readingAt: null == readingAt ? _self.readingAt : readingAt // ignore: cast_nullable_to_non_nullable
as DateTime,mean: null == mean ? _self.mean : mean // ignore: cast_nullable_to_non_nullable
as double,stdDev: null == stdDev ? _self.stdDev : stdDev // ignore: cast_nullable_to_non_nullable
as double,deviation: null == deviation ? _self.deviation : deviation // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$MeterStatsOut {

 String get meterId;/// ISO code the money fields are in: the contract's currency, else the
/// household's (D9). Null/empty from older servers.
 String? get currency;@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime get periodStart;@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime get periodEnd; double get consumed; CostResult get costToDate; double get prepaidToDate; double get balance; Projection get projection; List<DeviceBreakdownItem> get deviceBreakdown; List<TimeSeriesBucket> get timeSeries; List<AnomalyOut> get anomalies; MeterStatsOut? get comparison;
/// Create a copy of MeterStatsOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterStatsOutCopyWith<MeterStatsOut> get copyWith => _$MeterStatsOutCopyWithImpl<MeterStatsOut>(this as MeterStatsOut, _$identity);

  /// Serializes this MeterStatsOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterStatsOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterStatsOut&&(identical(other.meterId, _this.meterId) || other.meterId == _this.meterId)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.periodStart, _this.periodStart) || other.periodStart == _this.periodStart)&&(identical(other.periodEnd, _this.periodEnd) || other.periodEnd == _this.periodEnd)&&(identical(other.consumed, _this.consumed) || other.consumed == _this.consumed)&&(identical(other.costToDate, _this.costToDate) || other.costToDate == _this.costToDate)&&(identical(other.prepaidToDate, _this.prepaidToDate) || other.prepaidToDate == _this.prepaidToDate)&&(identical(other.balance, _this.balance) || other.balance == _this.balance)&&(identical(other.projection, _this.projection) || other.projection == _this.projection)&&const DeepCollectionEquality().equals(other.deviceBreakdown, _this.deviceBreakdown)&&const DeepCollectionEquality().equals(other.timeSeries, _this.timeSeries)&&const DeepCollectionEquality().equals(other.anomalies, _this.anomalies)&&(identical(other.comparison, _this.comparison) || other.comparison == _this.comparison));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterStatsOut;
  return Object.hash(runtimeType,_this.meterId,_this.currency,_this.periodStart,_this.periodEnd,_this.consumed,_this.costToDate,_this.prepaidToDate,_this.balance,_this.projection,const DeepCollectionEquality().hash(_this.deviceBreakdown),const DeepCollectionEquality().hash(_this.timeSeries),const DeepCollectionEquality().hash(_this.anomalies),_this.comparison);
}

@override
String toString() {
  final _this = this as MeterStatsOut;
  return 'MeterStatsOut(meterId: ${_this.meterId}, currency: ${_this.currency}, periodStart: ${_this.periodStart}, periodEnd: ${_this.periodEnd}, consumed: ${_this.consumed}, costToDate: ${_this.costToDate}, prepaidToDate: ${_this.prepaidToDate}, balance: ${_this.balance}, projection: ${_this.projection}, deviceBreakdown: ${_this.deviceBreakdown}, timeSeries: ${_this.timeSeries}, anomalies: ${_this.anomalies}, comparison: ${_this.comparison})';
}


}

/// @nodoc
abstract mixin class $MeterStatsOutCopyWith<$Res>  {
  factory $MeterStatsOutCopyWith(MeterStatsOut value, $Res Function(MeterStatsOut) _then) = _$MeterStatsOutCopyWithImpl;
@useResult
$Res call({
 String meterId, String? currency,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime periodStart,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime periodEnd, double consumed, CostResult costToDate, double prepaidToDate, double balance, Projection projection, List<DeviceBreakdownItem> deviceBreakdown, List<TimeSeriesBucket> timeSeries, List<AnomalyOut> anomalies, MeterStatsOut? comparison
});


$CostResultCopyWith<$Res> get costToDate;$ProjectionCopyWith<$Res> get projection;$MeterStatsOutCopyWith<$Res>? get comparison;

}
/// @nodoc
class _$MeterStatsOutCopyWithImpl<$Res>
    implements $MeterStatsOutCopyWith<$Res> {
  _$MeterStatsOutCopyWithImpl(this._self, this._then);

  final MeterStatsOut _self;
  final $Res Function(MeterStatsOut) _then;

/// Create a copy of MeterStatsOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? meterId = null,Object? currency = freezed,Object? periodStart = null,Object? periodEnd = null,Object? consumed = null,Object? costToDate = null,Object? prepaidToDate = null,Object? balance = null,Object? projection = null,Object? deviceBreakdown = null,Object? timeSeries = null,Object? anomalies = null,Object? comparison = freezed,}) {
  return _then(MeterStatsOut(
meterId: null == meterId ? _self.meterId : meterId // ignore: cast_nullable_to_non_nullable
as String,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as DateTime,consumed: null == consumed ? _self.consumed : consumed // ignore: cast_nullable_to_non_nullable
as double,costToDate: null == costToDate ? _self.costToDate : costToDate // ignore: cast_nullable_to_non_nullable
as CostResult,prepaidToDate: null == prepaidToDate ? _self.prepaidToDate : prepaidToDate // ignore: cast_nullable_to_non_nullable
as double,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,projection: null == projection ? _self.projection : projection // ignore: cast_nullable_to_non_nullable
as Projection,deviceBreakdown: null == deviceBreakdown ? _self.deviceBreakdown : deviceBreakdown // ignore: cast_nullable_to_non_nullable
as List<DeviceBreakdownItem>,timeSeries: null == timeSeries ? _self.timeSeries : timeSeries // ignore: cast_nullable_to_non_nullable
as List<TimeSeriesBucket>,anomalies: null == anomalies ? _self.anomalies : anomalies // ignore: cast_nullable_to_non_nullable
as List<AnomalyOut>,comparison: freezed == comparison ? _self.comparison : comparison // ignore: cast_nullable_to_non_nullable
as MeterStatsOut?,
  ));
}
/// Create a copy of MeterStatsOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CostResultCopyWith<$Res> get costToDate {
  
  return $CostResultCopyWith<$Res>(_self.costToDate, (value) {
    return _then(_self.copyWith(costToDate: value));
  });
}/// Create a copy of MeterStatsOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectionCopyWith<$Res> get projection {
  
  return $ProjectionCopyWith<$Res>(_self.projection, (value) {
    return _then(_self.copyWith(projection: value));
  });
}/// Create a copy of MeterStatsOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeterStatsOutCopyWith<$Res>? get comparison {
    if (_self.comparison == null) {
    return null;
  }

  return $MeterStatsOutCopyWith<$Res>(_self.comparison!, (value) {
    return _then(_self.copyWith(comparison: value));
  });
}
}


/// Adds pattern-matching-related methods to [MeterStatsOut].
extension MeterStatsOutPatterns on MeterStatsOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterStatsOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterStatsOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterStatsOut value)  $default,){
final _that = this;
switch (_that) {
case _MeterStatsOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterStatsOut value)?  $default,){
final _that = this;
switch (_that) {
case _MeterStatsOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String meterId,  String? currency, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime periodStart, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime periodEnd,  double consumed,  CostResult costToDate,  double prepaidToDate,  double balance,  Projection projection,  List<DeviceBreakdownItem> deviceBreakdown,  List<TimeSeriesBucket> timeSeries,  List<AnomalyOut> anomalies,  MeterStatsOut? comparison)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterStatsOut() when $default != null:
return $default(_that.meterId,_that.currency,_that.periodStart,_that.periodEnd,_that.consumed,_that.costToDate,_that.prepaidToDate,_that.balance,_that.projection,_that.deviceBreakdown,_that.timeSeries,_that.anomalies,_that.comparison);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String meterId,  String? currency, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime periodStart, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime periodEnd,  double consumed,  CostResult costToDate,  double prepaidToDate,  double balance,  Projection projection,  List<DeviceBreakdownItem> deviceBreakdown,  List<TimeSeriesBucket> timeSeries,  List<AnomalyOut> anomalies,  MeterStatsOut? comparison)  $default,) {final _that = this;
switch (_that) {
case _MeterStatsOut():
return $default(_that.meterId,_that.currency,_that.periodStart,_that.periodEnd,_that.consumed,_that.costToDate,_that.prepaidToDate,_that.balance,_that.projection,_that.deviceBreakdown,_that.timeSeries,_that.anomalies,_that.comparison);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String meterId,  String? currency, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime periodStart, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)  DateTime periodEnd,  double consumed,  CostResult costToDate,  double prepaidToDate,  double balance,  Projection projection,  List<DeviceBreakdownItem> deviceBreakdown,  List<TimeSeriesBucket> timeSeries,  List<AnomalyOut> anomalies,  MeterStatsOut? comparison)?  $default,) {final _that = this;
switch (_that) {
case _MeterStatsOut() when $default != null:
return $default(_that.meterId,_that.currency,_that.periodStart,_that.periodEnd,_that.consumed,_that.costToDate,_that.prepaidToDate,_that.balance,_that.projection,_that.deviceBreakdown,_that.timeSeries,_that.anomalies,_that.comparison);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterStatsOut implements MeterStatsOut {
  const _MeterStatsOut({required this.meterId, this.currency, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) required this.periodStart, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) required this.periodEnd, this.consumed = 0.0, this.costToDate = const CostResult(), this.prepaidToDate = 0.0, this.balance = 0.0, this.projection = const Projection(),  List<DeviceBreakdownItem> deviceBreakdown = const [],  List<TimeSeriesBucket> timeSeries = const [],  List<AnomalyOut> anomalies = const [], this.comparison}): _deviceBreakdown = deviceBreakdown,_timeSeries = timeSeries,_anomalies = anomalies;
  factory _MeterStatsOut.fromJson(Map<String, dynamic> json) => _$MeterStatsOutFromJson(json);

@override final  String meterId;
/// ISO code the money fields are in: the contract's currency, else the
/// household's (D9). Null/empty from older servers.
@override final  String? currency;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) final  DateTime periodStart;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) final  DateTime periodEnd;
@override@JsonKey() final  double consumed;
@override@JsonKey() final  CostResult costToDate;
@override@JsonKey() final  double prepaidToDate;
@override@JsonKey() final  double balance;
@override@JsonKey() final  Projection projection;
 final  List<DeviceBreakdownItem> _deviceBreakdown;
@override@JsonKey() List<DeviceBreakdownItem> get deviceBreakdown {
  if (_deviceBreakdown is EqualUnmodifiableListView) return _deviceBreakdown;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_deviceBreakdown);
}

 final  List<TimeSeriesBucket> _timeSeries;
@override@JsonKey() List<TimeSeriesBucket> get timeSeries {
  if (_timeSeries is EqualUnmodifiableListView) return _timeSeries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timeSeries);
}

 final  List<AnomalyOut> _anomalies;
@override@JsonKey() List<AnomalyOut> get anomalies {
  if (_anomalies is EqualUnmodifiableListView) return _anomalies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_anomalies);
}

@override final  MeterStatsOut? comparison;

/// Create a copy of MeterStatsOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterStatsOutCopyWith<_MeterStatsOut> get copyWith => __$MeterStatsOutCopyWithImpl<_MeterStatsOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterStatsOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterStatsOut&&(identical(other.meterId, meterId) || other.meterId == meterId)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.periodEnd, periodEnd) || other.periodEnd == periodEnd)&&(identical(other.consumed, consumed) || other.consumed == consumed)&&(identical(other.costToDate, costToDate) || other.costToDate == costToDate)&&(identical(other.prepaidToDate, prepaidToDate) || other.prepaidToDate == prepaidToDate)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.projection, projection) || other.projection == projection)&&const DeepCollectionEquality().equals(other.deviceBreakdown, _deviceBreakdown)&&const DeepCollectionEquality().equals(other.timeSeries, _timeSeries)&&const DeepCollectionEquality().equals(other.anomalies, _anomalies)&&(identical(other.comparison, comparison) || other.comparison == comparison));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,meterId,currency,periodStart,periodEnd,consumed,costToDate,prepaidToDate,balance,projection,const DeepCollectionEquality().hash(_deviceBreakdown),const DeepCollectionEquality().hash(_timeSeries),const DeepCollectionEquality().hash(_anomalies),comparison);
}

@override
String toString() {
    return 'MeterStatsOut(meterId: $meterId, currency: $currency, periodStart: $periodStart, periodEnd: $periodEnd, consumed: $consumed, costToDate: $costToDate, prepaidToDate: $prepaidToDate, balance: $balance, projection: $projection, deviceBreakdown: $deviceBreakdown, timeSeries: $timeSeries, anomalies: $anomalies, comparison: $comparison)';
}


}

/// @nodoc
abstract mixin class _$MeterStatsOutCopyWith<$Res> implements $MeterStatsOutCopyWith<$Res> {
  factory _$MeterStatsOutCopyWith(_MeterStatsOut value, $Res Function(_MeterStatsOut) _then) = __$MeterStatsOutCopyWithImpl;
@override @useResult
$Res call({
 String meterId, String? currency,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime periodStart,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC) DateTime periodEnd, double consumed, CostResult costToDate, double prepaidToDate, double balance, Projection projection, List<DeviceBreakdownItem> deviceBreakdown, List<TimeSeriesBucket> timeSeries, List<AnomalyOut> anomalies, MeterStatsOut? comparison
});


@override $CostResultCopyWith<$Res> get costToDate;@override $ProjectionCopyWith<$Res> get projection;@override $MeterStatsOutCopyWith<$Res>? get comparison;

}
/// @nodoc
class __$MeterStatsOutCopyWithImpl<$Res>
    implements _$MeterStatsOutCopyWith<$Res> {
  __$MeterStatsOutCopyWithImpl(this._self, this._then);

  final _MeterStatsOut _self;
  final $Res Function(_MeterStatsOut) _then;

/// Create a copy of MeterStatsOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? meterId = null,Object? currency = freezed,Object? periodStart = null,Object? periodEnd = null,Object? consumed = null,Object? costToDate = null,Object? prepaidToDate = null,Object? balance = null,Object? projection = null,Object? deviceBreakdown = null,Object? timeSeries = null,Object? anomalies = null,Object? comparison = freezed,}) {
  return _then(_MeterStatsOut(
meterId: null == meterId ? _self.meterId : meterId // ignore: cast_nullable_to_non_nullable
as String,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as DateTime,consumed: null == consumed ? _self.consumed : consumed // ignore: cast_nullable_to_non_nullable
as double,costToDate: null == costToDate ? _self.costToDate : costToDate // ignore: cast_nullable_to_non_nullable
as CostResult,prepaidToDate: null == prepaidToDate ? _self.prepaidToDate : prepaidToDate // ignore: cast_nullable_to_non_nullable
as double,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,projection: null == projection ? _self.projection : projection // ignore: cast_nullable_to_non_nullable
as Projection,deviceBreakdown: null == deviceBreakdown ? _self._deviceBreakdown : deviceBreakdown // ignore: cast_nullable_to_non_nullable
as List<DeviceBreakdownItem>,timeSeries: null == timeSeries ? _self._timeSeries : timeSeries // ignore: cast_nullable_to_non_nullable
as List<TimeSeriesBucket>,anomalies: null == anomalies ? _self._anomalies : anomalies // ignore: cast_nullable_to_non_nullable
as List<AnomalyOut>,comparison: freezed == comparison ? _self.comparison : comparison // ignore: cast_nullable_to_non_nullable
as MeterStatsOut?,
  ));
}

/// Create a copy of MeterStatsOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CostResultCopyWith<$Res> get costToDate {
  
  return $CostResultCopyWith<$Res>(_self.costToDate, (value) {
    return _then(_self.copyWith(costToDate: value));
  });
}/// Create a copy of MeterStatsOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectionCopyWith<$Res> get projection {
  
  return $ProjectionCopyWith<$Res>(_self.projection, (value) {
    return _then(_self.copyWith(projection: value));
  });
}/// Create a copy of MeterStatsOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeterStatsOutCopyWith<$Res>? get comparison {
    if (_self.comparison == null) {
    return null;
  }

  return $MeterStatsOutCopyWith<$Res>(_self.comparison!, (value) {
    return _then(_self.copyWith(comparison: value));
  });
}
}


/// @nodoc
mixin _$StatsQuery {

 StatsGranularity? get granularity; DateTime? get from; DateTime? get to; String? get compare;
/// Create a copy of StatsQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsQueryCopyWith<StatsQuery> get copyWith => _$StatsQueryCopyWithImpl<StatsQuery>(this as StatsQuery, _$identity);

  /// Serializes this StatsQuery to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StatsQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsQuery&&(identical(other.granularity, _this.granularity) || other.granularity == _this.granularity)&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to)&&(identical(other.compare, _this.compare) || other.compare == _this.compare));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StatsQuery;
  return Object.hash(runtimeType,_this.granularity,_this.from,_this.to,_this.compare);
}

@override
String toString() {
  final _this = this as StatsQuery;
  return 'StatsQuery(granularity: ${_this.granularity}, from: ${_this.from}, to: ${_this.to}, compare: ${_this.compare})';
}


}

/// @nodoc
abstract mixin class $StatsQueryCopyWith<$Res>  {
  factory $StatsQueryCopyWith(StatsQuery value, $Res Function(StatsQuery) _then) = _$StatsQueryCopyWithImpl;
@useResult
$Res call({
 StatsGranularity? granularity, DateTime? from, DateTime? to, String? compare
});




}
/// @nodoc
class _$StatsQueryCopyWithImpl<$Res>
    implements $StatsQueryCopyWith<$Res> {
  _$StatsQueryCopyWithImpl(this._self, this._then);

  final StatsQuery _self;
  final $Res Function(StatsQuery) _then;

/// Create a copy of StatsQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? granularity = freezed,Object? from = freezed,Object? to = freezed,Object? compare = freezed,}) {
  return _then(StatsQuery(
granularity: freezed == granularity ? _self.granularity : granularity // ignore: cast_nullable_to_non_nullable
as StatsGranularity?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,compare: freezed == compare ? _self.compare : compare // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsQuery].
extension StatsQueryPatterns on StatsQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsQuery value)  $default,){
final _that = this;
switch (_that) {
case _StatsQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsQuery value)?  $default,){
final _that = this;
switch (_that) {
case _StatsQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StatsGranularity? granularity,  DateTime? from,  DateTime? to,  String? compare)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsQuery() when $default != null:
return $default(_that.granularity,_that.from,_that.to,_that.compare);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StatsGranularity? granularity,  DateTime? from,  DateTime? to,  String? compare)  $default,) {final _that = this;
switch (_that) {
case _StatsQuery():
return $default(_that.granularity,_that.from,_that.to,_that.compare);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StatsGranularity? granularity,  DateTime? from,  DateTime? to,  String? compare)?  $default,) {final _that = this;
switch (_that) {
case _StatsQuery() when $default != null:
return $default(_that.granularity,_that.from,_that.to,_that.compare);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatsQuery implements StatsQuery {
  const _StatsQuery({this.granularity, this.from, this.to, this.compare});
  factory _StatsQuery.fromJson(Map<String, dynamic> json) => _$StatsQueryFromJson(json);

@override final  StatsGranularity? granularity;
@override final  DateTime? from;
@override final  DateTime? to;
@override final  String? compare;

/// Create a copy of StatsQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsQueryCopyWith<_StatsQuery> get copyWith => __$StatsQueryCopyWithImpl<_StatsQuery>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatsQueryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsQuery&&(identical(other.granularity, granularity) || other.granularity == granularity)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.compare, compare) || other.compare == compare));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,granularity,from,to,compare);
}

@override
String toString() {
    return 'StatsQuery(granularity: $granularity, from: $from, to: $to, compare: $compare)';
}


}

/// @nodoc
abstract mixin class _$StatsQueryCopyWith<$Res> implements $StatsQueryCopyWith<$Res> {
  factory _$StatsQueryCopyWith(_StatsQuery value, $Res Function(_StatsQuery) _then) = __$StatsQueryCopyWithImpl;
@override @useResult
$Res call({
 StatsGranularity? granularity, DateTime? from, DateTime? to, String? compare
});




}
/// @nodoc
class __$StatsQueryCopyWithImpl<$Res>
    implements _$StatsQueryCopyWith<$Res> {
  __$StatsQueryCopyWithImpl(this._self, this._then);

  final _StatsQuery _self;
  final $Res Function(_StatsQuery) _then;

/// Create a copy of StatsQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? granularity = freezed,Object? from = freezed,Object? to = freezed,Object? compare = freezed,}) {
  return _then(_StatsQuery(
granularity: freezed == granularity ? _self.granularity : granularity // ignore: cast_nullable_to_non_nullable
as StatsGranularity?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,compare: freezed == compare ? _self.compare : compare // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
