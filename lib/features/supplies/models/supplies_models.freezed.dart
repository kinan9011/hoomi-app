// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'supplies_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SupplyCategoryCreate {

 String get name; String get description;
/// Create a copy of SupplyCategoryCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplyCategoryCreateCopyWith<SupplyCategoryCreate> get copyWith => _$SupplyCategoryCreateCopyWithImpl<SupplyCategoryCreate>(this as SupplyCategoryCreate, _$identity);

  /// Serializes this SupplyCategoryCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplyCategoryCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplyCategoryCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplyCategoryCreate;
  return Object.hash(runtimeType,_this.name,_this.description);
}

@override
String toString() {
  final _this = this as SupplyCategoryCreate;
  return 'SupplyCategoryCreate(name: ${_this.name}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $SupplyCategoryCreateCopyWith<$Res>  {
  factory $SupplyCategoryCreateCopyWith(SupplyCategoryCreate value, $Res Function(SupplyCategoryCreate) _then) = _$SupplyCategoryCreateCopyWithImpl;
@useResult
$Res call({
 String name, String description
});




}
/// @nodoc
class _$SupplyCategoryCreateCopyWithImpl<$Res>
    implements $SupplyCategoryCreateCopyWith<$Res> {
  _$SupplyCategoryCreateCopyWithImpl(this._self, this._then);

  final SupplyCategoryCreate _self;
  final $Res Function(SupplyCategoryCreate) _then;

/// Create a copy of SupplyCategoryCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,}) {
  return _then(SupplyCategoryCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplyCategoryCreate].
extension SupplyCategoryCreatePatterns on SupplyCategoryCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplyCategoryCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplyCategoryCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplyCategoryCreate value)  $default,){
final _that = this;
switch (_that) {
case _SupplyCategoryCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplyCategoryCreate value)?  $default,){
final _that = this;
switch (_that) {
case _SupplyCategoryCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplyCategoryCreate() when $default != null:
return $default(_that.name,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description)  $default,) {final _that = this;
switch (_that) {
case _SupplyCategoryCreate():
return $default(_that.name,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description)?  $default,) {final _that = this;
switch (_that) {
case _SupplyCategoryCreate() when $default != null:
return $default(_that.name,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupplyCategoryCreate implements SupplyCategoryCreate {
  const _SupplyCategoryCreate({required this.name, required this.description});
  factory _SupplyCategoryCreate.fromJson(Map<String, dynamic> json) => _$SupplyCategoryCreateFromJson(json);

@override final  String name;
@override final  String description;

/// Create a copy of SupplyCategoryCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplyCategoryCreateCopyWith<_SupplyCategoryCreate> get copyWith => __$SupplyCategoryCreateCopyWithImpl<_SupplyCategoryCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplyCategoryCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplyCategoryCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description);
}

@override
String toString() {
    return 'SupplyCategoryCreate(name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class _$SupplyCategoryCreateCopyWith<$Res> implements $SupplyCategoryCreateCopyWith<$Res> {
  factory _$SupplyCategoryCreateCopyWith(_SupplyCategoryCreate value, $Res Function(_SupplyCategoryCreate) _then) = __$SupplyCategoryCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, String description
});




}
/// @nodoc
class __$SupplyCategoryCreateCopyWithImpl<$Res>
    implements _$SupplyCategoryCreateCopyWith<$Res> {
  __$SupplyCategoryCreateCopyWithImpl(this._self, this._then);

  final _SupplyCategoryCreate _self;
  final $Res Function(_SupplyCategoryCreate) _then;

/// Create a copy of SupplyCategoryCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,}) {
  return _then(_SupplyCategoryCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SupplyCategoryUpdate {

 String get name; String get description;
/// Create a copy of SupplyCategoryUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplyCategoryUpdateCopyWith<SupplyCategoryUpdate> get copyWith => _$SupplyCategoryUpdateCopyWithImpl<SupplyCategoryUpdate>(this as SupplyCategoryUpdate, _$identity);

  /// Serializes this SupplyCategoryUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplyCategoryUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplyCategoryUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplyCategoryUpdate;
  return Object.hash(runtimeType,_this.name,_this.description);
}

@override
String toString() {
  final _this = this as SupplyCategoryUpdate;
  return 'SupplyCategoryUpdate(name: ${_this.name}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $SupplyCategoryUpdateCopyWith<$Res>  {
  factory $SupplyCategoryUpdateCopyWith(SupplyCategoryUpdate value, $Res Function(SupplyCategoryUpdate) _then) = _$SupplyCategoryUpdateCopyWithImpl;
@useResult
$Res call({
 String name, String description
});




}
/// @nodoc
class _$SupplyCategoryUpdateCopyWithImpl<$Res>
    implements $SupplyCategoryUpdateCopyWith<$Res> {
  _$SupplyCategoryUpdateCopyWithImpl(this._self, this._then);

  final SupplyCategoryUpdate _self;
  final $Res Function(SupplyCategoryUpdate) _then;

/// Create a copy of SupplyCategoryUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,}) {
  return _then(SupplyCategoryUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplyCategoryUpdate].
extension SupplyCategoryUpdatePatterns on SupplyCategoryUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplyCategoryUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplyCategoryUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplyCategoryUpdate value)  $default,){
final _that = this;
switch (_that) {
case _SupplyCategoryUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplyCategoryUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _SupplyCategoryUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplyCategoryUpdate() when $default != null:
return $default(_that.name,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description)  $default,) {final _that = this;
switch (_that) {
case _SupplyCategoryUpdate():
return $default(_that.name,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description)?  $default,) {final _that = this;
switch (_that) {
case _SupplyCategoryUpdate() when $default != null:
return $default(_that.name,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupplyCategoryUpdate implements SupplyCategoryUpdate {
  const _SupplyCategoryUpdate({required this.name, required this.description});
  factory _SupplyCategoryUpdate.fromJson(Map<String, dynamic> json) => _$SupplyCategoryUpdateFromJson(json);

@override final  String name;
@override final  String description;

/// Create a copy of SupplyCategoryUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplyCategoryUpdateCopyWith<_SupplyCategoryUpdate> get copyWith => __$SupplyCategoryUpdateCopyWithImpl<_SupplyCategoryUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplyCategoryUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplyCategoryUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description);
}

@override
String toString() {
    return 'SupplyCategoryUpdate(name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class _$SupplyCategoryUpdateCopyWith<$Res> implements $SupplyCategoryUpdateCopyWith<$Res> {
  factory _$SupplyCategoryUpdateCopyWith(_SupplyCategoryUpdate value, $Res Function(_SupplyCategoryUpdate) _then) = __$SupplyCategoryUpdateCopyWithImpl;
@override @useResult
$Res call({
 String name, String description
});




}
/// @nodoc
class __$SupplyCategoryUpdateCopyWithImpl<$Res>
    implements _$SupplyCategoryUpdateCopyWith<$Res> {
  __$SupplyCategoryUpdateCopyWithImpl(this._self, this._then);

  final _SupplyCategoryUpdate _self;
  final $Res Function(_SupplyCategoryUpdate) _then;

/// Create a copy of SupplyCategoryUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,}) {
  return _then(_SupplyCategoryUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SupplyCategoryOut {

 String get id; String get name; String get description;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt; int get itemCount;
/// Create a copy of SupplyCategoryOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplyCategoryOutCopyWith<SupplyCategoryOut> get copyWith => _$SupplyCategoryOutCopyWithImpl<SupplyCategoryOut>(this as SupplyCategoryOut, _$identity);

  /// Serializes this SupplyCategoryOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplyCategoryOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplyCategoryOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplyCategoryOut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.createdAt,_this.updatedAt,_this.itemCount);
}

@override
String toString() {
  final _this = this as SupplyCategoryOut;
  return 'SupplyCategoryOut(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, itemCount: ${_this.itemCount})';
}


}

/// @nodoc
abstract mixin class $SupplyCategoryOutCopyWith<$Res>  {
  factory $SupplyCategoryOutCopyWith(SupplyCategoryOut value, $Res Function(SupplyCategoryOut) _then) = _$SupplyCategoryOutCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, int itemCount
});




}
/// @nodoc
class _$SupplyCategoryOutCopyWithImpl<$Res>
    implements $SupplyCategoryOutCopyWith<$Res> {
  _$SupplyCategoryOutCopyWithImpl(this._self, this._then);

  final SupplyCategoryOut _self;
  final $Res Function(SupplyCategoryOut) _then;

/// Create a copy of SupplyCategoryOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? itemCount = null,}) {
  return _then(SupplyCategoryOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplyCategoryOut].
extension SupplyCategoryOutPatterns on SupplyCategoryOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplyCategoryOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplyCategoryOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplyCategoryOut value)  $default,){
final _that = this;
switch (_that) {
case _SupplyCategoryOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplyCategoryOut value)?  $default,){
final _that = this;
switch (_that) {
case _SupplyCategoryOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  int itemCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplyCategoryOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.itemCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  int itemCount)  $default,) {final _that = this;
switch (_that) {
case _SupplyCategoryOut():
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.itemCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  int itemCount)?  $default,) {final _that = this;
switch (_that) {
case _SupplyCategoryOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.itemCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupplyCategoryOut implements SupplyCategoryOut {
  const _SupplyCategoryOut({required this.id, required this.name, required this.description, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt, required this.itemCount});
  factory _SupplyCategoryOut.fromJson(Map<String, dynamic> json) => _$SupplyCategoryOutFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;
@override final  int itemCount;

/// Create a copy of SupplyCategoryOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplyCategoryOutCopyWith<_SupplyCategoryOut> get copyWith => __$SupplyCategoryOutCopyWithImpl<_SupplyCategoryOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplyCategoryOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplyCategoryOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,createdAt,updatedAt,itemCount);
}

@override
String toString() {
    return 'SupplyCategoryOut(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, itemCount: $itemCount)';
}


}

/// @nodoc
abstract mixin class _$SupplyCategoryOutCopyWith<$Res> implements $SupplyCategoryOutCopyWith<$Res> {
  factory _$SupplyCategoryOutCopyWith(_SupplyCategoryOut value, $Res Function(_SupplyCategoryOut) _then) = __$SupplyCategoryOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, int itemCount
});




}
/// @nodoc
class __$SupplyCategoryOutCopyWithImpl<$Res>
    implements _$SupplyCategoryOutCopyWith<$Res> {
  __$SupplyCategoryOutCopyWithImpl(this._self, this._then);

  final _SupplyCategoryOut _self;
  final $Res Function(_SupplyCategoryOut) _then;

/// Create a copy of SupplyCategoryOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? itemCount = null,}) {
  return _then(_SupplyCategoryOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SupplyItemBatchCreate {

@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num get quantity;/// Major currency units (e.g. 2.49). The wire value is integer cents.
@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? get price;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? get expiryDate; String get batchNumber; String get lotNumber; String get manufacturer;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? get purchaseDate; String get notes;
/// Create a copy of SupplyItemBatchCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplyItemBatchCreateCopyWith<SupplyItemBatchCreate> get copyWith => _$SupplyItemBatchCreateCopyWithImpl<SupplyItemBatchCreate>(this as SupplyItemBatchCreate, _$identity);

  /// Serializes this SupplyItemBatchCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplyItemBatchCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplyItemBatchCreate&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.expiryDate, _this.expiryDate) || other.expiryDate == _this.expiryDate)&&(identical(other.batchNumber, _this.batchNumber) || other.batchNumber == _this.batchNumber)&&(identical(other.lotNumber, _this.lotNumber) || other.lotNumber == _this.lotNumber)&&(identical(other.manufacturer, _this.manufacturer) || other.manufacturer == _this.manufacturer)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplyItemBatchCreate;
  return Object.hash(runtimeType,_this.quantity,_this.price,_this.expiryDate,_this.batchNumber,_this.lotNumber,_this.manufacturer,_this.purchaseDate,_this.notes);
}

@override
String toString() {
  final _this = this as SupplyItemBatchCreate;
  return 'SupplyItemBatchCreate(quantity: ${_this.quantity}, price: ${_this.price}, expiryDate: ${_this.expiryDate}, batchNumber: ${_this.batchNumber}, lotNumber: ${_this.lotNumber}, manufacturer: ${_this.manufacturer}, purchaseDate: ${_this.purchaseDate}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $SupplyItemBatchCreateCopyWith<$Res>  {
  factory $SupplyItemBatchCreateCopyWith(SupplyItemBatchCreate value, $Res Function(SupplyItemBatchCreate) _then) = _$SupplyItemBatchCreateCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? expiryDate, String batchNumber, String lotNumber, String manufacturer,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? purchaseDate, String notes
});




}
/// @nodoc
class _$SupplyItemBatchCreateCopyWithImpl<$Res>
    implements $SupplyItemBatchCreateCopyWith<$Res> {
  _$SupplyItemBatchCreateCopyWithImpl(this._self, this._then);

  final SupplyItemBatchCreate _self;
  final $Res Function(SupplyItemBatchCreate) _then;

/// Create a copy of SupplyItemBatchCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quantity = null,Object? price = freezed,Object? expiryDate = freezed,Object? batchNumber = null,Object? lotNumber = null,Object? manufacturer = null,Object? purchaseDate = freezed,Object? notes = null,}) {
  return _then(SupplyItemBatchCreate(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,batchNumber: null == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String,lotNumber: null == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String,manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplyItemBatchCreate].
extension SupplyItemBatchCreatePatterns on SupplyItemBatchCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplyItemBatchCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplyItemBatchCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplyItemBatchCreate value)  $default,){
final _that = this;
switch (_that) {
case _SupplyItemBatchCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplyItemBatchCreate value)?  $default,){
final _that = this;
switch (_that) {
case _SupplyItemBatchCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? expiryDate,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? purchaseDate,  String notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplyItemBatchCreate() when $default != null:
return $default(_that.quantity,_that.price,_that.expiryDate,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? expiryDate,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? purchaseDate,  String notes)  $default,) {final _that = this;
switch (_that) {
case _SupplyItemBatchCreate():
return $default(_that.quantity,_that.price,_that.expiryDate,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? expiryDate,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? purchaseDate,  String notes)?  $default,) {final _that = this;
switch (_that) {
case _SupplyItemBatchCreate() when $default != null:
return $default(_that.quantity,_that.price,_that.expiryDate,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _SupplyItemBatchCreate implements SupplyItemBatchCreate {
  const _SupplyItemBatchCreate({@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) required this.quantity, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) this.expiryDate, required this.batchNumber, required this.lotNumber, required this.manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) this.purchaseDate, required this.notes});
  factory _SupplyItemBatchCreate.fromJson(Map<String, dynamic> json) => _$SupplyItemBatchCreateFromJson(json);

@override@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) final  num quantity;
/// Major currency units (e.g. 2.49). The wire value is integer cents.
@override@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) final  num? price;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) final  DateTime? expiryDate;
@override final  String batchNumber;
@override final  String lotNumber;
@override final  String manufacturer;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) final  DateTime? purchaseDate;
@override final  String notes;

/// Create a copy of SupplyItemBatchCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplyItemBatchCreateCopyWith<_SupplyItemBatchCreate> get copyWith => __$SupplyItemBatchCreateCopyWithImpl<_SupplyItemBatchCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplyItemBatchCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplyItemBatchCreate&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.price, price) || other.price == price)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.lotNumber, lotNumber) || other.lotNumber == lotNumber)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,quantity,price,expiryDate,batchNumber,lotNumber,manufacturer,purchaseDate,notes);
}

@override
String toString() {
    return 'SupplyItemBatchCreate(quantity: $quantity, price: $price, expiryDate: $expiryDate, batchNumber: $batchNumber, lotNumber: $lotNumber, manufacturer: $manufacturer, purchaseDate: $purchaseDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$SupplyItemBatchCreateCopyWith<$Res> implements $SupplyItemBatchCreateCopyWith<$Res> {
  factory _$SupplyItemBatchCreateCopyWith(_SupplyItemBatchCreate value, $Res Function(_SupplyItemBatchCreate) _then) = __$SupplyItemBatchCreateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? expiryDate, String batchNumber, String lotNumber, String manufacturer,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? purchaseDate, String notes
});




}
/// @nodoc
class __$SupplyItemBatchCreateCopyWithImpl<$Res>
    implements _$SupplyItemBatchCreateCopyWith<$Res> {
  __$SupplyItemBatchCreateCopyWithImpl(this._self, this._then);

  final _SupplyItemBatchCreate _self;
  final $Res Function(_SupplyItemBatchCreate) _then;

/// Create a copy of SupplyItemBatchCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quantity = null,Object? price = freezed,Object? expiryDate = freezed,Object? batchNumber = null,Object? lotNumber = null,Object? manufacturer = null,Object? purchaseDate = freezed,Object? notes = null,}) {
  return _then(_SupplyItemBatchCreate(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,batchNumber: null == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String,lotNumber: null == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String,manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SupplyItemBatchUpdate {

@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num get quantity;/// Major currency units (e.g. 2.49). The wire value is integer cents;
/// null goes out as 0 (no price), since an omitted price is "unchanged".
@JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) num? get price;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) DateTime? get expiryDate; String get batchNumber; String get lotNumber; String get manufacturer;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) DateTime? get purchaseDate; String get notes;
/// Create a copy of SupplyItemBatchUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplyItemBatchUpdateCopyWith<SupplyItemBatchUpdate> get copyWith => _$SupplyItemBatchUpdateCopyWithImpl<SupplyItemBatchUpdate>(this as SupplyItemBatchUpdate, _$identity);

  /// Serializes this SupplyItemBatchUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplyItemBatchUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplyItemBatchUpdate&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.expiryDate, _this.expiryDate) || other.expiryDate == _this.expiryDate)&&(identical(other.batchNumber, _this.batchNumber) || other.batchNumber == _this.batchNumber)&&(identical(other.lotNumber, _this.lotNumber) || other.lotNumber == _this.lotNumber)&&(identical(other.manufacturer, _this.manufacturer) || other.manufacturer == _this.manufacturer)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplyItemBatchUpdate;
  return Object.hash(runtimeType,_this.quantity,_this.price,_this.expiryDate,_this.batchNumber,_this.lotNumber,_this.manufacturer,_this.purchaseDate,_this.notes);
}

@override
String toString() {
  final _this = this as SupplyItemBatchUpdate;
  return 'SupplyItemBatchUpdate(quantity: ${_this.quantity}, price: ${_this.price}, expiryDate: ${_this.expiryDate}, batchNumber: ${_this.batchNumber}, lotNumber: ${_this.lotNumber}, manufacturer: ${_this.manufacturer}, purchaseDate: ${_this.purchaseDate}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $SupplyItemBatchUpdateCopyWith<$Res>  {
  factory $SupplyItemBatchUpdateCopyWith(SupplyItemBatchUpdate value, $Res Function(SupplyItemBatchUpdate) _then) = _$SupplyItemBatchUpdateCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,@JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) num? price,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) DateTime? expiryDate, String batchNumber, String lotNumber, String manufacturer,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) DateTime? purchaseDate, String notes
});




}
/// @nodoc
class _$SupplyItemBatchUpdateCopyWithImpl<$Res>
    implements $SupplyItemBatchUpdateCopyWith<$Res> {
  _$SupplyItemBatchUpdateCopyWithImpl(this._self, this._then);

  final SupplyItemBatchUpdate _self;
  final $Res Function(SupplyItemBatchUpdate) _then;

/// Create a copy of SupplyItemBatchUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quantity = null,Object? price = freezed,Object? expiryDate = freezed,Object? batchNumber = null,Object? lotNumber = null,Object? manufacturer = null,Object? purchaseDate = freezed,Object? notes = null,}) {
  return _then(SupplyItemBatchUpdate(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,batchNumber: null == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String,lotNumber: null == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String,manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplyItemBatchUpdate].
extension SupplyItemBatchUpdatePatterns on SupplyItemBatchUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplyItemBatchUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplyItemBatchUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplyItemBatchUpdate value)  $default,){
final _that = this;
switch (_that) {
case _SupplyItemBatchUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplyItemBatchUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _SupplyItemBatchUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity, @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson)  num? price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)  DateTime? expiryDate,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)  DateTime? purchaseDate,  String notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplyItemBatchUpdate() when $default != null:
return $default(_that.quantity,_that.price,_that.expiryDate,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity, @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson)  num? price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)  DateTime? expiryDate,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)  DateTime? purchaseDate,  String notes)  $default,) {final _that = this;
switch (_that) {
case _SupplyItemBatchUpdate():
return $default(_that.quantity,_that.price,_that.expiryDate,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity, @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson)  num? price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)  DateTime? expiryDate,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)  DateTime? purchaseDate,  String notes)?  $default,) {final _that = this;
switch (_that) {
case _SupplyItemBatchUpdate() when $default != null:
return $default(_that.quantity,_that.price,_that.expiryDate,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _SupplyItemBatchUpdate implements SupplyItemBatchUpdate {
  const _SupplyItemBatchUpdate({@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) required this.quantity, @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) this.price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) this.expiryDate, required this.batchNumber, required this.lotNumber, required this.manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) this.purchaseDate, required this.notes});
  factory _SupplyItemBatchUpdate.fromJson(Map<String, dynamic> json) => _$SupplyItemBatchUpdateFromJson(json);

@override@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) final  num quantity;
/// Major currency units (e.g. 2.49). The wire value is integer cents;
/// null goes out as 0 (no price), since an omitted price is "unchanged".
@override@JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) final  num? price;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) final  DateTime? expiryDate;
@override final  String batchNumber;
@override final  String lotNumber;
@override final  String manufacturer;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) final  DateTime? purchaseDate;
@override final  String notes;

/// Create a copy of SupplyItemBatchUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplyItemBatchUpdateCopyWith<_SupplyItemBatchUpdate> get copyWith => __$SupplyItemBatchUpdateCopyWithImpl<_SupplyItemBatchUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplyItemBatchUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplyItemBatchUpdate&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.price, price) || other.price == price)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.lotNumber, lotNumber) || other.lotNumber == lotNumber)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,quantity,price,expiryDate,batchNumber,lotNumber,manufacturer,purchaseDate,notes);
}

@override
String toString() {
    return 'SupplyItemBatchUpdate(quantity: $quantity, price: $price, expiryDate: $expiryDate, batchNumber: $batchNumber, lotNumber: $lotNumber, manufacturer: $manufacturer, purchaseDate: $purchaseDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$SupplyItemBatchUpdateCopyWith<$Res> implements $SupplyItemBatchUpdateCopyWith<$Res> {
  factory _$SupplyItemBatchUpdateCopyWith(_SupplyItemBatchUpdate value, $Res Function(_SupplyItemBatchUpdate) _then) = __$SupplyItemBatchUpdateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,@JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) num? price,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) DateTime? expiryDate, String batchNumber, String lotNumber, String manufacturer,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) DateTime? purchaseDate, String notes
});




}
/// @nodoc
class __$SupplyItemBatchUpdateCopyWithImpl<$Res>
    implements _$SupplyItemBatchUpdateCopyWith<$Res> {
  __$SupplyItemBatchUpdateCopyWithImpl(this._self, this._then);

  final _SupplyItemBatchUpdate _self;
  final $Res Function(_SupplyItemBatchUpdate) _then;

/// Create a copy of SupplyItemBatchUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quantity = null,Object? price = freezed,Object? expiryDate = freezed,Object? batchNumber = null,Object? lotNumber = null,Object? manufacturer = null,Object? purchaseDate = freezed,Object? notes = null,}) {
  return _then(_SupplyItemBatchUpdate(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,batchNumber: null == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String,lotNumber: null == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String,manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SupplyItemBatchOut {

 String get id;@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num get quantity;/// Major currency units (e.g. 2.49). The wire value is integer cents.
@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? get price;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? get expiryDate; String get batchNumber; String get lotNumber; String get manufacturer;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? get purchaseDate; String get notes;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get consumedAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of SupplyItemBatchOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplyItemBatchOutCopyWith<SupplyItemBatchOut> get copyWith => _$SupplyItemBatchOutCopyWithImpl<SupplyItemBatchOut>(this as SupplyItemBatchOut, _$identity);

  /// Serializes this SupplyItemBatchOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplyItemBatchOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplyItemBatchOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.expiryDate, _this.expiryDate) || other.expiryDate == _this.expiryDate)&&(identical(other.batchNumber, _this.batchNumber) || other.batchNumber == _this.batchNumber)&&(identical(other.lotNumber, _this.lotNumber) || other.lotNumber == _this.lotNumber)&&(identical(other.manufacturer, _this.manufacturer) || other.manufacturer == _this.manufacturer)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.consumedAt, _this.consumedAt) || other.consumedAt == _this.consumedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplyItemBatchOut;
  return Object.hash(runtimeType,_this.id,_this.quantity,_this.price,_this.expiryDate,_this.batchNumber,_this.lotNumber,_this.manufacturer,_this.purchaseDate,_this.notes,_this.consumedAt,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as SupplyItemBatchOut;
  return 'SupplyItemBatchOut(id: ${_this.id}, quantity: ${_this.quantity}, price: ${_this.price}, expiryDate: ${_this.expiryDate}, batchNumber: ${_this.batchNumber}, lotNumber: ${_this.lotNumber}, manufacturer: ${_this.manufacturer}, purchaseDate: ${_this.purchaseDate}, notes: ${_this.notes}, consumedAt: ${_this.consumedAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $SupplyItemBatchOutCopyWith<$Res>  {
  factory $SupplyItemBatchOutCopyWith(SupplyItemBatchOut value, $Res Function(SupplyItemBatchOut) _then) = _$SupplyItemBatchOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? expiryDate, String batchNumber, String lotNumber, String manufacturer,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? purchaseDate, String notes,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? consumedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$SupplyItemBatchOutCopyWithImpl<$Res>
    implements $SupplyItemBatchOutCopyWith<$Res> {
  _$SupplyItemBatchOutCopyWithImpl(this._self, this._then);

  final SupplyItemBatchOut _self;
  final $Res Function(SupplyItemBatchOut) _then;

/// Create a copy of SupplyItemBatchOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? quantity = null,Object? price = freezed,Object? expiryDate = freezed,Object? batchNumber = null,Object? lotNumber = null,Object? manufacturer = null,Object? purchaseDate = freezed,Object? notes = null,Object? consumedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(SupplyItemBatchOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,batchNumber: null == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String,lotNumber: null == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String,manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,consumedAt: freezed == consumedAt ? _self.consumedAt : consumedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplyItemBatchOut].
extension SupplyItemBatchOutPatterns on SupplyItemBatchOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplyItemBatchOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplyItemBatchOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplyItemBatchOut value)  $default,){
final _that = this;
switch (_that) {
case _SupplyItemBatchOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplyItemBatchOut value)?  $default,){
final _that = this;
switch (_that) {
case _SupplyItemBatchOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? expiryDate,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseDate,  String notes, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? consumedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplyItemBatchOut() when $default != null:
return $default(_that.id,_that.quantity,_that.price,_that.expiryDate,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes,_that.consumedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? expiryDate,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseDate,  String notes, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? consumedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SupplyItemBatchOut():
return $default(_that.id,_that.quantity,_that.price,_that.expiryDate,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes,_that.consumedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? expiryDate,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseDate,  String notes, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? consumedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SupplyItemBatchOut() when $default != null:
return $default(_that.id,_that.quantity,_that.price,_that.expiryDate,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes,_that.consumedAt,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupplyItemBatchOut implements SupplyItemBatchOut {
  const _SupplyItemBatchOut({required this.id, @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) required this.quantity, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) this.expiryDate, required this.batchNumber, required this.lotNumber, required this.manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) this.purchaseDate, required this.notes, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.consumedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _SupplyItemBatchOut.fromJson(Map<String, dynamic> json) => _$SupplyItemBatchOutFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) final  num quantity;
/// Major currency units (e.g. 2.49). The wire value is integer cents.
@override@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) final  num? price;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) final  DateTime? expiryDate;
@override final  String batchNumber;
@override final  String lotNumber;
@override final  String manufacturer;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) final  DateTime? purchaseDate;
@override final  String notes;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? consumedAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of SupplyItemBatchOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplyItemBatchOutCopyWith<_SupplyItemBatchOut> get copyWith => __$SupplyItemBatchOutCopyWithImpl<_SupplyItemBatchOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplyItemBatchOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplyItemBatchOut&&(identical(other.id, id) || other.id == id)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.price, price) || other.price == price)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.lotNumber, lotNumber) || other.lotNumber == lotNumber)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.consumedAt, consumedAt) || other.consumedAt == consumedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,quantity,price,expiryDate,batchNumber,lotNumber,manufacturer,purchaseDate,notes,consumedAt,createdAt,updatedAt);
}

@override
String toString() {
    return 'SupplyItemBatchOut(id: $id, quantity: $quantity, price: $price, expiryDate: $expiryDate, batchNumber: $batchNumber, lotNumber: $lotNumber, manufacturer: $manufacturer, purchaseDate: $purchaseDate, notes: $notes, consumedAt: $consumedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SupplyItemBatchOutCopyWith<$Res> implements $SupplyItemBatchOutCopyWith<$Res> {
  factory _$SupplyItemBatchOutCopyWith(_SupplyItemBatchOut value, $Res Function(_SupplyItemBatchOut) _then) = __$SupplyItemBatchOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? expiryDate, String batchNumber, String lotNumber, String manufacturer,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? purchaseDate, String notes,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? consumedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$SupplyItemBatchOutCopyWithImpl<$Res>
    implements _$SupplyItemBatchOutCopyWith<$Res> {
  __$SupplyItemBatchOutCopyWithImpl(this._self, this._then);

  final _SupplyItemBatchOut _self;
  final $Res Function(_SupplyItemBatchOut) _then;

/// Create a copy of SupplyItemBatchOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? quantity = null,Object? price = freezed,Object? expiryDate = freezed,Object? batchNumber = null,Object? lotNumber = null,Object? manufacturer = null,Object? purchaseDate = freezed,Object? notes = null,Object? consumedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_SupplyItemBatchOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,batchNumber: null == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String,lotNumber: null == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String,manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,consumedAt: freezed == consumedAt ? _self.consumedAt : consumedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$SupplyItemCreate {

 String get name; String get description; String? get categoryId; String? get locationId;@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit get unit; int get lowStockThreshold; String get barcode; String get notes; String get icon;/// Opening stock, created atomically with the item. Omitted (no batch)
/// when null.
@JsonKey(includeIfNull: false) SupplyItemBatchCreate? get firstBatch;
/// Create a copy of SupplyItemCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplyItemCreateCopyWith<SupplyItemCreate> get copyWith => _$SupplyItemCreateCopyWithImpl<SupplyItemCreate>(this as SupplyItemCreate, _$identity);

  /// Serializes this SupplyItemCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplyItemCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplyItemCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.lowStockThreshold, _this.lowStockThreshold) || other.lowStockThreshold == _this.lowStockThreshold)&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.firstBatch, _this.firstBatch) || other.firstBatch == _this.firstBatch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplyItemCreate;
  return Object.hash(runtimeType,_this.name,_this.description,_this.categoryId,_this.locationId,_this.unit,_this.lowStockThreshold,_this.barcode,_this.notes,_this.icon,_this.firstBatch);
}

@override
String toString() {
  final _this = this as SupplyItemCreate;
  return 'SupplyItemCreate(name: ${_this.name}, description: ${_this.description}, categoryId: ${_this.categoryId}, locationId: ${_this.locationId}, unit: ${_this.unit}, lowStockThreshold: ${_this.lowStockThreshold}, barcode: ${_this.barcode}, notes: ${_this.notes}, icon: ${_this.icon}, firstBatch: ${_this.firstBatch})';
}


}

/// @nodoc
abstract mixin class $SupplyItemCreateCopyWith<$Res>  {
  factory $SupplyItemCreateCopyWith(SupplyItemCreate value, $Res Function(SupplyItemCreate) _then) = _$SupplyItemCreateCopyWithImpl;
@useResult
$Res call({
 String name, String description, String? categoryId, String? locationId,@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit unit, int lowStockThreshold, String barcode, String notes, String icon,@JsonKey(includeIfNull: false) SupplyItemBatchCreate? firstBatch
});


$SupplyItemBatchCreateCopyWith<$Res>? get firstBatch;

}
/// @nodoc
class _$SupplyItemCreateCopyWithImpl<$Res>
    implements $SupplyItemCreateCopyWith<$Res> {
  _$SupplyItemCreateCopyWithImpl(this._self, this._then);

  final SupplyItemCreate _self;
  final $Res Function(SupplyItemCreate) _then;

/// Create a copy of SupplyItemCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? categoryId = freezed,Object? locationId = freezed,Object? unit = null,Object? lowStockThreshold = null,Object? barcode = null,Object? notes = null,Object? icon = null,Object? firstBatch = freezed,}) {
  return _then(SupplyItemCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PantryUnit,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,firstBatch: freezed == firstBatch ? _self.firstBatch : firstBatch // ignore: cast_nullable_to_non_nullable
as SupplyItemBatchCreate?,
  ));
}
/// Create a copy of SupplyItemCreate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupplyItemBatchCreateCopyWith<$Res>? get firstBatch {
    if (_self.firstBatch == null) {
    return null;
  }

  return $SupplyItemBatchCreateCopyWith<$Res>(_self.firstBatch!, (value) {
    return _then(_self.copyWith(firstBatch: value));
  });
}
}


/// Adds pattern-matching-related methods to [SupplyItemCreate].
extension SupplyItemCreatePatterns on SupplyItemCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplyItemCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplyItemCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplyItemCreate value)  $default,){
final _that = this;
switch (_that) {
case _SupplyItemCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplyItemCreate value)?  $default,){
final _that = this;
switch (_that) {
case _SupplyItemCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  String? categoryId,  String? locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit,  int lowStockThreshold,  String barcode,  String notes,  String icon, @JsonKey(includeIfNull: false)  SupplyItemBatchCreate? firstBatch)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplyItemCreate() when $default != null:
return $default(_that.name,_that.description,_that.categoryId,_that.locationId,_that.unit,_that.lowStockThreshold,_that.barcode,_that.notes,_that.icon,_that.firstBatch);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  String? categoryId,  String? locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit,  int lowStockThreshold,  String barcode,  String notes,  String icon, @JsonKey(includeIfNull: false)  SupplyItemBatchCreate? firstBatch)  $default,) {final _that = this;
switch (_that) {
case _SupplyItemCreate():
return $default(_that.name,_that.description,_that.categoryId,_that.locationId,_that.unit,_that.lowStockThreshold,_that.barcode,_that.notes,_that.icon,_that.firstBatch);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  String? categoryId,  String? locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit,  int lowStockThreshold,  String barcode,  String notes,  String icon, @JsonKey(includeIfNull: false)  SupplyItemBatchCreate? firstBatch)?  $default,) {final _that = this;
switch (_that) {
case _SupplyItemCreate() when $default != null:
return $default(_that.name,_that.description,_that.categoryId,_that.locationId,_that.unit,_that.lowStockThreshold,_that.barcode,_that.notes,_that.icon,_that.firstBatch);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _SupplyItemCreate implements SupplyItemCreate {
  const _SupplyItemCreate({required this.name, required this.description, this.categoryId, this.locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) required this.unit, required this.lowStockThreshold, this.barcode = '', required this.notes, required this.icon, @JsonKey(includeIfNull: false) this.firstBatch});
  factory _SupplyItemCreate.fromJson(Map<String, dynamic> json) => _$SupplyItemCreateFromJson(json);

@override final  String name;
@override final  String description;
@override final  String? categoryId;
@override final  String? locationId;
@override@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) final  PantryUnit unit;
@override final  int lowStockThreshold;
@override@JsonKey() final  String barcode;
@override final  String notes;
@override final  String icon;
/// Opening stock, created atomically with the item. Omitted (no batch)
/// when null.
@override@JsonKey(includeIfNull: false) final  SupplyItemBatchCreate? firstBatch;

/// Create a copy of SupplyItemCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplyItemCreateCopyWith<_SupplyItemCreate> get copyWith => __$SupplyItemCreateCopyWithImpl<_SupplyItemCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplyItemCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplyItemCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.lowStockThreshold, lowStockThreshold) || other.lowStockThreshold == lowStockThreshold)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.firstBatch, firstBatch) || other.firstBatch == firstBatch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,categoryId,locationId,unit,lowStockThreshold,barcode,notes,icon,firstBatch);
}

@override
String toString() {
    return 'SupplyItemCreate(name: $name, description: $description, categoryId: $categoryId, locationId: $locationId, unit: $unit, lowStockThreshold: $lowStockThreshold, barcode: $barcode, notes: $notes, icon: $icon, firstBatch: $firstBatch)';
}


}

/// @nodoc
abstract mixin class _$SupplyItemCreateCopyWith<$Res> implements $SupplyItemCreateCopyWith<$Res> {
  factory _$SupplyItemCreateCopyWith(_SupplyItemCreate value, $Res Function(_SupplyItemCreate) _then) = __$SupplyItemCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, String? categoryId, String? locationId,@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit unit, int lowStockThreshold, String barcode, String notes, String icon,@JsonKey(includeIfNull: false) SupplyItemBatchCreate? firstBatch
});


@override $SupplyItemBatchCreateCopyWith<$Res>? get firstBatch;

}
/// @nodoc
class __$SupplyItemCreateCopyWithImpl<$Res>
    implements _$SupplyItemCreateCopyWith<$Res> {
  __$SupplyItemCreateCopyWithImpl(this._self, this._then);

  final _SupplyItemCreate _self;
  final $Res Function(_SupplyItemCreate) _then;

/// Create a copy of SupplyItemCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? categoryId = freezed,Object? locationId = freezed,Object? unit = null,Object? lowStockThreshold = null,Object? barcode = null,Object? notes = null,Object? icon = null,Object? firstBatch = freezed,}) {
  return _then(_SupplyItemCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PantryUnit,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,firstBatch: freezed == firstBatch ? _self.firstBatch : firstBatch // ignore: cast_nullable_to_non_nullable
as SupplyItemBatchCreate?,
  ));
}

/// Create a copy of SupplyItemCreate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupplyItemBatchCreateCopyWith<$Res>? get firstBatch {
    if (_self.firstBatch == null) {
    return null;
  }

  return $SupplyItemBatchCreateCopyWith<$Res>(_self.firstBatch!, (value) {
    return _then(_self.copyWith(firstBatch: value));
  });
}
}


/// @nodoc
mixin _$SupplyItemUpdate {

 String get name; String get description; String? get categoryId; String? get locationId;@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit get unit; int get lowStockThreshold;/// The PUT replaces every field: send the stored barcode back or it is
/// wiped.
 String get barcode; String get notes; String get icon;
/// Create a copy of SupplyItemUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplyItemUpdateCopyWith<SupplyItemUpdate> get copyWith => _$SupplyItemUpdateCopyWithImpl<SupplyItemUpdate>(this as SupplyItemUpdate, _$identity);

  /// Serializes this SupplyItemUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplyItemUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplyItemUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.lowStockThreshold, _this.lowStockThreshold) || other.lowStockThreshold == _this.lowStockThreshold)&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.icon, _this.icon) || other.icon == _this.icon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplyItemUpdate;
  return Object.hash(runtimeType,_this.name,_this.description,_this.categoryId,_this.locationId,_this.unit,_this.lowStockThreshold,_this.barcode,_this.notes,_this.icon);
}

@override
String toString() {
  final _this = this as SupplyItemUpdate;
  return 'SupplyItemUpdate(name: ${_this.name}, description: ${_this.description}, categoryId: ${_this.categoryId}, locationId: ${_this.locationId}, unit: ${_this.unit}, lowStockThreshold: ${_this.lowStockThreshold}, barcode: ${_this.barcode}, notes: ${_this.notes}, icon: ${_this.icon})';
}


}

/// @nodoc
abstract mixin class $SupplyItemUpdateCopyWith<$Res>  {
  factory $SupplyItemUpdateCopyWith(SupplyItemUpdate value, $Res Function(SupplyItemUpdate) _then) = _$SupplyItemUpdateCopyWithImpl;
@useResult
$Res call({
 String name, String description, String? categoryId, String? locationId,@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit unit, int lowStockThreshold, String barcode, String notes, String icon
});




}
/// @nodoc
class _$SupplyItemUpdateCopyWithImpl<$Res>
    implements $SupplyItemUpdateCopyWith<$Res> {
  _$SupplyItemUpdateCopyWithImpl(this._self, this._then);

  final SupplyItemUpdate _self;
  final $Res Function(SupplyItemUpdate) _then;

/// Create a copy of SupplyItemUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? categoryId = freezed,Object? locationId = freezed,Object? unit = null,Object? lowStockThreshold = null,Object? barcode = null,Object? notes = null,Object? icon = null,}) {
  return _then(SupplyItemUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PantryUnit,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplyItemUpdate].
extension SupplyItemUpdatePatterns on SupplyItemUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplyItemUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplyItemUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplyItemUpdate value)  $default,){
final _that = this;
switch (_that) {
case _SupplyItemUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplyItemUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _SupplyItemUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  String? categoryId,  String? locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit,  int lowStockThreshold,  String barcode,  String notes,  String icon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplyItemUpdate() when $default != null:
return $default(_that.name,_that.description,_that.categoryId,_that.locationId,_that.unit,_that.lowStockThreshold,_that.barcode,_that.notes,_that.icon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  String? categoryId,  String? locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit,  int lowStockThreshold,  String barcode,  String notes,  String icon)  $default,) {final _that = this;
switch (_that) {
case _SupplyItemUpdate():
return $default(_that.name,_that.description,_that.categoryId,_that.locationId,_that.unit,_that.lowStockThreshold,_that.barcode,_that.notes,_that.icon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  String? categoryId,  String? locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit,  int lowStockThreshold,  String barcode,  String notes,  String icon)?  $default,) {final _that = this;
switch (_that) {
case _SupplyItemUpdate() when $default != null:
return $default(_that.name,_that.description,_that.categoryId,_that.locationId,_that.unit,_that.lowStockThreshold,_that.barcode,_that.notes,_that.icon);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _SupplyItemUpdate implements SupplyItemUpdate {
  const _SupplyItemUpdate({required this.name, required this.description, this.categoryId, this.locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) required this.unit, required this.lowStockThreshold, this.barcode = '', required this.notes, required this.icon});
  factory _SupplyItemUpdate.fromJson(Map<String, dynamic> json) => _$SupplyItemUpdateFromJson(json);

@override final  String name;
@override final  String description;
@override final  String? categoryId;
@override final  String? locationId;
@override@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) final  PantryUnit unit;
@override final  int lowStockThreshold;
/// The PUT replaces every field: send the stored barcode back or it is
/// wiped.
@override@JsonKey() final  String barcode;
@override final  String notes;
@override final  String icon;

/// Create a copy of SupplyItemUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplyItemUpdateCopyWith<_SupplyItemUpdate> get copyWith => __$SupplyItemUpdateCopyWithImpl<_SupplyItemUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplyItemUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplyItemUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.lowStockThreshold, lowStockThreshold) || other.lowStockThreshold == lowStockThreshold)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.icon, icon) || other.icon == icon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,categoryId,locationId,unit,lowStockThreshold,barcode,notes,icon);
}

@override
String toString() {
    return 'SupplyItemUpdate(name: $name, description: $description, categoryId: $categoryId, locationId: $locationId, unit: $unit, lowStockThreshold: $lowStockThreshold, barcode: $barcode, notes: $notes, icon: $icon)';
}


}

/// @nodoc
abstract mixin class _$SupplyItemUpdateCopyWith<$Res> implements $SupplyItemUpdateCopyWith<$Res> {
  factory _$SupplyItemUpdateCopyWith(_SupplyItemUpdate value, $Res Function(_SupplyItemUpdate) _then) = __$SupplyItemUpdateCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, String? categoryId, String? locationId,@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit unit, int lowStockThreshold, String barcode, String notes, String icon
});




}
/// @nodoc
class __$SupplyItemUpdateCopyWithImpl<$Res>
    implements _$SupplyItemUpdateCopyWith<$Res> {
  __$SupplyItemUpdateCopyWithImpl(this._self, this._then);

  final _SupplyItemUpdate _self;
  final $Res Function(_SupplyItemUpdate) _then;

/// Create a copy of SupplyItemUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? categoryId = freezed,Object? locationId = freezed,Object? unit = null,Object? lowStockThreshold = null,Object? barcode = null,Object? notes = null,Object? icon = null,}) {
  return _then(_SupplyItemUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PantryUnit,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SupplyItemOut {

 String get id; String get name; String get description;@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num get quantity;@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit get unit;@JsonKey(fromJson: _nullableExpiryFromJson) String? get expiryDate; int get lowStockThreshold;/// Major currency units (e.g. 2.49). The wire value is integer cents.
@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? get price; String get barcode; String get notes; String get icon;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get consumedAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt; String? get categoryId; SupplyCategoryOut? get category; SupplyLocationSummary? get location; List<SupplyItemBatchOut> get batches;/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
 int? get version;
/// Create a copy of SupplyItemOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplyItemOutCopyWith<SupplyItemOut> get copyWith => _$SupplyItemOutCopyWithImpl<SupplyItemOut>(this as SupplyItemOut, _$identity);

  /// Serializes this SupplyItemOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplyItemOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplyItemOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.expiryDate, _this.expiryDate) || other.expiryDate == _this.expiryDate)&&(identical(other.lowStockThreshold, _this.lowStockThreshold) || other.lowStockThreshold == _this.lowStockThreshold)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.consumedAt, _this.consumedAt) || other.consumedAt == _this.consumedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.location, _this.location) || other.location == _this.location)&&const DeepCollectionEquality().equals(other.batches, _this.batches)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplyItemOut;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.description,_this.quantity,_this.unit,_this.expiryDate,_this.lowStockThreshold,_this.price,_this.barcode,_this.notes,_this.icon,_this.consumedAt,_this.createdAt,_this.updatedAt,_this.categoryId,_this.category,_this.location,const DeepCollectionEquality().hash(_this.batches),_this.version]);
}

@override
String toString() {
  final _this = this as SupplyItemOut;
  return 'SupplyItemOut(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, quantity: ${_this.quantity}, unit: ${_this.unit}, expiryDate: ${_this.expiryDate}, lowStockThreshold: ${_this.lowStockThreshold}, price: ${_this.price}, barcode: ${_this.barcode}, notes: ${_this.notes}, icon: ${_this.icon}, consumedAt: ${_this.consumedAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, categoryId: ${_this.categoryId}, category: ${_this.category}, location: ${_this.location}, batches: ${_this.batches}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $SupplyItemOutCopyWith<$Res>  {
  factory $SupplyItemOutCopyWith(SupplyItemOut value, $Res Function(SupplyItemOut) _then) = _$SupplyItemOutCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description,@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit unit,@JsonKey(fromJson: _nullableExpiryFromJson) String? expiryDate, int lowStockThreshold,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price, String barcode, String notes, String icon,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? consumedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, String? categoryId, SupplyCategoryOut? category, SupplyLocationSummary? location, List<SupplyItemBatchOut> batches, int? version
});


$SupplyCategoryOutCopyWith<$Res>? get category;$SupplyLocationSummaryCopyWith<$Res>? get location;

}
/// @nodoc
class _$SupplyItemOutCopyWithImpl<$Res>
    implements $SupplyItemOutCopyWith<$Res> {
  _$SupplyItemOutCopyWithImpl(this._self, this._then);

  final SupplyItemOut _self;
  final $Res Function(SupplyItemOut) _then;

/// Create a copy of SupplyItemOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? quantity = null,Object? unit = null,Object? expiryDate = freezed,Object? lowStockThreshold = null,Object? price = freezed,Object? barcode = null,Object? notes = null,Object? icon = null,Object? consumedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? categoryId = freezed,Object? category = freezed,Object? location = freezed,Object? batches = null,Object? version = freezed,}) {
  return _then(SupplyItemOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PantryUnit,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,consumedAt: freezed == consumedAt ? _self.consumedAt : consumedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as SupplyCategoryOut?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as SupplyLocationSummary?,batches: null == batches ? _self.batches : batches // ignore: cast_nullable_to_non_nullable
as List<SupplyItemBatchOut>,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of SupplyItemOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupplyCategoryOutCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $SupplyCategoryOutCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}/// Create a copy of SupplyItemOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupplyLocationSummaryCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $SupplyLocationSummaryCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// Adds pattern-matching-related methods to [SupplyItemOut].
extension SupplyItemOutPatterns on SupplyItemOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplyItemOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplyItemOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplyItemOut value)  $default,){
final _that = this;
switch (_that) {
case _SupplyItemOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplyItemOut value)?  $default,){
final _that = this;
switch (_that) {
case _SupplyItemOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description, @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit, @JsonKey(fromJson: _nullableExpiryFromJson)  String? expiryDate,  int lowStockThreshold, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price,  String barcode,  String notes,  String icon, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? consumedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  String? categoryId,  SupplyCategoryOut? category,  SupplyLocationSummary? location,  List<SupplyItemBatchOut> batches,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplyItemOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.quantity,_that.unit,_that.expiryDate,_that.lowStockThreshold,_that.price,_that.barcode,_that.notes,_that.icon,_that.consumedAt,_that.createdAt,_that.updatedAt,_that.categoryId,_that.category,_that.location,_that.batches,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description, @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit, @JsonKey(fromJson: _nullableExpiryFromJson)  String? expiryDate,  int lowStockThreshold, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price,  String barcode,  String notes,  String icon, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? consumedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  String? categoryId,  SupplyCategoryOut? category,  SupplyLocationSummary? location,  List<SupplyItemBatchOut> batches,  int? version)  $default,) {final _that = this;
switch (_that) {
case _SupplyItemOut():
return $default(_that.id,_that.name,_that.description,_that.quantity,_that.unit,_that.expiryDate,_that.lowStockThreshold,_that.price,_that.barcode,_that.notes,_that.icon,_that.consumedAt,_that.createdAt,_that.updatedAt,_that.categoryId,_that.category,_that.location,_that.batches,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description, @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit, @JsonKey(fromJson: _nullableExpiryFromJson)  String? expiryDate,  int lowStockThreshold, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price,  String barcode,  String notes,  String icon, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? consumedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  String? categoryId,  SupplyCategoryOut? category,  SupplyLocationSummary? location,  List<SupplyItemBatchOut> batches,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _SupplyItemOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.quantity,_that.unit,_that.expiryDate,_that.lowStockThreshold,_that.price,_that.barcode,_that.notes,_that.icon,_that.consumedAt,_that.createdAt,_that.updatedAt,_that.categoryId,_that.category,_that.location,_that.batches,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupplyItemOut implements SupplyItemOut {
  const _SupplyItemOut({required this.id, required this.name, required this.description, @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) this.quantity = 0, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) required this.unit, @JsonKey(fromJson: _nullableExpiryFromJson) this.expiryDate, required this.lowStockThreshold, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.price, required this.barcode, required this.notes, required this.icon, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.consumedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt, this.categoryId, this.category, this.location,  List<SupplyItemBatchOut> batches = const <SupplyItemBatchOut>[], this.version}): _batches = batches;
  factory _SupplyItemOut.fromJson(Map<String, dynamic> json) => _$SupplyItemOutFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) final  num quantity;
@override@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) final  PantryUnit unit;
@override@JsonKey(fromJson: _nullableExpiryFromJson) final  String? expiryDate;
@override final  int lowStockThreshold;
/// Major currency units (e.g. 2.49). The wire value is integer cents.
@override@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) final  num? price;
@override final  String barcode;
@override final  String notes;
@override final  String icon;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? consumedAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;
@override final  String? categoryId;
@override final  SupplyCategoryOut? category;
@override final  SupplyLocationSummary? location;
 final  List<SupplyItemBatchOut> _batches;
@override@JsonKey() List<SupplyItemBatchOut> get batches {
  if (_batches is EqualUnmodifiableListView) return _batches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_batches);
}

/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
@override final  int? version;

/// Create a copy of SupplyItemOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplyItemOutCopyWith<_SupplyItemOut> get copyWith => __$SupplyItemOutCopyWithImpl<_SupplyItemOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplyItemOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplyItemOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.lowStockThreshold, lowStockThreshold) || other.lowStockThreshold == lowStockThreshold)&&(identical(other.price, price) || other.price == price)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.consumedAt, consumedAt) || other.consumedAt == consumedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.category, category) || other.category == category)&&(identical(other.location, location) || other.location == location)&&const DeepCollectionEquality().equals(other.batches, _batches)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,description,quantity,unit,expiryDate,lowStockThreshold,price,barcode,notes,icon,consumedAt,createdAt,updatedAt,categoryId,category,location,const DeepCollectionEquality().hash(_batches),version]);
}

@override
String toString() {
    return 'SupplyItemOut(id: $id, name: $name, description: $description, quantity: $quantity, unit: $unit, expiryDate: $expiryDate, lowStockThreshold: $lowStockThreshold, price: $price, barcode: $barcode, notes: $notes, icon: $icon, consumedAt: $consumedAt, createdAt: $createdAt, updatedAt: $updatedAt, categoryId: $categoryId, category: $category, location: $location, batches: $batches, version: $version)';
}


}

/// @nodoc
abstract mixin class _$SupplyItemOutCopyWith<$Res> implements $SupplyItemOutCopyWith<$Res> {
  factory _$SupplyItemOutCopyWith(_SupplyItemOut value, $Res Function(_SupplyItemOut) _then) = __$SupplyItemOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description,@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity,@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit unit,@JsonKey(fromJson: _nullableExpiryFromJson) String? expiryDate, int lowStockThreshold,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price, String barcode, String notes, String icon,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? consumedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, String? categoryId, SupplyCategoryOut? category, SupplyLocationSummary? location, List<SupplyItemBatchOut> batches, int? version
});


@override $SupplyCategoryOutCopyWith<$Res>? get category;@override $SupplyLocationSummaryCopyWith<$Res>? get location;

}
/// @nodoc
class __$SupplyItemOutCopyWithImpl<$Res>
    implements _$SupplyItemOutCopyWith<$Res> {
  __$SupplyItemOutCopyWithImpl(this._self, this._then);

  final _SupplyItemOut _self;
  final $Res Function(_SupplyItemOut) _then;

/// Create a copy of SupplyItemOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? quantity = null,Object? unit = null,Object? expiryDate = freezed,Object? lowStockThreshold = null,Object? price = freezed,Object? barcode = null,Object? notes = null,Object? icon = null,Object? consumedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? categoryId = freezed,Object? category = freezed,Object? location = freezed,Object? batches = null,Object? version = freezed,}) {
  return _then(_SupplyItemOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PantryUnit,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String?,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,consumedAt: freezed == consumedAt ? _self.consumedAt : consumedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as SupplyCategoryOut?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as SupplyLocationSummary?,batches: null == batches ? _self._batches : batches // ignore: cast_nullable_to_non_nullable
as List<SupplyItemBatchOut>,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of SupplyItemOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupplyCategoryOutCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $SupplyCategoryOutCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}/// Create a copy of SupplyItemOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupplyLocationSummaryCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $SupplyLocationSummaryCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// @nodoc
mixin _$SupplyLocationSummary {

 String get id; String get name; String get description;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of SupplyLocationSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplyLocationSummaryCopyWith<SupplyLocationSummary> get copyWith => _$SupplyLocationSummaryCopyWithImpl<SupplyLocationSummary>(this as SupplyLocationSummary, _$identity);

  /// Serializes this SupplyLocationSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplyLocationSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplyLocationSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplyLocationSummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as SupplyLocationSummary;
  return 'SupplyLocationSummary(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $SupplyLocationSummaryCopyWith<$Res>  {
  factory $SupplyLocationSummaryCopyWith(SupplyLocationSummary value, $Res Function(SupplyLocationSummary) _then) = _$SupplyLocationSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$SupplyLocationSummaryCopyWithImpl<$Res>
    implements $SupplyLocationSummaryCopyWith<$Res> {
  _$SupplyLocationSummaryCopyWithImpl(this._self, this._then);

  final SupplyLocationSummary _self;
  final $Res Function(SupplyLocationSummary) _then;

/// Create a copy of SupplyLocationSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(SupplyLocationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplyLocationSummary].
extension SupplyLocationSummaryPatterns on SupplyLocationSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplyLocationSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplyLocationSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplyLocationSummary value)  $default,){
final _that = this;
switch (_that) {
case _SupplyLocationSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplyLocationSummary value)?  $default,){
final _that = this;
switch (_that) {
case _SupplyLocationSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplyLocationSummary() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SupplyLocationSummary():
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SupplyLocationSummary() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupplyLocationSummary implements SupplyLocationSummary {
  const _SupplyLocationSummary({required this.id, required this.name, required this.description, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _SupplyLocationSummary.fromJson(Map<String, dynamic> json) => _$SupplyLocationSummaryFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of SupplyLocationSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplyLocationSummaryCopyWith<_SupplyLocationSummary> get copyWith => __$SupplyLocationSummaryCopyWithImpl<_SupplyLocationSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplyLocationSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplyLocationSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,createdAt,updatedAt);
}

@override
String toString() {
    return 'SupplyLocationSummary(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SupplyLocationSummaryCopyWith<$Res> implements $SupplyLocationSummaryCopyWith<$Res> {
  factory _$SupplyLocationSummaryCopyWith(_SupplyLocationSummary value, $Res Function(_SupplyLocationSummary) _then) = __$SupplyLocationSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$SupplyLocationSummaryCopyWithImpl<$Res>
    implements _$SupplyLocationSummaryCopyWith<$Res> {
  __$SupplyLocationSummaryCopyWithImpl(this._self, this._then);

  final _SupplyLocationSummary _self;
  final $Res Function(_SupplyLocationSummary) _then;

/// Create a copy of SupplyLocationSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_SupplyLocationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$SupplyItemQuery {

 String? get categoryId; String? get locationId; String? get search; bool? get lowStock; int? get page; int? get pageSize;/// Server-side sort: name (default), quantity, expiry, price, category
/// or location; [order] is `asc` or `desc`.
 String? get sort; String? get order;
/// Create a copy of SupplyItemQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplyItemQueryCopyWith<SupplyItemQuery> get copyWith => _$SupplyItemQueryCopyWithImpl<SupplyItemQuery>(this as SupplyItemQuery, _$identity);

  /// Serializes this SupplyItemQuery to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplyItemQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplyItemQuery&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.lowStock, _this.lowStock) || other.lowStock == _this.lowStock)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize)&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.order, _this.order) || other.order == _this.order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplyItemQuery;
  return Object.hash(runtimeType,_this.categoryId,_this.locationId,_this.search,_this.lowStock,_this.page,_this.pageSize,_this.sort,_this.order);
}

@override
String toString() {
  final _this = this as SupplyItemQuery;
  return 'SupplyItemQuery(categoryId: ${_this.categoryId}, locationId: ${_this.locationId}, search: ${_this.search}, lowStock: ${_this.lowStock}, page: ${_this.page}, pageSize: ${_this.pageSize}, sort: ${_this.sort}, order: ${_this.order})';
}


}

/// @nodoc
abstract mixin class $SupplyItemQueryCopyWith<$Res>  {
  factory $SupplyItemQueryCopyWith(SupplyItemQuery value, $Res Function(SupplyItemQuery) _then) = _$SupplyItemQueryCopyWithImpl;
@useResult
$Res call({
 String? categoryId, String? locationId, String? search, bool? lowStock, int? page, int? pageSize, String? sort, String? order
});




}
/// @nodoc
class _$SupplyItemQueryCopyWithImpl<$Res>
    implements $SupplyItemQueryCopyWith<$Res> {
  _$SupplyItemQueryCopyWithImpl(this._self, this._then);

  final SupplyItemQuery _self;
  final $Res Function(SupplyItemQuery) _then;

/// Create a copy of SupplyItemQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = freezed,Object? locationId = freezed,Object? search = freezed,Object? lowStock = freezed,Object? page = freezed,Object? pageSize = freezed,Object? sort = freezed,Object? order = freezed,}) {
  return _then(SupplyItemQuery(
categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,lowStock: freezed == lowStock ? _self.lowStock : lowStock // ignore: cast_nullable_to_non_nullable
as bool?,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int?,pageSize: freezed == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as String?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplyItemQuery].
extension SupplyItemQueryPatterns on SupplyItemQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplyItemQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplyItemQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplyItemQuery value)  $default,){
final _that = this;
switch (_that) {
case _SupplyItemQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplyItemQuery value)?  $default,){
final _that = this;
switch (_that) {
case _SupplyItemQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? categoryId,  String? locationId,  String? search,  bool? lowStock,  int? page,  int? pageSize,  String? sort,  String? order)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplyItemQuery() when $default != null:
return $default(_that.categoryId,_that.locationId,_that.search,_that.lowStock,_that.page,_that.pageSize,_that.sort,_that.order);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? categoryId,  String? locationId,  String? search,  bool? lowStock,  int? page,  int? pageSize,  String? sort,  String? order)  $default,) {final _that = this;
switch (_that) {
case _SupplyItemQuery():
return $default(_that.categoryId,_that.locationId,_that.search,_that.lowStock,_that.page,_that.pageSize,_that.sort,_that.order);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? categoryId,  String? locationId,  String? search,  bool? lowStock,  int? page,  int? pageSize,  String? sort,  String? order)?  $default,) {final _that = this;
switch (_that) {
case _SupplyItemQuery() when $default != null:
return $default(_that.categoryId,_that.locationId,_that.search,_that.lowStock,_that.page,_that.pageSize,_that.sort,_that.order);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupplyItemQuery extends SupplyItemQuery {
  const _SupplyItemQuery({this.categoryId, this.locationId, this.search, this.lowStock, this.page, this.pageSize, this.sort, this.order}): super._();
  factory _SupplyItemQuery.fromJson(Map<String, dynamic> json) => _$SupplyItemQueryFromJson(json);

@override final  String? categoryId;
@override final  String? locationId;
@override final  String? search;
@override final  bool? lowStock;
@override final  int? page;
@override final  int? pageSize;
/// Server-side sort: name (default), quantity, expiry, price, category
/// or location; [order] is `asc` or `desc`.
@override final  String? sort;
@override final  String? order;

/// Create a copy of SupplyItemQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplyItemQueryCopyWith<_SupplyItemQuery> get copyWith => __$SupplyItemQueryCopyWithImpl<_SupplyItemQuery>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplyItemQueryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplyItemQuery&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.search, search) || other.search == search)&&(identical(other.lowStock, lowStock) || other.lowStock == lowStock)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.order, order) || other.order == order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,categoryId,locationId,search,lowStock,page,pageSize,sort,order);
}

@override
String toString() {
    return 'SupplyItemQuery(categoryId: $categoryId, locationId: $locationId, search: $search, lowStock: $lowStock, page: $page, pageSize: $pageSize, sort: $sort, order: $order)';
}


}

/// @nodoc
abstract mixin class _$SupplyItemQueryCopyWith<$Res> implements $SupplyItemQueryCopyWith<$Res> {
  factory _$SupplyItemQueryCopyWith(_SupplyItemQuery value, $Res Function(_SupplyItemQuery) _then) = __$SupplyItemQueryCopyWithImpl;
@override @useResult
$Res call({
 String? categoryId, String? locationId, String? search, bool? lowStock, int? page, int? pageSize, String? sort, String? order
});




}
/// @nodoc
class __$SupplyItemQueryCopyWithImpl<$Res>
    implements _$SupplyItemQueryCopyWith<$Res> {
  __$SupplyItemQueryCopyWithImpl(this._self, this._then);

  final _SupplyItemQuery _self;
  final $Res Function(_SupplyItemQuery) _then;

/// Create a copy of SupplyItemQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = freezed,Object? locationId = freezed,Object? search = freezed,Object? lowStock = freezed,Object? page = freezed,Object? pageSize = freezed,Object? sort = freezed,Object? order = freezed,}) {
  return _then(_SupplyItemQuery(
categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,lowStock: freezed == lowStock ? _self.lowStock : lowStock // ignore: cast_nullable_to_non_nullable
as bool?,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int?,pageSize: freezed == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as String?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SupplyItemPaginatedResult {

 List<SupplyItemOut> get items; int get total;
/// Create a copy of SupplyItemPaginatedResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplyItemPaginatedResultCopyWith<SupplyItemPaginatedResult> get copyWith => _$SupplyItemPaginatedResultCopyWithImpl<SupplyItemPaginatedResult>(this as SupplyItemPaginatedResult, _$identity);

  /// Serializes this SupplyItemPaginatedResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplyItemPaginatedResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplyItemPaginatedResult&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplyItemPaginatedResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.total);
}

@override
String toString() {
  final _this = this as SupplyItemPaginatedResult;
  return 'SupplyItemPaginatedResult(items: ${_this.items}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $SupplyItemPaginatedResultCopyWith<$Res>  {
  factory $SupplyItemPaginatedResultCopyWith(SupplyItemPaginatedResult value, $Res Function(SupplyItemPaginatedResult) _then) = _$SupplyItemPaginatedResultCopyWithImpl;
@useResult
$Res call({
 List<SupplyItemOut> items, int total
});




}
/// @nodoc
class _$SupplyItemPaginatedResultCopyWithImpl<$Res>
    implements $SupplyItemPaginatedResultCopyWith<$Res> {
  _$SupplyItemPaginatedResultCopyWithImpl(this._self, this._then);

  final SupplyItemPaginatedResult _self;
  final $Res Function(SupplyItemPaginatedResult) _then;

/// Create a copy of SupplyItemPaginatedResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? total = null,}) {
  return _then(SupplyItemPaginatedResult(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<SupplyItemOut>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplyItemPaginatedResult].
extension SupplyItemPaginatedResultPatterns on SupplyItemPaginatedResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplyItemPaginatedResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplyItemPaginatedResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplyItemPaginatedResult value)  $default,){
final _that = this;
switch (_that) {
case _SupplyItemPaginatedResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplyItemPaginatedResult value)?  $default,){
final _that = this;
switch (_that) {
case _SupplyItemPaginatedResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SupplyItemOut> items,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplyItemPaginatedResult() when $default != null:
return $default(_that.items,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SupplyItemOut> items,  int total)  $default,) {final _that = this;
switch (_that) {
case _SupplyItemPaginatedResult():
return $default(_that.items,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SupplyItemOut> items,  int total)?  $default,) {final _that = this;
switch (_that) {
case _SupplyItemPaginatedResult() when $default != null:
return $default(_that.items,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupplyItemPaginatedResult implements SupplyItemPaginatedResult {
  const _SupplyItemPaginatedResult({required  List<SupplyItemOut> items, required this.total}): _items = items;
  factory _SupplyItemPaginatedResult.fromJson(Map<String, dynamic> json) => _$SupplyItemPaginatedResultFromJson(json);

 final  List<SupplyItemOut> _items;
@override List<SupplyItemOut> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int total;

/// Create a copy of SupplyItemPaginatedResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplyItemPaginatedResultCopyWith<_SupplyItemPaginatedResult> get copyWith => __$SupplyItemPaginatedResultCopyWithImpl<_SupplyItemPaginatedResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplyItemPaginatedResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplyItemPaginatedResult&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),total);
}

@override
String toString() {
    return 'SupplyItemPaginatedResult(items: $items, total: $total)';
}


}

/// @nodoc
abstract mixin class _$SupplyItemPaginatedResultCopyWith<$Res> implements $SupplyItemPaginatedResultCopyWith<$Res> {
  factory _$SupplyItemPaginatedResultCopyWith(_SupplyItemPaginatedResult value, $Res Function(_SupplyItemPaginatedResult) _then) = __$SupplyItemPaginatedResultCopyWithImpl;
@override @useResult
$Res call({
 List<SupplyItemOut> items, int total
});




}
/// @nodoc
class __$SupplyItemPaginatedResultCopyWithImpl<$Res>
    implements _$SupplyItemPaginatedResultCopyWith<$Res> {
  __$SupplyItemPaginatedResultCopyWithImpl(this._self, this._then);

  final _SupplyItemPaginatedResult _self;
  final $Res Function(_SupplyItemPaginatedResult) _then;

/// Create a copy of SupplyItemPaginatedResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? total = null,}) {
  return _then(_SupplyItemPaginatedResult(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<SupplyItemOut>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SupplyRestockRequest {

@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num get quantity;
/// Create a copy of SupplyRestockRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplyRestockRequestCopyWith<SupplyRestockRequest> get copyWith => _$SupplyRestockRequestCopyWithImpl<SupplyRestockRequest>(this as SupplyRestockRequest, _$identity);

  /// Serializes this SupplyRestockRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplyRestockRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplyRestockRequest&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplyRestockRequest;
  return Object.hash(runtimeType,_this.quantity);
}

@override
String toString() {
  final _this = this as SupplyRestockRequest;
  return 'SupplyRestockRequest(quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $SupplyRestockRequestCopyWith<$Res>  {
  factory $SupplyRestockRequestCopyWith(SupplyRestockRequest value, $Res Function(SupplyRestockRequest) _then) = _$SupplyRestockRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity
});




}
/// @nodoc
class _$SupplyRestockRequestCopyWithImpl<$Res>
    implements $SupplyRestockRequestCopyWith<$Res> {
  _$SupplyRestockRequestCopyWithImpl(this._self, this._then);

  final SupplyRestockRequest _self;
  final $Res Function(SupplyRestockRequest) _then;

/// Create a copy of SupplyRestockRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quantity = null,}) {
  return _then(SupplyRestockRequest(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplyRestockRequest].
extension SupplyRestockRequestPatterns on SupplyRestockRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplyRestockRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplyRestockRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplyRestockRequest value)  $default,){
final _that = this;
switch (_that) {
case _SupplyRestockRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplyRestockRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SupplyRestockRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplyRestockRequest() when $default != null:
return $default(_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity)  $default,) {final _that = this;
switch (_that) {
case _SupplyRestockRequest():
return $default(_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity)?  $default,) {final _that = this;
switch (_that) {
case _SupplyRestockRequest() when $default != null:
return $default(_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupplyRestockRequest implements SupplyRestockRequest {
  const _SupplyRestockRequest({@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) required this.quantity});
  factory _SupplyRestockRequest.fromJson(Map<String, dynamic> json) => _$SupplyRestockRequestFromJson(json);

@override@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) final  num quantity;

/// Create a copy of SupplyRestockRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplyRestockRequestCopyWith<_SupplyRestockRequest> get copyWith => __$SupplyRestockRequestCopyWithImpl<_SupplyRestockRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplyRestockRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplyRestockRequest&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,quantity);
}

@override
String toString() {
    return 'SupplyRestockRequest(quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$SupplyRestockRequestCopyWith<$Res> implements $SupplyRestockRequestCopyWith<$Res> {
  factory _$SupplyRestockRequestCopyWith(_SupplyRestockRequest value, $Res Function(_SupplyRestockRequest) _then) = __$SupplyRestockRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity
});




}
/// @nodoc
class __$SupplyRestockRequestCopyWithImpl<$Res>
    implements _$SupplyRestockRequestCopyWith<$Res> {
  __$SupplyRestockRequestCopyWithImpl(this._self, this._then);

  final _SupplyRestockRequest _self;
  final $Res Function(_SupplyRestockRequest) _then;

/// Create a copy of SupplyRestockRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quantity = null,}) {
  return _then(_SupplyRestockRequest(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$SupplyConsumeRequest {

@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num get quantity;
/// Create a copy of SupplyConsumeRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplyConsumeRequestCopyWith<SupplyConsumeRequest> get copyWith => _$SupplyConsumeRequestCopyWithImpl<SupplyConsumeRequest>(this as SupplyConsumeRequest, _$identity);

  /// Serializes this SupplyConsumeRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplyConsumeRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplyConsumeRequest&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplyConsumeRequest;
  return Object.hash(runtimeType,_this.quantity);
}

@override
String toString() {
  final _this = this as SupplyConsumeRequest;
  return 'SupplyConsumeRequest(quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $SupplyConsumeRequestCopyWith<$Res>  {
  factory $SupplyConsumeRequestCopyWith(SupplyConsumeRequest value, $Res Function(SupplyConsumeRequest) _then) = _$SupplyConsumeRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity
});




}
/// @nodoc
class _$SupplyConsumeRequestCopyWithImpl<$Res>
    implements $SupplyConsumeRequestCopyWith<$Res> {
  _$SupplyConsumeRequestCopyWithImpl(this._self, this._then);

  final SupplyConsumeRequest _self;
  final $Res Function(SupplyConsumeRequest) _then;

/// Create a copy of SupplyConsumeRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quantity = null,}) {
  return _then(SupplyConsumeRequest(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplyConsumeRequest].
extension SupplyConsumeRequestPatterns on SupplyConsumeRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplyConsumeRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplyConsumeRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplyConsumeRequest value)  $default,){
final _that = this;
switch (_that) {
case _SupplyConsumeRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplyConsumeRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SupplyConsumeRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplyConsumeRequest() when $default != null:
return $default(_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity)  $default,) {final _that = this;
switch (_that) {
case _SupplyConsumeRequest():
return $default(_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)  num quantity)?  $default,) {final _that = this;
switch (_that) {
case _SupplyConsumeRequest() when $default != null:
return $default(_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupplyConsumeRequest implements SupplyConsumeRequest {
  const _SupplyConsumeRequest({@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) required this.quantity});
  factory _SupplyConsumeRequest.fromJson(Map<String, dynamic> json) => _$SupplyConsumeRequestFromJson(json);

@override@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) final  num quantity;

/// Create a copy of SupplyConsumeRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplyConsumeRequestCopyWith<_SupplyConsumeRequest> get copyWith => __$SupplyConsumeRequestCopyWithImpl<_SupplyConsumeRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplyConsumeRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplyConsumeRequest&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,quantity);
}

@override
String toString() {
    return 'SupplyConsumeRequest(quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$SupplyConsumeRequestCopyWith<$Res> implements $SupplyConsumeRequestCopyWith<$Res> {
  factory _$SupplyConsumeRequestCopyWith(_SupplyConsumeRequest value, $Res Function(_SupplyConsumeRequest) _then) = __$SupplyConsumeRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _quantityToJson) num quantity
});




}
/// @nodoc
class __$SupplyConsumeRequestCopyWithImpl<$Res>
    implements _$SupplyConsumeRequestCopyWith<$Res> {
  __$SupplyConsumeRequestCopyWithImpl(this._self, this._then);

  final _SupplyConsumeRequest _self;
  final $Res Function(_SupplyConsumeRequest) _then;

/// Create a copy of SupplyConsumeRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quantity = null,}) {
  return _then(_SupplyConsumeRequest(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$SupplyStats {

 int get totalItems; int get lowStockCount; int get categoriesCount;
/// Create a copy of SupplyStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplyStatsCopyWith<SupplyStats> get copyWith => _$SupplyStatsCopyWithImpl<SupplyStats>(this as SupplyStats, _$identity);

  /// Serializes this SupplyStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplyStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplyStats&&(identical(other.totalItems, _this.totalItems) || other.totalItems == _this.totalItems)&&(identical(other.lowStockCount, _this.lowStockCount) || other.lowStockCount == _this.lowStockCount)&&(identical(other.categoriesCount, _this.categoriesCount) || other.categoriesCount == _this.categoriesCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplyStats;
  return Object.hash(runtimeType,_this.totalItems,_this.lowStockCount,_this.categoriesCount);
}

@override
String toString() {
  final _this = this as SupplyStats;
  return 'SupplyStats(totalItems: ${_this.totalItems}, lowStockCount: ${_this.lowStockCount}, categoriesCount: ${_this.categoriesCount})';
}


}

/// @nodoc
abstract mixin class $SupplyStatsCopyWith<$Res>  {
  factory $SupplyStatsCopyWith(SupplyStats value, $Res Function(SupplyStats) _then) = _$SupplyStatsCopyWithImpl;
@useResult
$Res call({
 int totalItems, int lowStockCount, int categoriesCount
});




}
/// @nodoc
class _$SupplyStatsCopyWithImpl<$Res>
    implements $SupplyStatsCopyWith<$Res> {
  _$SupplyStatsCopyWithImpl(this._self, this._then);

  final SupplyStats _self;
  final $Res Function(SupplyStats) _then;

/// Create a copy of SupplyStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalItems = null,Object? lowStockCount = null,Object? categoriesCount = null,}) {
  return _then(SupplyStats(
totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,lowStockCount: null == lowStockCount ? _self.lowStockCount : lowStockCount // ignore: cast_nullable_to_non_nullable
as int,categoriesCount: null == categoriesCount ? _self.categoriesCount : categoriesCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplyStats].
extension SupplyStatsPatterns on SupplyStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplyStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplyStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplyStats value)  $default,){
final _that = this;
switch (_that) {
case _SupplyStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplyStats value)?  $default,){
final _that = this;
switch (_that) {
case _SupplyStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalItems,  int lowStockCount,  int categoriesCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplyStats() when $default != null:
return $default(_that.totalItems,_that.lowStockCount,_that.categoriesCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalItems,  int lowStockCount,  int categoriesCount)  $default,) {final _that = this;
switch (_that) {
case _SupplyStats():
return $default(_that.totalItems,_that.lowStockCount,_that.categoriesCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalItems,  int lowStockCount,  int categoriesCount)?  $default,) {final _that = this;
switch (_that) {
case _SupplyStats() when $default != null:
return $default(_that.totalItems,_that.lowStockCount,_that.categoriesCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupplyStats implements SupplyStats {
  const _SupplyStats({required this.totalItems, required this.lowStockCount, required this.categoriesCount});
  factory _SupplyStats.fromJson(Map<String, dynamic> json) => _$SupplyStatsFromJson(json);

@override final  int totalItems;
@override final  int lowStockCount;
@override final  int categoriesCount;

/// Create a copy of SupplyStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplyStatsCopyWith<_SupplyStats> get copyWith => __$SupplyStatsCopyWithImpl<_SupplyStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplyStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplyStats&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.lowStockCount, lowStockCount) || other.lowStockCount == lowStockCount)&&(identical(other.categoriesCount, categoriesCount) || other.categoriesCount == categoriesCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalItems,lowStockCount,categoriesCount);
}

@override
String toString() {
    return 'SupplyStats(totalItems: $totalItems, lowStockCount: $lowStockCount, categoriesCount: $categoriesCount)';
}


}

/// @nodoc
abstract mixin class _$SupplyStatsCopyWith<$Res> implements $SupplyStatsCopyWith<$Res> {
  factory _$SupplyStatsCopyWith(_SupplyStats value, $Res Function(_SupplyStats) _then) = __$SupplyStatsCopyWithImpl;
@override @useResult
$Res call({
 int totalItems, int lowStockCount, int categoriesCount
});




}
/// @nodoc
class __$SupplyStatsCopyWithImpl<$Res>
    implements _$SupplyStatsCopyWith<$Res> {
  __$SupplyStatsCopyWithImpl(this._self, this._then);

  final _SupplyStats _self;
  final $Res Function(_SupplyStats) _then;

/// Create a copy of SupplyStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalItems = null,Object? lowStockCount = null,Object? categoriesCount = null,}) {
  return _then(_SupplyStats(
totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,lowStockCount: null == lowStockCount ? _self.lowStockCount : lowStockCount // ignore: cast_nullable_to_non_nullable
as int,categoriesCount: null == categoriesCount ? _self.categoriesCount : categoriesCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
