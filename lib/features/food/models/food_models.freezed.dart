// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FoodCategoryCreate {

 String get name; String get description;
/// Create a copy of FoodCategoryCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodCategoryCreateCopyWith<FoodCategoryCreate> get copyWith => _$FoodCategoryCreateCopyWithImpl<FoodCategoryCreate>(this as FoodCategoryCreate, _$identity);

  /// Serializes this FoodCategoryCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodCategoryCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodCategoryCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodCategoryCreate;
  return Object.hash(runtimeType,_this.name,_this.description);
}

@override
String toString() {
  final _this = this as FoodCategoryCreate;
  return 'FoodCategoryCreate(name: ${_this.name}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $FoodCategoryCreateCopyWith<$Res>  {
  factory $FoodCategoryCreateCopyWith(FoodCategoryCreate value, $Res Function(FoodCategoryCreate) _then) = _$FoodCategoryCreateCopyWithImpl;
@useResult
$Res call({
 String name, String description
});




}
/// @nodoc
class _$FoodCategoryCreateCopyWithImpl<$Res>
    implements $FoodCategoryCreateCopyWith<$Res> {
  _$FoodCategoryCreateCopyWithImpl(this._self, this._then);

  final FoodCategoryCreate _self;
  final $Res Function(FoodCategoryCreate) _then;

/// Create a copy of FoodCategoryCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,}) {
  return _then(FoodCategoryCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodCategoryCreate].
extension FoodCategoryCreatePatterns on FoodCategoryCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodCategoryCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodCategoryCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodCategoryCreate value)  $default,){
final _that = this;
switch (_that) {
case _FoodCategoryCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodCategoryCreate value)?  $default,){
final _that = this;
switch (_that) {
case _FoodCategoryCreate() when $default != null:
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
case _FoodCategoryCreate() when $default != null:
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
case _FoodCategoryCreate():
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
case _FoodCategoryCreate() when $default != null:
return $default(_that.name,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodCategoryCreate implements FoodCategoryCreate {
  const _FoodCategoryCreate({required this.name, required this.description});
  factory _FoodCategoryCreate.fromJson(Map<String, dynamic> json) => _$FoodCategoryCreateFromJson(json);

@override final  String name;
@override final  String description;

/// Create a copy of FoodCategoryCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodCategoryCreateCopyWith<_FoodCategoryCreate> get copyWith => __$FoodCategoryCreateCopyWithImpl<_FoodCategoryCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodCategoryCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodCategoryCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description);
}

@override
String toString() {
    return 'FoodCategoryCreate(name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class _$FoodCategoryCreateCopyWith<$Res> implements $FoodCategoryCreateCopyWith<$Res> {
  factory _$FoodCategoryCreateCopyWith(_FoodCategoryCreate value, $Res Function(_FoodCategoryCreate) _then) = __$FoodCategoryCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, String description
});




}
/// @nodoc
class __$FoodCategoryCreateCopyWithImpl<$Res>
    implements _$FoodCategoryCreateCopyWith<$Res> {
  __$FoodCategoryCreateCopyWithImpl(this._self, this._then);

  final _FoodCategoryCreate _self;
  final $Res Function(_FoodCategoryCreate) _then;

/// Create a copy of FoodCategoryCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,}) {
  return _then(_FoodCategoryCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FoodCategoryUpdate {

 String get name; String get description;
/// Create a copy of FoodCategoryUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodCategoryUpdateCopyWith<FoodCategoryUpdate> get copyWith => _$FoodCategoryUpdateCopyWithImpl<FoodCategoryUpdate>(this as FoodCategoryUpdate, _$identity);

  /// Serializes this FoodCategoryUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodCategoryUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodCategoryUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodCategoryUpdate;
  return Object.hash(runtimeType,_this.name,_this.description);
}

@override
String toString() {
  final _this = this as FoodCategoryUpdate;
  return 'FoodCategoryUpdate(name: ${_this.name}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $FoodCategoryUpdateCopyWith<$Res>  {
  factory $FoodCategoryUpdateCopyWith(FoodCategoryUpdate value, $Res Function(FoodCategoryUpdate) _then) = _$FoodCategoryUpdateCopyWithImpl;
@useResult
$Res call({
 String name, String description
});




}
/// @nodoc
class _$FoodCategoryUpdateCopyWithImpl<$Res>
    implements $FoodCategoryUpdateCopyWith<$Res> {
  _$FoodCategoryUpdateCopyWithImpl(this._self, this._then);

  final FoodCategoryUpdate _self;
  final $Res Function(FoodCategoryUpdate) _then;

/// Create a copy of FoodCategoryUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,}) {
  return _then(FoodCategoryUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodCategoryUpdate].
extension FoodCategoryUpdatePatterns on FoodCategoryUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodCategoryUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodCategoryUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodCategoryUpdate value)  $default,){
final _that = this;
switch (_that) {
case _FoodCategoryUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodCategoryUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _FoodCategoryUpdate() when $default != null:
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
case _FoodCategoryUpdate() when $default != null:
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
case _FoodCategoryUpdate():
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
case _FoodCategoryUpdate() when $default != null:
return $default(_that.name,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodCategoryUpdate implements FoodCategoryUpdate {
  const _FoodCategoryUpdate({required this.name, required this.description});
  factory _FoodCategoryUpdate.fromJson(Map<String, dynamic> json) => _$FoodCategoryUpdateFromJson(json);

@override final  String name;
@override final  String description;

/// Create a copy of FoodCategoryUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodCategoryUpdateCopyWith<_FoodCategoryUpdate> get copyWith => __$FoodCategoryUpdateCopyWithImpl<_FoodCategoryUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodCategoryUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodCategoryUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description);
}

@override
String toString() {
    return 'FoodCategoryUpdate(name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class _$FoodCategoryUpdateCopyWith<$Res> implements $FoodCategoryUpdateCopyWith<$Res> {
  factory _$FoodCategoryUpdateCopyWith(_FoodCategoryUpdate value, $Res Function(_FoodCategoryUpdate) _then) = __$FoodCategoryUpdateCopyWithImpl;
@override @useResult
$Res call({
 String name, String description
});




}
/// @nodoc
class __$FoodCategoryUpdateCopyWithImpl<$Res>
    implements _$FoodCategoryUpdateCopyWith<$Res> {
  __$FoodCategoryUpdateCopyWithImpl(this._self, this._then);

  final _FoodCategoryUpdate _self;
  final $Res Function(_FoodCategoryUpdate) _then;

/// Create a copy of FoodCategoryUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,}) {
  return _then(_FoodCategoryUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FoodCategoryOut {

 String get id; String get name; String get description;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt; int get itemCount;
/// Create a copy of FoodCategoryOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodCategoryOutCopyWith<FoodCategoryOut> get copyWith => _$FoodCategoryOutCopyWithImpl<FoodCategoryOut>(this as FoodCategoryOut, _$identity);

  /// Serializes this FoodCategoryOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodCategoryOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodCategoryOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodCategoryOut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.createdAt,_this.updatedAt,_this.itemCount);
}

@override
String toString() {
  final _this = this as FoodCategoryOut;
  return 'FoodCategoryOut(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, itemCount: ${_this.itemCount})';
}


}

/// @nodoc
abstract mixin class $FoodCategoryOutCopyWith<$Res>  {
  factory $FoodCategoryOutCopyWith(FoodCategoryOut value, $Res Function(FoodCategoryOut) _then) = _$FoodCategoryOutCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, int itemCount
});




}
/// @nodoc
class _$FoodCategoryOutCopyWithImpl<$Res>
    implements $FoodCategoryOutCopyWith<$Res> {
  _$FoodCategoryOutCopyWithImpl(this._self, this._then);

  final FoodCategoryOut _self;
  final $Res Function(FoodCategoryOut) _then;

/// Create a copy of FoodCategoryOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? itemCount = null,}) {
  return _then(FoodCategoryOut(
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


/// Adds pattern-matching-related methods to [FoodCategoryOut].
extension FoodCategoryOutPatterns on FoodCategoryOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodCategoryOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodCategoryOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodCategoryOut value)  $default,){
final _that = this;
switch (_that) {
case _FoodCategoryOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodCategoryOut value)?  $default,){
final _that = this;
switch (_that) {
case _FoodCategoryOut() when $default != null:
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
case _FoodCategoryOut() when $default != null:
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
case _FoodCategoryOut():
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
case _FoodCategoryOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.itemCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodCategoryOut implements FoodCategoryOut {
  const _FoodCategoryOut({required this.id, required this.name, required this.description, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt, required this.itemCount});
  factory _FoodCategoryOut.fromJson(Map<String, dynamic> json) => _$FoodCategoryOutFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;
@override final  int itemCount;

/// Create a copy of FoodCategoryOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodCategoryOutCopyWith<_FoodCategoryOut> get copyWith => __$FoodCategoryOutCopyWithImpl<_FoodCategoryOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodCategoryOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodCategoryOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,createdAt,updatedAt,itemCount);
}

@override
String toString() {
    return 'FoodCategoryOut(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, itemCount: $itemCount)';
}


}

/// @nodoc
abstract mixin class _$FoodCategoryOutCopyWith<$Res> implements $FoodCategoryOutCopyWith<$Res> {
  factory _$FoodCategoryOutCopyWith(_FoodCategoryOut value, $Res Function(_FoodCategoryOut) _then) = __$FoodCategoryOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, int itemCount
});




}
/// @nodoc
class __$FoodCategoryOutCopyWithImpl<$Res>
    implements _$FoodCategoryOutCopyWith<$Res> {
  __$FoodCategoryOutCopyWithImpl(this._self, this._then);

  final _FoodCategoryOut _self;
  final $Res Function(_FoodCategoryOut) _then;

/// Create a copy of FoodCategoryOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? itemCount = null,}) {
  return _then(_FoodCategoryOut(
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
mixin _$FoodItemBatchCreate {

@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) num get quantity;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? get expiryDate;/// Major currency units (e.g. 2.49). The wire value is integer cents.
@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? get price; String get batchNumber; String get lotNumber; String get manufacturer;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? get purchaseDate; String get notes;
/// Create a copy of FoodItemBatchCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodItemBatchCreateCopyWith<FoodItemBatchCreate> get copyWith => _$FoodItemBatchCreateCopyWithImpl<FoodItemBatchCreate>(this as FoodItemBatchCreate, _$identity);

  /// Serializes this FoodItemBatchCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodItemBatchCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodItemBatchCreate&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.expiryDate, _this.expiryDate) || other.expiryDate == _this.expiryDate)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.batchNumber, _this.batchNumber) || other.batchNumber == _this.batchNumber)&&(identical(other.lotNumber, _this.lotNumber) || other.lotNumber == _this.lotNumber)&&(identical(other.manufacturer, _this.manufacturer) || other.manufacturer == _this.manufacturer)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodItemBatchCreate;
  return Object.hash(runtimeType,_this.quantity,_this.expiryDate,_this.price,_this.batchNumber,_this.lotNumber,_this.manufacturer,_this.purchaseDate,_this.notes);
}

@override
String toString() {
  final _this = this as FoodItemBatchCreate;
  return 'FoodItemBatchCreate(quantity: ${_this.quantity}, expiryDate: ${_this.expiryDate}, price: ${_this.price}, batchNumber: ${_this.batchNumber}, lotNumber: ${_this.lotNumber}, manufacturer: ${_this.manufacturer}, purchaseDate: ${_this.purchaseDate}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $FoodItemBatchCreateCopyWith<$Res>  {
  factory $FoodItemBatchCreateCopyWith(FoodItemBatchCreate value, $Res Function(FoodItemBatchCreate) _then) = _$FoodItemBatchCreateCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) num quantity,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? expiryDate,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price, String batchNumber, String lotNumber, String manufacturer,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? purchaseDate, String notes
});




}
/// @nodoc
class _$FoodItemBatchCreateCopyWithImpl<$Res>
    implements $FoodItemBatchCreateCopyWith<$Res> {
  _$FoodItemBatchCreateCopyWithImpl(this._self, this._then);

  final FoodItemBatchCreate _self;
  final $Res Function(FoodItemBatchCreate) _then;

/// Create a copy of FoodItemBatchCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quantity = null,Object? expiryDate = freezed,Object? price = freezed,Object? batchNumber = null,Object? lotNumber = null,Object? manufacturer = null,Object? purchaseDate = freezed,Object? notes = null,}) {
  return _then(FoodItemBatchCreate(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,batchNumber: null == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String,lotNumber: null == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String,manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodItemBatchCreate].
extension FoodItemBatchCreatePatterns on FoodItemBatchCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodItemBatchCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodItemBatchCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodItemBatchCreate value)  $default,){
final _that = this;
switch (_that) {
case _FoodItemBatchCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodItemBatchCreate value)?  $default,){
final _that = this;
switch (_that) {
case _FoodItemBatchCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)  num quantity, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? expiryDate, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? purchaseDate,  String notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodItemBatchCreate() when $default != null:
return $default(_that.quantity,_that.expiryDate,_that.price,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)  num quantity, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? expiryDate, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? purchaseDate,  String notes)  $default,) {final _that = this;
switch (_that) {
case _FoodItemBatchCreate():
return $default(_that.quantity,_that.expiryDate,_that.price,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)  num quantity, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? expiryDate, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? purchaseDate,  String notes)?  $default,) {final _that = this;
switch (_that) {
case _FoodItemBatchCreate() when $default != null:
return $default(_that.quantity,_that.expiryDate,_that.price,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _FoodItemBatchCreate implements FoodItemBatchCreate {
  const _FoodItemBatchCreate({@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) required this.quantity, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) this.expiryDate, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.price, required this.batchNumber, required this.lotNumber, required this.manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) this.purchaseDate, required this.notes});
  factory _FoodItemBatchCreate.fromJson(Map<String, dynamic> json) => _$FoodItemBatchCreateFromJson(json);

@override@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) final  num quantity;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) final  DateTime? expiryDate;
/// Major currency units (e.g. 2.49). The wire value is integer cents.
@override@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) final  num? price;
@override final  String batchNumber;
@override final  String lotNumber;
@override final  String manufacturer;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) final  DateTime? purchaseDate;
@override final  String notes;

/// Create a copy of FoodItemBatchCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodItemBatchCreateCopyWith<_FoodItemBatchCreate> get copyWith => __$FoodItemBatchCreateCopyWithImpl<_FoodItemBatchCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodItemBatchCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodItemBatchCreate&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.price, price) || other.price == price)&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.lotNumber, lotNumber) || other.lotNumber == lotNumber)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,quantity,expiryDate,price,batchNumber,lotNumber,manufacturer,purchaseDate,notes);
}

@override
String toString() {
    return 'FoodItemBatchCreate(quantity: $quantity, expiryDate: $expiryDate, price: $price, batchNumber: $batchNumber, lotNumber: $lotNumber, manufacturer: $manufacturer, purchaseDate: $purchaseDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$FoodItemBatchCreateCopyWith<$Res> implements $FoodItemBatchCreateCopyWith<$Res> {
  factory _$FoodItemBatchCreateCopyWith(_FoodItemBatchCreate value, $Res Function(_FoodItemBatchCreate) _then) = __$FoodItemBatchCreateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) num quantity,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? expiryDate,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price, String batchNumber, String lotNumber, String manufacturer,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? purchaseDate, String notes
});




}
/// @nodoc
class __$FoodItemBatchCreateCopyWithImpl<$Res>
    implements _$FoodItemBatchCreateCopyWith<$Res> {
  __$FoodItemBatchCreateCopyWithImpl(this._self, this._then);

  final _FoodItemBatchCreate _self;
  final $Res Function(_FoodItemBatchCreate) _then;

/// Create a copy of FoodItemBatchCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quantity = null,Object? expiryDate = freezed,Object? price = freezed,Object? batchNumber = null,Object? lotNumber = null,Object? manufacturer = null,Object? purchaseDate = freezed,Object? notes = null,}) {
  return _then(_FoodItemBatchCreate(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,batchNumber: null == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String,lotNumber: null == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String,manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FoodItemBatchUpdate {

@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) num get quantity;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) DateTime? get expiryDate;/// Major currency units (e.g. 2.49). The wire value is integer cents;
/// null goes out as 0 (no price), since an omitted price is "unchanged".
@JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) num? get price; String get batchNumber; String get lotNumber; String get manufacturer;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) DateTime? get purchaseDate; String get notes;
/// Create a copy of FoodItemBatchUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodItemBatchUpdateCopyWith<FoodItemBatchUpdate> get copyWith => _$FoodItemBatchUpdateCopyWithImpl<FoodItemBatchUpdate>(this as FoodItemBatchUpdate, _$identity);

  /// Serializes this FoodItemBatchUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodItemBatchUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodItemBatchUpdate&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.expiryDate, _this.expiryDate) || other.expiryDate == _this.expiryDate)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.batchNumber, _this.batchNumber) || other.batchNumber == _this.batchNumber)&&(identical(other.lotNumber, _this.lotNumber) || other.lotNumber == _this.lotNumber)&&(identical(other.manufacturer, _this.manufacturer) || other.manufacturer == _this.manufacturer)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodItemBatchUpdate;
  return Object.hash(runtimeType,_this.quantity,_this.expiryDate,_this.price,_this.batchNumber,_this.lotNumber,_this.manufacturer,_this.purchaseDate,_this.notes);
}

@override
String toString() {
  final _this = this as FoodItemBatchUpdate;
  return 'FoodItemBatchUpdate(quantity: ${_this.quantity}, expiryDate: ${_this.expiryDate}, price: ${_this.price}, batchNumber: ${_this.batchNumber}, lotNumber: ${_this.lotNumber}, manufacturer: ${_this.manufacturer}, purchaseDate: ${_this.purchaseDate}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $FoodItemBatchUpdateCopyWith<$Res>  {
  factory $FoodItemBatchUpdateCopyWith(FoodItemBatchUpdate value, $Res Function(FoodItemBatchUpdate) _then) = _$FoodItemBatchUpdateCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) num quantity,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) DateTime? expiryDate,@JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) num? price, String batchNumber, String lotNumber, String manufacturer,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) DateTime? purchaseDate, String notes
});




}
/// @nodoc
class _$FoodItemBatchUpdateCopyWithImpl<$Res>
    implements $FoodItemBatchUpdateCopyWith<$Res> {
  _$FoodItemBatchUpdateCopyWithImpl(this._self, this._then);

  final FoodItemBatchUpdate _self;
  final $Res Function(FoodItemBatchUpdate) _then;

/// Create a copy of FoodItemBatchUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quantity = null,Object? expiryDate = freezed,Object? price = freezed,Object? batchNumber = null,Object? lotNumber = null,Object? manufacturer = null,Object? purchaseDate = freezed,Object? notes = null,}) {
  return _then(FoodItemBatchUpdate(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,batchNumber: null == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String,lotNumber: null == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String,manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodItemBatchUpdate].
extension FoodItemBatchUpdatePatterns on FoodItemBatchUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodItemBatchUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodItemBatchUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodItemBatchUpdate value)  $default,){
final _that = this;
switch (_that) {
case _FoodItemBatchUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodItemBatchUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _FoodItemBatchUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)  num quantity, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)  DateTime? expiryDate, @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson)  num? price,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)  DateTime? purchaseDate,  String notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodItemBatchUpdate() when $default != null:
return $default(_that.quantity,_that.expiryDate,_that.price,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)  num quantity, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)  DateTime? expiryDate, @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson)  num? price,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)  DateTime? purchaseDate,  String notes)  $default,) {final _that = this;
switch (_that) {
case _FoodItemBatchUpdate():
return $default(_that.quantity,_that.expiryDate,_that.price,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)  num quantity, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)  DateTime? expiryDate, @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson)  num? price,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)  DateTime? purchaseDate,  String notes)?  $default,) {final _that = this;
switch (_that) {
case _FoodItemBatchUpdate() when $default != null:
return $default(_that.quantity,_that.expiryDate,_that.price,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _FoodItemBatchUpdate implements FoodItemBatchUpdate {
  const _FoodItemBatchUpdate({@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) required this.quantity, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) this.expiryDate, @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) this.price, required this.batchNumber, required this.lotNumber, required this.manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) this.purchaseDate, required this.notes});
  factory _FoodItemBatchUpdate.fromJson(Map<String, dynamic> json) => _$FoodItemBatchUpdateFromJson(json);

@override@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) final  num quantity;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) final  DateTime? expiryDate;
/// Major currency units (e.g. 2.49). The wire value is integer cents;
/// null goes out as 0 (no price), since an omitted price is "unchanged".
@override@JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) final  num? price;
@override final  String batchNumber;
@override final  String lotNumber;
@override final  String manufacturer;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) final  DateTime? purchaseDate;
@override final  String notes;

/// Create a copy of FoodItemBatchUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodItemBatchUpdateCopyWith<_FoodItemBatchUpdate> get copyWith => __$FoodItemBatchUpdateCopyWithImpl<_FoodItemBatchUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodItemBatchUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodItemBatchUpdate&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.price, price) || other.price == price)&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.lotNumber, lotNumber) || other.lotNumber == lotNumber)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,quantity,expiryDate,price,batchNumber,lotNumber,manufacturer,purchaseDate,notes);
}

@override
String toString() {
    return 'FoodItemBatchUpdate(quantity: $quantity, expiryDate: $expiryDate, price: $price, batchNumber: $batchNumber, lotNumber: $lotNumber, manufacturer: $manufacturer, purchaseDate: $purchaseDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$FoodItemBatchUpdateCopyWith<$Res> implements $FoodItemBatchUpdateCopyWith<$Res> {
  factory _$FoodItemBatchUpdateCopyWith(_FoodItemBatchUpdate value, $Res Function(_FoodItemBatchUpdate) _then) = __$FoodItemBatchUpdateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) num quantity,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) DateTime? expiryDate,@JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) num? price, String batchNumber, String lotNumber, String manufacturer,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson) DateTime? purchaseDate, String notes
});




}
/// @nodoc
class __$FoodItemBatchUpdateCopyWithImpl<$Res>
    implements _$FoodItemBatchUpdateCopyWith<$Res> {
  __$FoodItemBatchUpdateCopyWithImpl(this._self, this._then);

  final _FoodItemBatchUpdate _self;
  final $Res Function(_FoodItemBatchUpdate) _then;

/// Create a copy of FoodItemBatchUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quantity = null,Object? expiryDate = freezed,Object? price = freezed,Object? batchNumber = null,Object? lotNumber = null,Object? manufacturer = null,Object? purchaseDate = freezed,Object? notes = null,}) {
  return _then(_FoodItemBatchUpdate(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,batchNumber: null == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
as String,lotNumber: null == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String,manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FoodItemBatchOut {

 String get id;@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num get quantity;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? get expiryDate;/// Major currency units (e.g. 2.49). The wire value is integer cents.
@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? get price; String get batchNumber; String get lotNumber; String get manufacturer;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? get purchaseDate; String get notes;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get consumedAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of FoodItemBatchOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodItemBatchOutCopyWith<FoodItemBatchOut> get copyWith => _$FoodItemBatchOutCopyWithImpl<FoodItemBatchOut>(this as FoodItemBatchOut, _$identity);

  /// Serializes this FoodItemBatchOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodItemBatchOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodItemBatchOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.expiryDate, _this.expiryDate) || other.expiryDate == _this.expiryDate)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.batchNumber, _this.batchNumber) || other.batchNumber == _this.batchNumber)&&(identical(other.lotNumber, _this.lotNumber) || other.lotNumber == _this.lotNumber)&&(identical(other.manufacturer, _this.manufacturer) || other.manufacturer == _this.manufacturer)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.consumedAt, _this.consumedAt) || other.consumedAt == _this.consumedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodItemBatchOut;
  return Object.hash(runtimeType,_this.id,_this.quantity,_this.expiryDate,_this.price,_this.batchNumber,_this.lotNumber,_this.manufacturer,_this.purchaseDate,_this.notes,_this.consumedAt,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as FoodItemBatchOut;
  return 'FoodItemBatchOut(id: ${_this.id}, quantity: ${_this.quantity}, expiryDate: ${_this.expiryDate}, price: ${_this.price}, batchNumber: ${_this.batchNumber}, lotNumber: ${_this.lotNumber}, manufacturer: ${_this.manufacturer}, purchaseDate: ${_this.purchaseDate}, notes: ${_this.notes}, consumedAt: ${_this.consumedAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $FoodItemBatchOutCopyWith<$Res>  {
  factory $FoodItemBatchOutCopyWith(FoodItemBatchOut value, $Res Function(FoodItemBatchOut) _then) = _$FoodItemBatchOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? expiryDate,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price, String batchNumber, String lotNumber, String manufacturer,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? purchaseDate, String notes,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? consumedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$FoodItemBatchOutCopyWithImpl<$Res>
    implements $FoodItemBatchOutCopyWith<$Res> {
  _$FoodItemBatchOutCopyWithImpl(this._self, this._then);

  final FoodItemBatchOut _self;
  final $Res Function(FoodItemBatchOut) _then;

/// Create a copy of FoodItemBatchOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? quantity = null,Object? expiryDate = freezed,Object? price = freezed,Object? batchNumber = null,Object? lotNumber = null,Object? manufacturer = null,Object? purchaseDate = freezed,Object? notes = null,Object? consumedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(FoodItemBatchOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,batchNumber: null == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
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


/// Adds pattern-matching-related methods to [FoodItemBatchOut].
extension FoodItemBatchOutPatterns on FoodItemBatchOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodItemBatchOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodItemBatchOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodItemBatchOut value)  $default,){
final _that = this;
switch (_that) {
case _FoodItemBatchOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodItemBatchOut value)?  $default,){
final _that = this;
switch (_that) {
case _FoodItemBatchOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? expiryDate, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseDate,  String notes, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? consumedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodItemBatchOut() when $default != null:
return $default(_that.id,_that.quantity,_that.expiryDate,_that.price,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes,_that.consumedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? expiryDate, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseDate,  String notes, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? consumedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _FoodItemBatchOut():
return $default(_that.id,_that.quantity,_that.expiryDate,_that.price,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes,_that.consumedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? expiryDate, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price,  String batchNumber,  String lotNumber,  String manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseDate,  String notes, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? consumedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _FoodItemBatchOut() when $default != null:
return $default(_that.id,_that.quantity,_that.expiryDate,_that.price,_that.batchNumber,_that.lotNumber,_that.manufacturer,_that.purchaseDate,_that.notes,_that.consumedAt,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodItemBatchOut implements FoodItemBatchOut {
  const _FoodItemBatchOut({required this.id, @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.quantity, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) this.expiryDate, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.price, required this.batchNumber, required this.lotNumber, required this.manufacturer, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) this.purchaseDate, required this.notes, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.consumedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _FoodItemBatchOut.fromJson(Map<String, dynamic> json) => _$FoodItemBatchOutFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJson) final  num quantity;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) final  DateTime? expiryDate;
/// Major currency units (e.g. 2.49). The wire value is integer cents.
@override@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) final  num? price;
@override final  String batchNumber;
@override final  String lotNumber;
@override final  String manufacturer;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) final  DateTime? purchaseDate;
@override final  String notes;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? consumedAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of FoodItemBatchOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodItemBatchOutCopyWith<_FoodItemBatchOut> get copyWith => __$FoodItemBatchOutCopyWithImpl<_FoodItemBatchOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodItemBatchOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodItemBatchOut&&(identical(other.id, id) || other.id == id)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.price, price) || other.price == price)&&(identical(other.batchNumber, batchNumber) || other.batchNumber == batchNumber)&&(identical(other.lotNumber, lotNumber) || other.lotNumber == lotNumber)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.consumedAt, consumedAt) || other.consumedAt == consumedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,quantity,expiryDate,price,batchNumber,lotNumber,manufacturer,purchaseDate,notes,consumedAt,createdAt,updatedAt);
}

@override
String toString() {
    return 'FoodItemBatchOut(id: $id, quantity: $quantity, expiryDate: $expiryDate, price: $price, batchNumber: $batchNumber, lotNumber: $lotNumber, manufacturer: $manufacturer, purchaseDate: $purchaseDate, notes: $notes, consumedAt: $consumedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$FoodItemBatchOutCopyWith<$Res> implements $FoodItemBatchOutCopyWith<$Res> {
  factory _$FoodItemBatchOutCopyWith(_FoodItemBatchOut value, $Res Function(_FoodItemBatchOut) _then) = __$FoodItemBatchOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? expiryDate,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price, String batchNumber, String lotNumber, String manufacturer,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? purchaseDate, String notes,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? consumedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$FoodItemBatchOutCopyWithImpl<$Res>
    implements _$FoodItemBatchOutCopyWith<$Res> {
  __$FoodItemBatchOutCopyWithImpl(this._self, this._then);

  final _FoodItemBatchOut _self;
  final $Res Function(_FoodItemBatchOut) _then;

/// Create a copy of FoodItemBatchOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? quantity = null,Object? expiryDate = freezed,Object? price = freezed,Object? batchNumber = null,Object? lotNumber = null,Object? manufacturer = null,Object? purchaseDate = freezed,Object? notes = null,Object? consumedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_FoodItemBatchOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,batchNumber: null == batchNumber ? _self.batchNumber : batchNumber // ignore: cast_nullable_to_non_nullable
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
mixin _$FoodItemCreate {

 String get name; String get description; String? get categoryId; String? get locationId;@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit get unit; int get lowStockThreshold; String get barcode; String get notes; String get icon; String get imageURL; FoodItemBatchCreate get firstBatch;/// Product facts (FB3), usually copied from a barcode lookup.
 String get brand; String get packageSize; List<String> get allergens; String get nutriScore;@JsonKey(includeIfNull: false) FoodNutriments? get nutrimentsPer100g;
/// Create a copy of FoodItemCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodItemCreateCopyWith<FoodItemCreate> get copyWith => _$FoodItemCreateCopyWithImpl<FoodItemCreate>(this as FoodItemCreate, _$identity);

  /// Serializes this FoodItemCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodItemCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodItemCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.lowStockThreshold, _this.lowStockThreshold) || other.lowStockThreshold == _this.lowStockThreshold)&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.imageURL, _this.imageURL) || other.imageURL == _this.imageURL)&&(identical(other.firstBatch, _this.firstBatch) || other.firstBatch == _this.firstBatch)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.packageSize, _this.packageSize) || other.packageSize == _this.packageSize)&&const DeepCollectionEquality().equals(other.allergens, _this.allergens)&&(identical(other.nutriScore, _this.nutriScore) || other.nutriScore == _this.nutriScore)&&(identical(other.nutrimentsPer100g, _this.nutrimentsPer100g) || other.nutrimentsPer100g == _this.nutrimentsPer100g));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodItemCreate;
  return Object.hash(runtimeType,_this.name,_this.description,_this.categoryId,_this.locationId,_this.unit,_this.lowStockThreshold,_this.barcode,_this.notes,_this.icon,_this.imageURL,_this.firstBatch,_this.brand,_this.packageSize,const DeepCollectionEquality().hash(_this.allergens),_this.nutriScore,_this.nutrimentsPer100g);
}

@override
String toString() {
  final _this = this as FoodItemCreate;
  return 'FoodItemCreate(name: ${_this.name}, description: ${_this.description}, categoryId: ${_this.categoryId}, locationId: ${_this.locationId}, unit: ${_this.unit}, lowStockThreshold: ${_this.lowStockThreshold}, barcode: ${_this.barcode}, notes: ${_this.notes}, icon: ${_this.icon}, imageURL: ${_this.imageURL}, firstBatch: ${_this.firstBatch}, brand: ${_this.brand}, packageSize: ${_this.packageSize}, allergens: ${_this.allergens}, nutriScore: ${_this.nutriScore}, nutrimentsPer100g: ${_this.nutrimentsPer100g})';
}


}

/// @nodoc
abstract mixin class $FoodItemCreateCopyWith<$Res>  {
  factory $FoodItemCreateCopyWith(FoodItemCreate value, $Res Function(FoodItemCreate) _then) = _$FoodItemCreateCopyWithImpl;
@useResult
$Res call({
 String name, String description, String? categoryId, String? locationId,@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit unit, int lowStockThreshold, String barcode, String notes, String icon, String imageURL, FoodItemBatchCreate firstBatch, String brand, String packageSize, List<String> allergens, String nutriScore,@JsonKey(includeIfNull: false) FoodNutriments? nutrimentsPer100g
});


$FoodItemBatchCreateCopyWith<$Res> get firstBatch;$FoodNutrimentsCopyWith<$Res>? get nutrimentsPer100g;

}
/// @nodoc
class _$FoodItemCreateCopyWithImpl<$Res>
    implements $FoodItemCreateCopyWith<$Res> {
  _$FoodItemCreateCopyWithImpl(this._self, this._then);

  final FoodItemCreate _self;
  final $Res Function(FoodItemCreate) _then;

/// Create a copy of FoodItemCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? categoryId = freezed,Object? locationId = freezed,Object? unit = null,Object? lowStockThreshold = null,Object? barcode = null,Object? notes = null,Object? icon = null,Object? imageURL = null,Object? firstBatch = null,Object? brand = null,Object? packageSize = null,Object? allergens = null,Object? nutriScore = null,Object? nutrimentsPer100g = freezed,}) {
  return _then(FoodItemCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PantryUnit,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,imageURL: null == imageURL ? _self.imageURL : imageURL // ignore: cast_nullable_to_non_nullable
as String,firstBatch: null == firstBatch ? _self.firstBatch : firstBatch // ignore: cast_nullable_to_non_nullable
as FoodItemBatchCreate,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,packageSize: null == packageSize ? _self.packageSize : packageSize // ignore: cast_nullable_to_non_nullable
as String,allergens: null == allergens ? _self.allergens : allergens // ignore: cast_nullable_to_non_nullable
as List<String>,nutriScore: null == nutriScore ? _self.nutriScore : nutriScore // ignore: cast_nullable_to_non_nullable
as String,nutrimentsPer100g: freezed == nutrimentsPer100g ? _self.nutrimentsPer100g : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
as FoodNutriments?,
  ));
}
/// Create a copy of FoodItemCreate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodItemBatchCreateCopyWith<$Res> get firstBatch {
  
  return $FoodItemBatchCreateCopyWith<$Res>(_self.firstBatch, (value) {
    return _then(_self.copyWith(firstBatch: value));
  });
}/// Create a copy of FoodItemCreate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodNutrimentsCopyWith<$Res>? get nutrimentsPer100g {
    if (_self.nutrimentsPer100g == null) {
    return null;
  }

  return $FoodNutrimentsCopyWith<$Res>(_self.nutrimentsPer100g!, (value) {
    return _then(_self.copyWith(nutrimentsPer100g: value));
  });
}
}


/// Adds pattern-matching-related methods to [FoodItemCreate].
extension FoodItemCreatePatterns on FoodItemCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodItemCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodItemCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodItemCreate value)  $default,){
final _that = this;
switch (_that) {
case _FoodItemCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodItemCreate value)?  $default,){
final _that = this;
switch (_that) {
case _FoodItemCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  String? categoryId,  String? locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit,  int lowStockThreshold,  String barcode,  String notes,  String icon,  String imageURL,  FoodItemBatchCreate firstBatch,  String brand,  String packageSize,  List<String> allergens,  String nutriScore, @JsonKey(includeIfNull: false)  FoodNutriments? nutrimentsPer100g)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodItemCreate() when $default != null:
return $default(_that.name,_that.description,_that.categoryId,_that.locationId,_that.unit,_that.lowStockThreshold,_that.barcode,_that.notes,_that.icon,_that.imageURL,_that.firstBatch,_that.brand,_that.packageSize,_that.allergens,_that.nutriScore,_that.nutrimentsPer100g);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  String? categoryId,  String? locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit,  int lowStockThreshold,  String barcode,  String notes,  String icon,  String imageURL,  FoodItemBatchCreate firstBatch,  String brand,  String packageSize,  List<String> allergens,  String nutriScore, @JsonKey(includeIfNull: false)  FoodNutriments? nutrimentsPer100g)  $default,) {final _that = this;
switch (_that) {
case _FoodItemCreate():
return $default(_that.name,_that.description,_that.categoryId,_that.locationId,_that.unit,_that.lowStockThreshold,_that.barcode,_that.notes,_that.icon,_that.imageURL,_that.firstBatch,_that.brand,_that.packageSize,_that.allergens,_that.nutriScore,_that.nutrimentsPer100g);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  String? categoryId,  String? locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit,  int lowStockThreshold,  String barcode,  String notes,  String icon,  String imageURL,  FoodItemBatchCreate firstBatch,  String brand,  String packageSize,  List<String> allergens,  String nutriScore, @JsonKey(includeIfNull: false)  FoodNutriments? nutrimentsPer100g)?  $default,) {final _that = this;
switch (_that) {
case _FoodItemCreate() when $default != null:
return $default(_that.name,_that.description,_that.categoryId,_that.locationId,_that.unit,_that.lowStockThreshold,_that.barcode,_that.notes,_that.icon,_that.imageURL,_that.firstBatch,_that.brand,_that.packageSize,_that.allergens,_that.nutriScore,_that.nutrimentsPer100g);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _FoodItemCreate implements FoodItemCreate {
  const _FoodItemCreate({required this.name, required this.description, this.categoryId, this.locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) required this.unit, required this.lowStockThreshold, required this.barcode, required this.notes, required this.icon, required this.imageURL, required this.firstBatch, this.brand = '', this.packageSize = '',  List<String> allergens = const <String>[], this.nutriScore = '', @JsonKey(includeIfNull: false) this.nutrimentsPer100g}): _allergens = allergens;
  factory _FoodItemCreate.fromJson(Map<String, dynamic> json) => _$FoodItemCreateFromJson(json);

@override final  String name;
@override final  String description;
@override final  String? categoryId;
@override final  String? locationId;
@override@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) final  PantryUnit unit;
@override final  int lowStockThreshold;
@override final  String barcode;
@override final  String notes;
@override final  String icon;
@override final  String imageURL;
@override final  FoodItemBatchCreate firstBatch;
/// Product facts (FB3), usually copied from a barcode lookup.
@override@JsonKey() final  String brand;
@override@JsonKey() final  String packageSize;
 final  List<String> _allergens;
@override@JsonKey() List<String> get allergens {
  if (_allergens is EqualUnmodifiableListView) return _allergens;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allergens);
}

@override@JsonKey() final  String nutriScore;
@override@JsonKey(includeIfNull: false) final  FoodNutriments? nutrimentsPer100g;

/// Create a copy of FoodItemCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodItemCreateCopyWith<_FoodItemCreate> get copyWith => __$FoodItemCreateCopyWithImpl<_FoodItemCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodItemCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodItemCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.lowStockThreshold, lowStockThreshold) || other.lowStockThreshold == lowStockThreshold)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.imageURL, imageURL) || other.imageURL == imageURL)&&(identical(other.firstBatch, firstBatch) || other.firstBatch == firstBatch)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.packageSize, packageSize) || other.packageSize == packageSize)&&const DeepCollectionEquality().equals(other.allergens, _allergens)&&(identical(other.nutriScore, nutriScore) || other.nutriScore == nutriScore)&&(identical(other.nutrimentsPer100g, nutrimentsPer100g) || other.nutrimentsPer100g == nutrimentsPer100g));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,categoryId,locationId,unit,lowStockThreshold,barcode,notes,icon,imageURL,firstBatch,brand,packageSize,const DeepCollectionEquality().hash(_allergens),nutriScore,nutrimentsPer100g);
}

@override
String toString() {
    return 'FoodItemCreate(name: $name, description: $description, categoryId: $categoryId, locationId: $locationId, unit: $unit, lowStockThreshold: $lowStockThreshold, barcode: $barcode, notes: $notes, icon: $icon, imageURL: $imageURL, firstBatch: $firstBatch, brand: $brand, packageSize: $packageSize, allergens: $allergens, nutriScore: $nutriScore, nutrimentsPer100g: $nutrimentsPer100g)';
}


}

/// @nodoc
abstract mixin class _$FoodItemCreateCopyWith<$Res> implements $FoodItemCreateCopyWith<$Res> {
  factory _$FoodItemCreateCopyWith(_FoodItemCreate value, $Res Function(_FoodItemCreate) _then) = __$FoodItemCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, String? categoryId, String? locationId,@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit unit, int lowStockThreshold, String barcode, String notes, String icon, String imageURL, FoodItemBatchCreate firstBatch, String brand, String packageSize, List<String> allergens, String nutriScore,@JsonKey(includeIfNull: false) FoodNutriments? nutrimentsPer100g
});


@override $FoodItemBatchCreateCopyWith<$Res> get firstBatch;@override $FoodNutrimentsCopyWith<$Res>? get nutrimentsPer100g;

}
/// @nodoc
class __$FoodItemCreateCopyWithImpl<$Res>
    implements _$FoodItemCreateCopyWith<$Res> {
  __$FoodItemCreateCopyWithImpl(this._self, this._then);

  final _FoodItemCreate _self;
  final $Res Function(_FoodItemCreate) _then;

/// Create a copy of FoodItemCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? categoryId = freezed,Object? locationId = freezed,Object? unit = null,Object? lowStockThreshold = null,Object? barcode = null,Object? notes = null,Object? icon = null,Object? imageURL = null,Object? firstBatch = null,Object? brand = null,Object? packageSize = null,Object? allergens = null,Object? nutriScore = null,Object? nutrimentsPer100g = freezed,}) {
  return _then(_FoodItemCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PantryUnit,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,imageURL: null == imageURL ? _self.imageURL : imageURL // ignore: cast_nullable_to_non_nullable
as String,firstBatch: null == firstBatch ? _self.firstBatch : firstBatch // ignore: cast_nullable_to_non_nullable
as FoodItemBatchCreate,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,packageSize: null == packageSize ? _self.packageSize : packageSize // ignore: cast_nullable_to_non_nullable
as String,allergens: null == allergens ? _self._allergens : allergens // ignore: cast_nullable_to_non_nullable
as List<String>,nutriScore: null == nutriScore ? _self.nutriScore : nutriScore // ignore: cast_nullable_to_non_nullable
as String,nutrimentsPer100g: freezed == nutrimentsPer100g ? _self.nutrimentsPer100g : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
as FoodNutriments?,
  ));
}

/// Create a copy of FoodItemCreate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodItemBatchCreateCopyWith<$Res> get firstBatch {
  
  return $FoodItemBatchCreateCopyWith<$Res>(_self.firstBatch, (value) {
    return _then(_self.copyWith(firstBatch: value));
  });
}/// Create a copy of FoodItemCreate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodNutrimentsCopyWith<$Res>? get nutrimentsPer100g {
    if (_self.nutrimentsPer100g == null) {
    return null;
  }

  return $FoodNutrimentsCopyWith<$Res>(_self.nutrimentsPer100g!, (value) {
    return _then(_self.copyWith(nutrimentsPer100g: value));
  });
}
}


/// @nodoc
mixin _$FoodItemUpdate {

 String get name; String get description; String? get categoryId; String? get locationId;@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit get unit; int get lowStockThreshold; String get barcode; String get notes; String get icon; String get imageURL;/// Product facts (FB3). Unlike the fields above these are not replaced
/// by the PUT: null is omitted and keeps the stored value; `""` / `[]`
/// / an empty [FoodNutriments] clears it.
@JsonKey(includeIfNull: false) String? get brand;@JsonKey(includeIfNull: false) String? get packageSize;@JsonKey(includeIfNull: false) List<String>? get allergens;@JsonKey(includeIfNull: false) String? get nutriScore;@JsonKey(includeIfNull: false) FoodNutriments? get nutrimentsPer100g;
/// Create a copy of FoodItemUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodItemUpdateCopyWith<FoodItemUpdate> get copyWith => _$FoodItemUpdateCopyWithImpl<FoodItemUpdate>(this as FoodItemUpdate, _$identity);

  /// Serializes this FoodItemUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodItemUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodItemUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.lowStockThreshold, _this.lowStockThreshold) || other.lowStockThreshold == _this.lowStockThreshold)&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.imageURL, _this.imageURL) || other.imageURL == _this.imageURL)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.packageSize, _this.packageSize) || other.packageSize == _this.packageSize)&&const DeepCollectionEquality().equals(other.allergens, _this.allergens)&&(identical(other.nutriScore, _this.nutriScore) || other.nutriScore == _this.nutriScore)&&(identical(other.nutrimentsPer100g, _this.nutrimentsPer100g) || other.nutrimentsPer100g == _this.nutrimentsPer100g));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodItemUpdate;
  return Object.hash(runtimeType,_this.name,_this.description,_this.categoryId,_this.locationId,_this.unit,_this.lowStockThreshold,_this.barcode,_this.notes,_this.icon,_this.imageURL,_this.brand,_this.packageSize,const DeepCollectionEquality().hash(_this.allergens),_this.nutriScore,_this.nutrimentsPer100g);
}

@override
String toString() {
  final _this = this as FoodItemUpdate;
  return 'FoodItemUpdate(name: ${_this.name}, description: ${_this.description}, categoryId: ${_this.categoryId}, locationId: ${_this.locationId}, unit: ${_this.unit}, lowStockThreshold: ${_this.lowStockThreshold}, barcode: ${_this.barcode}, notes: ${_this.notes}, icon: ${_this.icon}, imageURL: ${_this.imageURL}, brand: ${_this.brand}, packageSize: ${_this.packageSize}, allergens: ${_this.allergens}, nutriScore: ${_this.nutriScore}, nutrimentsPer100g: ${_this.nutrimentsPer100g})';
}


}

/// @nodoc
abstract mixin class $FoodItemUpdateCopyWith<$Res>  {
  factory $FoodItemUpdateCopyWith(FoodItemUpdate value, $Res Function(FoodItemUpdate) _then) = _$FoodItemUpdateCopyWithImpl;
@useResult
$Res call({
 String name, String description, String? categoryId, String? locationId,@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit unit, int lowStockThreshold, String barcode, String notes, String icon, String imageURL,@JsonKey(includeIfNull: false) String? brand,@JsonKey(includeIfNull: false) String? packageSize,@JsonKey(includeIfNull: false) List<String>? allergens,@JsonKey(includeIfNull: false) String? nutriScore,@JsonKey(includeIfNull: false) FoodNutriments? nutrimentsPer100g
});


$FoodNutrimentsCopyWith<$Res>? get nutrimentsPer100g;

}
/// @nodoc
class _$FoodItemUpdateCopyWithImpl<$Res>
    implements $FoodItemUpdateCopyWith<$Res> {
  _$FoodItemUpdateCopyWithImpl(this._self, this._then);

  final FoodItemUpdate _self;
  final $Res Function(FoodItemUpdate) _then;

/// Create a copy of FoodItemUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? categoryId = freezed,Object? locationId = freezed,Object? unit = null,Object? lowStockThreshold = null,Object? barcode = null,Object? notes = null,Object? icon = null,Object? imageURL = null,Object? brand = freezed,Object? packageSize = freezed,Object? allergens = freezed,Object? nutriScore = freezed,Object? nutrimentsPer100g = freezed,}) {
  return _then(FoodItemUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PantryUnit,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,imageURL: null == imageURL ? _self.imageURL : imageURL // ignore: cast_nullable_to_non_nullable
as String,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,packageSize: freezed == packageSize ? _self.packageSize : packageSize // ignore: cast_nullable_to_non_nullable
as String?,allergens: freezed == allergens ? _self.allergens : allergens // ignore: cast_nullable_to_non_nullable
as List<String>?,nutriScore: freezed == nutriScore ? _self.nutriScore : nutriScore // ignore: cast_nullable_to_non_nullable
as String?,nutrimentsPer100g: freezed == nutrimentsPer100g ? _self.nutrimentsPer100g : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
as FoodNutriments?,
  ));
}
/// Create a copy of FoodItemUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodNutrimentsCopyWith<$Res>? get nutrimentsPer100g {
    if (_self.nutrimentsPer100g == null) {
    return null;
  }

  return $FoodNutrimentsCopyWith<$Res>(_self.nutrimentsPer100g!, (value) {
    return _then(_self.copyWith(nutrimentsPer100g: value));
  });
}
}


/// Adds pattern-matching-related methods to [FoodItemUpdate].
extension FoodItemUpdatePatterns on FoodItemUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodItemUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodItemUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodItemUpdate value)  $default,){
final _that = this;
switch (_that) {
case _FoodItemUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodItemUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _FoodItemUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  String? categoryId,  String? locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit,  int lowStockThreshold,  String barcode,  String notes,  String icon,  String imageURL, @JsonKey(includeIfNull: false)  String? brand, @JsonKey(includeIfNull: false)  String? packageSize, @JsonKey(includeIfNull: false)  List<String>? allergens, @JsonKey(includeIfNull: false)  String? nutriScore, @JsonKey(includeIfNull: false)  FoodNutriments? nutrimentsPer100g)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodItemUpdate() when $default != null:
return $default(_that.name,_that.description,_that.categoryId,_that.locationId,_that.unit,_that.lowStockThreshold,_that.barcode,_that.notes,_that.icon,_that.imageURL,_that.brand,_that.packageSize,_that.allergens,_that.nutriScore,_that.nutrimentsPer100g);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  String? categoryId,  String? locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit,  int lowStockThreshold,  String barcode,  String notes,  String icon,  String imageURL, @JsonKey(includeIfNull: false)  String? brand, @JsonKey(includeIfNull: false)  String? packageSize, @JsonKey(includeIfNull: false)  List<String>? allergens, @JsonKey(includeIfNull: false)  String? nutriScore, @JsonKey(includeIfNull: false)  FoodNutriments? nutrimentsPer100g)  $default,) {final _that = this;
switch (_that) {
case _FoodItemUpdate():
return $default(_that.name,_that.description,_that.categoryId,_that.locationId,_that.unit,_that.lowStockThreshold,_that.barcode,_that.notes,_that.icon,_that.imageURL,_that.brand,_that.packageSize,_that.allergens,_that.nutriScore,_that.nutrimentsPer100g);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  String? categoryId,  String? locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit,  int lowStockThreshold,  String barcode,  String notes,  String icon,  String imageURL, @JsonKey(includeIfNull: false)  String? brand, @JsonKey(includeIfNull: false)  String? packageSize, @JsonKey(includeIfNull: false)  List<String>? allergens, @JsonKey(includeIfNull: false)  String? nutriScore, @JsonKey(includeIfNull: false)  FoodNutriments? nutrimentsPer100g)?  $default,) {final _that = this;
switch (_that) {
case _FoodItemUpdate() when $default != null:
return $default(_that.name,_that.description,_that.categoryId,_that.locationId,_that.unit,_that.lowStockThreshold,_that.barcode,_that.notes,_that.icon,_that.imageURL,_that.brand,_that.packageSize,_that.allergens,_that.nutriScore,_that.nutrimentsPer100g);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _FoodItemUpdate implements FoodItemUpdate {
  const _FoodItemUpdate({required this.name, required this.description, this.categoryId, this.locationId, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) required this.unit, required this.lowStockThreshold, required this.barcode, required this.notes, required this.icon, required this.imageURL, @JsonKey(includeIfNull: false) this.brand, @JsonKey(includeIfNull: false) this.packageSize, @JsonKey(includeIfNull: false)  List<String>? allergens, @JsonKey(includeIfNull: false) this.nutriScore, @JsonKey(includeIfNull: false) this.nutrimentsPer100g}): _allergens = allergens;
  factory _FoodItemUpdate.fromJson(Map<String, dynamic> json) => _$FoodItemUpdateFromJson(json);

@override final  String name;
@override final  String description;
@override final  String? categoryId;
@override final  String? locationId;
@override@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) final  PantryUnit unit;
@override final  int lowStockThreshold;
@override final  String barcode;
@override final  String notes;
@override final  String icon;
@override final  String imageURL;
/// Product facts (FB3). Unlike the fields above these are not replaced
/// by the PUT: null is omitted and keeps the stored value; `""` / `[]`
/// / an empty [FoodNutriments] clears it.
@override@JsonKey(includeIfNull: false) final  String? brand;
@override@JsonKey(includeIfNull: false) final  String? packageSize;
 final  List<String>? _allergens;
@override@JsonKey(includeIfNull: false) List<String>? get allergens {
  final value = _allergens;
  if (value == null) return null;
  if (_allergens is EqualUnmodifiableListView) return _allergens;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(includeIfNull: false) final  String? nutriScore;
@override@JsonKey(includeIfNull: false) final  FoodNutriments? nutrimentsPer100g;

/// Create a copy of FoodItemUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodItemUpdateCopyWith<_FoodItemUpdate> get copyWith => __$FoodItemUpdateCopyWithImpl<_FoodItemUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodItemUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodItemUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.lowStockThreshold, lowStockThreshold) || other.lowStockThreshold == lowStockThreshold)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.imageURL, imageURL) || other.imageURL == imageURL)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.packageSize, packageSize) || other.packageSize == packageSize)&&const DeepCollectionEquality().equals(other.allergens, _allergens)&&(identical(other.nutriScore, nutriScore) || other.nutriScore == nutriScore)&&(identical(other.nutrimentsPer100g, nutrimentsPer100g) || other.nutrimentsPer100g == nutrimentsPer100g));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,categoryId,locationId,unit,lowStockThreshold,barcode,notes,icon,imageURL,brand,packageSize,const DeepCollectionEquality().hash(_allergens),nutriScore,nutrimentsPer100g);
}

@override
String toString() {
    return 'FoodItemUpdate(name: $name, description: $description, categoryId: $categoryId, locationId: $locationId, unit: $unit, lowStockThreshold: $lowStockThreshold, barcode: $barcode, notes: $notes, icon: $icon, imageURL: $imageURL, brand: $brand, packageSize: $packageSize, allergens: $allergens, nutriScore: $nutriScore, nutrimentsPer100g: $nutrimentsPer100g)';
}


}

/// @nodoc
abstract mixin class _$FoodItemUpdateCopyWith<$Res> implements $FoodItemUpdateCopyWith<$Res> {
  factory _$FoodItemUpdateCopyWith(_FoodItemUpdate value, $Res Function(_FoodItemUpdate) _then) = __$FoodItemUpdateCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, String? categoryId, String? locationId,@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit unit, int lowStockThreshold, String barcode, String notes, String icon, String imageURL,@JsonKey(includeIfNull: false) String? brand,@JsonKey(includeIfNull: false) String? packageSize,@JsonKey(includeIfNull: false) List<String>? allergens,@JsonKey(includeIfNull: false) String? nutriScore,@JsonKey(includeIfNull: false) FoodNutriments? nutrimentsPer100g
});


@override $FoodNutrimentsCopyWith<$Res>? get nutrimentsPer100g;

}
/// @nodoc
class __$FoodItemUpdateCopyWithImpl<$Res>
    implements _$FoodItemUpdateCopyWith<$Res> {
  __$FoodItemUpdateCopyWithImpl(this._self, this._then);

  final _FoodItemUpdate _self;
  final $Res Function(_FoodItemUpdate) _then;

/// Create a copy of FoodItemUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? categoryId = freezed,Object? locationId = freezed,Object? unit = null,Object? lowStockThreshold = null,Object? barcode = null,Object? notes = null,Object? icon = null,Object? imageURL = null,Object? brand = freezed,Object? packageSize = freezed,Object? allergens = freezed,Object? nutriScore = freezed,Object? nutrimentsPer100g = freezed,}) {
  return _then(_FoodItemUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PantryUnit,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,imageURL: null == imageURL ? _self.imageURL : imageURL // ignore: cast_nullable_to_non_nullable
as String,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,packageSize: freezed == packageSize ? _self.packageSize : packageSize // ignore: cast_nullable_to_non_nullable
as String?,allergens: freezed == allergens ? _self._allergens : allergens // ignore: cast_nullable_to_non_nullable
as List<String>?,nutriScore: freezed == nutriScore ? _self.nutriScore : nutriScore // ignore: cast_nullable_to_non_nullable
as String?,nutrimentsPer100g: freezed == nutrimentsPer100g ? _self.nutrimentsPer100g : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
as FoodNutriments?,
  ));
}

/// Create a copy of FoodItemUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodNutrimentsCopyWith<$Res>? get nutrimentsPer100g {
    if (_self.nutrimentsPer100g == null) {
    return null;
  }

  return $FoodNutrimentsCopyWith<$Res>(_self.nutrimentsPer100g!, (value) {
    return _then(_self.copyWith(nutrimentsPer100g: value));
  });
}
}


/// @nodoc
mixin _$FoodItemOut {

 String get id; String get name; String get description;@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num get quantity;@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit get unit;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? get expiryDate; int get lowStockThreshold;/// Major currency units (e.g. 2.49). The wire value is integer cents.
@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? get price; String get barcode; String get notes; String get icon; String get imageURL; String get brand;/// Package size text from the label, e.g. "400 g" — not stock quantity.
 String get packageSize; List<String> get allergens;/// `a`–`e`, or `""` when unknown.
 String get nutriScore; FoodNutriments get nutrimentsPer100g;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get consumedAt; List<int> get firedReminders;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt; FoodCategoryOut? get category; FoodLocationSummary? get location; List<FoodWarningOut> get warnings; List<FoodItemBatchOut> get batches;
/// Create a copy of FoodItemOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodItemOutCopyWith<FoodItemOut> get copyWith => _$FoodItemOutCopyWithImpl<FoodItemOut>(this as FoodItemOut, _$identity);

  /// Serializes this FoodItemOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodItemOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodItemOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.expiryDate, _this.expiryDate) || other.expiryDate == _this.expiryDate)&&(identical(other.lowStockThreshold, _this.lowStockThreshold) || other.lowStockThreshold == _this.lowStockThreshold)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.imageURL, _this.imageURL) || other.imageURL == _this.imageURL)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.packageSize, _this.packageSize) || other.packageSize == _this.packageSize)&&const DeepCollectionEquality().equals(other.allergens, _this.allergens)&&(identical(other.nutriScore, _this.nutriScore) || other.nutriScore == _this.nutriScore)&&(identical(other.nutrimentsPer100g, _this.nutrimentsPer100g) || other.nutrimentsPer100g == _this.nutrimentsPer100g)&&(identical(other.consumedAt, _this.consumedAt) || other.consumedAt == _this.consumedAt)&&const DeepCollectionEquality().equals(other.firedReminders, _this.firedReminders)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.location, _this.location) || other.location == _this.location)&&const DeepCollectionEquality().equals(other.warnings, _this.warnings)&&const DeepCollectionEquality().equals(other.batches, _this.batches));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodItemOut;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.description,_this.quantity,_this.unit,_this.expiryDate,_this.lowStockThreshold,_this.price,_this.barcode,_this.notes,_this.icon,_this.imageURL,_this.brand,_this.packageSize,const DeepCollectionEquality().hash(_this.allergens),_this.nutriScore,_this.nutrimentsPer100g,_this.consumedAt,const DeepCollectionEquality().hash(_this.firedReminders),_this.createdAt,_this.updatedAt,_this.category,_this.location,const DeepCollectionEquality().hash(_this.warnings),const DeepCollectionEquality().hash(_this.batches)]);
}

@override
String toString() {
  final _this = this as FoodItemOut;
  return 'FoodItemOut(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, quantity: ${_this.quantity}, unit: ${_this.unit}, expiryDate: ${_this.expiryDate}, lowStockThreshold: ${_this.lowStockThreshold}, price: ${_this.price}, barcode: ${_this.barcode}, notes: ${_this.notes}, icon: ${_this.icon}, imageURL: ${_this.imageURL}, brand: ${_this.brand}, packageSize: ${_this.packageSize}, allergens: ${_this.allergens}, nutriScore: ${_this.nutriScore}, nutrimentsPer100g: ${_this.nutrimentsPer100g}, consumedAt: ${_this.consumedAt}, firedReminders: ${_this.firedReminders}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, category: ${_this.category}, location: ${_this.location}, warnings: ${_this.warnings}, batches: ${_this.batches})';
}


}

/// @nodoc
abstract mixin class $FoodItemOutCopyWith<$Res>  {
  factory $FoodItemOutCopyWith(FoodItemOut value, $Res Function(FoodItemOut) _then) = _$FoodItemOutCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit unit,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? expiryDate, int lowStockThreshold,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price, String barcode, String notes, String icon, String imageURL, String brand, String packageSize, List<String> allergens, String nutriScore, FoodNutriments nutrimentsPer100g,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? consumedAt, List<int> firedReminders,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, FoodCategoryOut? category, FoodLocationSummary? location, List<FoodWarningOut> warnings, List<FoodItemBatchOut> batches
});


$FoodNutrimentsCopyWith<$Res> get nutrimentsPer100g;$FoodCategoryOutCopyWith<$Res>? get category;$FoodLocationSummaryCopyWith<$Res>? get location;

}
/// @nodoc
class _$FoodItemOutCopyWithImpl<$Res>
    implements $FoodItemOutCopyWith<$Res> {
  _$FoodItemOutCopyWithImpl(this._self, this._then);

  final FoodItemOut _self;
  final $Res Function(FoodItemOut) _then;

/// Create a copy of FoodItemOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? quantity = null,Object? unit = null,Object? expiryDate = freezed,Object? lowStockThreshold = null,Object? price = freezed,Object? barcode = null,Object? notes = null,Object? icon = null,Object? imageURL = null,Object? brand = null,Object? packageSize = null,Object? allergens = null,Object? nutriScore = null,Object? nutrimentsPer100g = null,Object? consumedAt = freezed,Object? firedReminders = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? category = freezed,Object? location = freezed,Object? warnings = null,Object? batches = null,}) {
  return _then(FoodItemOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PantryUnit,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,imageURL: null == imageURL ? _self.imageURL : imageURL // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,packageSize: null == packageSize ? _self.packageSize : packageSize // ignore: cast_nullable_to_non_nullable
as String,allergens: null == allergens ? _self.allergens : allergens // ignore: cast_nullable_to_non_nullable
as List<String>,nutriScore: null == nutriScore ? _self.nutriScore : nutriScore // ignore: cast_nullable_to_non_nullable
as String,nutrimentsPer100g: null == nutrimentsPer100g ? _self.nutrimentsPer100g : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
as FoodNutriments,consumedAt: freezed == consumedAt ? _self.consumedAt : consumedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,firedReminders: null == firedReminders ? _self.firedReminders : firedReminders // ignore: cast_nullable_to_non_nullable
as List<int>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as FoodCategoryOut?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as FoodLocationSummary?,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<FoodWarningOut>,batches: null == batches ? _self.batches : batches // ignore: cast_nullable_to_non_nullable
as List<FoodItemBatchOut>,
  ));
}
/// Create a copy of FoodItemOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodNutrimentsCopyWith<$Res> get nutrimentsPer100g {
  
  return $FoodNutrimentsCopyWith<$Res>(_self.nutrimentsPer100g, (value) {
    return _then(_self.copyWith(nutrimentsPer100g: value));
  });
}/// Create a copy of FoodItemOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodCategoryOutCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $FoodCategoryOutCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}/// Create a copy of FoodItemOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodLocationSummaryCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $FoodLocationSummaryCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// Adds pattern-matching-related methods to [FoodItemOut].
extension FoodItemOutPatterns on FoodItemOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodItemOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodItemOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodItemOut value)  $default,){
final _that = this;
switch (_that) {
case _FoodItemOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodItemOut value)?  $default,){
final _that = this;
switch (_that) {
case _FoodItemOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? expiryDate,  int lowStockThreshold, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price,  String barcode,  String notes,  String icon,  String imageURL,  String brand,  String packageSize,  List<String> allergens,  String nutriScore,  FoodNutriments nutrimentsPer100g, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? consumedAt,  List<int> firedReminders, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  FoodCategoryOut? category,  FoodLocationSummary? location,  List<FoodWarningOut> warnings,  List<FoodItemBatchOut> batches)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodItemOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.quantity,_that.unit,_that.expiryDate,_that.lowStockThreshold,_that.price,_that.barcode,_that.notes,_that.icon,_that.imageURL,_that.brand,_that.packageSize,_that.allergens,_that.nutriScore,_that.nutrimentsPer100g,_that.consumedAt,_that.firedReminders,_that.createdAt,_that.updatedAt,_that.category,_that.location,_that.warnings,_that.batches);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? expiryDate,  int lowStockThreshold, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price,  String barcode,  String notes,  String icon,  String imageURL,  String brand,  String packageSize,  List<String> allergens,  String nutriScore,  FoodNutriments nutrimentsPer100g, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? consumedAt,  List<int> firedReminders, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  FoodCategoryOut? category,  FoodLocationSummary? location,  List<FoodWarningOut> warnings,  List<FoodItemBatchOut> batches)  $default,) {final _that = this;
switch (_that) {
case _FoodItemOut():
return $default(_that.id,_that.name,_that.description,_that.quantity,_that.unit,_that.expiryDate,_that.lowStockThreshold,_that.price,_that.barcode,_that.notes,_that.icon,_that.imageURL,_that.brand,_that.packageSize,_that.allergens,_that.nutriScore,_that.nutrimentsPer100g,_that.consumedAt,_that.firedReminders,_that.createdAt,_that.updatedAt,_that.category,_that.location,_that.warnings,_that.batches);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? expiryDate,  int lowStockThreshold, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price,  String barcode,  String notes,  String icon,  String imageURL,  String brand,  String packageSize,  List<String> allergens,  String nutriScore,  FoodNutriments nutrimentsPer100g, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? consumedAt,  List<int> firedReminders, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  FoodCategoryOut? category,  FoodLocationSummary? location,  List<FoodWarningOut> warnings,  List<FoodItemBatchOut> batches)?  $default,) {final _that = this;
switch (_that) {
case _FoodItemOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.quantity,_that.unit,_that.expiryDate,_that.lowStockThreshold,_that.price,_that.barcode,_that.notes,_that.icon,_that.imageURL,_that.brand,_that.packageSize,_that.allergens,_that.nutriScore,_that.nutrimentsPer100g,_that.consumedAt,_that.firedReminders,_that.createdAt,_that.updatedAt,_that.category,_that.location,_that.warnings,_that.batches);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodItemOut implements FoodItemOut {
  const _FoodItemOut({required this.id, required this.name, required this.description, @JsonKey(fromJson: _numFromJson, toJson: _numToJson) this.quantity = 0, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) required this.unit, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) this.expiryDate, required this.lowStockThreshold, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.price, required this.barcode, required this.notes, required this.icon, required this.imageURL, this.brand = '', this.packageSize = '',  List<String> allergens = const <String>[], this.nutriScore = '', this.nutrimentsPer100g = const FoodNutriments(), @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.consumedAt,  List<int> firedReminders = const <int>[], @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt, this.category, this.location,  List<FoodWarningOut> warnings = const <FoodWarningOut>[],  List<FoodItemBatchOut> batches = const <FoodItemBatchOut>[]}): _allergens = allergens,_firedReminders = firedReminders,_warnings = warnings,_batches = batches;
  factory _FoodItemOut.fromJson(Map<String, dynamic> json) => _$FoodItemOutFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJson) final  num quantity;
@override@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) final  PantryUnit unit;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) final  DateTime? expiryDate;
@override final  int lowStockThreshold;
/// Major currency units (e.g. 2.49). The wire value is integer cents.
@override@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) final  num? price;
@override final  String barcode;
@override final  String notes;
@override final  String icon;
@override final  String imageURL;
@override@JsonKey() final  String brand;
/// Package size text from the label, e.g. "400 g" — not stock quantity.
@override@JsonKey() final  String packageSize;
 final  List<String> _allergens;
@override@JsonKey() List<String> get allergens {
  if (_allergens is EqualUnmodifiableListView) return _allergens;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allergens);
}

/// `a`–`e`, or `""` when unknown.
@override@JsonKey() final  String nutriScore;
@override@JsonKey() final  FoodNutriments nutrimentsPer100g;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? consumedAt;
 final  List<int> _firedReminders;
@override@JsonKey() List<int> get firedReminders {
  if (_firedReminders is EqualUnmodifiableListView) return _firedReminders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_firedReminders);
}

@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;
@override final  FoodCategoryOut? category;
@override final  FoodLocationSummary? location;
 final  List<FoodWarningOut> _warnings;
@override@JsonKey() List<FoodWarningOut> get warnings {
  if (_warnings is EqualUnmodifiableListView) return _warnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_warnings);
}

 final  List<FoodItemBatchOut> _batches;
@override@JsonKey() List<FoodItemBatchOut> get batches {
  if (_batches is EqualUnmodifiableListView) return _batches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_batches);
}


/// Create a copy of FoodItemOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodItemOutCopyWith<_FoodItemOut> get copyWith => __$FoodItemOutCopyWithImpl<_FoodItemOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodItemOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodItemOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate)&&(identical(other.lowStockThreshold, lowStockThreshold) || other.lowStockThreshold == lowStockThreshold)&&(identical(other.price, price) || other.price == price)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.imageURL, imageURL) || other.imageURL == imageURL)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.packageSize, packageSize) || other.packageSize == packageSize)&&const DeepCollectionEquality().equals(other.allergens, _allergens)&&(identical(other.nutriScore, nutriScore) || other.nutriScore == nutriScore)&&(identical(other.nutrimentsPer100g, nutrimentsPer100g) || other.nutrimentsPer100g == nutrimentsPer100g)&&(identical(other.consumedAt, consumedAt) || other.consumedAt == consumedAt)&&const DeepCollectionEquality().equals(other.firedReminders, _firedReminders)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.category, category) || other.category == category)&&(identical(other.location, location) || other.location == location)&&const DeepCollectionEquality().equals(other.warnings, _warnings)&&const DeepCollectionEquality().equals(other.batches, _batches));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,description,quantity,unit,expiryDate,lowStockThreshold,price,barcode,notes,icon,imageURL,brand,packageSize,const DeepCollectionEquality().hash(_allergens),nutriScore,nutrimentsPer100g,consumedAt,const DeepCollectionEquality().hash(_firedReminders),createdAt,updatedAt,category,location,const DeepCollectionEquality().hash(_warnings),const DeepCollectionEquality().hash(_batches)]);
}

@override
String toString() {
    return 'FoodItemOut(id: $id, name: $name, description: $description, quantity: $quantity, unit: $unit, expiryDate: $expiryDate, lowStockThreshold: $lowStockThreshold, price: $price, barcode: $barcode, notes: $notes, icon: $icon, imageURL: $imageURL, brand: $brand, packageSize: $packageSize, allergens: $allergens, nutriScore: $nutriScore, nutrimentsPer100g: $nutrimentsPer100g, consumedAt: $consumedAt, firedReminders: $firedReminders, createdAt: $createdAt, updatedAt: $updatedAt, category: $category, location: $location, warnings: $warnings, batches: $batches)';
}


}

/// @nodoc
abstract mixin class _$FoodItemOutCopyWith<$Res> implements $FoodItemOutCopyWith<$Res> {
  factory _$FoodItemOutCopyWith(_FoodItemOut value, $Res Function(_FoodItemOut) _then) = __$FoodItemOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit unit,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? expiryDate, int lowStockThreshold,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price, String barcode, String notes, String icon, String imageURL, String brand, String packageSize, List<String> allergens, String nutriScore, FoodNutriments nutrimentsPer100g,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? consumedAt, List<int> firedReminders,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, FoodCategoryOut? category, FoodLocationSummary? location, List<FoodWarningOut> warnings, List<FoodItemBatchOut> batches
});


@override $FoodNutrimentsCopyWith<$Res> get nutrimentsPer100g;@override $FoodCategoryOutCopyWith<$Res>? get category;@override $FoodLocationSummaryCopyWith<$Res>? get location;

}
/// @nodoc
class __$FoodItemOutCopyWithImpl<$Res>
    implements _$FoodItemOutCopyWith<$Res> {
  __$FoodItemOutCopyWithImpl(this._self, this._then);

  final _FoodItemOut _self;
  final $Res Function(_FoodItemOut) _then;

/// Create a copy of FoodItemOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? quantity = null,Object? unit = null,Object? expiryDate = freezed,Object? lowStockThreshold = null,Object? price = freezed,Object? barcode = null,Object? notes = null,Object? icon = null,Object? imageURL = null,Object? brand = null,Object? packageSize = null,Object? allergens = null,Object? nutriScore = null,Object? nutrimentsPer100g = null,Object? consumedAt = freezed,Object? firedReminders = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? category = freezed,Object? location = freezed,Object? warnings = null,Object? batches = null,}) {
  return _then(_FoodItemOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PantryUnit,expiryDate: freezed == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,imageURL: null == imageURL ? _self.imageURL : imageURL // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,packageSize: null == packageSize ? _self.packageSize : packageSize // ignore: cast_nullable_to_non_nullable
as String,allergens: null == allergens ? _self._allergens : allergens // ignore: cast_nullable_to_non_nullable
as List<String>,nutriScore: null == nutriScore ? _self.nutriScore : nutriScore // ignore: cast_nullable_to_non_nullable
as String,nutrimentsPer100g: null == nutrimentsPer100g ? _self.nutrimentsPer100g : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
as FoodNutriments,consumedAt: freezed == consumedAt ? _self.consumedAt : consumedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,firedReminders: null == firedReminders ? _self._firedReminders : firedReminders // ignore: cast_nullable_to_non_nullable
as List<int>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as FoodCategoryOut?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as FoodLocationSummary?,warnings: null == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<FoodWarningOut>,batches: null == batches ? _self._batches : batches // ignore: cast_nullable_to_non_nullable
as List<FoodItemBatchOut>,
  ));
}

/// Create a copy of FoodItemOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodNutrimentsCopyWith<$Res> get nutrimentsPer100g {
  
  return $FoodNutrimentsCopyWith<$Res>(_self.nutrimentsPer100g, (value) {
    return _then(_self.copyWith(nutrimentsPer100g: value));
  });
}/// Create a copy of FoodItemOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodCategoryOutCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $FoodCategoryOutCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}/// Create a copy of FoodItemOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodLocationSummaryCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $FoodLocationSummaryCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// @nodoc
mixin _$FoodItemQuery {

 String? get q; String? get name; String? get categoryId; bool? get expired; bool? get expiringSoon; bool? get lowStock; String? get locationId; int? get limit; int? get offset; String? get sort; String? get order; int? get expiresWithinDays; bool? get includeConsumed;
/// Create a copy of FoodItemQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodItemQueryCopyWith<FoodItemQuery> get copyWith => _$FoodItemQueryCopyWithImpl<FoodItemQuery>(this as FoodItemQuery, _$identity);

  /// Serializes this FoodItemQuery to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodItemQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodItemQuery&&(identical(other.q, _this.q) || other.q == _this.q)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.expired, _this.expired) || other.expired == _this.expired)&&(identical(other.expiringSoon, _this.expiringSoon) || other.expiringSoon == _this.expiringSoon)&&(identical(other.lowStock, _this.lowStock) || other.lowStock == _this.lowStock)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.offset, _this.offset) || other.offset == _this.offset)&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.expiresWithinDays, _this.expiresWithinDays) || other.expiresWithinDays == _this.expiresWithinDays)&&(identical(other.includeConsumed, _this.includeConsumed) || other.includeConsumed == _this.includeConsumed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodItemQuery;
  return Object.hash(runtimeType,_this.q,_this.name,_this.categoryId,_this.expired,_this.expiringSoon,_this.lowStock,_this.locationId,_this.limit,_this.offset,_this.sort,_this.order,_this.expiresWithinDays,_this.includeConsumed);
}

@override
String toString() {
  final _this = this as FoodItemQuery;
  return 'FoodItemQuery(q: ${_this.q}, name: ${_this.name}, categoryId: ${_this.categoryId}, expired: ${_this.expired}, expiringSoon: ${_this.expiringSoon}, lowStock: ${_this.lowStock}, locationId: ${_this.locationId}, limit: ${_this.limit}, offset: ${_this.offset}, sort: ${_this.sort}, order: ${_this.order}, expiresWithinDays: ${_this.expiresWithinDays}, includeConsumed: ${_this.includeConsumed})';
}


}

/// @nodoc
abstract mixin class $FoodItemQueryCopyWith<$Res>  {
  factory $FoodItemQueryCopyWith(FoodItemQuery value, $Res Function(FoodItemQuery) _then) = _$FoodItemQueryCopyWithImpl;
@useResult
$Res call({
 String? q, String? name, String? categoryId, bool? expired, bool? expiringSoon, bool? lowStock, String? locationId, int? limit, int? offset, String? sort, String? order, int? expiresWithinDays, bool? includeConsumed
});




}
/// @nodoc
class _$FoodItemQueryCopyWithImpl<$Res>
    implements $FoodItemQueryCopyWith<$Res> {
  _$FoodItemQueryCopyWithImpl(this._self, this._then);

  final FoodItemQuery _self;
  final $Res Function(FoodItemQuery) _then;

/// Create a copy of FoodItemQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? q = freezed,Object? name = freezed,Object? categoryId = freezed,Object? expired = freezed,Object? expiringSoon = freezed,Object? lowStock = freezed,Object? locationId = freezed,Object? limit = freezed,Object? offset = freezed,Object? sort = freezed,Object? order = freezed,Object? expiresWithinDays = freezed,Object? includeConsumed = freezed,}) {
  return _then(FoodItemQuery(
q: freezed == q ? _self.q : q // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,expired: freezed == expired ? _self.expired : expired // ignore: cast_nullable_to_non_nullable
as bool?,expiringSoon: freezed == expiringSoon ? _self.expiringSoon : expiringSoon // ignore: cast_nullable_to_non_nullable
as bool?,lowStock: freezed == lowStock ? _self.lowStock : lowStock // ignore: cast_nullable_to_non_nullable
as bool?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,offset: freezed == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as String?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as String?,expiresWithinDays: freezed == expiresWithinDays ? _self.expiresWithinDays : expiresWithinDays // ignore: cast_nullable_to_non_nullable
as int?,includeConsumed: freezed == includeConsumed ? _self.includeConsumed : includeConsumed // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodItemQuery].
extension FoodItemQueryPatterns on FoodItemQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodItemQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodItemQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodItemQuery value)  $default,){
final _that = this;
switch (_that) {
case _FoodItemQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodItemQuery value)?  $default,){
final _that = this;
switch (_that) {
case _FoodItemQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? q,  String? name,  String? categoryId,  bool? expired,  bool? expiringSoon,  bool? lowStock,  String? locationId,  int? limit,  int? offset,  String? sort,  String? order,  int? expiresWithinDays,  bool? includeConsumed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodItemQuery() when $default != null:
return $default(_that.q,_that.name,_that.categoryId,_that.expired,_that.expiringSoon,_that.lowStock,_that.locationId,_that.limit,_that.offset,_that.sort,_that.order,_that.expiresWithinDays,_that.includeConsumed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? q,  String? name,  String? categoryId,  bool? expired,  bool? expiringSoon,  bool? lowStock,  String? locationId,  int? limit,  int? offset,  String? sort,  String? order,  int? expiresWithinDays,  bool? includeConsumed)  $default,) {final _that = this;
switch (_that) {
case _FoodItemQuery():
return $default(_that.q,_that.name,_that.categoryId,_that.expired,_that.expiringSoon,_that.lowStock,_that.locationId,_that.limit,_that.offset,_that.sort,_that.order,_that.expiresWithinDays,_that.includeConsumed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? q,  String? name,  String? categoryId,  bool? expired,  bool? expiringSoon,  bool? lowStock,  String? locationId,  int? limit,  int? offset,  String? sort,  String? order,  int? expiresWithinDays,  bool? includeConsumed)?  $default,) {final _that = this;
switch (_that) {
case _FoodItemQuery() when $default != null:
return $default(_that.q,_that.name,_that.categoryId,_that.expired,_that.expiringSoon,_that.lowStock,_that.locationId,_that.limit,_that.offset,_that.sort,_that.order,_that.expiresWithinDays,_that.includeConsumed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodItemQuery extends FoodItemQuery {
  const _FoodItemQuery({this.q, this.name, this.categoryId, this.expired, this.expiringSoon, this.lowStock, this.locationId, this.limit, this.offset, this.sort, this.order, this.expiresWithinDays, this.includeConsumed}): super._();
  factory _FoodItemQuery.fromJson(Map<String, dynamic> json) => _$FoodItemQueryFromJson(json);

@override final  String? q;
@override final  String? name;
@override final  String? categoryId;
@override final  bool? expired;
@override final  bool? expiringSoon;
@override final  bool? lowStock;
@override final  String? locationId;
@override final  int? limit;
@override final  int? offset;
@override final  String? sort;
@override final  String? order;
@override final  int? expiresWithinDays;
@override final  bool? includeConsumed;

/// Create a copy of FoodItemQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodItemQueryCopyWith<_FoodItemQuery> get copyWith => __$FoodItemQueryCopyWithImpl<_FoodItemQuery>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodItemQueryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodItemQuery&&(identical(other.q, q) || other.q == q)&&(identical(other.name, name) || other.name == name)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.expired, expired) || other.expired == expired)&&(identical(other.expiringSoon, expiringSoon) || other.expiringSoon == expiringSoon)&&(identical(other.lowStock, lowStock) || other.lowStock == lowStock)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.offset, offset) || other.offset == offset)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.order, order) || other.order == order)&&(identical(other.expiresWithinDays, expiresWithinDays) || other.expiresWithinDays == expiresWithinDays)&&(identical(other.includeConsumed, includeConsumed) || other.includeConsumed == includeConsumed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,q,name,categoryId,expired,expiringSoon,lowStock,locationId,limit,offset,sort,order,expiresWithinDays,includeConsumed);
}

@override
String toString() {
    return 'FoodItemQuery(q: $q, name: $name, categoryId: $categoryId, expired: $expired, expiringSoon: $expiringSoon, lowStock: $lowStock, locationId: $locationId, limit: $limit, offset: $offset, sort: $sort, order: $order, expiresWithinDays: $expiresWithinDays, includeConsumed: $includeConsumed)';
}


}

/// @nodoc
abstract mixin class _$FoodItemQueryCopyWith<$Res> implements $FoodItemQueryCopyWith<$Res> {
  factory _$FoodItemQueryCopyWith(_FoodItemQuery value, $Res Function(_FoodItemQuery) _then) = __$FoodItemQueryCopyWithImpl;
@override @useResult
$Res call({
 String? q, String? name, String? categoryId, bool? expired, bool? expiringSoon, bool? lowStock, String? locationId, int? limit, int? offset, String? sort, String? order, int? expiresWithinDays, bool? includeConsumed
});




}
/// @nodoc
class __$FoodItemQueryCopyWithImpl<$Res>
    implements _$FoodItemQueryCopyWith<$Res> {
  __$FoodItemQueryCopyWithImpl(this._self, this._then);

  final _FoodItemQuery _self;
  final $Res Function(_FoodItemQuery) _then;

/// Create a copy of FoodItemQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? q = freezed,Object? name = freezed,Object? categoryId = freezed,Object? expired = freezed,Object? expiringSoon = freezed,Object? lowStock = freezed,Object? locationId = freezed,Object? limit = freezed,Object? offset = freezed,Object? sort = freezed,Object? order = freezed,Object? expiresWithinDays = freezed,Object? includeConsumed = freezed,}) {
  return _then(_FoodItemQuery(
q: freezed == q ? _self.q : q // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,expired: freezed == expired ? _self.expired : expired // ignore: cast_nullable_to_non_nullable
as bool?,expiringSoon: freezed == expiringSoon ? _self.expiringSoon : expiringSoon // ignore: cast_nullable_to_non_nullable
as bool?,lowStock: freezed == lowStock ? _self.lowStock : lowStock // ignore: cast_nullable_to_non_nullable
as bool?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,offset: freezed == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as String?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as String?,expiresWithinDays: freezed == expiresWithinDays ? _self.expiresWithinDays : expiresWithinDays // ignore: cast_nullable_to_non_nullable
as int?,includeConsumed: freezed == includeConsumed ? _self.includeConsumed : includeConsumed // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$FoodItemPaginatedResult {

 List<FoodItemOut> get items; int get total;
/// Create a copy of FoodItemPaginatedResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodItemPaginatedResultCopyWith<FoodItemPaginatedResult> get copyWith => _$FoodItemPaginatedResultCopyWithImpl<FoodItemPaginatedResult>(this as FoodItemPaginatedResult, _$identity);

  /// Serializes this FoodItemPaginatedResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodItemPaginatedResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodItemPaginatedResult&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodItemPaginatedResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.total);
}

@override
String toString() {
  final _this = this as FoodItemPaginatedResult;
  return 'FoodItemPaginatedResult(items: ${_this.items}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $FoodItemPaginatedResultCopyWith<$Res>  {
  factory $FoodItemPaginatedResultCopyWith(FoodItemPaginatedResult value, $Res Function(FoodItemPaginatedResult) _then) = _$FoodItemPaginatedResultCopyWithImpl;
@useResult
$Res call({
 List<FoodItemOut> items, int total
});




}
/// @nodoc
class _$FoodItemPaginatedResultCopyWithImpl<$Res>
    implements $FoodItemPaginatedResultCopyWith<$Res> {
  _$FoodItemPaginatedResultCopyWithImpl(this._self, this._then);

  final FoodItemPaginatedResult _self;
  final $Res Function(FoodItemPaginatedResult) _then;

/// Create a copy of FoodItemPaginatedResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? total = null,}) {
  return _then(FoodItemPaginatedResult(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<FoodItemOut>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodItemPaginatedResult].
extension FoodItemPaginatedResultPatterns on FoodItemPaginatedResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodItemPaginatedResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodItemPaginatedResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodItemPaginatedResult value)  $default,){
final _that = this;
switch (_that) {
case _FoodItemPaginatedResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodItemPaginatedResult value)?  $default,){
final _that = this;
switch (_that) {
case _FoodItemPaginatedResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<FoodItemOut> items,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodItemPaginatedResult() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<FoodItemOut> items,  int total)  $default,) {final _that = this;
switch (_that) {
case _FoodItemPaginatedResult():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<FoodItemOut> items,  int total)?  $default,) {final _that = this;
switch (_that) {
case _FoodItemPaginatedResult() when $default != null:
return $default(_that.items,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodItemPaginatedResult implements FoodItemPaginatedResult {
  const _FoodItemPaginatedResult({required  List<FoodItemOut> items, required this.total}): _items = items;
  factory _FoodItemPaginatedResult.fromJson(Map<String, dynamic> json) => _$FoodItemPaginatedResultFromJson(json);

 final  List<FoodItemOut> _items;
@override List<FoodItemOut> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int total;

/// Create a copy of FoodItemPaginatedResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodItemPaginatedResultCopyWith<_FoodItemPaginatedResult> get copyWith => __$FoodItemPaginatedResultCopyWithImpl<_FoodItemPaginatedResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodItemPaginatedResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodItemPaginatedResult&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),total);
}

@override
String toString() {
    return 'FoodItemPaginatedResult(items: $items, total: $total)';
}


}

/// @nodoc
abstract mixin class _$FoodItemPaginatedResultCopyWith<$Res> implements $FoodItemPaginatedResultCopyWith<$Res> {
  factory _$FoodItemPaginatedResultCopyWith(_FoodItemPaginatedResult value, $Res Function(_FoodItemPaginatedResult) _then) = __$FoodItemPaginatedResultCopyWithImpl;
@override @useResult
$Res call({
 List<FoodItemOut> items, int total
});




}
/// @nodoc
class __$FoodItemPaginatedResultCopyWithImpl<$Res>
    implements _$FoodItemPaginatedResultCopyWith<$Res> {
  __$FoodItemPaginatedResultCopyWithImpl(this._self, this._then);

  final _FoodItemPaginatedResult _self;
  final $Res Function(_FoodItemPaginatedResult) _then;

/// Create a copy of FoodItemPaginatedResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? total = null,}) {
  return _then(_FoodItemPaginatedResult(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<FoodItemOut>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ConsumeRequest {

@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) num get quantity;
/// Create a copy of ConsumeRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConsumeRequestCopyWith<ConsumeRequest> get copyWith => _$ConsumeRequestCopyWithImpl<ConsumeRequest>(this as ConsumeRequest, _$identity);

  /// Serializes this ConsumeRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ConsumeRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConsumeRequest&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ConsumeRequest;
  return Object.hash(runtimeType,_this.quantity);
}

@override
String toString() {
  final _this = this as ConsumeRequest;
  return 'ConsumeRequest(quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $ConsumeRequestCopyWith<$Res>  {
  factory $ConsumeRequestCopyWith(ConsumeRequest value, $Res Function(ConsumeRequest) _then) = _$ConsumeRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) num quantity
});




}
/// @nodoc
class _$ConsumeRequestCopyWithImpl<$Res>
    implements $ConsumeRequestCopyWith<$Res> {
  _$ConsumeRequestCopyWithImpl(this._self, this._then);

  final ConsumeRequest _self;
  final $Res Function(ConsumeRequest) _then;

/// Create a copy of ConsumeRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quantity = null,}) {
  return _then(ConsumeRequest(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [ConsumeRequest].
extension ConsumeRequestPatterns on ConsumeRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConsumeRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConsumeRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConsumeRequest value)  $default,){
final _that = this;
switch (_that) {
case _ConsumeRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConsumeRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ConsumeRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)  num quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConsumeRequest() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)  num quantity)  $default,) {final _that = this;
switch (_that) {
case _ConsumeRequest():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)  num quantity)?  $default,) {final _that = this;
switch (_that) {
case _ConsumeRequest() when $default != null:
return $default(_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConsumeRequest implements ConsumeRequest {
  const _ConsumeRequest({@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) required this.quantity});
  factory _ConsumeRequest.fromJson(Map<String, dynamic> json) => _$ConsumeRequestFromJson(json);

@override@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) final  num quantity;

/// Create a copy of ConsumeRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConsumeRequestCopyWith<_ConsumeRequest> get copyWith => __$ConsumeRequestCopyWithImpl<_ConsumeRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConsumeRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConsumeRequest&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,quantity);
}

@override
String toString() {
    return 'ConsumeRequest(quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$ConsumeRequestCopyWith<$Res> implements $ConsumeRequestCopyWith<$Res> {
  factory _$ConsumeRequestCopyWith(_ConsumeRequest value, $Res Function(_ConsumeRequest) _then) = __$ConsumeRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson) num quantity
});




}
/// @nodoc
class __$ConsumeRequestCopyWithImpl<$Res>
    implements _$ConsumeRequestCopyWith<$Res> {
  __$ConsumeRequestCopyWithImpl(this._self, this._then);

  final _ConsumeRequest _self;
  final $Res Function(_ConsumeRequest) _then;

/// Create a copy of ConsumeRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quantity = null,}) {
  return _then(_ConsumeRequest(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$FoodWarningOut {

 String get id; String get warningId; String get title;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? get publishedDate; String get detailUrl;
/// Create a copy of FoodWarningOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodWarningOutCopyWith<FoodWarningOut> get copyWith => _$FoodWarningOutCopyWithImpl<FoodWarningOut>(this as FoodWarningOut, _$identity);

  /// Serializes this FoodWarningOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodWarningOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodWarningOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.warningId, _this.warningId) || other.warningId == _this.warningId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.publishedDate, _this.publishedDate) || other.publishedDate == _this.publishedDate)&&(identical(other.detailUrl, _this.detailUrl) || other.detailUrl == _this.detailUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodWarningOut;
  return Object.hash(runtimeType,_this.id,_this.warningId,_this.title,_this.publishedDate,_this.detailUrl);
}

@override
String toString() {
  final _this = this as FoodWarningOut;
  return 'FoodWarningOut(id: ${_this.id}, warningId: ${_this.warningId}, title: ${_this.title}, publishedDate: ${_this.publishedDate}, detailUrl: ${_this.detailUrl})';
}


}

/// @nodoc
abstract mixin class $FoodWarningOutCopyWith<$Res>  {
  factory $FoodWarningOutCopyWith(FoodWarningOut value, $Res Function(FoodWarningOut) _then) = _$FoodWarningOutCopyWithImpl;
@useResult
$Res call({
 String id, String warningId, String title,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? publishedDate, String detailUrl
});




}
/// @nodoc
class _$FoodWarningOutCopyWithImpl<$Res>
    implements $FoodWarningOutCopyWith<$Res> {
  _$FoodWarningOutCopyWithImpl(this._self, this._then);

  final FoodWarningOut _self;
  final $Res Function(FoodWarningOut) _then;

/// Create a copy of FoodWarningOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? warningId = null,Object? title = null,Object? publishedDate = freezed,Object? detailUrl = null,}) {
  return _then(FoodWarningOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,warningId: null == warningId ? _self.warningId : warningId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,publishedDate: freezed == publishedDate ? _self.publishedDate : publishedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,detailUrl: null == detailUrl ? _self.detailUrl : detailUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodWarningOut].
extension FoodWarningOutPatterns on FoodWarningOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodWarningOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodWarningOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodWarningOut value)  $default,){
final _that = this;
switch (_that) {
case _FoodWarningOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodWarningOut value)?  $default,){
final _that = this;
switch (_that) {
case _FoodWarningOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String warningId,  String title, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? publishedDate,  String detailUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodWarningOut() when $default != null:
return $default(_that.id,_that.warningId,_that.title,_that.publishedDate,_that.detailUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String warningId,  String title, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? publishedDate,  String detailUrl)  $default,) {final _that = this;
switch (_that) {
case _FoodWarningOut():
return $default(_that.id,_that.warningId,_that.title,_that.publishedDate,_that.detailUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String warningId,  String title, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? publishedDate,  String detailUrl)?  $default,) {final _that = this;
switch (_that) {
case _FoodWarningOut() when $default != null:
return $default(_that.id,_that.warningId,_that.title,_that.publishedDate,_that.detailUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodWarningOut implements FoodWarningOut {
  const _FoodWarningOut({required this.id, required this.warningId, required this.title, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) this.publishedDate, required this.detailUrl});
  factory _FoodWarningOut.fromJson(Map<String, dynamic> json) => _$FoodWarningOutFromJson(json);

@override final  String id;
@override final  String warningId;
@override final  String title;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) final  DateTime? publishedDate;
@override final  String detailUrl;

/// Create a copy of FoodWarningOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodWarningOutCopyWith<_FoodWarningOut> get copyWith => __$FoodWarningOutCopyWithImpl<_FoodWarningOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodWarningOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodWarningOut&&(identical(other.id, id) || other.id == id)&&(identical(other.warningId, warningId) || other.warningId == warningId)&&(identical(other.title, title) || other.title == title)&&(identical(other.publishedDate, publishedDate) || other.publishedDate == publishedDate)&&(identical(other.detailUrl, detailUrl) || other.detailUrl == detailUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,warningId,title,publishedDate,detailUrl);
}

@override
String toString() {
    return 'FoodWarningOut(id: $id, warningId: $warningId, title: $title, publishedDate: $publishedDate, detailUrl: $detailUrl)';
}


}

/// @nodoc
abstract mixin class _$FoodWarningOutCopyWith<$Res> implements $FoodWarningOutCopyWith<$Res> {
  factory _$FoodWarningOutCopyWith(_FoodWarningOut value, $Res Function(_FoodWarningOut) _then) = __$FoodWarningOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String warningId, String title,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? publishedDate, String detailUrl
});




}
/// @nodoc
class __$FoodWarningOutCopyWithImpl<$Res>
    implements _$FoodWarningOutCopyWith<$Res> {
  __$FoodWarningOutCopyWithImpl(this._self, this._then);

  final _FoodWarningOut _self;
  final $Res Function(_FoodWarningOut) _then;

/// Create a copy of FoodWarningOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? warningId = null,Object? title = null,Object? publishedDate = freezed,Object? detailUrl = null,}) {
  return _then(_FoodWarningOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,warningId: null == warningId ? _self.warningId : warningId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,publishedDate: freezed == publishedDate ? _self.publishedDate : publishedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,detailUrl: null == detailUrl ? _self.detailUrl : detailUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FoodStats {

 int get totalItems; int get expiringSoon;/// Sum of active batch prices in major currency units (wire: cents).
@JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson) num get stockValue;@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num get healthScore;
/// Create a copy of FoodStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodStatsCopyWith<FoodStats> get copyWith => _$FoodStatsCopyWithImpl<FoodStats>(this as FoodStats, _$identity);

  /// Serializes this FoodStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodStats&&(identical(other.totalItems, _this.totalItems) || other.totalItems == _this.totalItems)&&(identical(other.expiringSoon, _this.expiringSoon) || other.expiringSoon == _this.expiringSoon)&&(identical(other.stockValue, _this.stockValue) || other.stockValue == _this.stockValue)&&(identical(other.healthScore, _this.healthScore) || other.healthScore == _this.healthScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodStats;
  return Object.hash(runtimeType,_this.totalItems,_this.expiringSoon,_this.stockValue,_this.healthScore);
}

@override
String toString() {
  final _this = this as FoodStats;
  return 'FoodStats(totalItems: ${_this.totalItems}, expiringSoon: ${_this.expiringSoon}, stockValue: ${_this.stockValue}, healthScore: ${_this.healthScore})';
}


}

/// @nodoc
abstract mixin class $FoodStatsCopyWith<$Res>  {
  factory $FoodStatsCopyWith(FoodStats value, $Res Function(FoodStats) _then) = _$FoodStatsCopyWithImpl;
@useResult
$Res call({
 int totalItems, int expiringSoon,@JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson) num stockValue,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num healthScore
});




}
/// @nodoc
class _$FoodStatsCopyWithImpl<$Res>
    implements $FoodStatsCopyWith<$Res> {
  _$FoodStatsCopyWithImpl(this._self, this._then);

  final FoodStats _self;
  final $Res Function(FoodStats) _then;

/// Create a copy of FoodStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalItems = null,Object? expiringSoon = null,Object? stockValue = null,Object? healthScore = null,}) {
  return _then(FoodStats(
totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,expiringSoon: null == expiringSoon ? _self.expiringSoon : expiringSoon // ignore: cast_nullable_to_non_nullable
as int,stockValue: null == stockValue ? _self.stockValue : stockValue // ignore: cast_nullable_to_non_nullable
as num,healthScore: null == healthScore ? _self.healthScore : healthScore // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodStats].
extension FoodStatsPatterns on FoodStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodStats value)  $default,){
final _that = this;
switch (_that) {
case _FoodStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodStats value)?  $default,){
final _that = this;
switch (_that) {
case _FoodStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalItems,  int expiringSoon, @JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson)  num stockValue, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num healthScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodStats() when $default != null:
return $default(_that.totalItems,_that.expiringSoon,_that.stockValue,_that.healthScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalItems,  int expiringSoon, @JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson)  num stockValue, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num healthScore)  $default,) {final _that = this;
switch (_that) {
case _FoodStats():
return $default(_that.totalItems,_that.expiringSoon,_that.stockValue,_that.healthScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalItems,  int expiringSoon, @JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson)  num stockValue, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num healthScore)?  $default,) {final _that = this;
switch (_that) {
case _FoodStats() when $default != null:
return $default(_that.totalItems,_that.expiringSoon,_that.stockValue,_that.healthScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodStats implements FoodStats {
  const _FoodStats({required this.totalItems, required this.expiringSoon, @JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson) this.stockValue = 0, @JsonKey(fromJson: _numFromJson, toJson: _numToJson) this.healthScore = 0});
  factory _FoodStats.fromJson(Map<String, dynamic> json) => _$FoodStatsFromJson(json);

@override final  int totalItems;
@override final  int expiringSoon;
/// Sum of active batch prices in major currency units (wire: cents).
@override@JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson) final  num stockValue;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJson) final  num healthScore;

/// Create a copy of FoodStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodStatsCopyWith<_FoodStats> get copyWith => __$FoodStatsCopyWithImpl<_FoodStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodStats&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.expiringSoon, expiringSoon) || other.expiringSoon == expiringSoon)&&(identical(other.stockValue, stockValue) || other.stockValue == stockValue)&&(identical(other.healthScore, healthScore) || other.healthScore == healthScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalItems,expiringSoon,stockValue,healthScore);
}

@override
String toString() {
    return 'FoodStats(totalItems: $totalItems, expiringSoon: $expiringSoon, stockValue: $stockValue, healthScore: $healthScore)';
}


}

/// @nodoc
abstract mixin class _$FoodStatsCopyWith<$Res> implements $FoodStatsCopyWith<$Res> {
  factory _$FoodStatsCopyWith(_FoodStats value, $Res Function(_FoodStats) _then) = __$FoodStatsCopyWithImpl;
@override @useResult
$Res call({
 int totalItems, int expiringSoon,@JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson) num stockValue,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num healthScore
});




}
/// @nodoc
class __$FoodStatsCopyWithImpl<$Res>
    implements _$FoodStatsCopyWith<$Res> {
  __$FoodStatsCopyWithImpl(this._self, this._then);

  final _FoodStats _self;
  final $Res Function(_FoodStats) _then;

/// Create a copy of FoodStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalItems = null,Object? expiringSoon = null,Object? stockValue = null,Object? healthScore = null,}) {
  return _then(_FoodStats(
totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,expiringSoon: null == expiringSoon ? _self.expiringSoon : expiringSoon // ignore: cast_nullable_to_non_nullable
as int,stockValue: null == stockValue ? _self.stockValue : stockValue // ignore: cast_nullable_to_non_nullable
as num,healthScore: null == healthScore ? _self.healthScore : healthScore // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$FoodExpiryStats {

 int get expiredCount; int get expiringSoonCount;
/// Create a copy of FoodExpiryStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodExpiryStatsCopyWith<FoodExpiryStats> get copyWith => _$FoodExpiryStatsCopyWithImpl<FoodExpiryStats>(this as FoodExpiryStats, _$identity);

  /// Serializes this FoodExpiryStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodExpiryStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodExpiryStats&&(identical(other.expiredCount, _this.expiredCount) || other.expiredCount == _this.expiredCount)&&(identical(other.expiringSoonCount, _this.expiringSoonCount) || other.expiringSoonCount == _this.expiringSoonCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodExpiryStats;
  return Object.hash(runtimeType,_this.expiredCount,_this.expiringSoonCount);
}

@override
String toString() {
  final _this = this as FoodExpiryStats;
  return 'FoodExpiryStats(expiredCount: ${_this.expiredCount}, expiringSoonCount: ${_this.expiringSoonCount})';
}


}

/// @nodoc
abstract mixin class $FoodExpiryStatsCopyWith<$Res>  {
  factory $FoodExpiryStatsCopyWith(FoodExpiryStats value, $Res Function(FoodExpiryStats) _then) = _$FoodExpiryStatsCopyWithImpl;
@useResult
$Res call({
 int expiredCount, int expiringSoonCount
});




}
/// @nodoc
class _$FoodExpiryStatsCopyWithImpl<$Res>
    implements $FoodExpiryStatsCopyWith<$Res> {
  _$FoodExpiryStatsCopyWithImpl(this._self, this._then);

  final FoodExpiryStats _self;
  final $Res Function(FoodExpiryStats) _then;

/// Create a copy of FoodExpiryStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expiredCount = null,Object? expiringSoonCount = null,}) {
  return _then(FoodExpiryStats(
expiredCount: null == expiredCount ? _self.expiredCount : expiredCount // ignore: cast_nullable_to_non_nullable
as int,expiringSoonCount: null == expiringSoonCount ? _self.expiringSoonCount : expiringSoonCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodExpiryStats].
extension FoodExpiryStatsPatterns on FoodExpiryStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodExpiryStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodExpiryStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodExpiryStats value)  $default,){
final _that = this;
switch (_that) {
case _FoodExpiryStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodExpiryStats value)?  $default,){
final _that = this;
switch (_that) {
case _FoodExpiryStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int expiredCount,  int expiringSoonCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodExpiryStats() when $default != null:
return $default(_that.expiredCount,_that.expiringSoonCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int expiredCount,  int expiringSoonCount)  $default,) {final _that = this;
switch (_that) {
case _FoodExpiryStats():
return $default(_that.expiredCount,_that.expiringSoonCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int expiredCount,  int expiringSoonCount)?  $default,) {final _that = this;
switch (_that) {
case _FoodExpiryStats() when $default != null:
return $default(_that.expiredCount,_that.expiringSoonCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodExpiryStats implements FoodExpiryStats {
  const _FoodExpiryStats({this.expiredCount = 0, this.expiringSoonCount = 0});
  factory _FoodExpiryStats.fromJson(Map<String, dynamic> json) => _$FoodExpiryStatsFromJson(json);

@override@JsonKey() final  int expiredCount;
@override@JsonKey() final  int expiringSoonCount;

/// Create a copy of FoodExpiryStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodExpiryStatsCopyWith<_FoodExpiryStats> get copyWith => __$FoodExpiryStatsCopyWithImpl<_FoodExpiryStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodExpiryStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodExpiryStats&&(identical(other.expiredCount, expiredCount) || other.expiredCount == expiredCount)&&(identical(other.expiringSoonCount, expiringSoonCount) || other.expiringSoonCount == expiringSoonCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,expiredCount,expiringSoonCount);
}

@override
String toString() {
    return 'FoodExpiryStats(expiredCount: $expiredCount, expiringSoonCount: $expiringSoonCount)';
}


}

/// @nodoc
abstract mixin class _$FoodExpiryStatsCopyWith<$Res> implements $FoodExpiryStatsCopyWith<$Res> {
  factory _$FoodExpiryStatsCopyWith(_FoodExpiryStats value, $Res Function(_FoodExpiryStats) _then) = __$FoodExpiryStatsCopyWithImpl;
@override @useResult
$Res call({
 int expiredCount, int expiringSoonCount
});




}
/// @nodoc
class __$FoodExpiryStatsCopyWithImpl<$Res>
    implements _$FoodExpiryStatsCopyWith<$Res> {
  __$FoodExpiryStatsCopyWithImpl(this._self, this._then);

  final _FoodExpiryStats _self;
  final $Res Function(_FoodExpiryStats) _then;

/// Create a copy of FoodExpiryStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expiredCount = null,Object? expiringSoonCount = null,}) {
  return _then(_FoodExpiryStats(
expiredCount: null == expiredCount ? _self.expiredCount : expiredCount // ignore: cast_nullable_to_non_nullable
as int,expiringSoonCount: null == expiringSoonCount ? _self.expiringSoonCount : expiringSoonCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$LocationCount {

 String get locationId; String get locationName; int get count;
/// Create a copy of LocationCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationCountCopyWith<LocationCount> get copyWith => _$LocationCountCopyWithImpl<LocationCount>(this as LocationCount, _$identity);

  /// Serializes this LocationCount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LocationCount;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationCount&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.locationName, _this.locationName) || other.locationName == _this.locationName)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocationCount;
  return Object.hash(runtimeType,_this.locationId,_this.locationName,_this.count);
}

@override
String toString() {
  final _this = this as LocationCount;
  return 'LocationCount(locationId: ${_this.locationId}, locationName: ${_this.locationName}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $LocationCountCopyWith<$Res>  {
  factory $LocationCountCopyWith(LocationCount value, $Res Function(LocationCount) _then) = _$LocationCountCopyWithImpl;
@useResult
$Res call({
 String locationId, String locationName, int count
});




}
/// @nodoc
class _$LocationCountCopyWithImpl<$Res>
    implements $LocationCountCopyWith<$Res> {
  _$LocationCountCopyWithImpl(this._self, this._then);

  final LocationCount _self;
  final $Res Function(LocationCount) _then;

/// Create a copy of LocationCount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? locationId = null,Object? locationName = null,Object? count = null,}) {
  return _then(LocationCount(
locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,locationName: null == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationCount].
extension LocationCountPatterns on LocationCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationCount value)  $default,){
final _that = this;
switch (_that) {
case _LocationCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationCount value)?  $default,){
final _that = this;
switch (_that) {
case _LocationCount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String locationId,  String locationName,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationCount() when $default != null:
return $default(_that.locationId,_that.locationName,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String locationId,  String locationName,  int count)  $default,) {final _that = this;
switch (_that) {
case _LocationCount():
return $default(_that.locationId,_that.locationName,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String locationId,  String locationName,  int count)?  $default,) {final _that = this;
switch (_that) {
case _LocationCount() when $default != null:
return $default(_that.locationId,_that.locationName,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocationCount implements LocationCount {
  const _LocationCount({required this.locationId, required this.locationName, required this.count});
  factory _LocationCount.fromJson(Map<String, dynamic> json) => _$LocationCountFromJson(json);

@override final  String locationId;
@override final  String locationName;
@override final  int count;

/// Create a copy of LocationCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationCountCopyWith<_LocationCount> get copyWith => __$LocationCountCopyWithImpl<_LocationCount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationCountToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationCount&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.locationName, locationName) || other.locationName == locationName)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,locationId,locationName,count);
}

@override
String toString() {
    return 'LocationCount(locationId: $locationId, locationName: $locationName, count: $count)';
}


}

/// @nodoc
abstract mixin class _$LocationCountCopyWith<$Res> implements $LocationCountCopyWith<$Res> {
  factory _$LocationCountCopyWith(_LocationCount value, $Res Function(_LocationCount) _then) = __$LocationCountCopyWithImpl;
@override @useResult
$Res call({
 String locationId, String locationName, int count
});




}
/// @nodoc
class __$LocationCountCopyWithImpl<$Res>
    implements _$LocationCountCopyWith<$Res> {
  __$LocationCountCopyWithImpl(this._self, this._then);

  final _LocationCount _self;
  final $Res Function(_LocationCount) _then;

/// Create a copy of LocationCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? locationId = null,Object? locationName = null,Object? count = null,}) {
  return _then(_LocationCount(
locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,locationName: null == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$FoodLocationSummary {

 String get id; String get name; String get description;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of FoodLocationSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodLocationSummaryCopyWith<FoodLocationSummary> get copyWith => _$FoodLocationSummaryCopyWithImpl<FoodLocationSummary>(this as FoodLocationSummary, _$identity);

  /// Serializes this FoodLocationSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodLocationSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodLocationSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodLocationSummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as FoodLocationSummary;
  return 'FoodLocationSummary(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $FoodLocationSummaryCopyWith<$Res>  {
  factory $FoodLocationSummaryCopyWith(FoodLocationSummary value, $Res Function(FoodLocationSummary) _then) = _$FoodLocationSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$FoodLocationSummaryCopyWithImpl<$Res>
    implements $FoodLocationSummaryCopyWith<$Res> {
  _$FoodLocationSummaryCopyWithImpl(this._self, this._then);

  final FoodLocationSummary _self;
  final $Res Function(FoodLocationSummary) _then;

/// Create a copy of FoodLocationSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(FoodLocationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodLocationSummary].
extension FoodLocationSummaryPatterns on FoodLocationSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodLocationSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodLocationSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodLocationSummary value)  $default,){
final _that = this;
switch (_that) {
case _FoodLocationSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodLocationSummary value)?  $default,){
final _that = this;
switch (_that) {
case _FoodLocationSummary() when $default != null:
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
case _FoodLocationSummary() when $default != null:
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
case _FoodLocationSummary():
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
case _FoodLocationSummary() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodLocationSummary implements FoodLocationSummary {
  const _FoodLocationSummary({required this.id, required this.name, required this.description, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _FoodLocationSummary.fromJson(Map<String, dynamic> json) => _$FoodLocationSummaryFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of FoodLocationSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodLocationSummaryCopyWith<_FoodLocationSummary> get copyWith => __$FoodLocationSummaryCopyWithImpl<_FoodLocationSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodLocationSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodLocationSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,createdAt,updatedAt);
}

@override
String toString() {
    return 'FoodLocationSummary(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$FoodLocationSummaryCopyWith<$Res> implements $FoodLocationSummaryCopyWith<$Res> {
  factory _$FoodLocationSummaryCopyWith(_FoodLocationSummary value, $Res Function(_FoodLocationSummary) _then) = __$FoodLocationSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$FoodLocationSummaryCopyWithImpl<$Res>
    implements _$FoodLocationSummaryCopyWith<$Res> {
  __$FoodLocationSummaryCopyWithImpl(this._self, this._then);

  final _FoodLocationSummary _self;
  final $Res Function(_FoodLocationSummary) _then;

/// Create a copy of FoodLocationSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_FoodLocationSummary(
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
mixin _$FoodPriceHistoryOut {

 String get id;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? get price;@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? get previousPrice;
/// Create a copy of FoodPriceHistoryOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodPriceHistoryOutCopyWith<FoodPriceHistoryOut> get copyWith => _$FoodPriceHistoryOutCopyWithImpl<FoodPriceHistoryOut>(this as FoodPriceHistoryOut, _$identity);

  /// Serializes this FoodPriceHistoryOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodPriceHistoryOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodPriceHistoryOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.previousPrice, _this.previousPrice) || other.previousPrice == _this.previousPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodPriceHistoryOut;
  return Object.hash(runtimeType,_this.id,_this.createdAt,_this.price,_this.previousPrice);
}

@override
String toString() {
  final _this = this as FoodPriceHistoryOut;
  return 'FoodPriceHistoryOut(id: ${_this.id}, createdAt: ${_this.createdAt}, price: ${_this.price}, previousPrice: ${_this.previousPrice})';
}


}

/// @nodoc
abstract mixin class $FoodPriceHistoryOutCopyWith<$Res>  {
  factory $FoodPriceHistoryOutCopyWith(FoodPriceHistoryOut value, $Res Function(FoodPriceHistoryOut) _then) = _$FoodPriceHistoryOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? previousPrice
});




}
/// @nodoc
class _$FoodPriceHistoryOutCopyWithImpl<$Res>
    implements $FoodPriceHistoryOutCopyWith<$Res> {
  _$FoodPriceHistoryOutCopyWithImpl(this._self, this._then);

  final FoodPriceHistoryOut _self;
  final $Res Function(FoodPriceHistoryOut) _then;

/// Create a copy of FoodPriceHistoryOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = freezed,Object? price = freezed,Object? previousPrice = freezed,}) {
  return _then(FoodPriceHistoryOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,previousPrice: freezed == previousPrice ? _self.previousPrice : previousPrice // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodPriceHistoryOut].
extension FoodPriceHistoryOutPatterns on FoodPriceHistoryOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodPriceHistoryOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodPriceHistoryOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodPriceHistoryOut value)  $default,){
final _that = this;
switch (_that) {
case _FoodPriceHistoryOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodPriceHistoryOut value)?  $default,){
final _that = this;
switch (_that) {
case _FoodPriceHistoryOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? previousPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodPriceHistoryOut() when $default != null:
return $default(_that.id,_that.createdAt,_that.price,_that.previousPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? previousPrice)  $default,) {final _that = this;
switch (_that) {
case _FoodPriceHistoryOut():
return $default(_that.id,_that.createdAt,_that.price,_that.previousPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? price, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson)  num? previousPrice)?  $default,) {final _that = this;
switch (_that) {
case _FoodPriceHistoryOut() when $default != null:
return $default(_that.id,_that.createdAt,_that.price,_that.previousPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodPriceHistoryOut implements FoodPriceHistoryOut {
  const _FoodPriceHistoryOut({required this.id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.price, @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) this.previousPrice});
  factory _FoodPriceHistoryOut.fromJson(Map<String, dynamic> json) => _$FoodPriceHistoryOutFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) final  num? price;
@override@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) final  num? previousPrice;

/// Create a copy of FoodPriceHistoryOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodPriceHistoryOutCopyWith<_FoodPriceHistoryOut> get copyWith => __$FoodPriceHistoryOutCopyWithImpl<_FoodPriceHistoryOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodPriceHistoryOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodPriceHistoryOut&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.price, price) || other.price == price)&&(identical(other.previousPrice, previousPrice) || other.previousPrice == previousPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,createdAt,price,previousPrice);
}

@override
String toString() {
    return 'FoodPriceHistoryOut(id: $id, createdAt: $createdAt, price: $price, previousPrice: $previousPrice)';
}


}

/// @nodoc
abstract mixin class _$FoodPriceHistoryOutCopyWith<$Res> implements $FoodPriceHistoryOutCopyWith<$Res> {
  factory _$FoodPriceHistoryOutCopyWith(_FoodPriceHistoryOut value, $Res Function(_FoodPriceHistoryOut) _then) = __$FoodPriceHistoryOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,@JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? previousPrice
});




}
/// @nodoc
class __$FoodPriceHistoryOutCopyWithImpl<$Res>
    implements _$FoodPriceHistoryOutCopyWith<$Res> {
  __$FoodPriceHistoryOutCopyWithImpl(this._self, this._then);

  final _FoodPriceHistoryOut _self;
  final $Res Function(_FoodPriceHistoryOut) _then;

/// Create a copy of FoodPriceHistoryOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = freezed,Object? price = freezed,Object? previousPrice = freezed,}) {
  return _then(_FoodPriceHistoryOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num?,previousPrice: freezed == previousPrice ? _self.previousPrice : previousPrice // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}


/// @nodoc
mixin _$FoodAuditLogOut {

 String get id;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt; String? get foodItemId; String get itemName; String get categoryName; String get locationName; String get action;@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num get quantity;@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit get unit;
/// Create a copy of FoodAuditLogOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodAuditLogOutCopyWith<FoodAuditLogOut> get copyWith => _$FoodAuditLogOutCopyWithImpl<FoodAuditLogOut>(this as FoodAuditLogOut, _$identity);

  /// Serializes this FoodAuditLogOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodAuditLogOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodAuditLogOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.foodItemId, _this.foodItemId) || other.foodItemId == _this.foodItemId)&&(identical(other.itemName, _this.itemName) || other.itemName == _this.itemName)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&(identical(other.locationName, _this.locationName) || other.locationName == _this.locationName)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodAuditLogOut;
  return Object.hash(runtimeType,_this.id,_this.createdAt,_this.foodItemId,_this.itemName,_this.categoryName,_this.locationName,_this.action,_this.quantity,_this.unit);
}

@override
String toString() {
  final _this = this as FoodAuditLogOut;
  return 'FoodAuditLogOut(id: ${_this.id}, createdAt: ${_this.createdAt}, foodItemId: ${_this.foodItemId}, itemName: ${_this.itemName}, categoryName: ${_this.categoryName}, locationName: ${_this.locationName}, action: ${_this.action}, quantity: ${_this.quantity}, unit: ${_this.unit})';
}


}

/// @nodoc
abstract mixin class $FoodAuditLogOutCopyWith<$Res>  {
  factory $FoodAuditLogOutCopyWith(FoodAuditLogOut value, $Res Function(FoodAuditLogOut) _then) = _$FoodAuditLogOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt, String? foodItemId, String itemName, String categoryName, String locationName, String action,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit unit
});




}
/// @nodoc
class _$FoodAuditLogOutCopyWithImpl<$Res>
    implements $FoodAuditLogOutCopyWith<$Res> {
  _$FoodAuditLogOutCopyWithImpl(this._self, this._then);

  final FoodAuditLogOut _self;
  final $Res Function(FoodAuditLogOut) _then;

/// Create a copy of FoodAuditLogOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = freezed,Object? foodItemId = freezed,Object? itemName = null,Object? categoryName = null,Object? locationName = null,Object? action = null,Object? quantity = null,Object? unit = null,}) {
  return _then(FoodAuditLogOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,foodItemId: freezed == foodItemId ? _self.foodItemId : foodItemId // ignore: cast_nullable_to_non_nullable
as String?,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,locationName: null == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PantryUnit,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodAuditLogOut].
extension FoodAuditLogOutPatterns on FoodAuditLogOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodAuditLogOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodAuditLogOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodAuditLogOut value)  $default,){
final _that = this;
switch (_that) {
case _FoodAuditLogOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodAuditLogOut value)?  $default,){
final _that = this;
switch (_that) {
case _FoodAuditLogOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt,  String? foodItemId,  String itemName,  String categoryName,  String locationName,  String action, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodAuditLogOut() when $default != null:
return $default(_that.id,_that.createdAt,_that.foodItemId,_that.itemName,_that.categoryName,_that.locationName,_that.action,_that.quantity,_that.unit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt,  String? foodItemId,  String itemName,  String categoryName,  String locationName,  String action, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit)  $default,) {final _that = this;
switch (_that) {
case _FoodAuditLogOut():
return $default(_that.id,_that.createdAt,_that.foodItemId,_that.itemName,_that.categoryName,_that.locationName,_that.action,_that.quantity,_that.unit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt,  String? foodItemId,  String itemName,  String categoryName,  String locationName,  String action, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)  PantryUnit unit)?  $default,) {final _that = this;
switch (_that) {
case _FoodAuditLogOut() when $default != null:
return $default(_that.id,_that.createdAt,_that.foodItemId,_that.itemName,_that.categoryName,_that.locationName,_that.action,_that.quantity,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodAuditLogOut implements FoodAuditLogOut {
  const _FoodAuditLogOut({required this.id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, this.foodItemId, required this.itemName, required this.categoryName, required this.locationName, required this.action, @JsonKey(fromJson: _numFromJson, toJson: _numToJson) this.quantity = 0, @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) required this.unit});
  factory _FoodAuditLogOut.fromJson(Map<String, dynamic> json) => _$FoodAuditLogOutFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override final  String? foodItemId;
@override final  String itemName;
@override final  String categoryName;
@override final  String locationName;
@override final  String action;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJson) final  num quantity;
@override@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) final  PantryUnit unit;

/// Create a copy of FoodAuditLogOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodAuditLogOutCopyWith<_FoodAuditLogOut> get copyWith => __$FoodAuditLogOutCopyWithImpl<_FoodAuditLogOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodAuditLogOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodAuditLogOut&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.foodItemId, foodItemId) || other.foodItemId == foodItemId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.locationName, locationName) || other.locationName == locationName)&&(identical(other.action, action) || other.action == action)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,createdAt,foodItemId,itemName,categoryName,locationName,action,quantity,unit);
}

@override
String toString() {
    return 'FoodAuditLogOut(id: $id, createdAt: $createdAt, foodItemId: $foodItemId, itemName: $itemName, categoryName: $categoryName, locationName: $locationName, action: $action, quantity: $quantity, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$FoodAuditLogOutCopyWith<$Res> implements $FoodAuditLogOutCopyWith<$Res> {
  factory _$FoodAuditLogOutCopyWith(_FoodAuditLogOut value, $Res Function(_FoodAuditLogOut) _then) = __$FoodAuditLogOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt, String? foodItemId, String itemName, String categoryName, String locationName, String action,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity,@JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson) PantryUnit unit
});




}
/// @nodoc
class __$FoodAuditLogOutCopyWithImpl<$Res>
    implements _$FoodAuditLogOutCopyWith<$Res> {
  __$FoodAuditLogOutCopyWithImpl(this._self, this._then);

  final _FoodAuditLogOut _self;
  final $Res Function(_FoodAuditLogOut) _then;

/// Create a copy of FoodAuditLogOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = freezed,Object? foodItemId = freezed,Object? itemName = null,Object? categoryName = null,Object? locationName = null,Object? action = null,Object? quantity = null,Object? unit = null,}) {
  return _then(_FoodAuditLogOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,foodItemId: freezed == foodItemId ? _self.foodItemId : foodItemId // ignore: cast_nullable_to_non_nullable
as String?,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,locationName: null == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PantryUnit,
  ));
}


}


/// @nodoc
mixin _$FoodAuditLogPaginatedResult {

 List<FoodAuditLogOut> get entries; int get total;
/// Create a copy of FoodAuditLogPaginatedResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodAuditLogPaginatedResultCopyWith<FoodAuditLogPaginatedResult> get copyWith => _$FoodAuditLogPaginatedResultCopyWithImpl<FoodAuditLogPaginatedResult>(this as FoodAuditLogPaginatedResult, _$identity);

  /// Serializes this FoodAuditLogPaginatedResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodAuditLogPaginatedResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodAuditLogPaginatedResult&&const DeepCollectionEquality().equals(other.entries, _this.entries)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodAuditLogPaginatedResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.entries),_this.total);
}

@override
String toString() {
  final _this = this as FoodAuditLogPaginatedResult;
  return 'FoodAuditLogPaginatedResult(entries: ${_this.entries}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $FoodAuditLogPaginatedResultCopyWith<$Res>  {
  factory $FoodAuditLogPaginatedResultCopyWith(FoodAuditLogPaginatedResult value, $Res Function(FoodAuditLogPaginatedResult) _then) = _$FoodAuditLogPaginatedResultCopyWithImpl;
@useResult
$Res call({
 List<FoodAuditLogOut> entries, int total
});




}
/// @nodoc
class _$FoodAuditLogPaginatedResultCopyWithImpl<$Res>
    implements $FoodAuditLogPaginatedResultCopyWith<$Res> {
  _$FoodAuditLogPaginatedResultCopyWithImpl(this._self, this._then);

  final FoodAuditLogPaginatedResult _self;
  final $Res Function(FoodAuditLogPaginatedResult) _then;

/// Create a copy of FoodAuditLogPaginatedResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entries = null,Object? total = null,}) {
  return _then(FoodAuditLogPaginatedResult(
entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<FoodAuditLogOut>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodAuditLogPaginatedResult].
extension FoodAuditLogPaginatedResultPatterns on FoodAuditLogPaginatedResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodAuditLogPaginatedResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodAuditLogPaginatedResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodAuditLogPaginatedResult value)  $default,){
final _that = this;
switch (_that) {
case _FoodAuditLogPaginatedResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodAuditLogPaginatedResult value)?  $default,){
final _that = this;
switch (_that) {
case _FoodAuditLogPaginatedResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<FoodAuditLogOut> entries,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodAuditLogPaginatedResult() when $default != null:
return $default(_that.entries,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<FoodAuditLogOut> entries,  int total)  $default,) {final _that = this;
switch (_that) {
case _FoodAuditLogPaginatedResult():
return $default(_that.entries,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<FoodAuditLogOut> entries,  int total)?  $default,) {final _that = this;
switch (_that) {
case _FoodAuditLogPaginatedResult() when $default != null:
return $default(_that.entries,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodAuditLogPaginatedResult implements FoodAuditLogPaginatedResult {
  const _FoodAuditLogPaginatedResult({required  List<FoodAuditLogOut> entries, required this.total}): _entries = entries;
  factory _FoodAuditLogPaginatedResult.fromJson(Map<String, dynamic> json) => _$FoodAuditLogPaginatedResultFromJson(json);

 final  List<FoodAuditLogOut> _entries;
@override List<FoodAuditLogOut> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

@override final  int total;

/// Create a copy of FoodAuditLogPaginatedResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodAuditLogPaginatedResultCopyWith<_FoodAuditLogPaginatedResult> get copyWith => __$FoodAuditLogPaginatedResultCopyWithImpl<_FoodAuditLogPaginatedResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodAuditLogPaginatedResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodAuditLogPaginatedResult&&const DeepCollectionEquality().equals(other.entries, _entries)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_entries),total);
}

@override
String toString() {
    return 'FoodAuditLogPaginatedResult(entries: $entries, total: $total)';
}


}

/// @nodoc
abstract mixin class _$FoodAuditLogPaginatedResultCopyWith<$Res> implements $FoodAuditLogPaginatedResultCopyWith<$Res> {
  factory _$FoodAuditLogPaginatedResultCopyWith(_FoodAuditLogPaginatedResult value, $Res Function(_FoodAuditLogPaginatedResult) _then) = __$FoodAuditLogPaginatedResultCopyWithImpl;
@override @useResult
$Res call({
 List<FoodAuditLogOut> entries, int total
});




}
/// @nodoc
class __$FoodAuditLogPaginatedResultCopyWithImpl<$Res>
    implements _$FoodAuditLogPaginatedResultCopyWith<$Res> {
  __$FoodAuditLogPaginatedResultCopyWithImpl(this._self, this._then);

  final _FoodAuditLogPaginatedResult _self;
  final $Res Function(_FoodAuditLogPaginatedResult) _then;

/// Create a copy of FoodAuditLogPaginatedResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entries = null,Object? total = null,}) {
  return _then(_FoodAuditLogPaginatedResult(
entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<FoodAuditLogOut>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$FoodAuditLogQuery {

 String? get foodItemId; String? get action; String? get from; int? get limit; int? get offset;
/// Create a copy of FoodAuditLogQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodAuditLogQueryCopyWith<FoodAuditLogQuery> get copyWith => _$FoodAuditLogQueryCopyWithImpl<FoodAuditLogQuery>(this as FoodAuditLogQuery, _$identity);

  /// Serializes this FoodAuditLogQuery to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodAuditLogQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodAuditLogQuery&&(identical(other.foodItemId, _this.foodItemId) || other.foodItemId == _this.foodItemId)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.offset, _this.offset) || other.offset == _this.offset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodAuditLogQuery;
  return Object.hash(runtimeType,_this.foodItemId,_this.action,_this.from,_this.limit,_this.offset);
}

@override
String toString() {
  final _this = this as FoodAuditLogQuery;
  return 'FoodAuditLogQuery(foodItemId: ${_this.foodItemId}, action: ${_this.action}, from: ${_this.from}, limit: ${_this.limit}, offset: ${_this.offset})';
}


}

/// @nodoc
abstract mixin class $FoodAuditLogQueryCopyWith<$Res>  {
  factory $FoodAuditLogQueryCopyWith(FoodAuditLogQuery value, $Res Function(FoodAuditLogQuery) _then) = _$FoodAuditLogQueryCopyWithImpl;
@useResult
$Res call({
 String? foodItemId, String? action, String? from, int? limit, int? offset
});




}
/// @nodoc
class _$FoodAuditLogQueryCopyWithImpl<$Res>
    implements $FoodAuditLogQueryCopyWith<$Res> {
  _$FoodAuditLogQueryCopyWithImpl(this._self, this._then);

  final FoodAuditLogQuery _self;
  final $Res Function(FoodAuditLogQuery) _then;

/// Create a copy of FoodAuditLogQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? foodItemId = freezed,Object? action = freezed,Object? from = freezed,Object? limit = freezed,Object? offset = freezed,}) {
  return _then(FoodAuditLogQuery(
foodItemId: freezed == foodItemId ? _self.foodItemId : foodItemId // ignore: cast_nullable_to_non_nullable
as String?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,offset: freezed == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodAuditLogQuery].
extension FoodAuditLogQueryPatterns on FoodAuditLogQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodAuditLogQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodAuditLogQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodAuditLogQuery value)  $default,){
final _that = this;
switch (_that) {
case _FoodAuditLogQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodAuditLogQuery value)?  $default,){
final _that = this;
switch (_that) {
case _FoodAuditLogQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? foodItemId,  String? action,  String? from,  int? limit,  int? offset)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodAuditLogQuery() when $default != null:
return $default(_that.foodItemId,_that.action,_that.from,_that.limit,_that.offset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? foodItemId,  String? action,  String? from,  int? limit,  int? offset)  $default,) {final _that = this;
switch (_that) {
case _FoodAuditLogQuery():
return $default(_that.foodItemId,_that.action,_that.from,_that.limit,_that.offset);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? foodItemId,  String? action,  String? from,  int? limit,  int? offset)?  $default,) {final _that = this;
switch (_that) {
case _FoodAuditLogQuery() when $default != null:
return $default(_that.foodItemId,_that.action,_that.from,_that.limit,_that.offset);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodAuditLogQuery extends FoodAuditLogQuery {
  const _FoodAuditLogQuery({this.foodItemId, this.action, this.from, this.limit, this.offset}): super._();
  factory _FoodAuditLogQuery.fromJson(Map<String, dynamic> json) => _$FoodAuditLogQueryFromJson(json);

@override final  String? foodItemId;
@override final  String? action;
@override final  String? from;
@override final  int? limit;
@override final  int? offset;

/// Create a copy of FoodAuditLogQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodAuditLogQueryCopyWith<_FoodAuditLogQuery> get copyWith => __$FoodAuditLogQueryCopyWithImpl<_FoodAuditLogQuery>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodAuditLogQueryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodAuditLogQuery&&(identical(other.foodItemId, foodItemId) || other.foodItemId == foodItemId)&&(identical(other.action, action) || other.action == action)&&(identical(other.from, from) || other.from == from)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.offset, offset) || other.offset == offset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,foodItemId,action,from,limit,offset);
}

@override
String toString() {
    return 'FoodAuditLogQuery(foodItemId: $foodItemId, action: $action, from: $from, limit: $limit, offset: $offset)';
}


}

/// @nodoc
abstract mixin class _$FoodAuditLogQueryCopyWith<$Res> implements $FoodAuditLogQueryCopyWith<$Res> {
  factory _$FoodAuditLogQueryCopyWith(_FoodAuditLogQuery value, $Res Function(_FoodAuditLogQuery) _then) = __$FoodAuditLogQueryCopyWithImpl;
@override @useResult
$Res call({
 String? foodItemId, String? action, String? from, int? limit, int? offset
});




}
/// @nodoc
class __$FoodAuditLogQueryCopyWithImpl<$Res>
    implements _$FoodAuditLogQueryCopyWith<$Res> {
  __$FoodAuditLogQueryCopyWithImpl(this._self, this._then);

  final _FoodAuditLogQuery _self;
  final $Res Function(_FoodAuditLogQuery) _then;

/// Create a copy of FoodAuditLogQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? foodItemId = freezed,Object? action = freezed,Object? from = freezed,Object? limit = freezed,Object? offset = freezed,}) {
  return _then(_FoodAuditLogQuery(
foodItemId: freezed == foodItemId ? _self.foodItemId : foodItemId // ignore: cast_nullable_to_non_nullable
as String?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,offset: freezed == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$FoodBarcodeResult {

 String get barcode; String get name; String get description; String get brand;/// Package size text, e.g. "400 g" — not stock quantity.
 String get quantity; String get imageURL; String get categories; String get ingredients; List<String> get allergens; String get labels;/// `a`–`e`, or `""` when unknown.
 String get nutriScore;/// NOVA 1–4, 0 when unknown. Not stored on food items.
 int get novaGroup; String get servingSize; FoodNutriments get nutrimentsPer100g;
/// Create a copy of FoodBarcodeResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodBarcodeResultCopyWith<FoodBarcodeResult> get copyWith => _$FoodBarcodeResultCopyWithImpl<FoodBarcodeResult>(this as FoodBarcodeResult, _$identity);

  /// Serializes this FoodBarcodeResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodBarcodeResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodBarcodeResult&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.imageURL, _this.imageURL) || other.imageURL == _this.imageURL)&&(identical(other.categories, _this.categories) || other.categories == _this.categories)&&(identical(other.ingredients, _this.ingredients) || other.ingredients == _this.ingredients)&&const DeepCollectionEquality().equals(other.allergens, _this.allergens)&&(identical(other.labels, _this.labels) || other.labels == _this.labels)&&(identical(other.nutriScore, _this.nutriScore) || other.nutriScore == _this.nutriScore)&&(identical(other.novaGroup, _this.novaGroup) || other.novaGroup == _this.novaGroup)&&(identical(other.servingSize, _this.servingSize) || other.servingSize == _this.servingSize)&&(identical(other.nutrimentsPer100g, _this.nutrimentsPer100g) || other.nutrimentsPer100g == _this.nutrimentsPer100g));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodBarcodeResult;
  return Object.hash(runtimeType,_this.barcode,_this.name,_this.description,_this.brand,_this.quantity,_this.imageURL,_this.categories,_this.ingredients,const DeepCollectionEquality().hash(_this.allergens),_this.labels,_this.nutriScore,_this.novaGroup,_this.servingSize,_this.nutrimentsPer100g);
}

@override
String toString() {
  final _this = this as FoodBarcodeResult;
  return 'FoodBarcodeResult(barcode: ${_this.barcode}, name: ${_this.name}, description: ${_this.description}, brand: ${_this.brand}, quantity: ${_this.quantity}, imageURL: ${_this.imageURL}, categories: ${_this.categories}, ingredients: ${_this.ingredients}, allergens: ${_this.allergens}, labels: ${_this.labels}, nutriScore: ${_this.nutriScore}, novaGroup: ${_this.novaGroup}, servingSize: ${_this.servingSize}, nutrimentsPer100g: ${_this.nutrimentsPer100g})';
}


}

/// @nodoc
abstract mixin class $FoodBarcodeResultCopyWith<$Res>  {
  factory $FoodBarcodeResultCopyWith(FoodBarcodeResult value, $Res Function(FoodBarcodeResult) _then) = _$FoodBarcodeResultCopyWithImpl;
@useResult
$Res call({
 String barcode, String name, String description, String brand, String quantity, String imageURL, String categories, String ingredients, List<String> allergens, String labels, String nutriScore, int novaGroup, String servingSize, FoodNutriments nutrimentsPer100g
});


$FoodNutrimentsCopyWith<$Res> get nutrimentsPer100g;

}
/// @nodoc
class _$FoodBarcodeResultCopyWithImpl<$Res>
    implements $FoodBarcodeResultCopyWith<$Res> {
  _$FoodBarcodeResultCopyWithImpl(this._self, this._then);

  final FoodBarcodeResult _self;
  final $Res Function(FoodBarcodeResult) _then;

/// Create a copy of FoodBarcodeResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? barcode = null,Object? name = null,Object? description = null,Object? brand = null,Object? quantity = null,Object? imageURL = null,Object? categories = null,Object? ingredients = null,Object? allergens = null,Object? labels = null,Object? nutriScore = null,Object? novaGroup = null,Object? servingSize = null,Object? nutrimentsPer100g = null,}) {
  return _then(FoodBarcodeResult(
barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,imageURL: null == imageURL ? _self.imageURL : imageURL // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as String,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as String,allergens: null == allergens ? _self.allergens : allergens // ignore: cast_nullable_to_non_nullable
as List<String>,labels: null == labels ? _self.labels : labels // ignore: cast_nullable_to_non_nullable
as String,nutriScore: null == nutriScore ? _self.nutriScore : nutriScore // ignore: cast_nullable_to_non_nullable
as String,novaGroup: null == novaGroup ? _self.novaGroup : novaGroup // ignore: cast_nullable_to_non_nullable
as int,servingSize: null == servingSize ? _self.servingSize : servingSize // ignore: cast_nullable_to_non_nullable
as String,nutrimentsPer100g: null == nutrimentsPer100g ? _self.nutrimentsPer100g : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
as FoodNutriments,
  ));
}
/// Create a copy of FoodBarcodeResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodNutrimentsCopyWith<$Res> get nutrimentsPer100g {
  
  return $FoodNutrimentsCopyWith<$Res>(_self.nutrimentsPer100g, (value) {
    return _then(_self.copyWith(nutrimentsPer100g: value));
  });
}
}


/// Adds pattern-matching-related methods to [FoodBarcodeResult].
extension FoodBarcodeResultPatterns on FoodBarcodeResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodBarcodeResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodBarcodeResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodBarcodeResult value)  $default,){
final _that = this;
switch (_that) {
case _FoodBarcodeResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodBarcodeResult value)?  $default,){
final _that = this;
switch (_that) {
case _FoodBarcodeResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String barcode,  String name,  String description,  String brand,  String quantity,  String imageURL,  String categories,  String ingredients,  List<String> allergens,  String labels,  String nutriScore,  int novaGroup,  String servingSize,  FoodNutriments nutrimentsPer100g)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodBarcodeResult() when $default != null:
return $default(_that.barcode,_that.name,_that.description,_that.brand,_that.quantity,_that.imageURL,_that.categories,_that.ingredients,_that.allergens,_that.labels,_that.nutriScore,_that.novaGroup,_that.servingSize,_that.nutrimentsPer100g);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String barcode,  String name,  String description,  String brand,  String quantity,  String imageURL,  String categories,  String ingredients,  List<String> allergens,  String labels,  String nutriScore,  int novaGroup,  String servingSize,  FoodNutriments nutrimentsPer100g)  $default,) {final _that = this;
switch (_that) {
case _FoodBarcodeResult():
return $default(_that.barcode,_that.name,_that.description,_that.brand,_that.quantity,_that.imageURL,_that.categories,_that.ingredients,_that.allergens,_that.labels,_that.nutriScore,_that.novaGroup,_that.servingSize,_that.nutrimentsPer100g);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String barcode,  String name,  String description,  String brand,  String quantity,  String imageURL,  String categories,  String ingredients,  List<String> allergens,  String labels,  String nutriScore,  int novaGroup,  String servingSize,  FoodNutriments nutrimentsPer100g)?  $default,) {final _that = this;
switch (_that) {
case _FoodBarcodeResult() when $default != null:
return $default(_that.barcode,_that.name,_that.description,_that.brand,_that.quantity,_that.imageURL,_that.categories,_that.ingredients,_that.allergens,_that.labels,_that.nutriScore,_that.novaGroup,_that.servingSize,_that.nutrimentsPer100g);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodBarcodeResult implements FoodBarcodeResult {
  const _FoodBarcodeResult({required this.barcode, required this.name, required this.description, required this.brand, required this.quantity, required this.imageURL, this.categories = '', this.ingredients = '',  List<String> allergens = const <String>[], this.labels = '', this.nutriScore = '', this.novaGroup = 0, this.servingSize = '', this.nutrimentsPer100g = const FoodNutriments()}): _allergens = allergens;
  factory _FoodBarcodeResult.fromJson(Map<String, dynamic> json) => _$FoodBarcodeResultFromJson(json);

@override final  String barcode;
@override final  String name;
@override final  String description;
@override final  String brand;
/// Package size text, e.g. "400 g" — not stock quantity.
@override final  String quantity;
@override final  String imageURL;
@override@JsonKey() final  String categories;
@override@JsonKey() final  String ingredients;
 final  List<String> _allergens;
@override@JsonKey() List<String> get allergens {
  if (_allergens is EqualUnmodifiableListView) return _allergens;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allergens);
}

@override@JsonKey() final  String labels;
/// `a`–`e`, or `""` when unknown.
@override@JsonKey() final  String nutriScore;
/// NOVA 1–4, 0 when unknown. Not stored on food items.
@override@JsonKey() final  int novaGroup;
@override@JsonKey() final  String servingSize;
@override@JsonKey() final  FoodNutriments nutrimentsPer100g;

/// Create a copy of FoodBarcodeResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodBarcodeResultCopyWith<_FoodBarcodeResult> get copyWith => __$FoodBarcodeResultCopyWithImpl<_FoodBarcodeResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodBarcodeResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodBarcodeResult&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.imageURL, imageURL) || other.imageURL == imageURL)&&(identical(other.categories, categories) || other.categories == categories)&&(identical(other.ingredients, ingredients) || other.ingredients == ingredients)&&const DeepCollectionEquality().equals(other.allergens, _allergens)&&(identical(other.labels, labels) || other.labels == labels)&&(identical(other.nutriScore, nutriScore) || other.nutriScore == nutriScore)&&(identical(other.novaGroup, novaGroup) || other.novaGroup == novaGroup)&&(identical(other.servingSize, servingSize) || other.servingSize == servingSize)&&(identical(other.nutrimentsPer100g, nutrimentsPer100g) || other.nutrimentsPer100g == nutrimentsPer100g));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,barcode,name,description,brand,quantity,imageURL,categories,ingredients,const DeepCollectionEquality().hash(_allergens),labels,nutriScore,novaGroup,servingSize,nutrimentsPer100g);
}

@override
String toString() {
    return 'FoodBarcodeResult(barcode: $barcode, name: $name, description: $description, brand: $brand, quantity: $quantity, imageURL: $imageURL, categories: $categories, ingredients: $ingredients, allergens: $allergens, labels: $labels, nutriScore: $nutriScore, novaGroup: $novaGroup, servingSize: $servingSize, nutrimentsPer100g: $nutrimentsPer100g)';
}


}

/// @nodoc
abstract mixin class _$FoodBarcodeResultCopyWith<$Res> implements $FoodBarcodeResultCopyWith<$Res> {
  factory _$FoodBarcodeResultCopyWith(_FoodBarcodeResult value, $Res Function(_FoodBarcodeResult) _then) = __$FoodBarcodeResultCopyWithImpl;
@override @useResult
$Res call({
 String barcode, String name, String description, String brand, String quantity, String imageURL, String categories, String ingredients, List<String> allergens, String labels, String nutriScore, int novaGroup, String servingSize, FoodNutriments nutrimentsPer100g
});


@override $FoodNutrimentsCopyWith<$Res> get nutrimentsPer100g;

}
/// @nodoc
class __$FoodBarcodeResultCopyWithImpl<$Res>
    implements _$FoodBarcodeResultCopyWith<$Res> {
  __$FoodBarcodeResultCopyWithImpl(this._self, this._then);

  final _FoodBarcodeResult _self;
  final $Res Function(_FoodBarcodeResult) _then;

/// Create a copy of FoodBarcodeResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? barcode = null,Object? name = null,Object? description = null,Object? brand = null,Object? quantity = null,Object? imageURL = null,Object? categories = null,Object? ingredients = null,Object? allergens = null,Object? labels = null,Object? nutriScore = null,Object? novaGroup = null,Object? servingSize = null,Object? nutrimentsPer100g = null,}) {
  return _then(_FoodBarcodeResult(
barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,imageURL: null == imageURL ? _self.imageURL : imageURL // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as String,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as String,allergens: null == allergens ? _self._allergens : allergens // ignore: cast_nullable_to_non_nullable
as List<String>,labels: null == labels ? _self.labels : labels // ignore: cast_nullable_to_non_nullable
as String,nutriScore: null == nutriScore ? _self.nutriScore : nutriScore // ignore: cast_nullable_to_non_nullable
as String,novaGroup: null == novaGroup ? _self.novaGroup : novaGroup // ignore: cast_nullable_to_non_nullable
as int,servingSize: null == servingSize ? _self.servingSize : servingSize // ignore: cast_nullable_to_non_nullable
as String,nutrimentsPer100g: null == nutrimentsPer100g ? _self.nutrimentsPer100g : nutrimentsPer100g // ignore: cast_nullable_to_non_nullable
as FoodNutriments,
  ));
}

/// Create a copy of FoodBarcodeResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodNutrimentsCopyWith<$Res> get nutrimentsPer100g {
  
  return $FoodNutrimentsCopyWith<$Res>(_self.nutrimentsPer100g, (value) {
    return _then(_self.copyWith(nutrimentsPer100g: value));
  });
}
}


/// @nodoc
mixin _$FoodNutriments {

 double? get energyKcal; double? get fat; double? get saturatedFat; double? get carbohydrates; double? get sugars; double? get fiber; double? get proteins; double? get salt;
/// Create a copy of FoodNutriments
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodNutrimentsCopyWith<FoodNutriments> get copyWith => _$FoodNutrimentsCopyWithImpl<FoodNutriments>(this as FoodNutriments, _$identity);

  /// Serializes this FoodNutriments to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodNutriments;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodNutriments&&(identical(other.energyKcal, _this.energyKcal) || other.energyKcal == _this.energyKcal)&&(identical(other.fat, _this.fat) || other.fat == _this.fat)&&(identical(other.saturatedFat, _this.saturatedFat) || other.saturatedFat == _this.saturatedFat)&&(identical(other.carbohydrates, _this.carbohydrates) || other.carbohydrates == _this.carbohydrates)&&(identical(other.sugars, _this.sugars) || other.sugars == _this.sugars)&&(identical(other.fiber, _this.fiber) || other.fiber == _this.fiber)&&(identical(other.proteins, _this.proteins) || other.proteins == _this.proteins)&&(identical(other.salt, _this.salt) || other.salt == _this.salt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodNutriments;
  return Object.hash(runtimeType,_this.energyKcal,_this.fat,_this.saturatedFat,_this.carbohydrates,_this.sugars,_this.fiber,_this.proteins,_this.salt);
}

@override
String toString() {
  final _this = this as FoodNutriments;
  return 'FoodNutriments(energyKcal: ${_this.energyKcal}, fat: ${_this.fat}, saturatedFat: ${_this.saturatedFat}, carbohydrates: ${_this.carbohydrates}, sugars: ${_this.sugars}, fiber: ${_this.fiber}, proteins: ${_this.proteins}, salt: ${_this.salt})';
}


}

/// @nodoc
abstract mixin class $FoodNutrimentsCopyWith<$Res>  {
  factory $FoodNutrimentsCopyWith(FoodNutriments value, $Res Function(FoodNutriments) _then) = _$FoodNutrimentsCopyWithImpl;
@useResult
$Res call({
 double? energyKcal, double? fat, double? saturatedFat, double? carbohydrates, double? sugars, double? fiber, double? proteins, double? salt
});




}
/// @nodoc
class _$FoodNutrimentsCopyWithImpl<$Res>
    implements $FoodNutrimentsCopyWith<$Res> {
  _$FoodNutrimentsCopyWithImpl(this._self, this._then);

  final FoodNutriments _self;
  final $Res Function(FoodNutriments) _then;

/// Create a copy of FoodNutriments
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? energyKcal = freezed,Object? fat = freezed,Object? saturatedFat = freezed,Object? carbohydrates = freezed,Object? sugars = freezed,Object? fiber = freezed,Object? proteins = freezed,Object? salt = freezed,}) {
  return _then(FoodNutriments(
energyKcal: freezed == energyKcal ? _self.energyKcal : energyKcal // ignore: cast_nullable_to_non_nullable
as double?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as double?,saturatedFat: freezed == saturatedFat ? _self.saturatedFat : saturatedFat // ignore: cast_nullable_to_non_nullable
as double?,carbohydrates: freezed == carbohydrates ? _self.carbohydrates : carbohydrates // ignore: cast_nullable_to_non_nullable
as double?,sugars: freezed == sugars ? _self.sugars : sugars // ignore: cast_nullable_to_non_nullable
as double?,fiber: freezed == fiber ? _self.fiber : fiber // ignore: cast_nullable_to_non_nullable
as double?,proteins: freezed == proteins ? _self.proteins : proteins // ignore: cast_nullable_to_non_nullable
as double?,salt: freezed == salt ? _self.salt : salt // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodNutriments].
extension FoodNutrimentsPatterns on FoodNutriments {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodNutriments value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodNutriments() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodNutriments value)  $default,){
final _that = this;
switch (_that) {
case _FoodNutriments():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodNutriments value)?  $default,){
final _that = this;
switch (_that) {
case _FoodNutriments() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? energyKcal,  double? fat,  double? saturatedFat,  double? carbohydrates,  double? sugars,  double? fiber,  double? proteins,  double? salt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodNutriments() when $default != null:
return $default(_that.energyKcal,_that.fat,_that.saturatedFat,_that.carbohydrates,_that.sugars,_that.fiber,_that.proteins,_that.salt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? energyKcal,  double? fat,  double? saturatedFat,  double? carbohydrates,  double? sugars,  double? fiber,  double? proteins,  double? salt)  $default,) {final _that = this;
switch (_that) {
case _FoodNutriments():
return $default(_that.energyKcal,_that.fat,_that.saturatedFat,_that.carbohydrates,_that.sugars,_that.fiber,_that.proteins,_that.salt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? energyKcal,  double? fat,  double? saturatedFat,  double? carbohydrates,  double? sugars,  double? fiber,  double? proteins,  double? salt)?  $default,) {final _that = this;
switch (_that) {
case _FoodNutriments() when $default != null:
return $default(_that.energyKcal,_that.fat,_that.saturatedFat,_that.carbohydrates,_that.sugars,_that.fiber,_that.proteins,_that.salt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodNutriments extends FoodNutriments {
  const _FoodNutriments({this.energyKcal, this.fat, this.saturatedFat, this.carbohydrates, this.sugars, this.fiber, this.proteins, this.salt}): super._();
  factory _FoodNutriments.fromJson(Map<String, dynamic> json) => _$FoodNutrimentsFromJson(json);

@override final  double? energyKcal;
@override final  double? fat;
@override final  double? saturatedFat;
@override final  double? carbohydrates;
@override final  double? sugars;
@override final  double? fiber;
@override final  double? proteins;
@override final  double? salt;

/// Create a copy of FoodNutriments
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodNutrimentsCopyWith<_FoodNutriments> get copyWith => __$FoodNutrimentsCopyWithImpl<_FoodNutriments>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodNutrimentsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodNutriments&&(identical(other.energyKcal, energyKcal) || other.energyKcal == energyKcal)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.saturatedFat, saturatedFat) || other.saturatedFat == saturatedFat)&&(identical(other.carbohydrates, carbohydrates) || other.carbohydrates == carbohydrates)&&(identical(other.sugars, sugars) || other.sugars == sugars)&&(identical(other.fiber, fiber) || other.fiber == fiber)&&(identical(other.proteins, proteins) || other.proteins == proteins)&&(identical(other.salt, salt) || other.salt == salt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,energyKcal,fat,saturatedFat,carbohydrates,sugars,fiber,proteins,salt);
}

@override
String toString() {
    return 'FoodNutriments(energyKcal: $energyKcal, fat: $fat, saturatedFat: $saturatedFat, carbohydrates: $carbohydrates, sugars: $sugars, fiber: $fiber, proteins: $proteins, salt: $salt)';
}


}

/// @nodoc
abstract mixin class _$FoodNutrimentsCopyWith<$Res> implements $FoodNutrimentsCopyWith<$Res> {
  factory _$FoodNutrimentsCopyWith(_FoodNutriments value, $Res Function(_FoodNutriments) _then) = __$FoodNutrimentsCopyWithImpl;
@override @useResult
$Res call({
 double? energyKcal, double? fat, double? saturatedFat, double? carbohydrates, double? sugars, double? fiber, double? proteins, double? salt
});




}
/// @nodoc
class __$FoodNutrimentsCopyWithImpl<$Res>
    implements _$FoodNutrimentsCopyWith<$Res> {
  __$FoodNutrimentsCopyWithImpl(this._self, this._then);

  final _FoodNutriments _self;
  final $Res Function(_FoodNutriments) _then;

/// Create a copy of FoodNutriments
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? energyKcal = freezed,Object? fat = freezed,Object? saturatedFat = freezed,Object? carbohydrates = freezed,Object? sugars = freezed,Object? fiber = freezed,Object? proteins = freezed,Object? salt = freezed,}) {
  return _then(_FoodNutriments(
energyKcal: freezed == energyKcal ? _self.energyKcal : energyKcal // ignore: cast_nullable_to_non_nullable
as double?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as double?,saturatedFat: freezed == saturatedFat ? _self.saturatedFat : saturatedFat // ignore: cast_nullable_to_non_nullable
as double?,carbohydrates: freezed == carbohydrates ? _self.carbohydrates : carbohydrates // ignore: cast_nullable_to_non_nullable
as double?,sugars: freezed == sugars ? _self.sugars : sugars // ignore: cast_nullable_to_non_nullable
as double?,fiber: freezed == fiber ? _self.fiber : fiber // ignore: cast_nullable_to_non_nullable
as double?,proteins: freezed == proteins ? _self.proteins : proteins // ignore: cast_nullable_to_non_nullable
as double?,salt: freezed == salt ? _self.salt : salt // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
